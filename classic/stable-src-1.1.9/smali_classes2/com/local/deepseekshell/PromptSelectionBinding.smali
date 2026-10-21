.class public final Lcom/local/deepseekshell/PromptSelectionBinding;
.super Ljava/lang/Object;
.source "PromptSelectionBinding.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bind(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V
    .locals 1

    .line 18
    const/4 v0, 0x0

    invoke-static {p0, v0, p2, p3, p4}, Lcom/local/deepseekshell/PromptSelectionBinding;->watch(Landroid/widget/Spinner;ZLandroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V

    .line 19
    const/4 p0, 0x1

    invoke-static {p1, p0, p2, p3, p4}, Lcom/local/deepseekshell/PromptSelectionBinding;->watch(Landroid/widget/Spinner;ZLandroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V

    .line 20
    return-void
.end method

.method public static hasSelection(ZLjava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 14
    if-eqz p0, :cond_0

    move-object p1, p2

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static watch(Landroid/widget/Spinner;ZLandroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V
    .locals 8

    .line 23
    invoke-virtual {p0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v2

    .line 24
    invoke-virtual {p0}, Landroid/widget/Spinner;->getOnItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;

    move-result-object v7

    .line 25
    new-instance v1, Lcom/local/deepseekshell/PromptSelectionBinding$1;

    move v4, p1

    move-object v5, p2

    move-object v3, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/local/deepseekshell/PromptSelectionBinding$1;-><init>([ILandroid/widget/RadioButton;ZLandroid/widget/Switch;Lorg/json/JSONObject;Landroid/widget/AdapterView$OnItemSelectedListener;)V

    invoke-virtual {p0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 38
    return-void
.end method
