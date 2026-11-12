#include <jni.h>
#include <llama.h>

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <limits>
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

namespace {

struct Session {
    llama_model * model = nullptr;
    llama_context * context = nullptr;
    int dimensions = 0;
    int context_tokens = 512;
    std::atomic_bool cancelled{false};
    std::mutex mutex;
};

std::mutex sessionsMutex;
std::unordered_map<jlong, Session *> sessions;

void throwJava(JNIEnv * env, const char * type, const char * message) {
    jclass exception = env->FindClass(type);
    if (exception) env->ThrowNew(exception, message);
}

void appendUtf8(std::string & out, uint32_t codepoint) {
    if (codepoint <= 0x7F) {
        out.push_back(static_cast<char>(codepoint));
    } else if (codepoint <= 0x7FF) {
        out.push_back(static_cast<char>(0xC0 | (codepoint >> 6)));
        out.push_back(static_cast<char>(0x80 | (codepoint & 0x3F)));
    } else if (codepoint <= 0xFFFF) {
        out.push_back(static_cast<char>(0xE0 | (codepoint >> 12)));
        out.push_back(static_cast<char>(0x80 | ((codepoint >> 6) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | (codepoint & 0x3F)));
    } else {
        out.push_back(static_cast<char>(0xF0 | (codepoint >> 18)));
        out.push_back(static_cast<char>(0x80 | ((codepoint >> 12) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | ((codepoint >> 6) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | (codepoint & 0x3F)));
    }
}

std::string toUtf8(JNIEnv * env, jstring value) {
    if (!value) return {};
    const jsize length = env->GetStringLength(value);
    const jchar * chars = env->GetStringChars(value, nullptr);
    if (!chars) return {};
    std::string out;
    out.reserve(static_cast<size_t>(length) * 3);
    for (jsize i = 0; i < length; ++i) {
        uint32_t codepoint = chars[i];
        if (codepoint >= 0xD800 && codepoint <= 0xDBFF && i + 1 < length) {
            const uint32_t low = chars[i + 1];
            if (low >= 0xDC00 && low <= 0xDFFF) {
                codepoint = 0x10000 + ((codepoint - 0xD800) << 10) + (low - 0xDC00);
                ++i;
            }
        }
        appendUtf8(out, codepoint);
    }
    env->ReleaseStringChars(value, chars);
    return out;
}

bool abortDecode(void * userData) {
    const auto * session = static_cast<Session *>(userData);
    return session->cancelled.load(std::memory_order_relaxed);
}

void freeSession(Session * session) {
    if (!session) return;
    if (session->context) llama_free(session->context);
    if (session->model) llama_model_free(session->model);
    delete session;
}

} // namespace

extern "C" JNIEXPORT jlong JNICALL
Java_com_local_deepseekshell_LocalEmbeddingEngine_nativeOpen(JNIEnv * env, jclass, jstring modelPath, jint threads) {
    const std::string path = toUtf8(env, modelPath);
    if (path.empty()) {
        throwJava(env, "java/lang/IllegalArgumentException", "本地向量模型路径为空");
        return 0;
    }
    static std::once_flag backendOnce;
    std::call_once(backendOnce, [] { llama_backend_init(); });

    auto * session = new Session();
    llama_model_params modelParams = llama_model_default_params();
    session->model = llama_model_load_from_file(path.c_str(), modelParams);
    if (!session->model) {
        freeSession(session);
        throwJava(env, "java/lang/IllegalStateException", "llama.cpp 无法载入本地向量模型");
        return 0;
    }

    const int outputDimensions = llama_model_n_embd_out(session->model);
    session->dimensions = outputDimensions > 0 ? outputDimensions : llama_model_n_embd(session->model);
    if (session->dimensions < 16 || session->dimensions > 4096) {
        freeSession(session);
        throwJava(env, "java/lang/IllegalStateException", "本地向量模型输出维度无效");
        return 0;
    }

    llama_context_params contextParams = llama_context_default_params();
    contextParams.n_ctx = static_cast<uint32_t>(session->context_tokens);
    contextParams.n_batch = static_cast<uint32_t>(session->context_tokens);
    contextParams.n_ubatch = 128;
    contextParams.n_seq_max = 1;
    contextParams.n_threads = std::max(1, std::min(4, static_cast<int>(threads)));
    contextParams.n_threads_batch = contextParams.n_threads;
    contextParams.embeddings = true;
    contextParams.pooling_type = LLAMA_POOLING_TYPE_LAST;
    contextParams.abort_callback = abortDecode;
    contextParams.abort_callback_data = session;
    contextParams.no_perf = true;
    session->context = llama_init_from_model(session->model, contextParams);
    if (!session->context) {
        freeSession(session);
        throwJava(env, "java/lang/IllegalStateException", "llama.cpp 无法创建向量运行环境");
        return 0;
    }
    const jlong handle = reinterpret_cast<jlong>(session);
    {
        std::lock_guard<std::mutex> lock(sessionsMutex);
        sessions.emplace(handle, session);
    }
    return handle;
}

extern "C" JNIEXPORT jfloatArray JNICALL
Java_com_local_deepseekshell_LocalEmbeddingEngine_nativeEmbed(JNIEnv * env, jclass, jlong handle, jstring input) {
    auto * session = reinterpret_cast<Session *>(handle);
    if (!session || !session->context || session->cancelled.load(std::memory_order_relaxed)) {
        throwJava(env, "java/lang/IllegalStateException", "本地向量计算已取消");
        return nullptr;
    }
    const std::string text = toUtf8(env, input);
    if (text.empty() || text.size() > 8192 || text.size() > static_cast<size_t>(std::numeric_limits<int32_t>::max())) {
        throwJava(env, "java/lang/IllegalArgumentException", "本地向量文本为空或超过长度限制");
        return nullptr;
    }

    std::lock_guard<std::mutex> lock(session->mutex);
    if (session->cancelled.load(std::memory_order_relaxed)) {
        throwJava(env, "java/lang/IllegalStateException", "本地向量计算已取消");
        return nullptr;
    }
    const llama_vocab * vocab = llama_model_get_vocab(session->model);
    std::vector<llama_token> tokens(std::max<size_t>(32, text.size() + 8));
    int32_t count = llama_tokenize(vocab, text.data(), static_cast<int32_t>(text.size()), tokens.data(), static_cast<int32_t>(tokens.size()), true, false);
    if (count < 0) {
        if (count == std::numeric_limits<int32_t>::min()) {
            throwJava(env, "java/lang/IllegalArgumentException", "本地向量文本无法分词");
            return nullptr;
        }
        tokens.resize(static_cast<size_t>(-count));
        count = llama_tokenize(vocab, text.data(), static_cast<int32_t>(text.size()), tokens.data(), static_cast<int32_t>(tokens.size()), true, false);
    }
    if (count <= 0 || count > session->context_tokens) {
        throwJava(env, "java/lang/IllegalArgumentException", "本地向量文本超过模型上下文限制");
        return nullptr;
    }
    tokens.resize(static_cast<size_t>(count));

    llama_memory_clear(llama_get_memory(session->context), true);
    llama_batch batch = llama_batch_get_one(tokens.data(), count);
    const int32_t result = llama_decode(session->context, batch);
    if (result != 0 || session->cancelled.load(std::memory_order_relaxed)) {
        throwJava(env, "java/lang/IllegalStateException", session->cancelled.load(std::memory_order_relaxed)
            ? "本地向量计算已取消" : "llama.cpp 向量计算失败");
        return nullptr;
    }
    const float * embedding = llama_get_embeddings_seq(session->context, 0);
    if (!embedding) {
        throwJava(env, "java/lang/IllegalStateException", "llama.cpp 未返回序列向量");
        return nullptr;
    }

    double norm = 0.0;
    for (int i = 0; i < session->dimensions; ++i) {
        const double value = embedding[i];
        if (!std::isfinite(value)) {
            throwJava(env, "java/lang/IllegalStateException", "本地向量包含无效数值");
            return nullptr;
        }
        norm += value * value;
    }
    if (!std::isfinite(norm) || norm < 1e-20) {
        throwJava(env, "java/lang/IllegalStateException", "本地向量结果为零");
        return nullptr;
    }

    jfloatArray output = env->NewFloatArray(session->dimensions);
    if (!output) return nullptr;
    std::vector<jfloat> normalized(static_cast<size_t>(session->dimensions));
    const double denominator = std::sqrt(norm);
    for (int i = 0; i < session->dimensions; ++i) normalized[static_cast<size_t>(i)] = static_cast<jfloat>(embedding[i] / denominator);
    env->SetFloatArrayRegion(output, 0, session->dimensions, normalized.data());
    return output;
}

extern "C" JNIEXPORT void JNICALL
Java_com_local_deepseekshell_LocalEmbeddingEngine_nativeCancel(JNIEnv *, jclass, jlong handle) {
    std::lock_guard<std::mutex> lock(sessionsMutex);
    const auto found = sessions.find(handle);
    if (found != sessions.end()) found->second->cancelled.store(true, std::memory_order_relaxed);
}

extern "C" JNIEXPORT void JNICALL
Java_com_local_deepseekshell_LocalEmbeddingEngine_nativeClose(JNIEnv *, jclass, jlong handle) {
    Session * session = nullptr;
    {
        std::lock_guard<std::mutex> lock(sessionsMutex);
        const auto found = sessions.find(handle);
        if (found != sessions.end()) {
            session = found->second;
            sessions.erase(found);
        }
    }
    freeSession(session);
}
