.class public final Lcom/local/deepseekshell/OfflineApiFeatureSettings;
.super Ljava/lang/Object;
.source "OfflineApiFeatureSettings.java"
.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public static add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 5
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApiTtsSettings;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    const-string v0, "API 推理与上下文"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "API 请求方式"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApiModeCards;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    const-string v0, "普通对话按所选协议发送；“联网搜索”为了携带 web_search 工具，会临时使用 Responses。Anthropic Messages 使用 x-api-key 和 anthropic-version 请求头。"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    const-string v0, "聊天页的“深度思考”按钮：关闭时 reasoning_effort=none，开启时发送 medium（DeepSeek 当前映射为 high）。"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    const-string v0, "自动压缩阈值（K tokens）"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    new-instance v0, Landroid/widget/EditText;
    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    const-string v1, "0 = 关闭，例如 64"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setInputType(I)V
    const-string v1, "contextThresholdK"
    const/4 v2, 0x0
    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Lcom/local/deepseekshell/OfflineContextThresholdWatcher;
    invoke-direct {v1, p0, p2}, Lcom/local/deepseekshell/OfflineContextThresholdWatcher;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v0, "0 表示仅手动压缩。手动按钮位于本页下方，仅在自接 API 模式启用；将在下一次发送前生成并保存摘要。最大为 384K。"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    const-string v0, "联网搜索"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const-string v0, "聊天页“联网搜索”按钮会改用当前 API 地址的 /responses 并携带 web_search。默认为 DeepSeek；其官方文档当前标明会忽略 web_search，其他兼容供应商按自身能力执行。"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApiModelSelector;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    return-void
.end method
