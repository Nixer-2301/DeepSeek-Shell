package com.local.deepseekshell;

import org.junit.Test;
import java.io.File;
import java.io.FileOutputStream;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.RobolectricTestRunner;
import org.junit.runner.RunWith;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
public class LocalEmbeddingModelTest {
    @Test public void modelCatalogIsPinnedAndBounded(){
        assertEquals("Qwen3-Embedding-0.6B-Q4_K_M",LocalEmbeddingModel.ID);
        assertEquals(396474560L,LocalEmbeddingModel.SIZE);
        String pinnedPath="/smarttasks/Qwen3-Embedding-0.6B-GGUF/resolve/"+LocalEmbeddingModel.REVISION+"/Qwen3-Embedding-0.6B-Q4_K_M.gguf";
        assertEquals("https://huggingface.co"+pinnedPath,LocalEmbeddingModel.sourceUrl(LocalEmbeddingModel.SOURCE_OFFICIAL));
        assertEquals("https://hf-mirror.com"+pinnedPath,LocalEmbeddingModel.sourceUrl(LocalEmbeddingModel.SOURCE_MIRROR));
        assertEquals(LocalEmbeddingModel.SOURCE,LocalEmbeddingModel.sourceUrl(LocalEmbeddingModel.SOURCE_OFFICIAL));
        assertEquals(1024,LocalEmbeddingModel.DIMENSIONS);
        assertEquals(40,LocalEmbeddingModel.REVISION.length());
        assertEquals("17c3e3f2eaabc6e321702b4a13680d042e72afc5d602f359f27a670c3e54718c",LocalEmbeddingModel.SHA256);
        assertEquals(64,LocalEmbeddingModel.SHA256.length());
        assertTrue(LocalEmbeddingModel.QUERY_PREFIX.startsWith("Instruct: "));
        assertTrue(LocalEmbeddingModel.QUERY_PREFIX.endsWith("\nQuery:"));
        assertEquals("",LocalEmbeddingModel.DOCUMENT_PREFIX);
    }

    @Test public void redirectHostsAreRestrictedToHuggingFace(){
        assertTrue(LocalEmbeddingModel.validHost("huggingface.co"));
        assertTrue(LocalEmbeddingModel.validHost("cdn-lfs.huggingface.co"));
        assertTrue(LocalEmbeddingModel.validHost("cas-bridge.xethub.hf.co"));
        assertTrue(LocalEmbeddingModel.validHost("hf-mirror.com"));
        assertFalse(LocalEmbeddingModel.validHost("huggingface.co.attacker.example"));
        assertFalse(LocalEmbeddingModel.validHost("evilhuggingface.co"));
        assertFalse(LocalEmbeddingModel.validHost("sub.hf-mirror.com"));
        assertFalse(LocalEmbeddingModel.validHost("example.com"));
    }

    @Test public void sourceSelectionRejectsUnknownValues(){
        try{LocalEmbeddingModel.sourceUrl("https://attacker.example/file");fail("arbitrary source must be rejected");}
        catch(IllegalArgumentException expected){assertEquals("模型下载来源无效",expected.getMessage());}
    }

    @Test public void selectedDownloadSourcePersists(){
        android.content.Context context=RuntimeEnvironment.getApplication();
        context.getSharedPreferences("shell_local_embedding_download",0).edit().clear().commit();
        assertEquals(LocalEmbeddingModel.SOURCE_OFFICIAL,LocalEmbeddingModel.source(context));
        LocalEmbeddingModel.setSource(context,LocalEmbeddingModel.SOURCE_MIRROR);
        assertEquals(LocalEmbeddingModel.SOURCE_MIRROR,LocalEmbeddingModel.source(context));
    }

    @Test public void sha256UsesStandardDigest() throws Exception {
        File file=File.createTempFile("shell-embedding-test",".bin");
        try(FileOutputStream output=new FileOutputStream(file)){output.write("abc".getBytes(java.nio.charset.StandardCharsets.US_ASCII));}
        try{assertEquals("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",LocalEmbeddingModel.sha256(file));}
        finally{assertTrue(file.delete());}
    }
}
