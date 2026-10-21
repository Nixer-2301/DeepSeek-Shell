.class public final Lcom/local/deepseekshell/PersonaMarketActivity;
.super Landroid/app/Activity;
.source "PersonaMarketActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;,
        Lcom/local/deepseekshell/PersonaMarketActivity$Task;,
        Lcom/local/deepseekshell/PersonaMarketActivity$Error;
    }
.end annotation


# instance fields
.field private api:Lcom/local/deepseekshell/MarketApi;

.field private authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

.field private browse:Landroid/widget/LinearLayout;

.field private busy:Z

.field private final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private columns:I

.field private debounce:Ljava/lang/Runnable;

.field private destroyed:Z

.field private final downloading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private generation:I

.field private grid:Landroid/widget/LinearLayout;

.field private hasNext:Z

.field private final images:Lcom/local/deepseekshell/MarketImages;

.field private final items:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private local:Z

.field private localTab:Landroid/widget/TextView;

.field private final main:Landroid/os/Handler;

.field private marketTab:Landroid/widget/TextView;

.field private more:Landroid/widget/TextView;

.field private page:I

.field private pendingImport:Lorg/json/JSONObject;

.field private query:Ljava/lang/String;

.field private refresh:Landroid/widget/ImageButton;

.field private final refreshGate:Lcom/local/deepseekshell/MarketRefreshGate;

.field private final refreshTick:Ljava/lang/Runnable;

.field private screen:Ljava/lang/String;

.field private scroll:Landroid/widget/ScrollView;

.field private search:Landroid/widget/EditText;

.field private session:Lcom/local/deepseekshell/MarketSession;

.field private sort:Ljava/lang/String;

.field private status:Landroid/widget/TextView;

.field private surface:Landroid/widget/FrameLayout;

.field private total:I

.field private user:Lorg/json/JSONObject;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    .line 36
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 37
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->items:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    .line 39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    .line 44
    new-instance v0, Lcom/local/deepseekshell/MarketRefreshGate;

    invoke-direct {v0}, Lcom/local/deepseekshell/MarketRefreshGate;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshGate:Lcom/local/deepseekshell/MarketRefreshGate;

    .line 45
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda20;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshTick:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Lcom/local/deepseekshell/MarketImages;

    invoke-direct {v0}, Lcom/local/deepseekshell/MarketImages;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->images:Lcom/local/deepseekshell/MarketImages;

    .line 51
    const-string v0, "latest"

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->sort:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->query:Ljava/lang/String;

    const-string v0, "browse"

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    .line 53
    const/4 v0, 0x1

    iput v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->columns:I

    return-void
.end method

