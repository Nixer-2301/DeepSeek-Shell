.class public final Lcom/local/deepseekshell/OfflinePromptSettings;
.super Ljava/lang/Object;
.source "OfflinePromptSettings.java"

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 6

    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v1, "\u4e0b\u4e00\u6b21\u56de\u7b54\uff1a\u7406\u6e05\u601d\u7ef4"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v1, "\u53ea\u5bf9\u4e0b\u4e00\u6b21\u6210\u529f\u56de\u7b54\u8fdb\u884c\u540e\u53f0\u601d\u7ef4\u6821\u51c6"
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    new-instance v1, Lcom/local/deepseekshell/OfflineOneShotClick;
    invoke-direct {v1, p0}, Lcom/local/deepseekshell/OfflineOneShotClick;-><init>(Lcom/local/deepseekshell/MainActivity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x6
    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I
    move-result v4
    invoke-virtual {v1, v4, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v1, "\u81ea\u5b9a\u4e49\u63d0\u793a\u8bcd\uff08\u9009\u62e9\u201c\u81ea\u5b9a\u4e49\u201d\u65f6\u4f7f\u7528\uff09"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41600000    # 14.0f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/EditText;
    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    const-string v1, "\u8f93\u5165\u81ea\u5b9a\u4e49\u63d0\u793a\u8bcd"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V
    const v1, 0x20001
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setInputType(I)V
    const/4 v1, 0x3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinLines(I)V
    const/4 v1, 0x6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V
    const v1, 0x800033
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    const-string v1, "customPrompt"
    const-string v2, ""
    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v2, Lcom/local/deepseekshell/OfflinePromptTextWatcher;
    invoke-direct {v2, p2}, Lcom/local/deepseekshell/OfflinePromptTextWatcher;-><init>(Lorg/json/JSONObject;)V
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v5, 0x6
    invoke-virtual {p0, v5}, Lcom/local/deepseekshell/MainActivity;->P1(I)I
    move-result v5
    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, p1}, Lcom/local/deepseekshell/SkillManager;->addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    const-string v0, "promptEveryMessage"
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v1
    const-string v2, "\u6bcf\u6b21\u53d1\u9001\u643a\u5e26\u63d0\u793a\u8bcd"
    invoke-virtual {p0, p1, v2, v1}, Lcom/local/deepseekshell/MainActivity;->C4(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Switch;
    move-result-object p0
    new-instance p1, Lcom/local/deepseekshell/OfflinePromptToggle;
    invoke-direct {p1, p2}, Lcom/local/deepseekshell/OfflinePromptToggle;-><init>(Lorg/json/JSONObject;)V
    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    return-void
.end method