.method static synthetic access$002(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1000(Lcom/local/deepseekshell/PersonaMarketActivity;)Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    return-object p0
.end method

.method static synthetic access$108(Lcom/local/deepseekshell/PersonaMarketActivity;)I
    .locals 2

    .line 34
    iget v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    return v0
.end method

.method static synthetic access$1100(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/local/deepseekshell/PersonaMarketActivity;)Lcom/local/deepseekshell/MarketApi;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$202(Lcom/local/deepseekshell/PersonaMarketActivity;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    return p1
.end method

.method static synthetic access$300(Lcom/local/deepseekshell/PersonaMarketActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    return-void
.end method

.method static synthetic access$400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$402(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/local/deepseekshell/PersonaMarketActivity;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    return p0
.end method

.method static synthetic access$700(Lcom/local/deepseekshell/PersonaMarketActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    return-void
.end method

.method static synthetic access$800(Lcom/local/deepseekshell/PersonaMarketActivity;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    return-void
.end method

.method static synthetic access$900(Lcom/local/deepseekshell/PersonaMarketActivity;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    return p0
.end method

.method private account()V
    .locals 8

    .line 729
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 730
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda14;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    .line 731
    const-string v2, "\u5e02\u573a\u8d26\u53f7"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v1, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->header(Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 730
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 738
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 739
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 740
    const/16 v4, 0x14

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v5, v6, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 741
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 742
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 743
    const-string v1, "account"

    invoke-direct {p0, v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 744
    const/16 v1, 0xe

    sget v3, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    const-string v4, "\u6b63\u5728\u786e\u8ba4\u767b\u5f55\u72b6\u6001\u2026"

    invoke-direct {p0, v4, v1, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 745
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda15;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    new-instance v3, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda16;

    invoke-direct {v3, p0, v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda16;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v1, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 769
    return-void
.end method

.method private action(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 0

    .line 128
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MarketUi;->action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method private authForm(Landroid/widget/LinearLayout;Z)V
    .locals 16

    .line 810
    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move/from16 v7, p2

    iget-object v0, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    invoke-virtual {v0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->cancel()V

    .line 811
    :cond_0
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 812
    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->panel(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 813
    if-eqz v7, :cond_1

    const-string v0, "\u521b\u5efa\u5e02\u573a\u8d26\u53f7"

    goto :goto_0

    :cond_1
    const-string v0, "\u767b\u5f55\u4eba\u8bbe\u5e02\u573a"

    :goto_0
    const/16 v3, 0x15

    sget v4, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {v1, v0, v3, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 814
    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 815
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 816
    sget v0, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    .line 817
    const-string v5, "\u8d26\u53f7\u53ea\u7528\u4e8e\u4eba\u8bbe\u5e02\u573a\uff0c\u4e0d\u4f1a\u6539\u53d8 DeepSeek \u5b98\u7f51\u767b\u5f55\u72b6\u6001\u3002"

    const/16 v6, 0xd

    invoke-direct {v1, v5, v6, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v5, -0x2

    const/16 v8, 0xc

    invoke-static {v1, v5, v8}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 816
    invoke-virtual {v2, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 819
    nop

    .line 821
    if-eqz v7, :cond_2

    const-string v0, "\u90ae\u7bb1"

    goto :goto_1

    :cond_2
    const-string v0, "\u90ae\u7bb1\u6216\u7528\u6237\u540d"

    :goto_1
    const/4 v10, 0x0

    if-eqz v7, :cond_3

    const/16 v11, 0x20

    goto :goto_2

    :cond_3
    move v11, v10

    :goto_2
    or-int/2addr v11, v4

    .line 820
    invoke-direct {v1, v2, v0, v11}, Lcom/local/deepseekshell/PersonaMarketActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v11

    .line 822
    nop

    .line 823
    const-string v0, "\u5bc6\u7801"

    const/16 v12, 0x81

    invoke-direct {v1, v2, v0, v12}, Lcom/local/deepseekshell/PersonaMarketActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v12

    .line 824
    if-eqz v7, :cond_4

    const-string v0, "\u6635\u79f0"

    invoke-direct {v1, v2, v0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    :cond_4
    move-object v13, v3

    .line 825
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 826
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 827
    invoke-direct {v1, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v14

    const/16 v15, 0xa

    invoke-direct {v1, v15}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v15}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v14, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 828
    sget v4, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    invoke-static {v3, v4, v0}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 829
    new-instance v5, Landroid/widget/ProgressBar;

    invoke-direct {v5, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 830
    sget v4, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 831
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x12

    invoke-direct {v1, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 832
    const-string v4, "\u6b63\u5728\u8fdb\u884c\u5b89\u5168\u9a8c\u8bc1\u2026"

    sget v6, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {v1, v4, v8, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 833
    invoke-direct {v1, v15}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v6, v10, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 834
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v6, v10, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 835
    invoke-static {v1, v15, v8}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 836
    const/16 v6, 0x47

    const/16 v14, 0x32

    const/16 v0, 0xb7

    invoke-static {v0, v6, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const-string v6, ""

    const/16 v14, 0xd

    invoke-direct {v1, v6, v14, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v14

    .line 837
    invoke-static {v1, v15, v8}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 838
    if-eqz v7, :cond_5

    const-string v0, "\u6ce8\u518c\u5e76\u767b\u5f55"

    goto :goto_3

    :cond_5
    const-string v0, "\u767b\u5f55"

    :goto_3
    const/4 v6, 0x1

    invoke-direct {v1, v0, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 839
    const/16 v0, 0x8

    const/4 v15, -0x2

    invoke-static {v1, v15, v0}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 840
    if-eqz v7, :cond_6

    const-string v0, "\u5df2\u6709\u8d26\u53f7\uff1f\u767b\u5f55"

    goto :goto_4

    :cond_6
    const-string v0, "\u6ca1\u6709\u8d26\u53f7\uff1f\u6ce8\u518c"

    :goto_4
    invoke-direct {v1, v0, v10}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 841
    const/16 v0, 0x10

    const/4 v15, -0x2

    invoke-static {v1, v15, v0}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 842
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda29;

    invoke-direct {v0, v1, v9, v7}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda29;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Z)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 843
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    invoke-direct/range {v0 .. v6}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 844
    move-object v10, v6

    iput-object v0, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    .line 845
    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda30;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda30;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 846
    move-object v2, v0

    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda31;

    move v5, v7

    move-object v3, v11

    move-object v4, v12

    move-object v6, v13

    move-object v7, v14

    invoke-direct/range {v0 .. v9}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda31;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Landroid/widget/EditText;ZLandroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    move-object v1, v0

    move-object v0, v2

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 901
    invoke-virtual {v0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->start()V

    .line 902
    return-void
.end method

.method private buildBrowse()V
    .locals 16

    .line 182
    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->browse:Landroid/widget/LinearLayout;

    .line 183
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->browse:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda44;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda44;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    const-string v3, "\u4eba\u8bbe\u5e02\u573a"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v2, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->header(Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 185
    const/16 v2, 0x14

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v3

    const/4 v5, 0x4

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {v0, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    const-string v5, "\u53d1\u73b0\u4eba\u8bbe"

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->marketTab:Landroid/widget/TextView;

    .line 188
    const-string v5, "\u5df2\u4e0b\u8f7d"

    invoke-direct {v0, v5, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->localTab:Landroid/widget/TextView;

    .line 189
    iget-object v5, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->marketTab:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    const/16 v5, 0x8

    invoke-direct {v0, v3, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 191
    iget-object v8, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->localTab:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->marketTab:Landroid/widget/TextView;

    new-instance v8, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda45;

    invoke-direct {v8, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda45;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->localTab:Landroid/widget/TextView;

    new-instance v8, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda46;

    invoke-direct {v8, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda46;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 197
    invoke-direct {v0, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v11

    invoke-virtual {v3, v8, v6, v11, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 198
    const/4 v8, -0x1

    invoke-static {v0, v8, v2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    .line 200
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 201
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 202
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    sget v12, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setTextColor(I)V

    .line 203
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    sget v12, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 204
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    const-string v12, "\u641c\u7d22\u540d\u79f0\u3001\u4ecb\u7ecd\u6216\u6807\u7b7e"

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v11, v6}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 206
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    invoke-direct {v0, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v13

    invoke-virtual {v11, v6, v12, v6, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 207
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    const/4 v12, 0x3

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 208
    iget-object v11, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    const-string v11, "clear"

    const-string v13, "\u6e05\u7a7a\u641c\u7d22"

    invoke-static {v0, v11, v13}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v11

    .line 210
    const/16 v13, 0x18

    invoke-static {v11, v6, v13}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 211
    invoke-virtual {v11, v5}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 212
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x30

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v15

    invoke-direct {v5, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v5, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda47;

    invoke-direct {v5, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda47;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v11, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    const-string v5, "search"

    const-string v14, "\u641c\u7d22\u4eba\u8bbe"

    invoke-static {v0, v5, v14}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v5

    .line 215
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v13

    invoke-direct {v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance v13, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda48;

    invoke-direct {v13, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda48;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v5, v13}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    invoke-static {v0, v9, v7}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    new-instance v5, Lcom/local/deepseekshell/PersonaMarketActivity$1;

    invoke-direct {v5, v0, v11}, Lcom/local/deepseekshell/PersonaMarketActivity$1;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/ImageButton;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 239
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    new-instance v5, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda49;

    invoke-direct {v5, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda49;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 245
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    const-string v5, "\u70ed\u95e8"

    const-string v11, "\u4e0b\u8f7d\u6700\u591a"

    const-string v13, "\u6700\u65b0"

    filled-new-array {v13, v5, v11}, [Ljava/lang/String;

    move-result-object v5

    const-string v11, "popular"

    const-string v13, "imports"

    const-string v14, "latest"

    filled-new-array {v14, v11, v13}, [Ljava/lang/String;

    move-result-object v11

    .line 247
    move v13, v6

    :goto_0
    const/4 v14, 0x2

    if-ge v13, v12, :cond_1

    .line 248
    aget-object v15, v11, v13

    .line 249
    aget-object v12, v5, v13

    invoke-direct {v0, v12, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v12

    .line 250
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 251
    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 252
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    if-ge v13, v14, :cond_0

    const/4 v8, 0x6

    invoke-direct {v0, v3, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 254
    :cond_0
    new-instance v8, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda50;

    invoke-direct {v8, v0, v15, v3}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda50;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    add-int/lit8 v13, v13, 0x1

    const/4 v8, -0x1

    const/4 v12, 0x3

    goto :goto_0

    .line 262
    :cond_1
    const/16 v5, 0xa

    invoke-static {v0, v9, v5}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    invoke-direct {v0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->highlightSort(Landroid/widget/LinearLayout;)V

    .line 264
    const-string v3, "\u53d1\u73b0\u9002\u5408\u5f53\u524d\u5bf9\u8bdd\u7684\u4eba\u8bbe"

    sget v5, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {v0, v3, v7, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    .line 265
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v5, v8, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 266
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    iget-object v3, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->browse:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    .line 269
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 270
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v6, v5, v2}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 271
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 272
    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 273
    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    .line 274
    iget-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    const-string v2, "\u52a0\u8f7d\u66f4\u591a"

    invoke-direct {v0, v2, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    .line 276
    iget-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    invoke-static {v0, v9, v7}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    iget-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    new-instance v3, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda51;

    invoke-direct {v3, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda51;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    iget-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 279
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->browse:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    iget-object v1, v0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda52;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda52;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 288
    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateTabs()V

    .line 289
    return-void
.end method

.method private card(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 17

    .line 477
    move-object/from16 v1, p0

    move-object/from16 v5, p1

    move/from16 v2, p2

    const-string v0, "id"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 478
    invoke-static {v1}, Lcom/local/deepseekshell/PersonaStore;->selectedId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 479
    invoke-direct {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 480
    const/16 v0, 0x12

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v7

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v0

    const/16 v9, 0x10

    invoke-direct {v1, v9}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v10

    invoke-virtual {v6, v7, v8, v0, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 481
    const/16 v0, 0x18

    const/4 v7, -0x1

    invoke-static {v1, v7, v0}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 482
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 483
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 484
    nop

    .line 485
    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v8, :cond_0

    const-string v8, "\u4eba"

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    :goto_0
    const/16 v12, 0x15

    sget v13, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    invoke-direct {v1, v8, v12, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 486
    const/4 v12, 0x0

    invoke-virtual {v8, v12, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 487
    const/16 v13, 0x11

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 488
    sget v14, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    invoke-static {v1, v14, v9}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 489
    new-instance v14, Landroid/widget/FrameLayout;

    invoke-direct {v14, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 490
    sget v15, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    invoke-static {v1, v15, v9}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v14, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 491
    invoke-virtual {v14, v10}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 492
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 494
    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 495
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, "\u5c01\u9762"

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 496
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v1, v9}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v9}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    iget-object v7, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->images:Lcom/local/deepseekshell/MarketImages;

    const-string v9, "cover"

    const-string v14, ""

    invoke-virtual {v5, v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/local/deepseekshell/MarketImages;->load(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 499
    invoke-direct {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 500
    const/16 v8, 0xc

    invoke-direct {v1, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v9, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 501
    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    sget v14, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {v1, v9, v13, v14}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 502
    invoke-virtual {v9, v12, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 503
    const/4 v12, 0x2

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 504
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 505
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 506
    if-eqz v2, :cond_1

    const-string v9, "\u672c\u673a\u5df2\u4fdd\u5b58"

    goto :goto_1

    :cond_1
    const-string v9, "\u4eba\u8bbe\u5e02\u573a"

    :goto_1
    const-string v13, "author"

    invoke-virtual {v5, v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget v13, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    const/16 v14, 0xb

    invoke-direct {v1, v9, v14, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 507
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 508
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 509
    const/4 v13, 0x5

    invoke-direct {v1, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v15

    invoke-virtual {v9, v11, v15, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 510
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 511
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v11, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 513
    const-string v0, "is_r18"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    const/16 v7, 0xa

    if-eqz v0, :cond_2

    .line 514
    const/16 v0, 0x48

    const/16 v9, 0x1b

    const/16 v10, 0x9a

    invoke-static {v10, v0, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const-string v9, "R18 \u00b7 \u6210\u4eba\u5185\u5bb9"

    invoke-direct {v1, v9, v14, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 515
    invoke-direct {v1, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v13}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v13

    invoke-virtual {v0, v9, v10, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 516
    const/16 v9, 0xf0

    const/16 v10, 0xe4

    const/16 v11, 0xff

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-static {v1, v9, v7}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 517
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 518
    invoke-direct {v1, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 519
    invoke-virtual {v6, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    :cond_2
    const-string v0, "summary"

    const-string v9, "\u6682\u65e0\u4ecb\u7ecd"

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v9, 0xd

    sget v10, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {v1, v0, v9, v10}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 522
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setMinLines(I)V

    .line 523
    const/4 v9, 0x3

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 524
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 525
    invoke-static {v1, v15, v8}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    const-string v0, "tags"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->tags(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v0

    sget v8, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    invoke-direct {v1, v0, v14, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 527
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 528
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 529
    invoke-static {v1, v15, v7}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    nop

    .line 532
    if-eqz v2, :cond_4

    if-eqz v3, :cond_3

    const-string v0, "\u4f7f\u7528\u4e2d"

    goto :goto_2

    :cond_3
    const-string v0, "\u5df2\u4e0b\u8f7d \u00b7 \u53ef\u79bb\u7ebf\u9009\u62e9"

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "imports"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " \u6b21\u4e0b\u8f7d"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    sget v8, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    .line 531
    invoke-direct {v1, v0, v14, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 535
    invoke-static {v1, v15, v7}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 537
    const-string v7, "\u67e5\u770b\u4eba\u8bbe"

    const/4 v8, 0x0

    invoke-direct {v1, v7, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 538
    nop

    .line 540
    if-eqz v2, :cond_6

    if-eqz v3, :cond_5

    const-string v8, "\u53d6\u6d88\u9009\u62e9"

    goto :goto_3

    :cond_5
    const-string v8, "\u4f7f\u7528"

    goto :goto_3

    :cond_6
    invoke-static {v1, v4}, Lcom/local/deepseekshell/PersonaStore;->contains(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    const-string v8, "\u5df2\u4e0b\u8f7d"

    goto :goto_3

    :cond_7
    const-string v8, "\u4e0b\u8f7d"

    .line 539
    :goto_3
    const/4 v9, 0x1

    invoke-direct {v1, v8, v9}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 542
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v11, 0x0

    invoke-direct {v9, v11, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 543
    const/16 v9, 0x8

    invoke-direct {v1, v0, v9}, Lcom/local/deepseekshell/PersonaMarketActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 544
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v11, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    const/16 v9, 0xe

    invoke-static {v1, v15, v9}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    if-nez v2, :cond_8

    .line 547
    invoke-virtual {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v9, "drawable"

    invoke-virtual {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ic_market_download"

    invoke-virtual {v0, v12, v9, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 548
    if-eqz v0, :cond_8

    .line 549
    const/4 v11, 0x0

    invoke-virtual {v8, v0, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 550
    const/4 v0, 0x4

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 553
    :cond_8
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, v1, v5, v2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda39;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lorg/json/JSONObject;Z)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 554
    iget-object v0, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/16 v16, 0x1

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 555
    iget-object v0, v1, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/high16 v10, 0x3f000000    # 0.5f

    :cond_9
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 556
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;ZZLjava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    if-eqz p2, :cond_a

    .line 570
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda41;

    invoke-direct {v0, v1, v4}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda41;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 592
    :cond_a
    return-object v6
.end method

.method private detail(Lorg/json/JSONObject;Z)V
    .locals 9

    .line 596
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 597
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda33;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    const-string v1, "\u4eba\u8bbe\u8be6\u60c5"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->header(Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 598
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 599
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 600
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 601
    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 602
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    if-eqz p2, :cond_0

    const-string v0, "\u4f7f\u7528\u6b64\u4eba\u8bbe"

    goto :goto_0

    :cond_0
    const-string v0, "\u4e0b\u8f7d\u5e76\u4f7f\u7528"

    :goto_0
    const/4 v5, 0x1

    invoke-direct {p0, v0, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 604
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 605
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    const/16 v8, 0x10

    invoke-direct {p0, v8}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v6, v7, v1, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 606
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 608
    const-string v0, "detail"

    invoke-direct {p0, v3, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 609
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p2, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;ZLorg/json/JSONObject;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    if-eqz p2, :cond_1

    .line 622
    invoke-direct {p0, v4, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->renderDetail(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 623
    return-void

    .line 625
    :cond_1
    const/16 p2, 0xe

    sget v0, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u5b8c\u6574\u4ecb\u7ecd\u2026"

    invoke-direct {p0, v1, p2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 626
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 627
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda35;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda35;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lorg/json/JSONObject;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    new-instance p1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda36;

    invoke-direct {p1, p0, v3, v4, v2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda36;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    invoke-direct {p0, v0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 646
    return-void
.end method

.method private dp(I)I
    .locals 0

    .line 116
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private empty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 461
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 462
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 463
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 464
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x28

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 465
    const/4 v3, -0x1

    invoke-static {p0, v3, v2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 466
    const/16 v2, 0x12

    sget v3, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {p0, p1, v2, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 467
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 468
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    const/16 p1, 0xd

    sget v2, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {p0, p2, p1, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 470
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 471
    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 472
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    const/4 v1, -0x2

    invoke-static {p0, v1, p2}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    return-void
.end method

.method private execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V
    .locals 2

    .line 996
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 997
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1005
    return-void
.end method

.method private field(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 974
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 975
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 976
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 977
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 978
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 979
    sget p2, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 980
    sget p2, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 981
    const/16 p2, 0xe

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p3, v1, v2, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 982
    sget p2, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    const/16 p3, 0x10

    invoke-static {p0, p2, p3}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 983
    const/4 p2, -0x2

    const/16 p3, 0xc

    invoke-static {p0, p2, p3}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 984
    return-object v0
.end method

.method private header(Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/LinearLayout;
    .locals 7

    .line 152
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 153
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 154
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 155
    const-string v1, "back"

    const-string v2, "\u8fd4\u56de"

    invoke-static {p0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    .line 156
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda25;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    const/16 p2, 0x16

    sget v1, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {p0, p1, p2, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 159
    const/4 p2, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 160
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 161
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 162
    const/16 p2, 0xe

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p2

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {p1, p2, v5, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 163
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p2, v5, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    if-eqz p3, :cond_1

    .line 165
    const-string p1, "refresh"

    const-string p2, "\u5237\u65b0\u4eba\u8bbe"

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object p1

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    .line 166
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    invoke-direct {p2, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda26;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda26;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    invoke-direct {p0, v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 169
    new-instance p1, Landroid/widget/ImageButton;

    invoke-direct {p1, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const-string p3, "drawable"

    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ic_market_avatar"

    invoke-virtual {p2, v2, p3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 171
    if-nez p2, :cond_0

    const p2, 0x1080048

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 172
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 173
    sget p2, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    const/16 p3, 0x18

    invoke-static {p1, p2, p3}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 174
    const-string p2, "\u4eba\u8bbe\u5e02\u573a\u8d26\u53f7"

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 175
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda27;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda27;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    :cond_1
    return-object v0
.end method

.method private highlightSort(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 300
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 301
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 302
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 303
    check-cast v1, Landroid/widget/TextView;

    .line 304
    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->sort:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 305
    if-eqz v2, :cond_0

    sget v3, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    goto :goto_1

    :cond_0
    sget v3, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    :goto_1
    const/16 v4, 0xe

    invoke-static {v1, v3, v4}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 306
    if-eqz v2, :cond_1

    const/4 v2, -0x1

    goto :goto_2

    :cond_1
    sget v2, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 309
    :cond_3
    return-void
.end method

.method private importPersona(Lorg/json/JSONObject;)V
    .locals 3

    .line 693
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 694
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 695
    :cond_0
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 696
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 697
    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u4eba\u8bbe\u2026"

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 698
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-direct {p0, v1, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 726
    return-void
.end method

.method static synthetic lambda$authForm$1(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/view/View;)V
    .locals 0

    .line 845
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->start()V

    return-void
.end method

.method static synthetic lambda$card$4(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 588
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic lambda$execute$1(Lcom/local/deepseekshell/PersonaMarketActivity$Error;Ljava/lang/Exception;)V
    .locals 0

    .line 1002
    invoke-interface {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$Error;->accept(Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic lambda$header$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 157
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$onCreate$0(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " code="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellMarket"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$onCreate$1(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 77
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 78
    nop

    .line 79
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 80
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 81
    goto :goto_0

    .line 82
    :cond_0
    nop

    .line 83
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    .line 84
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 85
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    .line 86
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 82
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 87
    :goto_0
    return-object p1
.end method

.method private load(Z)V
    .locals 1

    .line 354
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(ZZ)V

    .line 355
    return-void
.end method

.method private load(ZZ)V
    .locals 11

    .line 358
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    move-object v3, p0

    goto/16 :goto_4

    :cond_1
    :goto_1
    if-nez p1, :cond_2

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->hasNext:Z

    if-nez v0, :cond_2

    goto :goto_0

    .line 359
    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 360
    :cond_3
    const/4 v0, 0x1

    iget v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    if-eqz p1, :cond_4

    add-int/2addr v1, v0

    iput v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    :cond_4
    move v9, v1

    if-eqz p1, :cond_5

    move v8, v0

    goto :goto_2

    :cond_5
    iget v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->page:I

    add-int/2addr v1, v0

    move v8, v1

    .line 361
    :goto_2
    iget-object v6, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->query:Ljava/lang/String;

    iget-object v7, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->sort:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 362
    iput-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    .line 363
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 364
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 365
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u4eba\u8bbe\u2026"

    goto :goto_3

    :cond_6
    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u4e0b\u4e00\u9875\u2026"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda18;

    move-object v3, p0

    move v10, p1

    move v4, p2

    invoke-direct/range {v2 .. v10}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda18;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    new-instance p1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, v9, v10}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda19;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;IZ)V

    invoke-direct {p0, v2, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 416
    return-void

    .line 358
    :cond_7
    move-object v3, p0

    :goto_4
    return-void
.end method

.method private matches(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 2

    .line 454
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 455
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "summary"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "tags"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 456
    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 457
    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 454
    :goto_1
    return p1
.end method

.method private message(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 3

    .line 1008
    instance-of v0, p1, Lcom/local/deepseekshell/MarketApi$Failure;

    if-eqz v0, :cond_1

    .line 1009
    check-cast p1, Lcom/local/deepseekshell/MarketApi$Failure;

    .line 1010
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MarketApi$Failure;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u79d2\u540e\u53ef\u91cd\u8bd5\uff09"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1012
    :cond_1
    instance-of v0, p1, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_2

    const-string p1, "\u8fde\u63a5\u8d85\u65f6\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    return-object p1

    .line 1013
    :cond_2
    instance-of v0, p1, Ljava/io/IOException;

    if-eqz v0, :cond_3

    const-string p1, "\u7f51\u7edc\u4e0d\u53ef\u7528\uff0c\u8bf7\u68c0\u67e5\u8fde\u63a5\uff1b\u672c\u673a\u6570\u636e\u672a\u6539\u53d8"

    return-object p1

    .line 1014
    :cond_3
    instance-of v0, p1, Ljava/lang/IllegalArgumentException;

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    const-string p1, "\u64cd\u4f5c\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\uff1b\u672c\u673a\u6570\u636e\u672a\u6539\u53d8"

    :goto_1
    return-object p1
.end method

.method private name(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    .line 1022
    const-string v0, "name"

    const-string v1, "\u672a\u547d\u540d\u4eba\u8bbe"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private panel(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 5

    .line 674
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 675
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 676
    const/4 v1, -0x1

    const/16 v2, 0x18

    invoke-static {p0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 677
    const/4 v1, -0x2

    const/16 v2, 0xc

    invoke-static {p0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 678
    return-object v0
.end method

.method private refreshMarket()V
    .locals 4

    .line 331
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    if-nez v0, :cond_2

    const-string v0, "browse"

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshGate:Lcom/local/deepseekshell/MarketRefreshGate;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-boolean v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/local/deepseekshell/MarketRefreshGate;->begin(JZ)Z

    move-result v0

    if-nez v0, :cond_1

    .line 333
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 334
    return-void

    .line 336
    :cond_1
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(ZZ)V

    .line 337
    return-void

    .line 331
    :cond_2
    :goto_0
    return-void
.end method

.method private render()V
    .locals 9

    .line 419
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 420
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 421
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->items:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 422
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 423
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 424
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 425
    if-nez v4, :cond_2

    goto :goto_2

    .line 426
    :cond_2
    iget-boolean v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->query:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->matches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_2

    .line 427
    :cond_3
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 423
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 429
    :cond_4
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    .line 430
    iget-boolean v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v3, :cond_5

    .line 431
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u4e0b\u8f7d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u9879 \u00b7 \u5f53\u524d\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->selectedTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    .line 432
    :cond_5
    iget-boolean v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-eqz v3, :cond_6

    const-string v3, "\u6b63\u5728\u52a0\u8f7d\u4eba\u8bbe\u2026"

    goto :goto_3

    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u663e\u793a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->total:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u9879"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 429
    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-nez v0, :cond_a

    .line 434
    nop

    .line 435
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v0, :cond_7

    const-string v0, "\u8fd8\u6ca1\u6709\u4e0b\u8f7d\u4eba\u8bbe"

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u6682\u65e0\u4eba\u8bbe"

    goto :goto_4

    :cond_8
    const-string v0, "\u6ca1\u6709\u5339\u914d\u7684\u4eba\u8bbe"

    .line 436
    :goto_4
    iget-boolean v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v3, :cond_9

    const-string v3, "\u5728\u53d1\u73b0\u9875\u4e0b\u8f7d\u540e\uff0c\u53ef\u4ee5\u5728\u6b64\u67e5\u770b\u3001\u66f4\u6362\u6216\u79fb\u9664\u3002"

    goto :goto_5

    :cond_9
    const-string v3, "\u8bd5\u8bd5\u5176\u4ed6\u5173\u952e\u8bcd\uff0c\u6216\u7a0d\u540e\u518d\u6765\u770b\u770b\u3002"

    .line 434
    :goto_5
    invoke-direct {p0, v0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->empty(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    :cond_a
    move v0, v2

    :goto_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_e

    .line 438
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 439
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 440
    move v4, v2

    :goto_7
    iget v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->columns:I

    const/16 v6, 0xc

    if-ge v4, v5, :cond_d

    .line 441
    if-lez v4, :cond_b

    invoke-direct {p0, v3, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 442
    :cond_b
    add-int v5, v0, v4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_c

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    iget-boolean v6, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    invoke-direct {p0, v5, v6}, Lcom/local/deepseekshell/PersonaMarketActivity;->card(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v5

    goto :goto_8

    :cond_c
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 443
    :goto_8
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 445
    :cond_d
    iget-object v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->grid:Landroid/widget/LinearLayout;

    const/4 v5, -0x2

    invoke-static {p0, v5, v6}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    iget v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->columns:I

    add-int/2addr v0, v3

    goto :goto_6

    .line 447
    :cond_e
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-nez v1, :cond_10

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->hasNext:Z

    if-nez v1, :cond_f

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-eqz v1, :cond_10

    :cond_f
    goto :goto_9

    :cond_10
    const/16 v2, 0x8

    :goto_9
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 448
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 449
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-eqz v1, :cond_11

    const-string v1, "\u52a0\u8f7d\u4e2d\u2026"

    goto :goto_a

    :cond_11
    const-string v1, "\u52a0\u8f7d\u66f4\u591a"

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda17;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    return-void
.end method

.method private renderAccount(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 772
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    invoke-virtual {v0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->cancel()V

    .line 773
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 774
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    const-string v1, "display_name"

    const-string v2, "\u5df2\u767b\u5f55"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    const-string v2, "email"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4e0b\u8f7d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u9879\uff1b\u9000\u51fa\u8d26\u53f7\u4e0d\u4f1a\u5220\u9664\u672c\u673a\u4eba\u8bbe\u3001\u63d0\u793a\u8bcd\u6216\u4f1a\u8bdd\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u672c\u673a\u4eba\u8bbe"

    invoke-direct {p0, p1, v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 776
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    const/16 v1, 0x10

    const/4 v2, -0x2

    if-eqz v0, :cond_1

    .line 777
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7ee7\u7eed\u4e0b\u8f7d "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-direct {p0, v0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 778
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 779
    new-instance v3, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 787
    :cond_1
    const-string v0, "\u9000\u51fa\u5e02\u573a\u8d26\u53f7"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 788
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 789
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 807
    return-void
.end method

.method private renderDetail(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 5

    .line 649
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 650
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->panel(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 651
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x18

    sget v3, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {p0, v1, v2, v3}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 652
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 653
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    nop

    .line 655
    const-string v1, "author"

    const-string v2, "\u4eba\u8bbe\u5e02\u573a"

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    const/16 v3, 0xc

    invoke-direct {p0, v1, v3, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, -0x2

    invoke-static {p0, v2, v3}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 654
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    nop

    .line 657
    const-string v1, "tags"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->tags(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v1

    sget v4, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    invoke-direct {p0, v1, v3, v4}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {p0, v2, v3}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 656
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    const-string v0, "is_r18"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 659
    const-string v0, "r18_note"

    const-string v1, "\u4ec5\u9002\u5408\u6210\u5e74\u4eba\uff0c\u8bf7\u786e\u8ba4\u540e\u518d\u4e0b\u8f7d\u4f7f\u7528\u3002"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6210\u4eba\u5185\u5bb9 \u00b7 R18"

    invoke-direct {p0, p1, v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    :cond_0
    nop

    .line 663
    const-string v0, "summary"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "description"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "detail"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 660
    const-string v1, "\u4eba\u8bbe\u4ecb\u7ecd"

    invoke-direct {p0, p1, v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    const-string v0, "worldview"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u4e16\u754c\u89c2"

    invoke-direct {p0, p1, v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    nop

    .line 669
    const-string v0, "public_prompt"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u6682\u672a\u63d0\u4f9b\u63d0\u793a\u8bcd"

    goto :goto_0

    :cond_1
    const-string v0, "\u4e0b\u8f7d\u540e\u4fdd\u5b58\u5728\u672c\u673a\uff0c\u5e76\u4f5c\u4e3a\u540e\u53f0\u4eba\u8bbe\u9644\u5e26\u53d1\u9001\u3002"

    .line 668
    :goto_0
    const-string v1, "prompt"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 665
    const-string v0, "\u63d0\u793a\u8bcd"

    invoke-direct {p0, p1, v0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    const-string p2, "\u4f7f\u7528\u8bf4\u660e"

    const-string v0, "\u4eba\u8bbe\u548c\u666e\u901a\u63d0\u793a\u8bcd\u72ec\u7acb\u9009\u62e9\u3002\u9ed8\u8ba4\u5728\u4e0b\u4e00\u6b21\u65b0\u5bf9\u8bdd\u4e2d\u751f\u6548\uff1b\u5b98\u7f51\u6a21\u5f0f\u4ecd\u4f7f\u7528\u539f\u6709\u8bbe\u7f6e\u9644\u4ef6\uff0c\u4e0d\u66ff\u6362\u7528\u6237\u6b63\u6587\u3002\u957f\u6309\u5df2\u4e0b\u8f7d\u5361\u7247\u53ef\u79fb\u9664\u3002"

    invoke-direct {p0, p1, p2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    return-void
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 682
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 683
    :cond_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->panel(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 684
    const/16 v0, 0xf

    sget v1, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-direct {p0, p2, v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 685
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 686
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 687
    const/16 p2, 0xe

    sget v0, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {p0, p3, p2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 688
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 689
    const/4 p3, -0x2

    const/16 v0, 0xc

    invoke-static {p0, p3, v0}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    return-void

    .line 682
    :cond_1
    :goto_0
    return-void
.end method

.method private show(Landroid/view/View;Ljava/lang/String;)V
    .locals 2

    .line 139
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    .line 140
    const-string v0, "account"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    invoke-virtual {p2}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->cancel()V

    .line 141
    :cond_0
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 142
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 144
    return-void
.end method

.method private showBrowse()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->browse:Landroid/widget/LinearLayout;

    const-string v1, "browse"

    invoke-direct {p0, v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->show(Landroid/view/View;Ljava/lang/String;)V

    .line 148
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 149
    return-void
.end method

.method private space(Landroid/widget/LinearLayout;I)V
    .locals 3

    .line 1036
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p2

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1037
    return-void
.end method

.method private submitSearch()V
    .locals 3

    .line 292
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->debounce:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 293
    :cond_0
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    goto :goto_0

    .line 294
    :cond_1
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    .line 295
    :cond_2
    :goto_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    .line 296
    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 297
    return-void
.end method

.method private switchTab(Z)V
    .locals 2

    .line 312
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 313
    :cond_0
    iput-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    .line 314
    iget p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    .line 315
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    .line 316
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateTabs()V

    .line 317
    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    goto :goto_0

    .line 318
    :cond_1
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    .line 319
    :goto_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, p1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 320
    return-void
.end method

.method private tags(Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 4

    .line 1026
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1027
    if-eqz p1, :cond_1

    .line 1028
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1029
    if-lez v1, :cond_0

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1030
    :cond_0
    const/16 v2, 0x23

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1028
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1032
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 120
    int-to-float p2, p2

    invoke-static {p0, p1, p2, p3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1018
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1019
    return-void
.end method

.method private ui(Ljava/lang/Runnable;)V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda37;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void
.end method

.method private updateRefresh()V
    .locals 10

    .line 340
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 341
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshGate:Lcom/local/deepseekshell/MarketRefreshGate;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/MarketRefreshGate;->remaining(J)J

    move-result-wide v0

    .line 343
    iget-boolean v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    const-wide/16 v3, 0x0

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-nez v2, :cond_1

    cmp-long v2, v0, v3

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 344
    :goto_0
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    invoke-virtual {v5, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 345
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    if-eqz v2, :cond_2

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const v2, 0x3ecccccd    # 0.4f

    :goto_1
    invoke-virtual {v5, v2}, Landroid/widget/ImageButton;->setAlpha(F)V

    .line 346
    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refresh:Landroid/widget/ImageButton;

    iget-boolean v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    const-wide/16 v6, 0x3e8

    if-eqz v5, :cond_3

    const-string v5, "\u5df2\u4e0b\u8f7d\u5217\u8868\u65e0\u9700\u7f51\u7edc\u5237\u65b0"

    goto :goto_2

    :cond_3
    iget-boolean v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    if-eqz v5, :cond_4

    const-string v5, "\u4eba\u8bbe\u52a0\u8f7d\u4e2d"

    goto :goto_2

    .line 347
    :cond_4
    cmp-long v5, v0, v3

    if-lez v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5237\u65b0\u51b7\u5374\uff0c\u8fd8\u9700 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-wide/16 v8, 0x3e7

    add-long/2addr v8, v0

    div-long/2addr v8, v6

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " \u79d2"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_5
    const-string v5, "\u5237\u65b0\u4eba\u8bbe"

    .line 346
    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 349
    cmp-long v2, v0, v3

    if-lez v2, :cond_6

    const-string v2, "browse"

    iget-object v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 350
    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshTick:Ljava/lang/Runnable;

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 351
    :cond_6
    return-void

    .line 341
    :cond_7
    :goto_3
    return-void
.end method

.method private updateTabs()V
    .locals 4

    .line 323
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->marketTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-nez v1, :cond_0

    sget v1, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    :goto_0
    const/16 v2, 0x10

    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 324
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->marketTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    const/4 v3, -0x1

    if-nez v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    sget v1, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 325
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->localTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v1, :cond_2

    sget v1, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    goto :goto_2

    :cond_2
    sget v1, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    :goto_2
    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 326
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->localTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    sget v3, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 327
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 328
    return-void
.end method

.method private vertical()Landroid/widget/LinearLayout;
    .locals 1

    .line 124
    invoke-static {p0}, Lcom/local/deepseekshell/MarketUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method synthetic lambda$account$0$com-local-deepseekshell-PersonaMarketActivity()V
    .locals 1

    .line 734
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    .line 735
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    .line 736
    return-void
.end method

.method synthetic lambda$account$1$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 747
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    const-string v1, "/market/api/v1/auth/me"

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 748
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda21;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 754
    return-void
.end method

.method synthetic lambda$account$2$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 750
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 751
    :cond_0
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    .line 752
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->renderAccount(Landroid/widget/LinearLayout;)V

    .line 753
    return-void
.end method

.method synthetic lambda$account$3$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Ljava/lang/Exception;)V
    .locals 2

    .line 756
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 757
    :cond_0
    instance-of p1, p3, Lcom/local/deepseekshell/MarketApi$Failure;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    move-object p1, p3

    check-cast p1, Lcom/local/deepseekshell/MarketApi$Failure;

    iget p1, p1, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    const/16 v1, 0x191

    if-ne p1, v1, :cond_1

    .line 758
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->session:Lcom/local/deepseekshell/MarketSession;

    invoke-virtual {p1}, Lcom/local/deepseekshell/MarketSession;->forget()V

    .line 759
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    .line 760
    invoke-direct {p0, p2, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->authForm(Landroid/widget/LinearLayout;Z)V

    goto :goto_0

    .line 762
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 763
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    const/16 p3, 0xe

    sget v1, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {p0, p1, p3, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    const-string p1, "\u91cd\u65b0\u68c0\u67e5"

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 765
    const/4 p3, -0x2

    const/16 v0, 0x10

    invoke-static {p0, p3, v0}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 766
    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda11;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 768
    :goto_0
    return-void
.end method

.method synthetic lambda$account$4$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 766
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->account()V

    return-void
.end method

.method synthetic lambda$authForm$0$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;ZLandroid/view/View;)V
    .locals 0

    .line 842
    xor-int/lit8 p2, p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->authForm(Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method synthetic lambda$authForm$2$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Landroid/widget/EditText;ZLandroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 12

    .line 848
    move-object/from16 v0, p6

    move-object/from16 v1, p7

    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-boolean v2, p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-eqz v2, :cond_0

    goto/16 :goto_6

    .line 849
    :cond_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 850
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 851
    if-eqz p4, :cond_1

    invoke-virtual/range {p5 .. p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, ""

    :goto_0
    move-object v8, p2

    .line 852
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9

    if-eqz p4, :cond_2

    sget-object p2, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {p2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-nez p2, :cond_2

    goto/16 :goto_4

    .line 856
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7

    if-eqz p4, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v2, 0x8

    if-ge p2, v2, :cond_3

    goto :goto_2

    .line 860
    :cond_3
    if-eqz p4, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 861
    const-string p1, "\u8bf7\u586b\u5199\u6635\u79f0"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 862
    return-void

    .line 864
    :cond_4
    iget-object p2, p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/local/deepseekshell/MarketVerification;->take(J)Ljava/lang/String;

    move-result-object v6

    .line 865
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 866
    const-string p2, "\u5b89\u5168\u9a8c\u8bc1\u6b63\u5728\u5237\u65b0\uff0c\u8bf7\u7a0d\u5019\u518d\u8bd5"

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 867
    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->start()V

    .line 868
    return-void

    .line 870
    :cond_5
    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    .line 871
    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    .line 872
    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 873
    if-eqz p4, :cond_6

    const-string p2, "\u6b63\u5728\u6ce8\u518c\u2026"

    goto :goto_1

    :cond_6
    const-string p2, "\u6b63\u5728\u767b\u5f55\u2026"

    :goto_1
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 874
    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda5;

    move-object v3, p0

    move-object v9, p1

    move-object v10, p3

    move/from16 v7, p4

    move-object/from16 v11, p8

    invoke-direct/range {v2 .. v11}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0, p1, v1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda6;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-direct {p0, v2, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 900
    return-void

    .line 857
    :cond_7
    :goto_2
    if-eqz p4, :cond_8

    const-string p1, "\u5bc6\u7801\u81f3\u5c11\u9700\u8981 8 \u4e2a\u5b57\u7b26"

    goto :goto_3

    :cond_8
    const-string p1, "\u8bf7\u586b\u5199\u5bc6\u7801"

    :goto_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 858
    return-void

    .line 853
    :cond_9
    :goto_4
    if-eqz p4, :cond_a

    const-string p1, "\u8bf7\u586b\u5199\u6709\u6548\u90ae\u7bb1"

    goto :goto_5

    :cond_a
    const-string p1, "\u8bf7\u586b\u5199\u90ae\u7bb1\u6216\u7528\u6237\u540d"

    :goto_5
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 854
    return-void

    .line 848
    :cond_b
    :goto_6
    return-void
.end method

.method synthetic lambda$authForm$3$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 876
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "email"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "password"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "altcha"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 877
    if-eqz p4, :cond_0

    const-string p2, "display_name"

    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 878
    :cond_0
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "/market/api/v1/auth/"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 879
    if-eqz p4, :cond_1

    const-string p5, "register"

    goto :goto_0

    :cond_1
    const-string p5, "login"

    :goto_0
    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, p1}, Lcom/local/deepseekshell/MarketApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    .line 880
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;

    move-object v1, p0

    move v6, p4

    move-object v2, p6

    move-object v3, p7

    move-object v5, p8

    invoke-direct/range {v0 .. v6}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/LinearLayout;Z)V

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 888
    return-void
.end method

.method synthetic lambda$authForm$4$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/LinearLayout;Z)V
    .locals 0

    .line 882
    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 883
    :cond_0
    const-string p1, ""

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 884
    iput-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    .line 885
    invoke-direct {p0, p4}, Lcom/local/deepseekshell/PersonaMarketActivity;->renderAccount(Landroid/widget/LinearLayout;)V

    .line 886
    if-eqz p5, :cond_1

    const-string p1, "\u6ce8\u518c\u6210\u529f"

    goto :goto_0

    :cond_1
    const-string p1, "\u767b\u5f55\u6210\u529f"

    :goto_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 887
    return-void
.end method

.method synthetic lambda$authForm$5$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/Exception;)V
    .locals 4

    .line 890
    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 891
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    .line 892
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 893
    invoke-direct {p0, p4}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 894
    instance-of p2, p4, Lcom/local/deepseekshell/MarketApi$Failure;

    if-eqz p2, :cond_1

    check-cast p4, Lcom/local/deepseekshell/MarketApi$Failure;

    iget p2, p4, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    const/16 p3, 0x1ad

    if-ne p2, p3, :cond_1

    .line 895
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iget p4, p4, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    .line 896
    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    int-to-long v0, p4

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    add-long/2addr p2, v0

    iput-wide p2, p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->waitUntil:J

    .line 898
    :cond_1
    invoke-virtual {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->start()V

    .line 899
    return-void
.end method

.method synthetic lambda$buildBrowse$0$com-local-deepseekshell-PersonaMarketActivity()V
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->finish()V

    return-void
.end method

.method synthetic lambda$buildBrowse$1$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 193
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->switchTab(Z)V

    return-void
.end method

.method synthetic lambda$buildBrowse$2$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 194
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->switchTab(Z)V

    return-void
.end method

.method synthetic lambda$buildBrowse$3$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 1

    .line 213
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->search:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$buildBrowse$4$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 216
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->submitSearch()V

    return-void
.end method

.method synthetic lambda$buildBrowse$5$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 241
    const/4 p1, 0x3

    if-eq p2, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 242
    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->submitSearch()V

    .line 243
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildBrowse$6$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 256
    iget-boolean p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->sort:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->sort:Ljava/lang/String;

    .line 258
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->highlightSort(Landroid/widget/LinearLayout;)V

    .line 259
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    .line 260
    return-void

    .line 256
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$buildBrowse$7$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 277
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    return-void
.end method

.method synthetic lambda$buildBrowse$8$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 282
    sub-int/2addr p4, p2

    const/16 p1, 0x28

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p1

    sub-int/2addr p4, p1

    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p1

    add-int/2addr p4, p1

    const/16 p1, 0x130

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->dp(I)I

    move-result p1

    div-int/2addr p4, p1

    const/4 p1, 0x3

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 283
    iget p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->columns:I

    if-eq p1, p2, :cond_0

    .line 284
    iput p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->columns:I

    .line 285
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 287
    :cond_0
    return-void
.end method

.method synthetic lambda$card$0$com-local-deepseekshell-PersonaMarketActivity(Lorg/json/JSONObject;ZLandroid/view/View;)V
    .locals 0

    .line 553
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->detail(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method synthetic lambda$card$1$com-local-deepseekshell-PersonaMarketActivity(ZZLjava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 558
    if-eqz p1, :cond_2

    .line 560
    if-eqz p2, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->clear(Landroid/content/Context;)V

    goto :goto_0

    .line 561
    :cond_0
    invoke-static {p0, p3}, Lcom/local/deepseekshell/PersonaStore;->select(Landroid/content/Context;Ljava/lang/String;)V

    .line 562
    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 563
    if-eqz p2, :cond_1

    const-string p1, "\u5df2\u53d6\u6d88\u4eba\u8bbe\uff0c\u4e0d\u5f71\u54cd\u666e\u901a\u63d0\u793a\u8bcd"

    goto :goto_1

    :cond_1
    const-string p1, "\u5df2\u9009\u62e9\uff0c\u4e0b\u4e00\u6b21\u65b0\u5bf9\u8bdd\u751f\u6548"

    :goto_1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 564
    :catch_0
    move-exception p1

    .line 565
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 566
    :goto_2
    goto :goto_3

    .line 567
    :cond_2
    invoke-direct {p0, p4}, Lcom/local/deepseekshell/PersonaMarketActivity;->importPersona(Lorg/json/JSONObject;)V

    .line 568
    :goto_3
    return-void
.end method

.method synthetic lambda$card$2$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;Landroid/view/View;)Z
    .locals 2

    .line 572
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 574
    const-string v0, "\u79fb\u9664\u4e0b\u8f7d\u7684\u4eba\u8bbe\uff1f"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 575
    const-string v0, "\u4e0d\u4f1a\u5220\u9664\u73b0\u6709\u4f1a\u8bdd\u6216\u666e\u901a\u63d0\u793a\u8bcd\u3002"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 576
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda7;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;)V

    .line 577
    const-string p1, "\u79fb\u9664"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 587
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 588
    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda8;

    invoke-direct {p2, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda8;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 589
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 590
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$card$3$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 581
    :try_start_0
    invoke-static {p0, p1}, Lcom/local/deepseekshell/PersonaStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 582
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 585
    goto :goto_0

    .line 583
    :catch_0
    move-exception p1

    .line 584
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 586
    :goto_0
    return-void
.end method

.method synthetic lambda$detail$0$com-local-deepseekshell-PersonaMarketActivity()V
    .locals 0

    .line 597
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    return-void
.end method

.method synthetic lambda$detail$1$com-local-deepseekshell-PersonaMarketActivity(ZLorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 611
    if-eqz p1, :cond_0

    .line 613
    :try_start_0
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/local/deepseekshell/PersonaStore;->select(Landroid/content/Context;Ljava/lang/String;)V

    .line 614
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    .line 615
    const-string p1, "\u5df2\u9009\u62e9\uff0c\u4e0b\u4e00\u6b21\u65b0\u5bf9\u8bdd\u751f\u6548"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 616
    :catch_0
    move-exception p1

    .line 617
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 618
    :goto_0
    goto :goto_1

    .line 619
    :cond_0
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->importPersona(Lorg/json/JSONObject;)V

    .line 620
    :goto_1
    return-void
.end method

.method synthetic lambda$detail$2$com-local-deepseekshell-PersonaMarketActivity(Lorg/json/JSONObject;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 629
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MarketApi;->personaPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 630
    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda4;

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda4;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/widget/TextView;)V

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 637
    return-void
.end method

.method synthetic lambda$detail$3$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .locals 0

    .line 632
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 633
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->renderDetail(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 634
    const/4 p1, 0x1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 635
    new-instance p1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda32;

    invoke-direct {p1, p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda32;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lorg/json/JSONObject;)V

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 636
    return-void
.end method

.method synthetic lambda$detail$4$com-local-deepseekshell-PersonaMarketActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 635
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->importPersona(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$detail$5$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/Exception;)V
    .locals 1

    .line 639
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 640
    :cond_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 641
    invoke-direct {p0, p4}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    const/16 p4, 0xe

    sget v0, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-direct {p0, p1, p4, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 642
    const-string p1, "\u91cd\u65b0\u52a0\u8f7d"

    const/4 p4, 0x0

    invoke-direct {p0, p1, p4}, Lcom/local/deepseekshell/PersonaMarketActivity;->action(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 643
    const/4 p4, -0x2

    const/16 v0, 0x10

    invoke-static {p0, p4, v0}, Lcom/local/deepseekshell/MarketUi;->spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    invoke-virtual {p2, p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda22;

    invoke-direct {p2, p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda22;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lorg/json/JSONObject;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    return-void
.end method

.method synthetic lambda$detail$6$com-local-deepseekshell-PersonaMarketActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 644
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->detail(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method synthetic lambda$execute$0$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V
    .locals 1

    .line 1000
    :try_start_0
    invoke-interface {p1}, Lcom/local/deepseekshell/PersonaMarketActivity$Task;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1003
    goto :goto_0

    .line 1001
    :catch_0
    move-exception p1

    .line 1002
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0, p2, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda23;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$Error;Ljava/lang/Exception;)V

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 1004
    :goto_0
    return-void
.end method

.method synthetic lambda$header$1$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshMarket()V

    return-void
.end method

.method synthetic lambda$header$2$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 176
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->account()V

    return-void
.end method

.method synthetic lambda$importPersona$0$com-local-deepseekshell-PersonaMarketActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 700
    const-string v0, "public_prompt"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    const-string v1, "/market/api/v1/auth/me"

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 701
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lcom/local/deepseekshell/MarketApi;->personaPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/config"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 702
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 703
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->name(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 704
    :cond_1
    invoke-static {p0, v0}, Lcom/local/deepseekshell/PersonaStore;->savePersona(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result p1

    .line 705
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda53;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 711
    if-eqz p1, :cond_2

    .line 713
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lcom/local/deepseekshell/MarketApi;->personaPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/usage"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, p2, v0}, Lcom/local/deepseekshell/MarketApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 716
    goto :goto_0

    .line 714
    :catch_0
    move-exception p1

    .line 717
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$importPersona$1$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;)V
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 708
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 709
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u4e0b\u8f7d\u5e76\u9009\u4e2d\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->selectedTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff0c\u4e0b\u4e00\u6b21\u65b0\u5bf9\u8bdd\u751f\u6548"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 710
    return-void
.end method

.method synthetic lambda$importPersona$2$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/Exception;)V
    .locals 1

    .line 719
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->downloading:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 720
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 721
    instance-of p1, p3, Lcom/local/deepseekshell/MarketApi$Failure;

    if-eqz p1, :cond_0

    move-object p1, p3

    check-cast p1, Lcom/local/deepseekshell/MarketApi$Failure;

    iget p1, p1, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    const/16 v0, 0x191

    if-ne p1, v0, :cond_0

    .line 722
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    .line 723
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->account()V

    goto :goto_0

    .line 724
    :cond_0
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 725
    :goto_0
    return-void
.end method

.method synthetic lambda$load$0$com-local-deepseekshell-PersonaMarketActivity(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 370
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    monitor-enter v1

    .line 371
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 372
    :goto_0
    if-eqz p1, :cond_1

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v4, "_cached"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 373
    goto :goto_1

    .line 374
    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object p2, p1

    move-object p1, p0

    goto :goto_5

    :cond_1
    move-object v0, p1

    :goto_1
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 375
    if-nez v0, :cond_3

    .line 376
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    invoke-virtual {p1, p3, p4, p5}, Lcom/local/deepseekshell/MarketApi;->personas(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 377
    const-string p1, "_cached"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    invoke-virtual {v0, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 378
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    monitor-enter p1

    .line 379
    :try_start_3
    iget-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    :goto_2
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->size()I

    move-result p2

    const/16 p3, 0xc

    if-le p2, p3, :cond_2

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    iget-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 381
    :cond_2
    monitor-exit p1

    move-object v4, v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p2, v0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p2

    .line 375
    :cond_3
    move-object v4, v0

    .line 383
    :goto_3
    nop

    .line 384
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda28;

    move-object v1, p0

    move v5, p5

    move v2, p6

    move v3, p7

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda28;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;IZLorg/json/JSONObject;I)V

    move-object p1, v1

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 402
    return-void

    .line 374
    :catchall_2
    move-exception v0

    move-object p1, p0

    :goto_4
    move-object p2, v0

    :goto_5
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw p2

    :catchall_3
    move-exception v0

    goto :goto_4
.end method

.method synthetic lambda$load$1$com-local-deepseekshell-PersonaMarketActivity(IZLorg/json/JSONObject;I)V
    .locals 1

    .line 386
    iget v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    if-ne p1, v0, :cond_4

    iget-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz p1, :cond_0

    goto :goto_1

    .line 387
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    .line 388
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 389
    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->items:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->clear()V

    .line 390
    :cond_1
    const-string p2, "page"

    invoke-virtual {p3, p2, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->page:I

    .line 391
    const-string p2, "total"

    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->total:I

    .line 392
    const-string p2, "hasNext"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->hasNext:Z

    .line 393
    const-string p2, "items"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 394
    if-eqz p2, :cond_3

    .line 395
    nop

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p3

    if-ge p1, p3, :cond_3

    .line 396
    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    .line 397
    if-eqz p3, :cond_2

    const-string p4, "id"

    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 398
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->items:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4, p3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 400
    :cond_3
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->render()V

    .line 401
    return-void

    .line 386
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$load$2$com-local-deepseekshell-PersonaMarketActivity(IZLjava/lang/Exception;)V
    .locals 4

    .line 404
    iget v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    if-ne p1, v0, :cond_4

    iget-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->local:Z

    if-eqz p1, :cond_0

    goto :goto_1

    .line 405
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->busy:Z

    .line 406
    instance-of v0, p3, Lcom/local/deepseekshell/MarketApi$Failure;

    if-eqz v0, :cond_1

    move-object v0, p3

    check-cast v0, Lcom/local/deepseekshell/MarketApi$Failure;

    iget v1, v0, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    const/16 v2, 0x1ad

    if-ne v1, v2, :cond_1

    .line 407
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshGate:Lcom/local/deepseekshell/MarketRefreshGate;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget v0, v0, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/local/deepseekshell/MarketRefreshGate;->rateLimited(JI)V

    .line 408
    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    .line 409
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 410
    iget-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 412
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    const-string p3, "\u91cd\u65b0\u52a0\u8f7d"

    goto :goto_0

    :cond_2
    const-string p3, "\u91cd\u8bd5\u4e0b\u4e00\u9875"

    :goto_0
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->more:Landroid/widget/TextView;

    new-instance p3, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda38;

    invoke-direct {p3, p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda38;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Z)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 414
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->items:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "\u6682\u65f6\u65e0\u6cd5\u52a0\u8f7d"

    const-string p2, "\u5df2\u4e0b\u8f7d\u7684\u4eba\u8bbe\u4ecd\u7136\u53ef\u7528\uff0c\u7f51\u7edc\u6062\u590d\u540e\u53ef\u4ee5\u91cd\u8bd5\u3002"

    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->empty(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    :cond_3
    return-void

    .line 404
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$load$3$com-local-deepseekshell-PersonaMarketActivity(ZLandroid/view/View;)V
    .locals 0

    .line 413
    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->refreshMarket()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-local-deepseekshell-PersonaMarketActivity()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->updateRefresh()V

    return-void
.end method

.method synthetic lambda$render$0$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 0

    .line 450
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    return-void
.end method

.method synthetic lambda$renderAccount$0$com-local-deepseekshell-PersonaMarketActivity(Landroid/view/View;)V
    .locals 1

    .line 781
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    .line 782
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    .line 783
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    .line 784
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->importPersona(Lorg/json/JSONObject;)V

    .line 785
    return-void
.end method

.method synthetic lambda$renderAccount$1$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 791
    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 792
    new-instance p3, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda42;

    invoke-direct {p3, p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda42;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;)V

    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda43;

    invoke-direct {p2, p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda43;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/TextView;)V

    invoke-direct {p0, p3, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->execute(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    .line 806
    return-void
.end method

.method synthetic lambda$renderAccount$2$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 794
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "/market/api/v1/auth/logout"

    invoke-virtual {v0, v2, v1}, Lcom/local/deepseekshell/MarketApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 795
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->session:Lcom/local/deepseekshell/MarketSession;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketSession;->forget()V

    .line 796
    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda13;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->ui(Ljava/lang/Runnable;)V

    .line 801
    return-void
.end method

.method synthetic lambda$renderAccount$3$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/LinearLayout;)V
    .locals 1

    .line 798
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->user:Lorg/json/JSONObject;

    .line 799
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->authForm(Landroid/widget/LinearLayout;Z)V

    .line 800
    return-void
.end method

.method synthetic lambda$renderAccount$4$com-local-deepseekshell-PersonaMarketActivity(Landroid/widget/TextView;Ljava/lang/Exception;)V
    .locals 1

    .line 803
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 804
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->toast(Ljava/lang/String;)V

    .line 805
    return-void
.end method

.method synthetic lambda$ui$0$com-local-deepseekshell-PersonaMarketActivity(Ljava/lang/Runnable;)V
    .locals 1

    .line 134
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 135
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 109
    const-string v0, "browse"

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->screen:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->pendingImport:Lorg/json/JSONObject;

    .line 111
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    goto :goto_0

    .line 112
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 113
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    const-string p1, "\u4eba\u8bbe\u5e02\u573a"

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget v0, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 63
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget v0, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 64
    new-instance p1, Lcom/local/deepseekshell/MarketSession;

    invoke-direct {p1, p0}, Lcom/local/deepseekshell/MarketSession;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->session:Lcom/local/deepseekshell/MarketSession;

    .line 66
    new-instance p1, Lcom/local/deepseekshell/MarketApi;

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->session:Lcom/local/deepseekshell/MarketSession;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda9;-><init>()V

    invoke-direct {p1, v0, v1}, Lcom/local/deepseekshell/MarketApi;-><init>(Lcom/local/deepseekshell/MarketApi$Session;Lcom/local/deepseekshell/MarketApi$Trace;)V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->api:Lcom/local/deepseekshell/MarketApi;

    .line 73
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    .line 74
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    sget v0, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 75
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 89
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->setContentView(Landroid/view/View;)V

    .line 90
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->surface:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestApplyInsets()V

    .line 91
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->buildBrowse()V

    .line 92
    invoke-direct {p0}, Lcom/local/deepseekshell/PersonaMarketActivity;->showBrowse()V

    .line 93
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->load(Z)V

    .line 94
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 98
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->destroyed:Z

    .line 99
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->authVerification:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    invoke-virtual {v1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->cancel()V

    .line 100
    :cond_0
    iget v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->generation:I

    .line 101
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 102
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 103
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity;->images:Lcom/local/deepseekshell/MarketImages;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketImages;->close()V

    .line 104
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 105
    return-void
.end method
