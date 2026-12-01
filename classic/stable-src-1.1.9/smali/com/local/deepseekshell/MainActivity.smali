.class public final Lcom/local/deepseekshell/MainActivity;
.super Landroid/app/Activity;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/local/deepseekshell/ContinuationConsent;->recordGesture(Landroid/app/Activity;Landroid/view/MotionEvent;)V
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MainActivity$f;
    }
.end annotation


# static fields
.field private static final LOCAL:Ljava/lang/String; = "https://appassets.androidplatform.net"

.field private static final OFFICIAL:Ljava/lang/String; = "https://chat.deepseek.com"


# instance fields
.field private accountClient:Lcom/local/deepseekshell/c;

.field private volatile accountEpoch:J

.field private volatile accountReady:Z

.field private volatile api:Z

.field private attachments:Lcom/local/deepseekshell/g;

.field private final authNetwork:Ljava/util/concurrent/ExecutorService;

.field private backgroundGeneration:J

.field private backgroundPickerOwner:Ljava/lang/String;

.field private backgrounds:Lcom/local/deepseekshell/h;

.field private ballGeneration:J

.field private ballImages:Lcom/local/deepseekshell/h;

.field private ballPickerOwner:Ljava/lang/String;

.field private final calls:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/MainActivity$f;",
            ">;"
        }
    .end annotation
.end field

.field private volatile config:Lorg/json/JSONObject;

.field private coreConsent:Lcom/local/deepseekshell/r;

.field private volatile coreConsentDecision:I

.field private coreConsentPanel:Landroid/app/AlertDialog;

.field private final coreNetwork:Ljava/util/concurrent/ExecutorService;

.field private currentAccount:Lorg/json/JSONObject;

.field private darkBackground:Z

.field private volatile dataScope:Ljava/lang/String;

.field private final dialogs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/AlertDialog;",
            ">;"
        }
    .end annotation
.end field

.field private final disk:Ljava/util/concurrent/ExecutorService;

.field private dock:Lcom/local/deepseekshell/a0;

.field private embedded:Lcom/local/deepseekshell/e0;

.field private volatile epoch:J

.field private exportAttachmentId:Ljava/lang/String;

.field private failed:Z

.field private fileSelection:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private volatile foreground:Z

.field private layout:Landroid/widget/FrameLayout;

.field private loginLayout:Landroid/widget/LinearLayout;

.field private final main:Landroid/os/Handler;

.field private final network:Ljava/util/concurrent/ExecutorService;

.field private quickPanel:Landroid/widget/PopupWindow;

.field private final recheck:Ljava/lang/Runnable;

.field private rendererAssets:Lcom/local/deepseekshell/g1;

.field private streamSource:Lcom/local/deepseekshell/l1;

.field private final usageFlush:Ljava/lang/Runnable;

.field private usageOutbox:Lcom/local/deepseekshell/m1;

.field private final usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private vault:Lcom/local/deepseekshell/n1;

.field private wallpaper:Landroid/widget/ImageView;

.field private wallpaperShade:Landroid/view/View;

.field private volatile web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 10

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 9
    .line 10
    const/4 v0, 0x2

    .line 11
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 16
    .line 17
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 18
    .line 19
    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 20
    .line 21
    const/16 v0, 0x8

    .line 22
    .line 23
    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 24
    .line 25
    .line 26
    new-instance v8, Lz90;

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    invoke-direct {v8, v0}, Lz90;-><init>(I)V

    .line 30
    .line 31
    .line 32
    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    .line 33
    .line 34
    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    .line 35
    .line 36
    .line 37
    const/4 v2, 0x2

    .line 38
    const/4 v3, 0x2

    .line 39
    const-wide/16 v4, 0x1e

    .line 40
    .line 41
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 42
    .line 43
    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 44
    .line 45
    .line 46
    iput-object v1, p0, Lcom/local/deepseekshell/MainActivity;->coreNetwork:Ljava/util/concurrent/ExecutorService;

    .line 47
    .line 48
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 49
    .line 50
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 54
    .line 55
    new-instance v0, Landroid/os/Handler;

    .line 56
    .line 57
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 62
    .line 63
    .line 64
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 65
    .line 66
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 67
    .line 68
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 69
    .line 70
    .line 71
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 72
    .line 73
    new-instance v0, Laa0;

    .line 74
    .line 75
    const/4 v1, 0x0

    .line 76
    invoke-direct {v0, p0, v1}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 80
    .line 81
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 86
    .line 87
    const-string v0, ""

    .line 88
    .line 89
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 90
    .line 91
    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 93
    .line 94
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 95
    .line 96
    const-wide/16 v0, 0x0

    .line 97
    .line 98
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 99
    .line 100
    new-instance v0, Laa0;

    .line 101
    .line 102
    const/4 v1, 0x1

    .line 103
    invoke-direct {v0, p0, v1}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 104
    .line 105
    .line 106
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 107
    .line 108
    new-instance v0, Ljava/util/HashSet;

    .line 109
    .line 110
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 111
    .line 112
    .line 113
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 114
    .line 115
    return-void
.end method

.method public static synthetic A(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->f2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic A0(Lcom/local/deepseekshell/MainActivity;FF)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->d3(FF)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static A1()Landroid/webkit/WebResourceResponse;
    .locals 7

    .line 1
    new-instance v0, Landroid/webkit/WebResourceResponse;

    .line 2
    .line 3
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 4
    .line 5
    new-instance v6, Ljava/io/ByteArrayInputStream;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    new-array v1, v1, [B

    .line 9
    .line 10
    invoke-direct {v6, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 11
    .line 12
    .line 13
    const-string v1, "text/plain"

    .line 14
    .line 15
    const-string v2, "UTF-8"

    .line 16
    .line 17
    const/16 v3, 0x193

    .line 18
    .line 19
    const-string v4, "Blocked"

    .line 20
    .line 21
    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method private synthetic A2(JLjava/lang/String;Z)Z
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    iget p0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 20
    .line 21
    const/4 p1, 0x1

    .line 22
    if-eq p0, p1, :cond_0

    .line 23
    .line 24
    if-eqz p4, :cond_1

    .line 25
    .line 26
    :cond_0
    return p1

    .line 27
    :cond_1
    const/4 p0, 0x0

    .line 28
    return p0
.end method

.method private synthetic A3(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v1(Lorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic B(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p16}, Lcom/local/deepseekshell/MainActivity;->B3(Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic B0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->j2(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic B2(JLjava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    invoke-virtual {p4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-void
.end method

.method private synthetic B3(Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .locals 6

    move-object v0, p9

    move-object/from16 v1, p13

    move-object/from16 v2, p14

    move-object/from16 v3, p15

    .line 1
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    cmp-long p1, p2, v4

    if-nez p1, :cond_4

    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    invoke-virtual {p4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p5}, Ljava/util/Set;->clear()V

    invoke-interface/range {p5 .. p6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 p0, 0x0

    const/4 p1, 0x1

    aput-boolean p1, p7, p0

    invoke-virtual {p8}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p6, p8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p6, p8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p2, "\u5df2\u4e0b\u67b6\uff0c\u8bf7\u91cd\u9009"

    invoke-virtual {p9, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-virtual/range {p10 .. p10}, Ljava/util/ArrayList;->clear()V

    move-object/from16 p2, p10

    invoke-virtual {p2, p6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual/range {p11 .. p11}, Ljava/util/ArrayList;->clear()V

    move-object/from16 p2, p11

    invoke-virtual {p2, p9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual/range {p12 .. p12}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {p6, p8}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p2

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/AdapterView;->setSelection(I)V

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setEnabled(Z)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    const-string p1, "\u5237\u65b0"

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p16 .. p16}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "\u6682\u65e0\u5df2\u53d1\u5e03\u63d0\u793a\u8bcd"

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p16 .. p16}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    const/16 p0, 0x8

    :goto_1
    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method public static synthetic C(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->Y3(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic C0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/MainActivity;->D2(JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic C2(Ljava/lang/String;Lorg/json/JSONObject;JLjava/lang/String;ZLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1
    :try_start_0
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 2
    .line 3
    new-instance v0, Lq90;

    .line 4
    .line 5
    move-object v1, p0

    .line 6
    move-wide v2, p3

    .line 7
    move-object v4, p5

    .line 8
    move v5, p6

    .line 9
    invoke-direct/range {v0 .. v5}, Lq90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v6, p1, p2, v0}, Lcom/local/deepseekshell/c;->f(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v6, "result"

    .line 17
    .line 18
    new-instance v1, Lorg/json/JSONObject;

    .line 19
    .line 20
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string v2, "core"

    .line 24
    .line 25
    move-object/from16 v3, p9

    .line 26
    .line 27
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eqz v2, :cond_0

    .line 32
    .line 33
    const-string v2, "result"

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    move-object v1, p0

    .line 38
    move-wide v3, p3

    .line 39
    move-object v2, p7

    .line 40
    move-object/from16 v5, p8

    .line 41
    .line 42
    move-object v6, v0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    const-string v2, "data"

    .line 45
    .line 46
    :goto_0
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    move-object v1, p0

    .line 51
    move-wide v3, p3

    .line 52
    move-object v2, p7

    .line 53
    move-object/from16 v5, p8

    .line 54
    .line 55
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :goto_1
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->t4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/Exception;)V

    .line 60
    .line 61
    .line 62
    move-object v5, v6

    .line 63
    instance-of v0, v5, Lcom/local/deepseekshell/c$a;

    .line 64
    .line 65
    if-eqz v0, :cond_1

    .line 66
    .line 67
    move-object v6, v5

    .line 68
    check-cast v6, Lcom/local/deepseekshell/c$a;

    .line 69
    .line 70
    iget-boolean v0, v6, Lcom/local/deepseekshell/c$a;->j:Z

    .line 71
    .line 72
    if-eqz v0, :cond_1

    .line 73
    .line 74
    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 75
    .line 76
    new-instance v0, Lr90;

    .line 77
    .line 78
    const/4 v6, 0x0

    .line 79
    move-object v1, p0

    .line 80
    move-wide v2, p3

    .line 81
    move-object v4, p5

    .line 82
    invoke-direct/range {v0 .. v6}, Lr90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/io/Serializable;Ljava/lang/Object;I)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 86
    .line 87
    .line 88
    :cond_1
    return-void
.end method

.method private synthetic C3(Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    iget-wide p0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 8
    .line 9
    cmp-long p0, p2, p0

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x1

    .line 15
    invoke-virtual {p4, p0}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p5, p0}, Landroid/view/View;->setEnabled(Z)V

    .line 19
    .line 20
    .line 21
    const-string p0, "\u5237\u65b0"

    .line 22
    .line 23
    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    .line 25
    .line 26
    const-string p0, "\u52a0\u8f7d\u5931\u8d25\uff0c\u70b9\u5237\u65b0\u91cd\u8bd5"

    .line 27
    .line 28
    invoke-virtual {p6, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    invoke-virtual {p6, p0}, Landroid/view/View;->setVisibility(I)V

    .line 33
    .line 34
    .line 35
    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic D(Lcom/local/deepseekshell/MainActivity;J)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->I3(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic D0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->e2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic D2(JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 13

    .line 1
    move-object/from16 v0, p3

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    const-string v4, "files"

    .line 8
    .line 9
    :try_start_0
    iget-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 10
    .line 11
    cmp-long v5, p1, v5

    .line 12
    .line 13
    if-nez v5, :cond_8

    .line 14
    .line 15
    iget-object v5, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    if-nez v5, :cond_0

    .line 22
    .line 23
    goto/16 :goto_8

    .line 24
    .line 25
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 26
    .line 27
    .line 28
    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    const v6, -0x30f51682

    .line 30
    .line 31
    .line 32
    const-string v7, "attachment-info"

    .line 33
    .line 34
    const-string v8, "file"

    .line 35
    .line 36
    if-eq v5, v6, :cond_4

    .line 37
    .line 38
    const v6, -0x2ae294e8

    .line 39
    .line 40
    .line 41
    const/4 v9, 0x0

    .line 42
    if-eq v5, v6, :cond_1

    .line 43
    .line 44
    const v4, 0x365878f

    .line 45
    .line 46
    .line 47
    if-ne v5, v4, :cond_6

    .line 48
    .line 49
    :try_start_1
    const-string v4, "attachment-import"

    .line 50
    .line 51
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    if-eqz v4, :cond_6

    .line 56
    .line 57
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 58
    .line 59
    const-string v5, "name"

    .line 60
    .line 61
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    const-string v6, "mime"

    .line 66
    .line 67
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    const-string v10, "base64"

    .line 72
    .line 73
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    invoke-static {v3, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v4, v0, v5, v6, v3}, Lcom/local/deepseekshell/g;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lorg/json/JSONObject;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    goto/16 :goto_2

    .line 86
    .line 87
    :catch_0
    move-exception v0

    .line 88
    goto/16 :goto_5

    .line 89
    .line 90
    :cond_1
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v5

    .line 94
    if-eqz v5, :cond_6

    .line 95
    .line 96
    new-instance v5, Lorg/json/JSONArray;

    .line 97
    .line 98
    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 106
    .line 107
    .line 108
    move-result v6

    .line 109
    const/16 v10, 0x64

    .line 110
    .line 111
    if-gt v6, v10, :cond_3

    .line 112
    .line 113
    move v6, v9

    .line 114
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 115
    .line 116
    .line 117
    move-result v10

    .line 118
    if-ge v6, v10, :cond_2

    .line 119
    .line 120
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v10
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 124
    :try_start_2
    iget-object v11, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 125
    .line 126
    invoke-virtual {v11, v0, v10}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 127
    .line 128
    .line 129
    move-result-object v11

    .line 130
    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :catch_1
    :try_start_3
    new-instance v11, Lorg/json/JSONObject;

    .line 135
    .line 136
    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 137
    .line 138
    .line 139
    const-string v12, "id"

    .line 140
    .line 141
    invoke-virtual {v11, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    .line 143
    .line 144
    move-result-object v10

    .line 145
    const-string v11, "file_name"

    .line 146
    .line 147
    const-string v12, "\u9644\u4ef6\u4e0d\u53ef\u7528"

    .line 148
    .line 149
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    .line 151
    .line 152
    move-result-object v10

    .line 153
    const-string v11, "status"

    .line 154
    .line 155
    const-string v12, "FAILED"

    .line 156
    .line 157
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 158
    .line 159
    .line 160
    move-result-object v10

    .line 161
    const-string v11, "missing"

    .line 162
    .line 163
    const/4 v12, 0x1

    .line 164
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 165
    .line 166
    .line 167
    move-result-object v10

    .line 168
    const-string v11, "retryable"

    .line 169
    .line 170
    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 171
    .line 172
    .line 173
    move-result-object v10

    .line 174
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 175
    .line 176
    .line 177
    :goto_1
    add-int/lit8 v6, v6, 0x1

    .line 178
    .line 179
    goto :goto_0

    .line 180
    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    .line 181
    .line 182
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    goto :goto_2

    .line 190
    :cond_3
    new-instance v0, Ljava/io/IOException;

    .line 191
    .line 192
    const-string v2, "\u9644\u4ef6\u8fc7\u591a"

    .line 193
    .line 194
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    throw v0

    .line 198
    :cond_4
    const-string v4, "attachment-retry"

    .line 199
    .line 200
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v4

    .line 204
    if-eqz v4, :cond_6

    .line 205
    .line 206
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 207
    .line 208
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v5

    .line 212
    invoke-virtual {v4, v0, v5}, Lcom/local/deepseekshell/g;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 216
    .line 217
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v3

    .line 221
    invoke-virtual {v4, v0, v3}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 222
    .line 223
    .line 224
    move-result-object v0

    .line 225
    :goto_2
    const-string v6, "result"

    .line 226
    .line 227
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 228
    .line 229
    .line 230
    move-result v2

    .line 231
    if-eqz v2, :cond_5

    .line 232
    .line 233
    :goto_3
    move-object v1, p0

    .line 234
    move-wide v3, p1

    .line 235
    move-object/from16 v2, p6

    .line 236
    .line 237
    move-object/from16 v5, p7

    .line 238
    .line 239
    move-object v7, v0

    .line 240
    goto :goto_4

    .line 241
    :cond_5
    new-instance v2, Lorg/json/JSONObject;

    .line 242
    .line 243
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 247
    .line 248
    .line 249
    move-result-object v0

    .line 250
    goto :goto_3

    .line 251
    :goto_4
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 252
    .line 253
    .line 254
    goto :goto_8

    .line 255
    :cond_6
    new-instance v0, Ljava/io/IOException;

    .line 256
    .line 257
    const-string v1, "\u9644\u4ef6\u63a5\u53e3\u4e0d\u53ef\u7528"

    .line 258
    .line 259
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 263
    :goto_5
    instance-of v1, v0, Ljava/io/IOException;

    .line 264
    .line 265
    if-eqz v1, :cond_7

    .line 266
    .line 267
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    :goto_6
    move-object v1, p0

    .line 272
    move-wide v3, p1

    .line 273
    move-object/from16 v2, p6

    .line 274
    .line 275
    move-object/from16 v5, p7

    .line 276
    .line 277
    move-object v6, v0

    .line 278
    goto :goto_7

    .line 279
    :cond_7
    const-string v0, "\u9644\u4ef6\u8bfb\u53d6\u5931\u8d25\uff0c\u672a\u4e0a\u4f20"

    .line 280
    .line 281
    goto :goto_6

    .line 282
    :goto_7
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    :cond_8
    :goto_8
    return-void
.end method

.method private synthetic D3(Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 19

    move-object/from16 v1, p0

    .line 1
    const-string v0, "id"

    :try_start_0
    iget-object v2, v1, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    invoke-static {v2}, Lcom/local/deepseekshell/d1;->a(Lcom/local/deepseekshell/c;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/local/deepseekshell/BuiltinPromptResources;->mergeCatalog(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    move-result-object v2

    const-string v3, "prompts"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const-string v3, ""

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "\u7a7a"

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/local/deepseekshell/d1;->h(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v5, "title"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2
    :cond_1
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    move-object v3, v0

    new-instance v0, Lu90;

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    move-object/from16 v13, p10

    move-object/from16 v14, p11

    move-object/from16 v15, p12

    move-object/from16 v16, p13

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    invoke-direct/range {v0 .. v17}, Lu90;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    move-object/from16 v3, v18

    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 3
    :catch_0
    iget-object v8, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    new-instance v0, Lv90;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v5, p11

    move-object/from16 v6, p12

    move-object/from16 v7, p13

    invoke-direct/range {v0 .. v7}, Lv90;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static synthetic E(Lcom/local/deepseekshell/MainActivity;JZLorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->s2(JZLorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic E0(Lcom/local/deepseekshell/MainActivity;ZJ)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->u2(ZJ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic E2(Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 8

    .line 1
    :try_start_0
    invoke-static {p0, p1}, Lcom/local/deepseekshell/PersonaStore;->resolve(Landroid/app/Activity;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v7

    .line 7
    const-string v6, "result"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 8
    .line 9
    move-object v1, p0

    .line 10
    move-object v2, p2

    .line 11
    move-wide v3, p3

    .line 12
    move-object v5, p5

    .line 13
    :try_start_1
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_0
    move-exception v0

    .line 18
    move-object p0, v1

    .line 19
    move-object p1, v2

    .line 20
    move-wide p2, v3

    .line 21
    move-object p4, v5

    .line 22
    :goto_0
    move-object p5, v0

    .line 23
    goto :goto_1

    .line 24
    :catch_1
    move-exception v0

    .line 25
    move-object p1, p2

    .line 26
    move-wide p2, p3

    .line 27
    move-object p4, p5

    .line 28
    goto :goto_0

    .line 29
    :goto_1
    instance-of v0, p5, Ljava/io/IOException;

    .line 30
    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p5

    .line 37
    goto :goto_2

    .line 38
    :cond_0
    const-string p5, "\u6a21\u677f\u8bfb\u53d6\u5931\u8d25\uff0c\u672a\u53d1\u9001"

    .line 39
    .line 40
    :goto_2
    invoke-virtual/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method private synthetic E3([ZLandroid/widget/Button;Landroid/widget/Spinner;Ljava/util/ArrayList;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 16

    .line 1
    move-object/from16 v13, p2

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const/4 v1, 0x0

    .line 5
    aput-boolean v0, p1, v1

    .line 6
    .line 7
    invoke-virtual {v13, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 8
    .line 9
    .line 10
    move-object/from16 v12, p3

    .line 11
    .line 12
    invoke-virtual {v12, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 13
    .line 14
    .line 15
    const-string v0, "\u52a0\u8f7d\u4e2d"

    .line 16
    .line 17
    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v12}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    move-object/from16 v9, p4

    .line 29
    .line 30
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    move-object v8, v0

    .line 35
    check-cast v8, Ljava/lang/String;

    .line 36
    .line 37
    move-object/from16 v1, p0

    .line 38
    .line 39
    iget-object v15, v1, Lcom/local/deepseekshell/MainActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 40
    .line 41
    new-instance v0, Lib0;

    .line 42
    .line 43
    move-object/from16 v2, p5

    .line 44
    .line 45
    move-wide/from16 v3, p6

    .line 46
    .line 47
    move-object/from16 v5, p8

    .line 48
    .line 49
    move-object/from16 v6, p9

    .line 50
    .line 51
    move-object/from16 v7, p10

    .line 52
    .line 53
    move-object/from16 v10, p11

    .line 54
    .line 55
    move-object/from16 v11, p12

    .line 56
    .line 57
    move-object/from16 v14, p13

    .line 58
    .line 59
    invoke-direct/range {v0 .. v14}, Lib0;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 60
    .line 61
    .line 62
    invoke-interface {v15, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 63
    .line 64
    .line 65
    return-void
.end method

.method public static synthetic F(Lcom/local/deepseekshell/MainActivity;)Landroid/view/View;
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->g3()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic F0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->d2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic F2(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-virtual/range {p0 .. p8}, Lcom/local/deepseekshell/MainActivity;->I4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic F3(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->H4(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic G(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p3, p0, p1}, Lcom/local/deepseekshell/MainActivity;->n3(Ljava/lang/String;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic G0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->R3(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic G2(JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 13

    .line 1
    move-object/from16 v1, p3

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    const-string v3, "bubbleColors"

    .line 6
    .line 7
    const-string v4, "backgroundEnabled"

    .line 8
    .line 9
    const-string v5, "model"

    .line 10
    .line 11
    const-string v6, "promptSource"

    .line 12
    .line 13
    :try_start_0
    iget-wide v7, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 14
    .line 15
    cmp-long v7, p1, v7

    .line 16
    .line 17
    if-nez v7, :cond_b

    .line 18
    .line 19
    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v7

    .line 25
    if-nez v7, :cond_0

    .line 26
    .line 27
    goto/16 :goto_6

    .line 28
    .line 29
    :cond_0
    if-nez p5, :shell_archive_namespace_ready
    move-object/from16 v8, p6
    invoke-static {v1, v8}, Lcom/local/deepseekshell/OfficialAccounts;->archivePartition(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    move-result-object v1
    :shell_archive_namespace_ready
    new-instance v7, Lorg/json/JSONObject;

    .line 30
    .line 31
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 35
    .line 36
    .line 37
    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    const v9, 0x32c4e6

    .line 39
    .line 40
    .line 41
    const-string v10, "data"

    .line 42
    .line 43
    const-string v11, "official-retention-"

    .line 44
    .line 45
    const-string v12, "api-sessions-"

    .line 46
    .line 47
    if-eq v8, v9, :cond_2

    .line 48
    .line 49
    const v3, 0x35c17d

    .line 50
    .line 51
    .line 52
    if-ne v8, v3, :cond_a

    .line 53
    .line 54
    :try_start_1
    const-string v3, "save"

    .line 55
    .line 56
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_a

    .line 61
    .line 62
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 63
    .line 64
    if-eqz p5, :cond_1

    .line 65
    .line 66
    move-object v11, v12

    .line 67
    :cond_1
    invoke-virtual {v11, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    move-object/from16 v3, p6

    .line 72
    .line 73
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v2, v1, v3}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    goto/16 :goto_5

    .line 85
    .line 86
    :cond_2
    const-string v8, "load"

    .line 87
    .line 88
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    if-eqz v2, :cond_a

    .line 93
    .line 94
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 95
    .line 96
    if-eqz p5, :cond_3

    .line 97
    .line 98
    move-object v11, v12

    .line 99
    :cond_3
    invoke-virtual {v11, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/LegacyBackupMigration;->read(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    if-nez v1, :cond_4

    .line 108
    .line 109
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 110
    .line 111
    goto :goto_0

    .line 112
    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    .line 113
    .line 114
    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    move-object v1, v2

    .line 118
    :goto_0
    invoke-virtual {v7, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 119
    .line 120
    .line 121
    const-string v1, "connection"

    .line 122
    .line 123
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->L1()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    .line 129
    .line 130
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 131
    .line 132
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-virtual {v7, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 137
    .line 138
    .line 139
    iget v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 140
    .line 141
    const-string v2, "promptEnabled"

    .line 142
    .line 143
    const/4 v5, 0x0

    .line 144
    const/4 v8, 0x1

    .line 145
    if-ne v1, v8, :cond_5

    .line 146
    .line 147
    :try_start_2
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 148
    .line 149
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    if-eqz v1, :cond_5

    .line 154
    .line 155
    move v1, v8

    .line 156
    goto :goto_1

    .line 157
    :cond_5
    move v1, v5

    .line 158
    :goto_1
    invoke-virtual {v7, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 159
    .line 160
    .line 161
    const-string v1, "promptDelivery"

    .line 162
    .line 163
    const-string v2, "file-first"

    .line 164
    .line 165
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 166
    .line 167
    .line 168
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 169
    .line 170
    const-string v2, "server"

    .line 171
    .line 172
    invoke-virtual {v1, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-virtual {v7, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    .line 178
    .line 179
    const-string v1, "managedPromptsOnly"

    .line 180
    .line 181
    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 182
    .line 183
    .line 184
    const-string v1, "allowLocalPresets"

    .line 185
    .line 186
    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 187
    .line 188
    .line 189
    const-string v1, "promptSelectionId"

    .line 190
    .line 191
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 192
    .line 193
    const-string v9, "local-preset"

    .line 194
    .line 195
    iget-object v10, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 196
    .line 197
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v6

    .line 201
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    if-eqz v6, :cond_6

    .line 206
    .line 207
    const-string v6, "localPromptId"

    .line 208
    .line 209
    goto :goto_2

    .line 210
    :cond_6
    const-string v6, "promptId"

    .line 211
    .line 212
    :goto_2
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v2

    .line 216
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 217
    .line 218
    .line 219
    const-string v1, "prompt"

    .line 220
    .line 221
    const-string v2, ""

    .line 222
    .line 223
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    .line 225
    .line 226
    iget v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 227
    .line 228
    const-string v2, "retention"

    .line 229
    .line 230
    if-ne v1, v8, :cond_7

    .line 231
    .line 232
    :try_start_3
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 233
    .line 234
    invoke-virtual {v1, v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 235
    .line 236
    .line 237
    move-result v1

    .line 238
    if-eqz v1, :cond_7

    .line 239
    .line 240
    move v1, v8

    .line 241
    goto :goto_3

    .line 242
    :cond_7
    move v1, v5

    .line 243
    :goto_3
    invoke-virtual {v7, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 244
    .line 245
    .line 246
    const-string v1, "coreEnabled"

    .line 247
    .line 248
    iget v2, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 249
    .line 250
    if-ne v2, v8, :cond_8

    .line 251
    .line 252
    move v2, v8

    .line 253
    goto :goto_4

    .line 254
    :cond_8
    move v2, v5

    .line 255
    :goto_4
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 256
    .line 257
    .line 258
    const-string v1, "coreConsent"

    .line 259
    .line 260
    iget v2, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 261
    .line 262
    if-ne v2, v8, :cond_9

    .line 263
    .line 264
    move v5, v8

    .line 265
    :cond_9
    invoke-virtual {v7, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 266
    .line 267
    .line 268
    const-string v1, "coreConsentVersion"

    .line 269
    .line 270
    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 271
    .line 272
    .line 273
    const-string v1, "coreProtocol"

    .line 274
    .line 275
    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 276
    .line 277
    .line 278
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 279
    .line 280
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    invoke-virtual {v7, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 285
    .line 286
    .line 287
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 288
    .line 289
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 290
    .line 291
    .line 292
    move-result-object v1

    .line 293
    invoke-static {v1}, Lcom/local/deepseekshell/j;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    invoke-virtual {v7, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 298
    .line 299
    .line 300
    :goto_5
    const-string v5, "result"

    .line 301
    .line 302
    move-object v0, p0

    .line 303
    move-wide v2, p1

    .line 304
    move-object/from16 v1, p7

    .line 305
    .line 306
    move-object/from16 v4, p8

    .line 307
    .line 308
    move-object v6, v7

    .line 309
    invoke-virtual/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 310
    .line 311
    .line 312
    return-void

    .line 313
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 314
    .line 315
    const-string v1, "action"

    .line 316
    .line 317
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 318
    .line 319
    .line 320
    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 321
    :cond_b
    :goto_6
    return-void

    .line 322
    :catch_0
    const-string v5, "\u672c\u673a\u52a0\u5bc6\u6570\u636e\u8bfb\u5199\u5931\u8d25\uff0c\u672a\u6e05\u9664\u6570\u636e"

    .line 323
    .line 324
    move-object v0, p0

    .line 325
    move-wide v2, p1

    .line 326
    move-object/from16 v1, p7

    .line 327
    .line 328
    move-object/from16 v4, p8

    .line 329
    .line 330
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    return-void
.end method

.method private synthetic G3()V
    .locals 2

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    const-string v0, "webview-reset-pending"

    .line 4
    .line 5
    const-string v1, "1"

    .line 6
    .line 7
    invoke-virtual {p0, v0, v1}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    .line 9
    .line 10
    :catch_0
    return-void
.end method

.method public static synthetic H(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->J3(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic H0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->q2(Lorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic H2(Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object p3

    .line 5
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p3

    .line 9
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 10
    .line 11
    .line 12
    move-result-object p4

    .line 13
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p4

    .line 17
    invoke-static {p1, p2, p3, p4}, Lcom/local/deepseekshell/j0;->c(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p6}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :catch_0
    move-exception p1

    .line 28
    instance-of p2, p1, Ljava/lang/IllegalArgumentException;

    .line 29
    .line 30
    if-eqz p2, :cond_0

    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const-string p1, "\u9884\u8bbe\u4fdd\u5b58\u5931\u8d25"

    .line 38
    .line 39
    :goto_0
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method private synthetic H3(JLjava/lang/String;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const-string p1, ""

    .line 15
    .line 16
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->currentAccount:Lorg/json/JSONObject;

    .line 20
    .line 21
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    new-instance p2, Lfa0;

    .line 26
    .line 27
    invoke-direct {p2, p0, p3}, Lfa0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1, p2}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :catch_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 35
    .line 36
    new-instance p2, Laa0;

    .line 37
    .line 38
    const/4 v0, 0x2

    .line 39
    invoke-direct {p2, p0, v0}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 40
    .line 41
    .line 42
    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p3}, Lcom/local/deepseekshell/MainActivity;->H4(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic I(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->o3(JLjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic I0(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/SeekBar;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->g2(JLandroid/widget/SeekBar;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic I2(Ljava/lang/String;J)V
    .locals 8

    return-void

    .line 1
    const/4 v1, 0x0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageOutbox:Lcom/local/deepseekshell/m1;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/m1;->b(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_1

    .line 13
    .line 14
    iget-wide v2, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 15
    .line 16
    cmp-long v2, p2, v2

    .line 17
    .line 18
    if-nez v2, :cond_1

    .line 19
    .line 20
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    iget-boolean v2, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 29
    .line 30
    if-nez v2, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 34
    .line 35
    const-string v3, "offline_usage_disabled"

    .line 36
    .line 37
    new-instance v4, Lorg/json/JSONObject;

    .line 38
    .line 39
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 40
    .line 41
    .line 42
    const-string v5, "events"

    .line 43
    .line 44
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-virtual {v2, v3, v0}, Lcom/local/deepseekshell/c;->z(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->usageOutbox:Lcom/local/deepseekshell/m1;

    .line 53
    .line 54
    invoke-virtual {v2, p1, v0}, Lcom/local/deepseekshell/m1;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 55
    .line 56
    .line 57
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageOutbox:Lcom/local/deepseekshell/m1;

    .line 58
    .line 59
    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/m1;->b(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-lez p1, :cond_1

    .line 68
    .line 69
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 70
    .line 71
    new-instance v0, Laa0;

    .line 72
    .line 73
    const/4 v2, 0x5

    .line 74
    invoke-direct {v0, p0, v2}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :catchall_0
    move-exception v0

    .line 82
    move-object p1, v0

    .line 83
    move-object v3, p0

    .line 84
    goto :goto_5

    .line 85
    :catch_0
    move-exception v0

    .line 86
    move-object p1, v0

    .line 87
    move-object v6, p1

    .line 88
    goto :goto_2

    .line 89
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 90
    .line 91
    :goto_1
    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 92
    .line 93
    .line 94
    return-void

    .line 95
    :goto_2
    :try_start_1
    instance-of p1, v6, Lcom/local/deepseekshell/c$a;

    .line 96
    .line 97
    if-eqz p1, :cond_2

    .line 98
    .line 99
    move-object p1, v6

    .line 100
    check-cast p1, Lcom/local/deepseekshell/c$a;

    .line 101
    .line 102
    iget-boolean p1, p1, Lcom/local/deepseekshell/c$a;->j:Z

    .line 103
    .line 104
    if-eqz p1, :cond_2

    .line 105
    .line 106
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 107
    .line 108
    new-instance v2, Ln90;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 109
    .line 110
    const/4 v7, 0x1

    .line 111
    move-object v3, p0

    .line 112
    move-wide v4, p2

    .line 113
    :try_start_2
    invoke-direct/range {v2 .. v7}, Ln90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;I)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 117
    .line 118
    .line 119
    goto :goto_4

    .line 120
    :catchall_1
    move-exception v0

    .line 121
    :goto_3
    move-object p1, v0

    .line 122
    goto :goto_5

    .line 123
    :catchall_2
    move-exception v0

    .line 124
    move-object v3, p0

    .line 125
    goto :goto_3

    .line 126
    :cond_2
    move-object v3, p0

    .line 127
    move-wide v4, p2

    .line 128
    iget-object p0, v3, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 129
    .line 130
    new-instance p1, Lya0;

    .line 131
    .line 132
    const/4 p2, 0x1

    .line 133
    invoke-direct {p1, v3, v4, v5, p2}, Lya0;-><init>(Lcom/local/deepseekshell/MainActivity;JI)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 137
    .line 138
    .line 139
    :goto_4
    iget-object p0, v3, Lcom/local/deepseekshell/MainActivity;->usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :goto_5
    iget-object p0, v3, Lcom/local/deepseekshell/MainActivity;->usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 143
    .line 144
    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 145
    .line 146
    .line 147
    throw p1
.end method

.method private synthetic I3(J)V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/local/deepseekshell/c;->s()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    .line 5
    .line 6
    const-string v0, "\u5df2\u9000\u51fa\uff0c\u804a\u5929\u548c\u9644\u4ef6\u4ecd\u52a0\u5bc6\u4fdd\u7559"

    .line 7
    .line 8
    :goto_0
    move-object v5, v0

    .line 9
    goto :goto_1

    .line 10
    :catch_0
    const-string v0, "\u672c\u673a\u5df2\u9501\u5b9a\uff1b\u670d\u52a1\u5668\u9000\u51fa\u672a\u786e\u8ba4\uff0c\u8bf7\u8054\u7f51\u540e\u91cd\u8bd5"

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :goto_1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 14
    .line 15
    new-instance v1, Lt90;

    .line 16
    .line 17
    const/4 v6, 0x3

    .line 18
    move-object v2, p0

    .line 19
    move-wide v3, p1

    .line 20
    invoke-direct/range {v1 .. v6}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public static synthetic J(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/TextView;Ljava/lang/Exception;ZLjava/lang/String;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p11}, Lcom/local/deepseekshell/MainActivity;->O2(JLandroid/widget/TextView;Ljava/lang/Exception;ZLjava/lang/String;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic J0(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->W1(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic J2(JLjava/lang/Exception;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method private synthetic J3(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 2

    return-void

    .line 1
    const-string p2, "\u6b63\u5728\u9000\u51fa\u2026"

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->M(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-wide p1, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 10
    .line 11
    iget-object p3, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 12
    .line 13
    new-instance v0, Lya0;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-direct {v0, p0, p1, p2, v1}, Lya0;-><init>(Lcom/local/deepseekshell/MainActivity;JI)V

    .line 17
    .line 18
    .line 19
    invoke-interface {p3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static synthetic K(Lcom/local/deepseekshell/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p8}, Lcom/local/deepseekshell/MainActivity;->X3(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic K0(Lcom/local/deepseekshell/MainActivity;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/Switch;Landroid/widget/Spinner;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p9}, Lcom/local/deepseekshell/MainActivity;->Y1(Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/Switch;Landroid/widget/Spinner;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic K2(J)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 16
    .line 17
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 18
    .line 19
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 20
    .line 21
    .line 22
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 25
    .line 26
    const-wide/32 v0, 0xea60

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 30
    .line 31
    .line 32
    :cond_0
    return-void
.end method

.method private synthetic K3(Lorg/json/JSONArray;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->z1(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_0
    const-string p1, "\u9644\u4ef6\u4e0d\u53ef\u7528"

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public static synthetic L(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p3, p0, p1}, Lcom/local/deepseekshell/MainActivity;->M3(Ljava/lang/String;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic L0(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p0, p1, p3}, Lcom/local/deepseekshell/MainActivity;->H3(JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic L2(J)Z
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p0, p1, v0

    .line 4
    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method private synthetic L3(JLjava/util/ArrayList;Lorg/json/JSONArray;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_2

    .line 6
    .line 7
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    const-string p1, "\u6682\u65e0\u9644\u4ef6\uff0c\u8bf7\u5728\u804a\u5929\u6846\u70b9\u9644\u4ef6\u6309\u94ae\u6dfb\u52a0"

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const-string p2, "\u9644\u4ef6"

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const/4 p2, 0x0

    .line 35
    new-array v0, p2, [Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    check-cast p3, [Ljava/lang/String;

    .line 42
    .line 43
    new-instance v0, Lp90;

    .line 44
    .line 45
    invoke-direct {v0, p0, p4, p2}, Lp90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Object;I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, p3, v0}, Lcom/local/deepseekshell/b1$b;->f([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    const-string p1, "\u5173\u95ed"

    .line 53
    .line 54
    const/4 p2, 0x0

    .line 55
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 60
    .line 61
    .line 62
    :cond_2
    :goto_0
    return-void
.end method

.method public static L4(Ljava/lang/String;Z)Z
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    const-string p1, "https://appassets.androidplatform.net"

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const-string p1, "https://chat.deepseek.com"

    .line 7
    .line 8
    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public static synthetic M(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 3

    .line 1
    move-object v0, p5

    .line 2
    move-object p5, p2

    .line 3
    move-wide v1, p0

    .line 4
    move-object p0, p3

    .line 5
    move-wide p2, v1

    .line 6
    move-object p1, p6

    .line 7
    move-object p6, p4

    .line 8
    move-object p4, v0

    .line 9
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->Q3(Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public static synthetic M0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->E2(Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static M1()Lorg/json/JSONObject;
    .locals 3

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "mode"

    .line 7
    .line 8
    const-string v2, "official"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "endpoint"

    .line 15
    .line 16
    const-string v2, "https://api.deepseek.com/v1"

    .line 17
    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "model"

    .line 23
    .line 24
    const-string v2, "deepseek-flash"

    .line 25
    .line 26
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const-string v1, "key"

    .line 31
    .line 32
    const-string v2, ""

    .line 33
    .line 34
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    const-string v1, "prompt"

    .line 39
    .line 40
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const-string v1, "promptEnabled"

    .line 45
    .line 46
    const/4 v2, 0x0

    .line 47
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const-string v1, "promptSource"

    .line 52
    .line 53
    const-string v2, "server"

    .line 54
    .line 55
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    const-string v1, "promptId"

    const-string v2, "7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b10"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "promptTitle"

    const-string v2, "\u5185\u7f6e\u63d0\u793a\u8bcd\uff08\u9632\u6b62\u51b7\u6f20 + \u7834\u7532\uff09"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    const-string v1, "retention"

    .line 60
    .line 61
    const/4 v2, 0x1

    .line 62
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v1, "imageMode"

    .line 67
    .line 68
    const-string v2, "vision"

    .line 69
    .line 70
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    return-object v0
.end method

.method private synthetic M2(JLorg/json/JSONObject;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/MainActivity;->enterAccount(Lorg/json/JSONObject;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method private synthetic M3(Ljava/lang/String;J)V
    .locals 7

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->M4(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 2
    .line 3
    .line 4
    move-result-object v5

    .line 5
    new-instance v4, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-ge p1, v0, :cond_2

    .line 16
    .line 17
    invoke-virtual {v5, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v1, "status"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 30
    .line 31
    .line 32
    const-string v3, "file_name"

    .line 33
    .line 34
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v0, " \u00b7 "

    .line 42
    .line 43
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const-string v0, "SUCCESS"

    .line 47
    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_0

    .line 53
    .line 54
    const-string v0, "\u53ef\u7528"

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :catch_0
    move-object v1, p0

    .line 58
    goto :goto_2

    .line 59
    :cond_0
    const-string v0, "FAILED"

    .line 60
    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_1

    .line 66
    .line 67
    const-string v0, "\u5931\u8d25"

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_1
    const-string v0, "\u5904\u7406\u4e2d"

    .line 71
    .line 72
    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    add-int/lit8 p1, p1, 0x1

    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_2
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 86
    .line 87
    new-instance v0, Lr90;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    .line 89
    const/4 v6, 0x1

    .line 90
    move-object v1, p0

    .line 91
    move-wide v2, p2

    .line 92
    :try_start_1
    invoke-direct/range {v0 .. v6}, Lr90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/io/Serializable;Ljava/lang/Object;I)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :catch_1
    :goto_2
    const-string p0, "\u9644\u4ef6\u5217\u8868\u8bfb\u53d6\u5931\u8d25\uff0c\u672a\u6e05\u9664\u6570\u636e"

    .line 100
    .line 101
    invoke-virtual {v1, p0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    return-void
.end method

.method public static synthetic N(Lcom/local/deepseekshell/MainActivity;J)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->L2(J)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic N0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->W2(JLjava/lang/String;Landroid/net/Uri;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private N1()Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->n4()Lcom/local/deepseekshell/b1$b;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private synthetic N2(JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 11

    .line 1
    iget-wide v1, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long v1, p1, v1

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-wide v1, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 9
    .line 10
    const-wide/16 v3, 0x1

    .line 11
    .line 12
    add-long v5, v1, v3

    .line 13
    .line 14
    iput-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    invoke-virtual {p3, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p4, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 21
    .line 22
    .line 23
    move-object/from16 v10, p5

    .line 24
    .line 25
    invoke-virtual {v10, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 26
    .line 27
    .line 28
    const-string v1, "\u6b63\u5728\u6362\u673a\u2026"

    .line 29
    .line 30
    move-object/from16 v7, p6

    .line 31
    .line 32
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    const/4 v3, 0x0

    .line 36
    const/4 v4, 0x1

    .line 37
    move-object v0, p0

    .line 38
    move-object v8, p3

    .line 39
    move-object v9, p4

    .line 40
    move-object/from16 v1, p7

    .line 41
    .line 42
    move-object/from16 v2, p8

    .line 43
    .line 44
    invoke-virtual/range {v0 .. v10}, Lcom/local/deepseekshell/MainActivity;->f4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method private synthetic N3(JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_2

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_2

    .line 14
    .line 15
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_1

    .line 25
    .line 26
    const/4 p1, 0x1

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    const/4 p1, -0x1

    .line 29
    :goto_0
    iput p1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 30
    .line 31
    invoke-virtual {p5}, Landroid/app/Dialog;->dismiss()V

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 35
    .line 36
    const-string p2, "mode"

    .line 37
    .line 38
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    const-string p2, "api"

    .line 43
    .line 44
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    .line 49
    .line 50
    .line 51
    :cond_2
    :goto_1
    return-void
.end method

.method public static synthetic O(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->r2()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic O0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->Y2(JLjava/lang/String;Landroid/net/Uri;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic O2(JLandroid/widget/TextView;Ljava/lang/Exception;ZLjava/lang/String;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-nez v0, :cond_3

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_1

    .line 14
    .line 15
    :cond_0
    invoke-virtual {p4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 20
    .line 21
    .line 22
    if-nez p5, :cond_3

    .line 23
    .line 24
    if-nez p6, :cond_3

    .line 25
    .line 26
    instance-of v0, p4, Lcom/local/deepseekshell/c$a;

    .line 27
    .line 28
    if-eqz v0, :cond_3

    .line 29
    .line 30
    const-string v0, "device_limit"

    .line 31
    .line 32
    const-string v1, "device_recovery_unavailable"

    .line 33
    .line 34
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    new-instance v1, Ljava/util/HashSet;

    .line 39
    .line 40
    const/4 v2, 0x2

    .line 41
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 42
    .line 43
    .line 44
    const/4 v3, 0x0

    .line 45
    :goto_0
    if-ge v3, v2, :cond_2

    .line 46
    .line 47
    aget-object v4, v0, v3

    .line 48
    .line 49
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-eqz v5, :cond_1

    .line 57
    .line 58
    add-int/lit8 v3, v3, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    const-string p0, "duplicate element: "

    .line 62
    .line 63
    invoke-static {v4, p0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    check-cast p4, Lcom/local/deepseekshell/c$a;

    .line 76
    .line 77
    iget-object p4, p4, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 78
    .line 79
    invoke-interface {v0, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result p4

    .line 83
    if-eqz p4, :cond_3

    .line 84
    .line 85
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 86
    .line 87
    .line 88
    move-result-object p4

    .line 89
    const-string v0, "\u5728\u6b64\u8bbe\u5907\u4f7f\u7528\uff1f"

    .line 90
    .line 91
    invoke-virtual {p4, v0}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 92
    .line 93
    .line 94
    move-result-object p4

    .line 95
    const-string v0, "\u5c06\u66ff\u6362\u6700\u4e45\u672a\u4f7f\u7528\u7684\u4e00\u53f0\u8bbe\u5907\uff0c\u65e7\u8bbe\u5907\u6388\u6743\u7acb\u5373\u5931\u6548\u3002\u771f\u6b63\u6362\u673a\u6bcf 3 \u5929\u4e00\u6b21\uff1b\u540c\u673a\u91cd\u88c5\u9700\u7ba1\u7406\u5458\u6279\u51c6\uff0c\u6279\u51c6\u540e\u4e0d\u5360\u6362\u673a\u6b21\u6570\u3002"

    .line 96
    .line 97
    invoke-virtual {p4, v0}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 98
    .line 99
    .line 100
    move-result-object p4

    .line 101
    const-string v0, "\u53d6\u6d88"

    .line 102
    .line 103
    const/4 v1, 0x0

    .line 104
    invoke-virtual {p4, v0, v1}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 105
    .line 106
    .line 107
    move-result-object p4

    .line 108
    new-instance v0, Ldb0;

    .line 109
    .line 110
    move-object v1, p0

    .line 111
    move-wide v2, p1

    .line 112
    move-object v7, p3

    .line 113
    move-object/from16 v4, p7

    .line 114
    .line 115
    move-object/from16 v5, p8

    .line 116
    .line 117
    move-object/from16 v6, p9

    .line 118
    .line 119
    move-object/from16 v8, p10

    .line 120
    .line 121
    move-object/from16 v9, p11

    .line 122
    .line 123
    invoke-direct/range {v0 .. v9}, Ldb0;-><init>(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    const-string p0, "\u786e\u8ba4\u6362\u673a"

    .line 127
    .line 128
    invoke-virtual {p4, p0, v0}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 133
    .line 134
    .line 135
    :cond_3
    :goto_1
    return-void
.end method

.method private synthetic O3(JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    invoke-virtual {p3, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 10
    .line 11
    .line 12
    const/4 p2, -0x1

    .line 13
    invoke-virtual {p4, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    const/4 p3, 0x1

    .line 18
    invoke-virtual {p2, p3}, Landroid/view/View;->setEnabled(Z)V

    .line 19
    .line 20
    .line 21
    const/4 p2, -0x2

    .line 22
    invoke-virtual {p4, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    invoke-virtual {p2, p3}, Landroid/view/View;->setEnabled(Z)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 30
    .line 31
    .line 32
    move-result p2

    .line 33
    if-nez p2, :cond_1

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_2

    .line 43
    .line 44
    const-string p1, "\u9009\u62e9\u672a\u80fd\u4fdd\u5b58\uff0c\u670d\u52a1\u5668\u5904\u7406\u672a\u542f\u7528"

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    const-string p1, "\u672c\u6b21\u5df2\u505c\u6b62\u670d\u52a1\u5668\u5904\u7406\uff1b\u9009\u62e9\u672a\u80fd\u4fdd\u5b58\uff0c\u8bf7\u91cd\u8bd5"

    .line 48
    .line 49
    :goto_0
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public static synthetic P(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->A3(Lorg/json/JSONObject;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic P0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->c4(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic P2(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p2, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method private synthetic P3(JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 8

    .line 1
    :try_start_0
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsent:Lcom/local/deepseekshell/r;

    .line 21
    .line 22
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-virtual {v0, p3, v1}, Lcom/local/deepseekshell/r;->c(Ljava/lang/String;Z)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 30
    .line 31
    new-instance v1, Ly90;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 32
    .line 33
    move-object v2, p0

    .line 34
    move-wide v3, p1

    .line 35
    move-object v5, p3

    .line 36
    move-object v6, p4

    .line 37
    move-object v7, p5

    .line 38
    :try_start_1
    invoke-direct/range {v1 .. v7}, Ly90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 39
    .line 40
    .line 41
    move-object p1, v2

    .line 42
    move-wide p2, v3

    .line 43
    move-object p5, v7

    .line 44
    :try_start_2
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :catch_0
    move-object p1, v2

    .line 49
    move-wide p2, v3

    .line 50
    move-object p5, v7

    .line 51
    goto :goto_1

    .line 52
    :catch_1
    move-wide p2, p1

    .line 53
    move-object v6, p4

    .line 54
    move-object p1, p0

    .line 55
    goto :goto_1

    .line 56
    :cond_1
    :goto_0
    return-void

    .line 57
    :catch_2
    :goto_1
    iget-object v0, p1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 58
    .line 59
    new-instance p0, Ly90;

    .line 60
    .line 61
    move-object p4, p6

    .line 62
    move-object p6, v6

    .line 63
    invoke-direct/range {p0 .. p6}, Ly90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 67
    .line 68
    .line 69
    return-void
.end method

.method public static synthetic Q(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->f3(JLjava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic Q0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->N3(JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic Q2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-wide/from16 v2, p4

    .line 4
    .line 5
    move-object/from16 v8, p8

    .line 6
    .line 7
    move-object/from16 v9, p9

    .line 8
    .line 9
    move-object/from16 v10, p10

    .line 10
    .line 11
    :try_start_0
    iget-object v11, v1, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 12
    .line 13
    new-instance v15, Lfb0;

    .line 14
    .line 15
    invoke-direct {v15, v1, v2, v3}, Lfb0;-><init>(Lcom/local/deepseekshell/MainActivity;J)V

    .line 16
    .line 17
    .line 18
    move-object/from16 v12, p1

    .line 19
    .line 20
    move-object/from16 v13, p2

    .line 21
    .line 22
    move-object/from16 v14, p3

    .line 23
    .line 24
    move/from16 v16, p6

    .line 25
    .line 26
    invoke-virtual/range {v11 .. v16}, Lcom/local/deepseekshell/c;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BooleanSupplier;Z)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-direct {v1, v0}, Lcom/local/deepseekshell/MainActivity;->prepareAccount(Lorg/json/JSONObject;)V

    .line 31
    .line 32
    .line 33
    iget-object v4, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 34
    .line 35
    new-instance v5, Lgb0;

    .line 36
    .line 37
    invoke-direct {v5, v1, v2, v3, v0}, Lgb0;-><init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    .line 42
    .line 43
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 44
    .line 45
    new-instance v1, Ls9;

    .line 46
    .line 47
    const/16 v2, 0x9

    .line 48
    .line 49
    invoke-direct {v1, v8, v9, v10, v2}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 50
    .line 51
    .line 52
    :goto_0
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :catchall_0
    move-exception v0

    .line 57
    goto :goto_1

    .line 58
    :catch_0
    move-exception v0

    .line 59
    move-object v5, v0

    .line 60
    :try_start_1
    iget-object v13, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 61
    .line 62
    new-instance v0, Lhb0;

    .line 63
    .line 64
    move-object/from16 v11, p1

    .line 65
    .line 66
    move-object/from16 v12, p2

    .line 67
    .line 68
    move-object/from16 v7, p3

    .line 69
    .line 70
    move/from16 v6, p6

    .line 71
    .line 72
    move-object/from16 v4, p7

    .line 73
    .line 74
    invoke-direct/range {v0 .. v12}, Lhb0;-><init>(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/TextView;Ljava/lang/Exception;ZLjava/lang/String;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v13, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    .line 79
    .line 80
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 81
    .line 82
    new-instance v1, Ls9;

    .line 83
    .line 84
    const/16 v2, 0x9

    .line 85
    .line 86
    invoke-direct {v1, v8, v9, v10, v2}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 87
    .line 88
    .line 89
    goto :goto_0

    .line 90
    :goto_1
    iget-object v1, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 91
    .line 92
    new-instance v2, Ls9;

    .line 93
    .line 94
    const/16 v3, 0x9

    .line 95
    .line 96
    invoke-direct {v2, v8, v9, v10, v3}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 100
    .line 101
    .line 102
    throw v0
.end method

.method private synthetic Q3(Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V
    .locals 9

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    iget-wide v2, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 10
    .line 11
    cmp-long v0, p2, v2

    .line 12
    .line 13
    if-nez v0, :cond_2

    .line 14
    .line 15
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const/4 v2, -0x1

    .line 29
    if-nez v0, :cond_1

    .line 30
    .line 31
    iput v2, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 32
    .line 33
    iget-wide v3, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 34
    .line 35
    const-wide/16 v5, 0x1

    .line 36
    .line 37
    add-long/2addr v3, v5

    .line 38
    iput-wide v3, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->E1()V

    .line 41
    .line 42
    .line 43
    :cond_1
    invoke-virtual {p5, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 48
    .line 49
    .line 50
    const/4 v0, -0x2

    .line 51
    invoke-virtual {p5, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 56
    .line 57
    .line 58
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 59
    .line 60
    new-instance v1, Lv90;

    .line 61
    .line 62
    move-object v5, p0

    .line 63
    move-object v8, p1

    .line 64
    move-wide v2, p2

    .line 65
    move-object v7, p4

    .line 66
    move-object v4, p5

    .line 67
    move-object v6, p6

    .line 68
    invoke-direct/range {v1 .. v8}, Lv90;-><init>(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 69
    .line 70
    .line 71
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 72
    .line 73
    .line 74
    :cond_2
    :goto_0
    return-void
.end method

.method public static synthetic R(Lcom/local/deepseekshell/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->z3(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic R0(Lba0;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->T3(Ljava/util/function/Consumer;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static R1(Landroid/webkit/WebChromeClient$FileChooserParams;)Landroid/content/Intent;
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.category.OPENABLE"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "*/*"

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-virtual {p0}, Landroid/webkit/WebChromeClient$FileChooserParams;->getMode()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    const/4 v1, 0x1

    .line 25
    if-ne p0, v1, :cond_0

    .line 26
    .line 27
    move p0, v1

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 p0, 0x0

    .line 30
    :goto_0
    const-string v2, "android.intent.extra.ALLOW_MULTIPLE"

    .line 31
    .line 32
    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-virtual {p0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method

.method private synthetic R2(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    :try_start_0
    invoke-static {p1, p2}, Lcom/local/deepseekshell/j0;->d(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :catch_0
    move-exception p1

    .line 9
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private synthetic R3(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentPanel:Landroid/app/AlertDialog;

    .line 7
    .line 8
    if-ne p2, p1, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentPanel:Landroid/app/AlertDialog;

    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public static synthetic S(Lcom/local/deepseekshell/MainActivity;[ZLandroid/widget/Button;Landroid/widget/Spinner;Ljava/util/ArrayList;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/HashSet;[ZLjava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p14}, Lcom/local/deepseekshell/MainActivity;->E3([ZLandroid/widget/Button;Landroid/widget/Spinner;Ljava/util/ArrayList;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic S0(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->k2(JLorg/json/JSONObject;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic S2(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 6

    .line 1
    const/4 p4, 0x2

    .line 2
    const/4 v0, 0x0

    .line 3
    if-ge p5, p4, :cond_1

    .line 4
    .line 5
    if-nez p5, :cond_0

    .line 6
    .line 7
    move-object p2, v0

    .line 8
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->Q1(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 13
    .line 14
    .line 15
    move-result-object p4

    .line 16
    const-string p5, "\u5220\u9664\u6b64\u9884\u8bbe\uff1f"

    .line 17
    .line 18
    invoke-virtual {p4, p5}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 19
    .line 20
    .line 21
    move-result-object p4

    .line 22
    const-string p5, "\u4fdd\u5b58\u8bbe\u7f6e\u540e\u5220\u9664\uff0c\u5df2\u6709\u4f1a\u8bdd\u4e0d\u53d7\u5f71\u54cd\u3002"

    .line 23
    .line 24
    invoke-virtual {p4, p5}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 25
    .line 26
    .line 27
    move-result-object p4

    .line 28
    const-string p5, "\u53d6\u6d88"

    .line 29
    .line 30
    invoke-virtual {p4, p5, v0}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 31
    .line 32
    .line 33
    move-result-object p4

    .line 34
    new-instance v0, Lpa0;

    .line 35
    .line 36
    const/4 v5, 0x0

    .line 37
    move-object v1, p0

    .line 38
    move-object v2, p1

    .line 39
    move-object v3, p2

    .line 40
    move-object v4, p3

    .line 41
    invoke-direct/range {v0 .. v5}, Lpa0;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;I)V

    .line 42
    .line 43
    .line 44
    const-string p0, "\u5220\u9664"

    .line 45
    .line 46
    invoke-virtual {p4, p0, v0}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method private synthetic S3(Ljava/util/function/Consumer;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    iget p0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 2
    .line 3
    const/4 p2, 0x1

    .line 4
    if-eq p0, p2, :cond_0

    .line 5
    .line 6
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 7
    .line 8
    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public static synthetic T(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->c3(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic T0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONArray;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->K3(Lorg/json/JSONArray;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic T2(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "shell-core"

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method private static synthetic T3(Ljava/util/function/Consumer;Landroid/view/View;)V
    .locals 0

    .line 1
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic U(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->F3(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic U0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->C3(Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic U2()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->F1(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private static synthetic U3(Ljava/util/function/Consumer;Landroid/view/View;)V
    .locals 0

    .line 1
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic V(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/MainActivity;->Z3(Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic V0(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p3, p0, p1}, Lcom/local/deepseekshell/MainActivity;->p3(Ljava/lang/String;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic V2(JLjava/lang/String;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 17
    .line 18
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 19
    .line 20
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string p2, "ballImageEnabled"

    .line 28
    .line 29
    const/4 p3, 0x1

    .line 30
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->q4()V

    .line 38
    .line 39
    .line 40
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 41
    .line 42
    const-string p2, "\u60ac\u6d6e\u7403\u5df2\u66f4\u65b0"

    .line 43
    .line 44
    const-string p3, "success"

    .line 45
    .line 46
    invoke-virtual {p1, p2, p3}, Lcom/local/deepseekshell/a0;->q(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :catch_0
    const-string p1, "\u60ac\u6d6e\u7403\u8bbe\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    :goto_0
    return-void
.end method

.method private static synthetic V3(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    const/4 p2, 0x0

    .line 4
    goto :goto_0

    .line 5
    :cond_0
    const/16 p2, 0x8

    .line 6
    .line 7
    :goto_0
    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 8
    .line 9
    .line 10
    if-eqz p3, :cond_1

    .line 11
    .line 12
    const-string p0, "\u65b0\u5bc6\u7801\uff08\u81f3\u5c11 15 \u4e2a\u5b57\u7b26\uff09"

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_1
    const-string p0, "\u5bc6\u7801"

    .line 16
    .line 17
    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public static synthetic W(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 1

    .line 1
    move-object v0, p4

    .line 2
    move-object p4, p3

    .line 3
    move-object p3, v0

    .line 4
    move-object v0, p6

    .line 5
    move-object p6, p5

    .line 6
    move-object p5, v0

    .line 7
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->q3(JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/v0;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic W0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->d4(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic W1(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x8

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    move v0, v2

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move v0, v1

    .line 13
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-eqz p0, :cond_1

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_1
    move v1, v2

    .line 24
    :goto_1
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method private synthetic W2(JLjava/lang/String;Landroid/net/Uri;)V
    .locals 6

    .line 1
    :try_start_0
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->ballImages:Lcom/local/deepseekshell/h;

    .line 17
    .line 18
    invoke-virtual {v0, p0, p3, p4}, Lcom/local/deepseekshell/h;->b(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V

    .line 19
    .line 20
    .line 21
    iget-object p4, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 22
    .line 23
    new-instance v0, Lt90;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    const/4 v5, 0x6

    .line 26
    move-object v1, p0

    .line 27
    move-wide v2, p1

    .line 28
    move-object v4, p3

    .line 29
    :try_start_1
    invoke-direct/range {v0 .. v5}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :catch_0
    move-object v1, p0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    return-void

    .line 39
    :catch_1
    :goto_1
    const-string p0, "\u56fe\u7247\u65e0\u6cd5\u8bfb\u53d6\uff0c\u539f\u56fe\u4fdd\u7559"

    .line 40
    .line 41
    invoke-virtual {v1, p0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method private synthetic W3(Landroid/view/View;)V
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->F1(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static synthetic X(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->j3(Ljava/lang/Runnable;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic X0(Lcom/local/deepseekshell/MainActivity;Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Lqa0;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->t3(Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Ljava/lang/Runnable;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic X1(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic X2(JLjava/lang/String;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 17
    .line 18
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 19
    .line 20
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string p2, "backgroundEnabled"

    .line 28
    .line 29
    const/4 p3, 0x1

    .line 30
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->p4()V

    .line 38
    .line 39
    .line 40
    const-string p1, "\u80cc\u666f\u5df2\u66f4\u65b0"

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :catch_0
    const-string p1, "\u80cc\u666f\u8bbe\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic X3(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/View;)V
    .locals 11

    .line 1
    move-object/from16 v7, p5

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {p3}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_0

    .line 28
    .line 29
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    :goto_0
    move-object v3, p1

    .line 42
    goto :goto_1

    .line 43
    :cond_0
    const/4 p1, 0x0

    .line 44
    goto :goto_0

    .line 45
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    const/4 v0, 0x0

    .line 50
    invoke-virtual {v2, v0, p1}, Ljava/lang/String;->codePointCount(II)I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    const-string v4, "[A-Za-z0-9_.-]{3,32}"

    .line 55
    .line 56
    invoke-virtual {v1, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    if-eqz v4, :cond_3

    .line 61
    .line 62
    if-nez v3, :cond_1

    .line 63
    .line 64
    const/16 v4, 0x8

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_1
    const/16 v4, 0xf

    .line 68
    .line 69
    :goto_2
    if-lt p1, v4, :cond_3

    .line 70
    .line 71
    const/16 v4, 0x80

    .line 72
    .line 73
    if-gt p1, v4, :cond_3

    .line 74
    .line 75
    if-eqz v3, :cond_2

    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    if-eqz p1, :cond_2

    .line 82
    .line 83
    goto :goto_3

    .line 84
    :cond_2
    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 85
    .line 86
    const-wide/16 v8, 0x1

    .line 87
    .line 88
    add-long v5, v4, v8

    .line 89
    .line 90
    iput-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 91
    .line 92
    move-object/from16 v8, p6

    .line 93
    .line 94
    invoke-virtual {v8, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 95
    .line 96
    .line 97
    move-object/from16 v9, p7

    .line 98
    .line 99
    invoke-virtual {v9, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 103
    .line 104
    .line 105
    const-string p1, "\u6b63\u5728\u9a8c\u8bc1\u8d26\u53f7\u4e0e\u8bbe\u5907\u2026"

    .line 106
    .line 107
    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    .line 109
    .line 110
    const-string p1, ""

    .line 111
    .line 112
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    .line 114
    .line 115
    const/4 v4, 0x0

    .line 116
    move-object v0, p0

    .line 117
    move-object v10, p3

    .line 118
    invoke-virtual/range {v0 .. v10}, Lcom/local/deepseekshell/MainActivity;->f4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :cond_3
    :goto_3
    if-nez v3, :cond_4

    .line 123
    .line 124
    const-string p0, "\u8bf7\u68c0\u67e5\u8d26\u53f7\u548c\u5bc6\u7801\u683c\u5f0f"

    .line 125
    .line 126
    goto :goto_4

    .line 127
    :cond_4
    const-string p0, "\u65b0\u5bc6\u7801\u81f3\u5c11 15 \u4e2a\u5b57\u7b26\uff0c\u8bf7\u540c\u65f6\u586b\u5199\u9080\u8bf7\u7801"

    .line 128
    .line 129
    :goto_4
    invoke-virtual {v7, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    .line 131
    .line 132
    return-void
.end method

.method public static synthetic Y(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/WebView;Lx31;Landroid/net/Uri;ZLc60;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->e3(Landroid/webkit/WebView;Lx31;Landroid/net/Uri;ZLa60;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic Y0(Lcom/local/deepseekshell/MainActivity;ILjava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->l2(ILjava/lang/String;Ljava/lang/String;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic Y1(Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/Switch;Landroid/widget/Spinner;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    :try_start_0
    const-string p9, "mode"

    .line 2
    invoke-virtual {p5, p9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p9

    const-string p1, "api"

    invoke-virtual {p1, p9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p9

    .line 5
    if-eqz p9, :cond_1

    .line 6
    .line 7
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 8
    .line 9
    .line 10
    move-result-object p9

    .line 11
    invoke-virtual {p9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p9

    .line 15
    invoke-static {p9}, Lcom/local/deepseekshell/u;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 19
    .line 20
    .line 21
    move-result-object p9

    .line 22
    invoke-virtual {p9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p9

    .line 26
    invoke-virtual {p9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p9

    .line 30
    invoke-virtual {p9}, Ljava/lang/String;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result p9

    .line 34
    if-nez p9, :cond_0

    .line 35
    .line 36
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 37
    .line 38
    .line 39
    move-result-object p9

    .line 40
    invoke-virtual {p9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p9

    .line 44
    invoke-virtual {p9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p9

    .line 48
    invoke-virtual {p9}, Ljava/lang/String;->isEmpty()Z

    .line 49
    .line 50
    .line 51
    move-result p9

    .line 52
    if-nez p9, :cond_0

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catch_0
    move-exception p1

    .line 56
    goto :goto_3

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 58
    .line 59
    const-string p2, "\u8bf7\u586b\u5199\u6a21\u578b\u548c API Key"

    .line 60
    .line 61
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p1

    .line 65
    :cond_1
    :goto_0
    const-string p9, "embeddedEngine"

    .line 66
    .line 67
    invoke-virtual {p6}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 68
    .line 69
    .line 70
    move-result p6

    .line 71
    invoke-virtual {p5, p9, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 72
    .line 73
    .line 74
    move-result-object p5

    .line 75
    move-object p1, p5

    .line 92
    const-string p5, "endpoint"

    .line 93
    .line 94
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 95
    .line 96
    .line 97
    move-result-object p2

    .line 98
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    invoke-virtual {p1, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    const-string p2, "model"

    .line 111
    .line 112
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 113
    .line 114
    .line 115
    move-result-object p4

    .line 116
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p4

    .line 120
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p4

    .line 124
    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    const-string p2, "key"

    .line 129
    .line 130
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 131
    .line 132
    .line 133
    move-result-object p3

    .line 134
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p3

    .line 138
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p3

    .line 142
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    const-string p2, "imageMode"

    .line 147
    .line 148
    invoke-virtual {p7}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 149
    .line 150
    .line 151
    move-result p3

    .line 152
    if-nez p3, :cond_3

    .line 153
    .line 154
    const-string p3, "vision"

    .line 155
    .line 156
    goto :goto_2

    .line 157
    :cond_3
    const-string p3, "text"

    .line 158
    .line 159
    :goto_2
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    .line 161
    .line 162
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    const-string p2, "mode"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "api"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    invoke-virtual {p8}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :goto_3
    instance-of p2, p1, Ljava/lang/IllegalArgumentException;

    .line 167
    .line 168
    if-eqz p2, :cond_4

    .line 169
    .line 170
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    goto :goto_4

    .line 175
    :cond_4
    const-string p1, "\u8bbe\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 176
    .line 177
    :goto_4
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    return-void
.end method

.method private synthetic Y2(JLjava/lang/String;Landroid/net/Uri;)V
    .locals 6

    .line 1
    :try_start_0
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->backgrounds:Lcom/local/deepseekshell/h;

    .line 17
    .line 18
    invoke-virtual {v0, p0, p3, p4}, Lcom/local/deepseekshell/h;->b(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V

    .line 19
    .line 20
    .line 21
    iget-object p4, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 22
    .line 23
    new-instance v0, Lt90;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    const/4 v5, 0x0

    .line 26
    move-object v1, p0

    .line 27
    move-wide v2, p1

    .line 28
    move-object v4, p3

    .line 29
    :try_start_1
    invoke-direct/range {v0 .. v5}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :catch_0
    move-object v1, p0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    return-void

    .line 39
    :catch_1
    :goto_1
    const-string p0, "\u56fe\u7247\u65e0\u6cd5\u8bfb\u53d6\u6216\u8fc7\u5927\uff0c\u539f\u80cc\u666f\u4fdd\u7559"

    .line 40
    .line 41
    invoke-virtual {v1, p0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method private static synthetic Y3(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 18
    .line 19
    .line 20
    return-object p1
.end method

.method public static synthetic Z(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->J2(JLjava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic Z0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->p2(Lorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic Z1(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 2
    .line 3
    const-string p2, "backgroundShade"

    .line 4
    .line 5
    const/16 v0, 0x52

    .line 6
    .line 7
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->D4(I)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private synthetic Z2(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/local/deepseekshell/g;->r(Ljava/lang/String;Ljava/lang/String;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    const-string v0, "w"

    .line 12
    .line 13
    invoke-virtual {p2, p3, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    .line 14
    .line 15
    .line 16
    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    if-eqz p2, :cond_0

    .line 18
    .line 19
    :try_start_1
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    .line 21
    .line 22
    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 23
    .line 24
    .line 25
    const-string p1, "\u539f\u59cb\u9644\u4ef6\u5df2\u5bfc\u51fa\uff1b\u5bfc\u51fa\u6587\u4ef6\u4e0d\u518d\u53d7\u5e94\u7528\u52a0\u5bc6\u4fdd\u62a4"

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :catchall_0
    move-exception p1

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    .line 34
    .line 35
    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    .line 36
    .line 37
    .line 38
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 39
    :goto_0
    if-eqz p2, :cond_1

    .line 40
    .line 41
    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :catchall_1
    move-exception p2

    .line 46
    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 47
    .line 48
    .line 49
    :cond_1
    :goto_1
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 50
    :catch_0
    const-string p1, "\u5bfc\u51fa\u5931\u8d25\uff0c\u672c\u673a\u539f\u4ef6\u4ecd\u4fdd\u7559"

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method private synthetic Z3(Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1
    iget-object p1, p1, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_1

    .line 8
    .line 9
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 10
    .line 11
    cmp-long p1, p2, v0

    .line 12
    .line 13
    if-nez p1, :cond_1

    .line 14
    .line 15
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    aget-wide v0, p4, p1

    .line 21
    .line 22
    invoke-virtual {p7}, Ljava/lang/String;->length()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    int-to-long v2, v2

    .line 27
    add-long/2addr v0, v2

    .line 28
    aput-wide v0, p4, p1

    .line 29
    .line 30
    const-wide/32 v2, 0x1800000

    .line 31
    .line 32
    .line 33
    cmp-long p1, v0, v2

    .line 34
    .line 35
    if-gtz p1, :cond_0

    .line 36
    .line 37
    :try_start_0
    const-string v5, "data"

    .line 38
    .line 39
    new-instance p1, Lorg/json/JSONObject;

    .line 40
    .line 41
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 42
    .line 43
    .line 44
    const-string p4, "text"

    .line 45
    .line 46
    invoke-virtual {p1, p4, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    move-object v0, p0

    .line 51
    move-wide v2, p2

    .line 52
    move-object v1, p5

    .line 53
    move-object v4, p6

    .line 54
    invoke-virtual/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :catch_0
    move-exception v0

    .line 59
    move-object p0, v0

    .line 60
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 61
    .line 62
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    throw p1

    .line 66
    :cond_0
    const-string p0, "stream limit"

    .line 67
    .line 68
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_1
    const-string p0, "cancelled"

    .line 73
    .line 74
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/MainActivity;JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->O3(JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->y2(Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a1(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1

    .line 1
    move-object v0, p5

    .line 2
    move-object p5, p2

    .line 3
    move-wide p1, p0

    .line 4
    move-object p0, p3

    .line 5
    move-object p3, v0

    .line 6
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->P3(JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private synthetic a2(JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 17
    .line 18
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 19
    .line 20
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string p2, "backgroundShade"

    .line 28
    .line 29
    invoke-virtual {p4}, Landroid/widget/ProgressBar;->getProgress()I

    .line 30
    .line 31
    .line 32
    move-result p3

    .line 33
    add-int/lit8 p3, p3, 0xf

    .line 34
    .line 35
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    const-string p2, "ballSize"

    .line 40
    .line 41
    invoke-virtual {p5}, Landroid/widget/ProgressBar;->getProgress()I

    .line 42
    .line 43
    .line 44
    move-result p3

    .line 45
    add-int/lit8 p3, p3, 0x28

    .line 46
    .line 47
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    invoke-static {p1, p0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->save(Lorg/json/JSONObject;Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->p4()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p5}, Landroid/widget/ProgressBar;->getProgress()I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    add-int/lit8 p1, p1, 0x28

    .line 62
    .line 63
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J1(I)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p6}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :catch_0
    const-string p1, "\u5916\u89c2\u4fdd\u5b58\u5931\u8d25"

    .line 71
    .line 72
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic a3(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic a4(Lcom/local/deepseekshell/MainActivity$f;J)Z
    .locals 2

    .line 1
    iget-object p1, p1, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_1

    .line 8
    .line 9
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 10
    .line 11
    cmp-long p1, p2, v0

    .line 12
    .line 13
    if-nez p1, :cond_1

    .line 14
    .line 15
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return p0

    .line 22
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 23
    return p0
.end method

.method public static synthetic b(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/local/deepseekshell/MainActivity;->T2(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b0(Lcom/local/deepseekshell/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->u3(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->b2(JLjava/lang/String;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic b2(JLjava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->D1()V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method private synthetic b3(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic b4(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/MainActivity;JLjava/util/ArrayList;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->L3(JLjava/util/ArrayList;Lorg/json/JSONArray;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c0(Lcom/local/deepseekshell/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->v2(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->c2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic c2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iput-object p3, p0, Lcom/local/deepseekshell/MainActivity;->backgroundPickerOwner:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V

    .line 11
    .line 12
    .line 13
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    .line 14
    .line 15
    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    .line 16
    .line 17
    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p2, "android.intent.category.OPENABLE"

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string p2, "image/*"

    .line 27
    .line 28
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    const/4 p2, 0x1

    .line 33
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    const/16 p2, 0xfcb

    .line 38
    .line 39
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :catch_0
    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->backgroundPickerOwner:Ljava/lang/String;

    .line 45
    .line 46
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u56fe\u7247\u9009\u62e9\u5668"

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void
.end method

.method private static synthetic c3(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    invoke-static {p0, p1}, Lcom/local/deepseekshell/ImeInsets;->apply(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v0

    return-object v0
.end method

.method private synthetic c4(Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public static synthetic d(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->z2(Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/MainActivity;->H2(Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d1(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-direct {p2, p0, p1, p3}, Lcom/local/deepseekshell/MainActivity;->o2(JLjava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private synthetic d2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 9
    .line 10
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 11
    .line 12
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string p2, "backgroundEnabled"

    .line 20
    .line 21
    const/4 p5, 0x0

    .line 22
    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 27
    .line 28
    .line 29
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->backgrounds:Lcom/local/deepseekshell/h;

    .line 30
    .line 31
    invoke-virtual {p1, p3}, Lcom/local/deepseekshell/h;->a(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->p4()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :catch_0
    const-string p1, "\u6062\u590d\u80cc\u666f\u5931\u8d25"

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method private synthetic d3(FF)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 9
    .line 10
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const-string v1, "dockX"

    .line 18
    .line 19
    float-to-double v2, p1

    .line 20
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string v0, "dockY"

    .line 25
    .line 26
    float-to-double v1, p2

    .line 27
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_0
    const-string p1, "\u4f4d\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method private synthetic d4(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic e(Lua0;Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->x3(Ljava/lang/Runnable;Landroid/widget/RadioGroup;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e0(Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->i3(Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Z)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->A2(JLjava/lang/String;Z)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private synthetic e2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iput-object p3, p0, Lcom/local/deepseekshell/MainActivity;->ballPickerOwner:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V

    .line 11
    .line 12
    .line 13
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    .line 14
    .line 15
    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    .line 16
    .line 17
    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p2, "android.intent.category.OPENABLE"

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string p2, "image/*"

    .line 27
    .line 28
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    const/4 p2, 0x1

    .line 33
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    const/16 p2, 0xfcc

    .line 38
    .line 39
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :catch_0
    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->ballPickerOwner:Ljava/lang/String;

    .line 45
    .line 46
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u56fe\u7247\u9009\u62e9\u5668"

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void
.end method

.method private e3(Landroid/webkit/WebView;Lx31;Landroid/net/Uri;ZLa60;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    if-eqz p4, :cond_4

    .line 6
    .line 7
    iget-object p4, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 8
    .line 9
    if-ne p1, p4, :cond_4

    .line 10
    .line 11
    invoke-static {p3}, Lcom/local/deepseekshell/MainActivity;->m4(Landroid/net/Uri;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    iget-boolean p3, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 16
    .line 17
    invoke-static {p1, p3}, Lcom/local/deepseekshell/MainActivity;->L4(Ljava/lang/String;Z)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-nez p1, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget p1, p2, Lx31;->b:I

    .line 25
    .line 26
    if-nez p1, :cond_1

    .line 27
    .line 28
    iget-object p1, p2, Lx31;->a:Ljava/lang/String;

    .line 29
    .line 30
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    new-instance p2, Lcom/local/deepseekshell/c0;

    .line 34
    .line 35
    const/4 p3, 0x2

    .line 36
    invoke-direct {p2, p5, p3}, Lcom/local/deepseekshell/c0;-><init>(Ljava/lang/Object;I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->O1(Ljava/lang/String;Lcom/local/deepseekshell/v0;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 44
    .line 45
    new-instance p2, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    const-string p3, "Wrong data accessor type detected. "

    .line 48
    .line 49
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const-string p3, "String"

    .line 53
    .line 54
    if-eqz p1, :cond_3

    .line 55
    .line 56
    const/4 p4, 0x1

    .line 57
    if-eq p1, p4, :cond_2

    .line 58
    .line 59
    const-string p1, "Unknown"

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    const-string p1, "ArrayBuffer"

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_3
    move-object p1, p3

    .line 66
    :goto_0
    const-string p4, " expected, but got "

    .line 67
    .line 68
    invoke-static {p2, p1, p4, p3}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0

    .line 76
    :cond_4
    :goto_1
    return-void
.end method

.method private enterAccount(Lorg/json/JSONObject;)V
    .locals 3

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->currentAccount:Lorg/json/JSONObject;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    iput-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 5
    .line 6
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 12
    .line 13
    const-string v0, "mode"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v0, "api"

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 29
    .line 30
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 31
    .line 32
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 33
    .line 34
    .line 35
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 36
    .line 37
    if-eqz p1, :cond_0

    .line 38
    .line 39
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 40
    .line 41
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 42
    .line 43
    const-wide/32 v1, 0xea60

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 47
    .line 48
    .line 49
    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->w4()V

    .line 50
    .line 51
    .line 52
    iget p1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 53
    .line 54
    if-nez p1, :cond_1

    .line 55
    .line 56
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->G4()V

    .line 57
    .line 58
    .line 59
    :cond_1
    return-void
.end method

.method public static synthetic f(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->i2(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f0(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p8}, Lcom/local/deepseekshell/MainActivity;->F2(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f1(Lcom/local/deepseekshell/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->n2(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic f2(JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 9
    .line 10
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 11
    .line 12
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string p2, "ballImageEnabled"

    .line 20
    .line 21
    const/4 p5, 0x0

    .line 22
    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 27
    .line 28
    .line 29
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->ballImages:Lcom/local/deepseekshell/h;

    .line 30
    .line 31
    invoke-virtual {p1, p3}, Lcom/local/deepseekshell/h;->a(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->q4()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :catch_0
    const-string p1, "\u6062\u590d\u60ac\u6d6e\u7403\u5931\u8d25"

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method private synthetic f3(JLjava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-wide v2, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 7
    .line 8
    cmp-long p1, p1, v2

    .line 9
    .line 10
    if-nez p1, :cond_1

    .line 11
    .line 12
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-eqz p1, :cond_1

    .line 19
    .line 20
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 21
    .line 22
    invoke-virtual {p1, p3, p4}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 27
    .line 28
    invoke-virtual {p0, p3, p4}, Lcom/local/deepseekshell/g;->d(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string p2, "is_image"

    .line 33
    .line 34
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    if-eqz p1, :cond_0

    .line 39
    .line 40
    const-string p1, "image"

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    new-instance p1, Landroid/webkit/WebResourceResponse;

    .line 47
    .line 48
    const/16 p2, 0x3b

    .line 49
    .line 50
    invoke-virtual {p0, p2}, Ljava/lang/String;->indexOf(I)I

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    const/4 p3, 0x5

    .line 55
    invoke-virtual {p0, p3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    new-instance p3, Ljava/io/ByteArrayInputStream;

    .line 60
    .line 61
    const/16 p4, 0x2c

    .line 62
    .line 63
    invoke-virtual {p0, p4}, Ljava/lang/String;->indexOf(I)I

    .line 64
    .line 65
    .line 66
    move-result p4

    .line 67
    add-int/lit8 p4, p4, 0x1

    .line 68
    .line 69
    invoke-virtual {p0, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    const/4 p4, 0x0

    .line 74
    invoke-static {p0, p4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-direct {p3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 79
    .line 80
    .line 81
    invoke-direct {p1, p2, v1, p3}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 82
    .line 83
    .line 84
    return-object p1

    .line 85
    :cond_0
    new-instance p1, Landroid/webkit/WebResourceResponse;

    .line 86
    .line 87
    new-instance p2, Ljava/io/ByteArrayInputStream;

    .line 88
    .line 89
    const-string p3, "text"

    .line 90
    .line 91
    invoke-virtual {p0, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 96
    .line 97
    invoke-virtual {p0, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-direct {p2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 102
    .line 103
    .line 104
    const-string p0, "text/plain"

    .line 105
    .line 106
    const-string p3, "UTF-8"

    .line 107
    .line 108
    invoke-direct {p1, p0, p3, p2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 109
    .line 110
    .line 111
    return-object p1

    .line 112
    :cond_1
    const-string p0, "account changed"

    .line 113
    .line 114
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    return-object v1
.end method

.method public static synthetic g(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;JLjava/lang/String;ZLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p9}, Lcom/local/deepseekshell/MainActivity;->C2(Ljava/lang/String;Lorg/json/JSONObject;JLjava/lang/String;ZLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g0(Lcom/local/deepseekshell/MainActivity;Lba0;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->S3(Ljava/util/function/Consumer;Landroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->x2(JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic g2(JLandroid/widget/SeekBar;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    .line 9
    .line 10
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 11
    .line 12
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string p2, "dockX"

    .line 20
    .line 21
    const/4 p4, 0x1

    .line 22
    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string p2, "dockY"

    .line 27
    .line 28
    const-wide v0, 0x3fd1eb851eb851ecL    # 0.28

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p3}, Landroid/widget/ProgressBar;->getProgress()I

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    add-int/lit8 p1, p1, 0x28

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J1(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :catch_0
    const-string p1, "\u4f4d\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method private synthetic g3()Landroid/view/View;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public static synthetic h(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->G3()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic h0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->B2(JLjava/lang/String;Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic h1(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p0, p1, p3}, Lcom/local/deepseekshell/MainActivity;->m3(JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic h2(Landroid/app/AlertDialog;JLandroid/content/DialogInterface;)V
    .locals 2

    .line 1
    iget-object p4, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p4, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 7
    .line 8
    cmp-long p1, p2, v0

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 13
    .line 14
    const-string p2, "backgroundShade"

    .line 15
    .line 16
    const/16 p3, 0x52

    .line 17
    .line 18
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->D4(I)V

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 26
    .line 27
    const-string p2, "ballSize"

    .line 28
    .line 29
    const/16 p3, 0x30

    .line 30
    .line 31
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J1(I)V

    .line 36
    .line 37
    .line 38
    :cond_0
    return-void
.end method

.method private static synthetic h3(Ljava/util/concurrent/CountDownLatch;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic i(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->m2(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic i0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p13}, Lcom/local/deepseekshell/MainActivity;->D3(Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic i1(Lcom/local/deepseekshell/MainActivity;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    return-wide v0
.end method

.method private synthetic i2(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/local/deepseekshell/g;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string p1, "\u9644\u4ef6\u5df2\u5220\u9664\uff0c\u4e0d\u80fd\u4ece\u672c\u673a\u6062\u590d"

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :catch_0
    move-exception p1

    .line 13
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private static synthetic i3(Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Landroid/webkit/WebStorage;->getInstance()Landroid/webkit/WebStorage;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/webkit/WebStorage;->deleteAllData()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Lw90;

    .line 13
    .line 14
    const/4 v2, 0x1

    .line 15
    invoke-direct {v1, p0, v2}, Lw90;-><init>(Ljava/lang/Object;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :catch_0
    const/4 v0, 0x0

    .line 23
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static synthetic j(Lcom/local/deepseekshell/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->Z1(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic j0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->b4(Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic j1(Lcom/local/deepseekshell/MainActivity;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    return p0
.end method

.method private synthetic j2(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget-object p3, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    new-instance p4, Ls9;

    .line 4
    .line 5
    const/16 v0, 0xa

    .line 6
    .line 7
    invoke-direct {p4, p0, p1, p2, v0}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 8
    .line 9
    .line 10
    invoke-interface {p3, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method private synthetic j3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    .line 4
    .line 5
    .line 6
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public static j4(Lorg/json/JSONObject;)Z
    .locals 3

    .line 1
    const-string v0, "embeddedEngine"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/4 v0, 0x1

    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    return v0

    .line 11
    :cond_0
    :try_start_0
    const-string p0, "WEB_MESSAGE_LISTENER"

    .line 12
    .line 13
    invoke-static {p0}, Lle2;->a(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    const-string v1, "DOCUMENT_START_SCRIPT"

    .line 18
    .line 19
    invoke-static {v1}, Lle2;->a(Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-static {v2, p0, v1}, Lcom/local/deepseekshell/i;->a(ZZZ)Z

    .line 25
    .line 26
    .line 27
    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    return p0

    .line 29
    :catch_0
    return v0
.end method

.method public static synthetic k(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->R2(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic k0(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;[ZLandroid/widget/Button;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p7}, Lcom/local/deepseekshell/MainActivity;->v3(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;[ZLandroid/widget/Button;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic k1(Lcom/local/deepseekshell/MainActivity;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 2
    .line 3
    return p0
.end method

.method private synthetic k2(JLorg/json/JSONObject;Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_3

    .line 6
    .line 7
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto/16 :goto_0

    .line 12
    .line 13
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout;

    .line 14
    .line 15
    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 16
    .line 17
    .line 18
    const/4 p2, 0x1

    .line 19
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 20
    .line 21
    .line 22
    const/16 v0, 0x12

    .line 23
    .line 24
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/16 v2, 0xc

    .line 29
    .line 30
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 43
    .line 44
    .line 45
    const-string v0, "image"

    .line 46
    .line 47
    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-eqz v1, :cond_1

    .line 52
    .line 53
    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p3

    .line 57
    const/16 v0, 0x2c

    .line 58
    .line 59
    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    add-int/2addr v0, p2

    .line 64
    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    const/4 v0, 0x0

    .line 69
    invoke-static {p3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 70
    .line 71
    .line 72
    move-result-object p3

    .line 73
    new-instance v1, Landroid/widget/ImageView;

    .line 74
    .line 75
    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 79
    .line 80
    .line 81
    array-length v2, p3

    .line 82
    invoke-static {p3, v0, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 83
    .line 84
    .line 85
    move-result-object p3

    .line 86
    invoke-virtual {v1, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 90
    .line 91
    .line 92
    :cond_1
    new-instance p3, Landroid/widget/TextView;

    .line 93
    .line 94
    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-eqz v0, :cond_2

    .line 102
    .line 103
    const-string p4, "\u672a\u63d0\u53d6\u5230\u6587\u5b57\uff1b\u89c6\u89c9\u6a21\u578b\u4ecd\u53ef\u8bfb\u53d6\u539f\u56fe\u3002"

    .line 104
    .line 105
    :cond_2
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 112
    .line 113
    .line 114
    new-instance p2, Landroid/widget/ScrollView;

    .line 115
    .line 116
    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 120
    .line 121
    .line 122
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    const-string p1, "\u672c\u673a\u9884\u89c8"

    .line 127
    .line 128
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    const-string p1, "\u5173\u95ed"

    .line 137
    .line 138
    const/4 p2, 0x0

    .line 139
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 144
    .line 145
    .line 146
    :cond_3
    :goto_0
    return-void
.end method

.method private synthetic k3()V
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/a0;->l(Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public static synthetic l(Ljava/util/concurrent/CountDownLatch;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->h3(Ljava/util/concurrent/CountDownLatch;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic l0(Lcom/local/deepseekshell/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->W3(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic l1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/g;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic l2(ILjava/lang/String;Ljava/lang/String;J)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-ne p1, v1, :cond_0

    .line 5
    .line 6
    :try_start_0
    invoke-virtual {v0, p2, p3}, Lcom/local/deepseekshell/g;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const-string p1, "\u5df2\u5f00\u59cb\u91cd\u65b0\u89e3\u6790\uff0c\u8bf7\u7a0d\u540e\u67e5\u770b\u72b6\u6001"

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :catch_0
    move-exception v0

    .line 16
    move-object p1, v0

    .line 17
    move-object v1, p0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    :try_start_1
    invoke-virtual {v0, p2, p3}, Lcom/local/deepseekshell/g;->d(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    const-string p1, "text"

    .line 24
    .line 25
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 30
    .line 31
    new-instance v0, Lr90;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 32
    .line 33
    move-object v1, p0

    .line 34
    move-wide v2, p4

    .line 35
    :try_start_2
    invoke-direct/range {v0 .. v5}, Lr90;-><init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :catch_1
    move-exception v0

    .line 43
    :goto_0
    move-object p1, v0

    .line 44
    goto :goto_1

    .line 45
    :catch_2
    move-exception v0

    .line 46
    move-object v1, p0

    .line 47
    goto :goto_0

    .line 48
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {v1, p0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method private synthetic l3(JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 21
    .line 22
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 26
    .line 27
    const/4 p2, 0x0

    .line 28
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 29
    .line 30
    .line 31
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaperShade:Landroid/view/View;

    .line 32
    .line 33
    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    :goto_0
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->recycle()V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public static synthetic m(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p10}, Lcom/local/deepseekshell/MainActivity;->Q2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic m0(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->M2(JLorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic m1(Lcom/local/deepseekshell/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic m2(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 7

    .line 1
    const/4 p4, 0x1

    .line 2
    if-ne p5, p4, :cond_0

    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->exportAttachmentId:Ljava/lang/String;

    .line 5
    .line 6
    new-instance p1, Landroid/content/Intent;

    .line 7
    .line 8
    const-string p3, "android.intent.action.CREATE_DOCUMENT"

    .line 9
    .line 10
    invoke-direct {p1, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string p3, "mime"

    .line 14
    .line 15
    const-string p4, "application/octet-stream"

    .line 16
    .line 17
    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p3

    .line 21
    invoke-virtual {p1, p3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-string p3, "file_name"

    .line 26
    .line 27
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    const-string p3, "android.intent.extra.TITLE"

    .line 32
    .line 33
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    const-string p2, "android.intent.category.OPENABLE"

    .line 38
    .line 39
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 40
    .line 41
    .line 42
    const/16 p2, 0xfca

    .line 43
    .line 44
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_0
    const/4 p2, 0x3

    .line 49
    if-ne p5, p2, :cond_1

    .line 50
    .line 51
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    const-string p4, "\u5220\u9664\u9644\u4ef6\uff1f"

    .line 56
    .line 57
    invoke-virtual {p2, p4}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    const-string p4, "\u5220\u9664\u540e\u65e0\u6cd5\u518d\u6b21\u53d1\u9001\u6b64\u6587\u4ef6\uff0c\u4e14\u4e0d\u80fd\u64a4\u56de\u5df2\u53d1\u9001\u7684\u5185\u5bb9\u3002"

    .line 62
    .line 63
    invoke-virtual {p2, p4}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    const-string p4, "\u53d6\u6d88"

    .line 68
    .line 69
    const/4 p5, 0x0

    .line 70
    invoke-virtual {p2, p4, p5}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    new-instance p4, Lha0;

    .line 75
    .line 76
    invoke-direct {p4, p0, p3, p1}, Lha0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    const-string p0, "\u5220\u9664"

    .line 80
    .line 81
    invoke-virtual {p2, p0, p4}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_1
    iget-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 90
    .line 91
    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 92
    .line 93
    new-instance v0, Lia0;

    .line 94
    .line 95
    move-object v1, p0

    .line 96
    move-object v4, p1

    .line 97
    move-object v3, p3

    .line 98
    move v2, p5

    .line 99
    invoke-direct/range {v0 .. v6}, Lia0;-><init>(Lcom/local/deepseekshell/MainActivity;ILjava/lang/String;Ljava/lang/String;J)V

    .line 100
    .line 101
    .line 102
    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 103
    .line 104
    .line 105
    return-void
.end method

.method private synthetic m3(JLjava/lang/String;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 21
    .line 22
    const/4 p2, 0x0

    .line 23
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 24
    .line 25
    .line 26
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 27
    .line 28
    const/16 p2, 0x8

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaperShade:Landroid/view/View;

    .line 34
    .line 35
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    .line 38
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 39
    .line 40
    invoke-static {p1}, Lcom/local/deepseekshell/j;->e(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    const-string p2, "backgroundEnabled"

    .line 45
    .line 46
    const/4 p3, 0x0

    .line 47
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->x1(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .line 53
    .line 54
    :catch_0
    const-string p1, "\u80cc\u666f\u8bfb\u53d6\u5931\u8d25\uff0c\u5df2\u4f7f\u7528\u9ed8\u8ba4\u663e\u793a"

    .line 55
    .line 56
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    :cond_1
    :goto_0
    return-void
.end method

.method public static m4(Landroid/net/Uri;)Ljava/lang/String;
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, -0x1

    .line 6
    if-eq v0, v1, :cond_2

    .line 7
    .line 8
    const/16 v1, 0x1bb

    .line 9
    .line 10
    if-ne v0, v1, :cond_0

    .line 11
    .line 12
    const-string v1, "https"

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_2

    .line 23
    .line 24
    :cond_0
    const/16 v1, 0x50

    .line 25
    .line 26
    if-ne v0, v1, :cond_1

    .line 27
    .line 28
    const-string v1, "http"

    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    const/4 v1, 0x0

    .line 42
    goto :goto_1

    .line 43
    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 44
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v3, "://"

    .line 57
    .line 58
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    if-eqz v1, :cond_3

    .line 69
    .line 70
    const-string p0, ""

    .line 71
    .line 72
    goto :goto_2

    .line 73
    :cond_3
    const-string p0, ":"

    .line 74
    .line 75
    invoke-static {v0, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    :goto_2
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    return-object p0
.end method

.method public static synthetic n(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->Z2(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic n0(Lba0;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->U3(Ljava/util/function/Consumer;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic n1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/a0;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic n2(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method private synthetic n3(Ljava/lang/String;J)V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->backgrounds:Lcom/local/deepseekshell/h;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/h;->d(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 4
    .line 5
    .line 6
    move-result-object v5

    .line 7
    if-eqz v5, :cond_0

    .line 8
    .line 9
    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 10
    .line 11
    new-instance v0, Lga0;

    .line 12
    .line 13
    const/4 v6, 0x0

    .line 14
    move-object v1, p0

    .line 15
    move-object v4, p1

    .line 16
    move-wide v2, p2

    .line 17
    invoke-direct/range {v0 .. v6}, Lga0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 25
    .line 26
    const-string v2, "Missing background"

    .line 27
    .line 28
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    :catch_0
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 33
    .line 34
    new-instance v0, Lt90;

    .line 35
    .line 36
    const/4 v5, 0x2

    .line 37
    move-object v1, p0

    .line 38
    move-object v4, p1

    .line 39
    move-wide v2, p2

    .line 40
    invoke-direct/range {v0 .. v5}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public static synthetic o(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->U2()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic o0(Ls9;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->X1(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic o1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/e0;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic o2(JLjava/lang/String;)Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 6
    .line 7
    cmp-long p1, p1, v0

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-eqz p0, :cond_0

    .line 18
    .line 19
    const/4 p0, 0x1

    .line 20
    return p0

    .line 21
    :cond_0
    const/4 p0, 0x0

    .line 22
    return p0
.end method

.method private synthetic o3(JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->ballGeneration:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 21
    .line 22
    invoke-virtual {p0, p4}, Lcom/local/deepseekshell/a0;->t(Landroid/graphics/Bitmap;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_1
    :goto_0
    if-eqz p4, :cond_2

    .line 27
    .line 28
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->recycle()V

    .line 29
    .line 30
    .line 31
    :cond_2
    return-void
.end method

.method public static synthetic p(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->s3(Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic p0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->w2(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic p1(Lcom/local/deepseekshell/MainActivity;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    return-wide v0
.end method

.method private synthetic p2(Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/j;->e(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "bubbleColors"

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->x1(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    .line 16
    :catch_0
    return-void
.end method

.method private synthetic p3(Ljava/lang/String;J)V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->ballImages:Lcom/local/deepseekshell/h;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/h;->d(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 4
    .line 5
    .line 6
    move-result-object v6

    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 8
    .line 9
    new-instance v1, Lga0;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    const/4 v7, 0x1

    .line 12
    move-object v2, p0

    .line 13
    move-object v5, p1

    .line 14
    move-wide v3, p2

    .line 15
    :try_start_1
    invoke-direct/range {v1 .. v7}, Lga0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :catch_0
    move-object v2, p0

    .line 23
    :catch_1
    const-string p0, "\u60ac\u6d6e\u7403\u56fe\u7247\u8bfb\u53d6\u5931\u8d25"

    .line 24
    .line 25
    invoke-virtual {v2, p0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method private prepareAccount(Lorg/json/JSONObject;)V
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "deepseek-shell-offline-v1\n"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "id"

    .line 9
    .line 10
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-static {p1}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const/16 v0, 0x28

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 33
    .line 34
    const-string v2, "legacy-owner"

    .line 35
    .line 36
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    const-string v3, "scope"

    .line 41
    .line 42
    if-nez v0, :cond_0

    .line 43
    .line 44
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 45
    .line 46
    new-instance v4, Lorg/json/JSONObject;

    .line 47
    .line 48
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v4, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    invoke-virtual {v0, v2, v4}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 63
    .line 64
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    .line 69
    .line 70
    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_2

    .line 82
    .line 83
    const-string v0, "api-sessions"

    .line 84
    .line 85
    const-string v2, "official-retention"

    .line 86
    .line 87
    const-string v3, "config"

    .line 88
    .line 89
    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    :goto_0
    const/4 v2, 0x3

    .line 94
    if-ge v1, v2, :cond_2

    .line 95
    .line 96
    aget-object v2, v0, v1

    .line 97
    .line 98
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 99
    .line 100
    new-instance v4, Ljava/lang/StringBuilder;

    .line 101
    .line 102
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string v5, "-"

    .line 109
    .line 110
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v4

    .line 120
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    if-nez v3, :cond_1

    .line 125
    .line 126
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 127
    .line 128
    invoke-virtual {v3, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    if-eqz v3, :cond_1

    .line 133
    .line 134
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 135
    .line 136
    new-instance v6, Ljava/lang/StringBuilder;

    .line 137
    .line 138
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    invoke-virtual {v4, v2, v3}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 158
    .line 159
    goto :goto_0

    .line 160
    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 161
    .line 162
    const-string v1, "config-"

    .line 163
    .line 164
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    if-nez v0, :cond_3

    .line 173
    .line 174
    invoke-static {}, Lcom/local/deepseekshell/MainActivity;->M1()Lorg/json/JSONObject;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    goto :goto_1

    .line 179
    :cond_3
    new-instance v2, Lorg/json/JSONObject;

    .line 180
    .line 181
    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    move-object v0, v2

    .line 185
    :goto_1
    invoke-static {v0}, Lcom/local/deepseekshell/d1;->c(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 190
    .line 191
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v3

    .line 199
    invoke-virtual {v2, v1, v3}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 203
    .line 204
    const-string v2, "web-owner"

    .line 205
    .line 206
    invoke-virtual {v1, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    const-string v3, "webview-reset-pending"

    .line 211
    .line 212
    if-eqz v1, :cond_4

    .line 213
    .line 214
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    move-result v1

    .line 218
    if-eqz v1, :cond_5

    .line 219
    .line 220
    :cond_4
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 221
    .line 222
    invoke-virtual {v1, v3}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v1

    .line 226
    if-eqz v1, :cond_9

    .line 227
    .line 228
    :cond_5
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    .line 229
    .line 230
    const/4 v4, 0x1

    .line 231
    invoke-direct {v1, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 232
    .line 233
    .line 234
    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 235
    .line 236
    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 237
    .line 238
    .line 239
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 240
    .line 241
    new-instance v6, Ll7;

    .line 242
    .line 243
    const/16 v7, 0xe

    .line 244
    .line 245
    invoke-direct {v6, v7, v1, v5}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 249
    .line 250
    .line 251
    const-wide/16 v6, 0xa

    .line 252
    .line 253
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 254
    .line 255
    invoke-virtual {v1, v6, v7, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 256
    .line 257
    .line 258
    move-result v1

    .line 259
    const-string v4, "\u5b98\u7f51\u767b\u5f55\u9694\u79bb\u5c1a\u672a\u5b8c\u6210\uff0c\u8bf7\u91cd\u8bd5"

    .line 260
    .line 261
    if-eqz v1, :cond_8

    .line 262
    .line 263
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 264
    .line 265
    .line 266
    move-result v1

    .line 267
    iget-object v5, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 268
    .line 269
    if-eqz v1, :cond_6

    .line 270
    .line 271
    invoke-virtual {v5, v3}, Lcom/local/deepseekshell/n1;->a(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    goto :goto_2

    .line 275
    :cond_6
    const-string v1, "1"

    .line 276
    .line 277
    invoke-virtual {v5, v3, v1}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->j4(Lorg/json/JSONObject;)Z

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    if-eqz v1, :cond_7

    .line 285
    .line 286
    goto :goto_2

    .line 287
    :cond_7
    invoke-static {v4}, Lky0;->g(Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    return-void

    .line 291
    :cond_8
    invoke-static {v4}, Lky0;->g(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    return-void

    .line 295
    :cond_9
    :goto_2
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsent:Lcom/local/deepseekshell/r;

    .line 296
    .line 297
    invoke-virtual {v1, p1}, Lcom/local/deepseekshell/r;->a(Ljava/lang/String;)I

    .line 298
    .line 299
    .line 300
    move-result v1

    .line 301
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 302
    .line 303
    invoke-virtual {v3, v2, p1}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    .line 305
    .line 306
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 307
    .line 308
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 309
    .line 310
    iput v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 311
    .line 312
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 313
    .line 314
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/g;->u(Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    return-void
.end method

.method public static synthetic q(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p3, p0, p1}, Lcom/local/deepseekshell/MainActivity;->I2(Ljava/lang/String;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic q0(Lcom/local/deepseekshell/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->b3(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic q1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic q2(Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v1, "bubbleColors"

    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 22
    .line 23
    invoke-static {p1}, Lcom/local/deepseekshell/j;->e(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->x1(Lorg/json/JSONObject;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method private synthetic q3(JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/v0;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    :try_start_0
    const-string p0, "id"

    .line 15
    .line 16
    invoke-virtual {p3, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string p1, "type"

    .line 21
    .line 22
    invoke-virtual {p0, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-interface {p6, p0}, Lcom/local/deepseekshell/v0;->postMessage(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .line 31
    .line 32
    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic r(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->l3(JLjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic r0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/content/DialogInterface;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MainActivity;->h2(Landroid/app/AlertDialog;JLandroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic r1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/g1;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->rendererAssets:Lcom/local/deepseekshell/g1;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic r2()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/j;->e(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->x1(Lorg/json/JSONObject;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private synthetic r3(JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/Set;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 7

    move-object/from16 v0, p10

    .line 1
    const-string v1, "embeddedEngine"

    const-string v2, "mode"

    :try_start_0
    iget-wide v3, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    cmp-long p1, p1, v3

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    if-eqz p1, :cond_9

    .line 2
    invoke-virtual {p4}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    # The first row is the explicit empty choice.  Keep the semantic value
    # empty even if an adapter supplies a display-only placeholder string.
    if-nez p1, :prompt_id_position_ready

    const-string p4, ""

    :prompt_id_position_ready

    .line 3
    invoke-virtual {p7}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v3

    invoke-static {p2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4
    invoke-virtual/range {p9 .. p9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    invoke-static {v4, p4, v3}, Lcom/local/deepseekshell/PromptSelectionBinding;->hasSelection(ZLjava/lang/String;Ljava/lang/String;)Z
    move-result v4

    if-nez v4, :prompt_selection_ready

    const-string v3, ""
    const-string p4, ""

    const/4 v4, 0x0

    invoke-virtual {p8, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :prompt_selection_ready
    invoke-virtual {p8}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual/range {p9 .. p9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :local_prompt_lookup

    const-string p4, ""

    goto :cond_3

    :local_prompt_lookup
    invoke-static {v0, v3}, Lcom/local/deepseekshell/j0;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u8bf7\u9009\u62e9\u672c\u5730\u9884\u8bbe"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_5

    :cond_1
    invoke-static {p4}, Lcom/local/deepseekshell/d1;->h(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    aget-boolean v4, p11, p2

    if-eqz v4, :cond_3

    move-object/from16 v4, p12

    invoke-interface {v4, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u8bf7\u9009\u62e9\u53ef\u7528\u7684\u670d\u52a1\u5668\u63d0\u793a\u8bcd"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 5
    :cond_3
    :goto_0
    const-string v4, "promptEnabled"

    invoke-virtual {p8}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "promptSource"

    invoke-virtual/range {p9 .. p9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v6

    invoke-virtual {p8}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p2

    if-eqz p2, :prompt_source_none

    if-nez v6, :prompt_source_ready

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :prompt_source_ready

    const-string v6, "none"

    goto :goto_1

    :prompt_source_ready

    if-eqz v6, :cond_4

    const-string v6, "local-preset"

    goto :goto_1

    :cond_4
    const-string v6, "server"

    goto :goto_1

    :prompt_source_none
    const-string v6, "none"

    :goto_1
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "localPromptId"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "promptId"

    invoke-virtual {v3, v4, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    const-string v3, "promptTitle"

    move-object/from16 v4, p13

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p4, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p4, "retention"

    invoke-virtual/range {p14 .. p14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v3

    invoke-virtual {p1, p4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const/4 p2, 0x0

    .line 6
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p4, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-virtual {p4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p4, 0x1

    if-eqz p1, :cond_6

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eq p1, v1, :cond_5

    goto :goto_2

    :cond_5
    move p1, p2

    goto :goto_3

    :cond_6
    :goto_2
    move p1, p4

    :goto_3
    const-string v1, "endpoint"

    const-string v3, "model"

    const-string v4, "key"

    filled-new-array {v1, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    :goto_4
    const/4 v3, 0x3

    if-ge p2, v3, :cond_7

    aget-object v3, v1, p2

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, p4

    or-int/2addr p1, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    .line 7
    :cond_7
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;
    invoke-static {v1, v0}, Lcom/local/deepseekshell/PromptTurnState;->prepareSave(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    iget-object p2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "config-"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-virtual/range {p15 .. p15}, Landroid/app/Dialog;->dismiss()V

    if-eqz p1, :cond_8

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "api"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    return-void

    :cond_8
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->r4()V

    return-void

    .line 8
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u8d26\u53f7\u5df2\u5207\u6362\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u8bbe\u7f6e"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    :goto_5
    instance-of p2, p1, Ljava/lang/IllegalArgumentException;

    if-eqz p2, :cond_a

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_a
    const-string p1, "\u8bbe\u7f6e\u4fdd\u5b58\u5931\u8d25\uff0c\u539f\u914d\u7f6e\u4fdd\u7559"

    :goto_6
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic s(Lcom/local/deepseekshell/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MainActivity;->y3(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic s0(Lcom/local/deepseekshell/MainActivity;J)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->K2(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic s1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic s2(JZLorg/json/JSONObject;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_3

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    if-nez p3, :cond_2

    .line 15
    .line 16
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 17
    .line 18
    if-nez p1, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    iput-object p4, p0, Lcom/local/deepseekshell/MainActivity;->currentAccount:Lorg/json/JSONObject;

    .line 22
    .line 23
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 24
    .line 25
    if-eqz p1, :cond_3

    .line 26
    .line 27
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 28
    .line 29
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 30
    .line 31
    const-wide/32 p2, 0xea60

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_2
    :goto_0
    invoke-direct {p0, p4}, Lcom/local/deepseekshell/MainActivity;->enterAccount(Lorg/json/JSONObject;)V

    .line 39
    .line 40
    .line 41
    :cond_3
    :goto_1
    return-void
.end method

.method private synthetic s3(Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V
    .locals 5

    .line 1
    :try_start_0
    invoke-static {p1}, Lcom/local/deepseekshell/j0;->b(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "localPromptId"

    .line 6
    .line 7
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    .line 15
    .line 16
    .line 17
    const-string v1, ""

    .line 18
    .line 19
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_0

    .line 27
    .line 28
    const-string v1, "\u6682\u65e0\u9884\u8bbe\uff0c\u8bf7\u70b9\u7ba1\u7406"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const-string v1, "\u7a7a"

    .line 32
    .line 33
    :goto_0
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    const/4 v1, 0x0

    .line 37
    move v2, v1

    .line 38
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-ge v2, v3, :cond_1

    .line 43
    .line 44
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    const-string v4, "id"

    .line 49
    .line 50
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    const-string v4, "title"

    .line 58
    .line 59
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    add-int/lit8 v2, v2, 0x1

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_1
    invoke-virtual {p4}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    invoke-virtual {p5, p1}, Landroid/widget/AdapterView;->setSelection(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :catch_0
    const-string p1, "\u672c\u5730\u9884\u8bbe\u8bfb\u53d6\u5931\u8d25"

    .line 85
    .line 86
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    return-void
.end method

.method public static synthetic t(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->t2(JLjava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic t0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p8}, Lcom/local/deepseekshell/MainActivity;->G2(JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic t1(Lcom/local/deepseekshell/MainActivity;J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    return-void
.end method

.method private synthetic t2(JLjava/lang/Exception;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method private synthetic t3(Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/4 p5, 0x0

    .line 6
    invoke-static {p5, p2}, Ljava/lang/Math;->max(II)I

    .line 7
    .line 8
    .line 9
    move-result p2

    .line 10
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Ljava/lang/String;

    .line 15
    .line 16
    const-string p2, "localPromptId"

    .line 17
    .line 18
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p3, p1, p4}, Lcom/local/deepseekshell/MainActivity;->g4(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :catch_0
    const-string p1, "\u9884\u8bbe\u9009\u62e9\u5931\u8d25"

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public static synthetic u(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p0, p1, p3}, Lcom/local/deepseekshell/MainActivity;->V2(JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic u0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/MainActivity;->S2(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic u1(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/ValueCallback;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 2
    .line 3
    return-void
.end method

.method private synthetic u2(ZJ)V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/local/deepseekshell/c;->c()Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v5

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catch_0
    move-exception v0

    .line 15
    move-object v4, v0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :goto_0
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MainActivity;->prepareAccount(Lorg/json/JSONObject;)V

    .line 18
    .line 19
    .line 20
    :cond_1
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 21
    .line 22
    new-instance v0, Lm90;

    .line 23
    .line 24
    move-object v1, p0

    .line 25
    move v4, p1

    .line 26
    move-wide v2, p2

    .line 27
    invoke-direct/range {v0 .. v5}, Lm90;-><init>(Lcom/local/deepseekshell/MainActivity;JZLorg/json/JSONObject;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :goto_1
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 35
    .line 36
    new-instance v0, Ln90;

    .line 37
    .line 38
    const/4 v5, 0x0

    .line 39
    move-object v1, p0

    .line 40
    move-wide v2, p2

    .line 41
    invoke-direct/range {v0 .. v5}, Ln90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;I)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method private synthetic u3(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->G4()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic v(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p10}, Lcom/local/deepseekshell/MainActivity;->N2(JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic v0(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->k3()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic v2(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->r4()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic v3(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;[ZLandroid/widget/Button;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x8

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    move v0, v2

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move v0, v1

    .line 13
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p3}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-eqz p0, :cond_1

    .line 21
    .line 22
    move p0, v2

    .line 23
    goto :goto_1

    .line 24
    :cond_1
    move p0, v1

    .line 25
    :goto_1
    invoke-virtual {p2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p5}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    if-eqz p0, :cond_2

    .line 33
    .line 34
    move v1, v2

    .line 35
    :cond_2
    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-eqz p0, :cond_3

    .line 43
    .line 44
    invoke-virtual {p3}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    if-eqz p0, :cond_3

    .line 49
    .line 50
    aget-boolean p0, p6, v2

    .line 51
    .line 52
    if-nez p0, :cond_3

    .line 53
    .line 54
    invoke-virtual {p7}, Landroid/view/View;->performClick()Z

    .line 55
    .line 56
    .line 57
    :cond_3
    return-void
.end method

.method public static synthetic w(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/HashSet;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p16}, Lcom/local/deepseekshell/MainActivity;->r3(JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/Set;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic w0(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->V3(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CompoundButton;Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic w2(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->U1()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const-string v0, "true"

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-nez p1, :cond_2

    .line 19
    .line 20
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    if-nez p1, :cond_1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    const-string v0, "\u5237\u65b0\u9875\u9762\uff1f"

    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    const-string v0, "\u5c1a\u672a\u53d1\u9001\u7684\u8f93\u5165\u548c\u9644\u4ef6\u53ef\u80fd\u88ab\u6e05\u7a7a\u3002"

    .line 40
    .line 41
    invoke-virtual {p1, v0}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    const-string v0, "\u53d6\u6d88"

    .line 46
    .line 47
    const/4 v1, 0x0

    .line 48
    invoke-virtual {p1, v0, v1}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    new-instance v0, Lna0;

    .line 53
    .line 54
    const/4 v1, 0x3

    .line 55
    invoke-direct {v0, p0, v1}, Lna0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 56
    .line 57
    .line 58
    const-string p0, "\u5237\u65b0"

    .line 59
    .line 60
    invoke-virtual {p1, p0, v0}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :cond_2
    :goto_0
    const-string p1, "\u8bf7\u5148\u505c\u6b62\u751f\u6210"

    .line 69
    .line 70
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    :cond_3
    :goto_1
    return-void
.end method

.method private static synthetic w3(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic x(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->P2(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic x0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/MainActivity;->a2(JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic x2(JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 6

    return-void

    .line 1
    :try_start_0
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageOutbox:Lcom/local/deepseekshell/m1;

    .line 21
    .line 22
    invoke-virtual {v0, p3, p4}, Lcom/local/deepseekshell/m1;->c(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 23
    .line 24
    .line 25
    move-object v1, p5

    .line 26
    :try_start_1
    const-string p5, "result"

    .line 27
    .line 28
    new-instance p3, Lorg/json/JSONObject;

    .line 29
    .line 30
    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 31
    .line 32
    .line 33
    const-string p4, "queued"

    .line 34
    .line 35
    const/4 v0, 0x1

    .line 36
    invoke-virtual {p3, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 37
    .line 38
    .line 39
    move-result-object p3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 40
    move-object p4, p6

    .line 41
    move-object p6, p3

    .line 42
    move-wide p2, p1

    .line 43
    move-object p1, v1

    .line 44
    :try_start_2
    invoke-virtual/range {p0 .. p6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 45
    .line 46
    .line 47
    move-object v1, p1

    .line 48
    :try_start_3
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 49
    .line 50
    new-instance p5, Laa0;

    .line 51
    .line 52
    const/4 p6, 0x5

    .line 53
    invoke-direct {p5, p0, p6}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :catch_0
    move-object v1, p1

    .line 61
    goto :goto_2

    .line 62
    :catch_1
    move-wide p2, p1

    .line 63
    :goto_0
    move-object p4, p6

    .line 64
    goto :goto_2

    .line 65
    :catch_2
    move-wide p2, p1

    .line 66
    move-object v1, p5

    .line 67
    goto :goto_0

    .line 68
    :cond_1
    :goto_1
    return-void

    .line 69
    :catch_3
    :goto_2
    const-string v5, "\u7edf\u8ba1\u6682\u672a\u4fdd\u5b58"

    .line 70
    .line 71
    move-object v0, p0

    .line 72
    move-wide v2, p2

    .line 73
    move-object v4, p4

    .line 74
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method private static synthetic x3(Ljava/lang/Runnable;Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic y(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p2, p0, p1, p3}, Lcom/local/deepseekshell/MainActivity;->X2(JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic y0(Lcom/local/deepseekshell/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->a3(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic y2(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->e4(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private synthetic y3(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->E4()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic z(Lua0;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->w3(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic z0(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/MainActivity;->a4(Lcom/local/deepseekshell/MainActivity$f;J)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private synthetic z2(Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/local/deepseekshell/c;->c()Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    const-string v6, "result"

    .line 7
    .line 8
    new-instance v7, Lorg/json/JSONObject;

    .line 9
    .line 10
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 11
    .line 12
    .line 13
    move-object v1, p0

    .line 14
    move-object v2, p1

    .line 15
    move-wide v3, p2

    .line 16
    move-object v5, p4

    .line 17
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :catch_0
    move-exception v0

    .line 22
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v6

    .line 26
    move-object v1, p0

    .line 27
    move-object v2, p1

    .line 28
    move-wide v3, p2

    .line 29
    move-object v5, p4

    .line 30
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 34
    .line 35
    new-instance v3, Lbb0;

    .line 36
    .line 37
    const/4 v4, 0x1

    .line 38
    invoke-direct {v3, p0, v0, v4}, Lbb0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Exception;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method private synthetic z3(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->F4()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1
    new-instance v0, Landroid/widget/TextView;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    .line 8
    .line 9
    const/high16 p2, 0x41400000    # 12.0f

    .line 10
    .line 11
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 12
    .line 13
    .line 14
    const p2, -0xa69887

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 18
    .line 19
    .line 20
    const/4 p2, 0x4

    .line 21
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    const/16 v1, 0xc

    .line 26
    .line 27
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1, p2, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method

.method public enterOnboardingOfficialMode()V
    .locals 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->api:Z
    if-eqz v0, :done
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V
    :done
    return-void
.end method

.method public probeOnboardingGeckoLogin(Landroid/webkit/ValueCallback;)V
    .locals 3
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->api:Z
    if-nez v0, :no_bridge
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;
    if-eqz v0, :no_bridge
    const-string v1, "onboarding-login-status"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2, p1}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    return-void

    :no_bridge
    const/4 v0, 0x0
    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V
    return-void
.end method

.method public B1(Landroid/webkit/ValueCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string p0, "busy"

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, p0, v1, p1}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 17
    .line 18
    const-string v0, "Boolean(window.__shellAdapter?.status().active || window.__shellOfficialBusy?.())"

    .line 19
    .line 20
    invoke-virtual {p0, v0, p1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    const-string p0, "true"

    .line 25
    .line 26
    invoke-interface {p1, p0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Landroid/widget/TextView;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    .line 8
    .line 9
    const/high16 p2, 0x41600000    # 14.0f

    .line 10
    .line 11
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 12
    .line 13
    .line 14
    const p2, -0xbaa995

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 18
    .line 19
    .line 20
    const/16 p2, 0xc

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 23
    .line 24
    .line 25
    move-result p2

    .line 26
    const/4 v1, 0x4

    .line 27
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1, p2, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public C1(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "\u9875\u9762\u6682\u672a\u5c31\u7eea"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string v0, "\u5173\u95ed"

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-virtual {p1, v0, v1}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    new-instance v0, Lna0;

    .line 34
    .line 35
    const/4 v1, 0x0

    .line 36
    invoke-direct {v0, p0, v1}, Lna0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 37
    .line 38
    .line 39
    const-string p0, "\u91cd\u65b0\u6253\u5f00"

    .line 40
    .line 41
    invoke-virtual {p1, p0, v0}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 46
    .line 47
    .line 48
    :cond_1
    :goto_0
    return-void
.end method

.method public C4(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Switch;
    .locals 1

    .line 1
    new-instance v0, Landroid/widget/Switch;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 10
    .line 11
    .line 12
    const/high16 p2, 0x41800000    # 16.0f

    .line 13
    .line 14
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 15
    .line 16
    .line 17
    const/16 p2, 0x30

    .line 18
    .line 19
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 27
    .line 28
    .line 29
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    .line 30
    .line 31
    const/4 p2, -0x1

    .line 32
    const/4 p3, -0x2

    .line 33
    invoke-direct {p0, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 37
    .line 38
    .line 39
    return-object v0
.end method

.method public D1()V
    .locals 10

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 7
    .line 8
    iget-wide v1, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 9
    .line 10
    new-instance v3, Lcom/local/deepseekshell/o;

    .line 11
    .line 12
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 13
    .line 14
    const-string v5, "bubbleColors"

    .line 15
    .line 16
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v5

    .line 20
    new-instance v6, Lla0;

    .line 21
    .line 22
    invoke-direct {v6, v1, v2, p0, v0}, Lla0;-><init>(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    new-instance v7, Lma0;

    .line 26
    .line 27
    invoke-direct {v7, p0}, Lma0;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 28
    .line 29
    .line 30
    new-instance v8, Lcom/local/deepseekshell/k0;

    .line 31
    .line 32
    invoke-direct {v8, p0}, Lcom/local/deepseekshell/k0;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 33
    .line 34
    .line 35
    new-instance v9, Laa0;

    .line 36
    .line 37
    const/4 v0, 0x3

    .line 38
    invoke-direct {v9, p0, v0}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 39
    .line 40
    .line 41
    move-object v4, p0

    .line 42
    invoke-direct/range {v3 .. v9}, Lcom/local/deepseekshell/o;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/function/BooleanSupplier;Ljava/util/function/Consumer;Lcom/local/deepseekshell/o$e;Ljava/lang/Runnable;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3}, Lcom/local/deepseekshell/o;->L()V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public D4(I)V
    .locals 4

    .line 1
    const/16 v0, 0x5f

    .line 2
    .line 3
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    const/16 v0, 0xf

    .line 8
    .line 9
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    int-to-double v0, p1

    .line 14
    const-wide v2, 0x4004666666666666L    # 2.55

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    mul-double/2addr v0, v2

    .line 20
    double-to-int p1, v0

    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaperShade:Landroid/view/View;

    .line 22
    .line 23
    shl-int/lit8 p1, p1, 0x18

    .line 24
    .line 25
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->darkBackground:Z

    .line 26
    .line 27
    if-eqz p0, :cond_0

    .line 28
    .line 29
    const p0, 0x16161c

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const p0, 0xffffff

    .line 34
    .line 35
    .line 36
    :goto_0
    or-int/2addr p0, p1

    .line 37
    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public E1()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lcom/local/deepseekshell/MainActivity$f;

    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/local/deepseekshell/MainActivity$f;->a()V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public E4()V
    .locals 3

    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    const-string v1, "mode"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "api"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_to_api

    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    const-string v1, "mode"

    const-string v2, "official"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v2, 0x0

    goto :goto_apply

    :cond_to_api
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    const-string v1, "mode"

    const-string v2, "api"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v2, 0x1

    :goto_apply
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->k4(Z)V

    return-void
.end method

.method public F1(Z)V
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 4
    .line 5
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 6
    .line 7
    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 11
    .line 12
    new-instance v3, Ls90;

    .line 13
    .line 14
    invoke-direct {v3, p0, p1, v0, v1}, Ls90;-><init>(Lcom/local/deepseekshell/MainActivity;ZJ)V

    .line 15
    .line 16
    .line 17
    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public F4()V
    .locals 7

    .line 1
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 2
    .line 3
    iget-wide v3, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 4
    .line 5
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 6
    .line 7
    new-instance v0, Lt90;

    .line 8
    .line 9
    const/4 v5, 0x5

    .line 10
    move-object v1, p0

    .line 11
    invoke-direct/range {v0 .. v5}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;JI)V

    .line 12
    .line 13
    .line 14
    invoke-interface {v6, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public G1()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iput-object v1, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 9
    .line 10
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/local/deepseekshell/e0;->N()V

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 17
    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 21
    .line 22
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 23
    .line 24
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 33
    .line 34
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 35
    .line 36
    .line 37
    iput-object v1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 38
    .line 39
    :cond_1
    return-void
.end method

.method public G4()V
    .locals 9

    const-string v0, "\u672c\u5730\u589e\u5f3a\u5df2\u542f\u7528\uff0c\u56de\u590d\u5904\u7406\u548c\u72b6\u6001\u4fdd\u5b58\u4ec5\u5728\u672c\u673a\u5b8c\u6210"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    return-void

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_3

    .line 10
    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentPanel:Landroid/app/AlertDialog;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    goto :goto_2

    .line 22
    :cond_0
    iget-object v6, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 23
    .line 24
    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 25
    .line 26
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 27
    .line 28
    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 29
    .line 30
    .line 31
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    const-string v1, "\u670d\u52a1\u5668\u5904\u7406\u8bf4\u660e"

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    const-string v1, "\u589e\u5f3a\u529f\u80fd\u4f1a\u628a\u56de\u590d\u6587\u672c\uff08\u53ef\u80fd\u542b\u9644\u4ef6\u5f15\u7528\uff09\u548c\u5fc5\u8981\u72b6\u6001\u4ea4\u7ed9\u4e13\u7528\u670d\u52a1\u5668\u5904\u7406\u3002\u4fdd\u7559\u56de\u590d\u7684\u6062\u590d\u72b6\u6001\u52a0\u5bc6\u4fdd\u5b58\u6700\u591a 1 \u5c0f\u65f6\uff0c\u65e0\u6b63\u6587\u7684\u9884\u6ce8\u5165\u8fdb\u5ea6\u6700\u591a 90 \u5929\uff1b\u6b63\u6587\u4e0d\u5199\u65e5\u5fd7\u3002\n\n\u539f\u95ee\u9898\u3001\u9644\u4ef6\u6587\u4ef6\u3001DeepSeek \u5bc6\u7801\u548c\u6a21\u578b Key \u4e0d\u4e0a\u4f20\u3002\u4e0d\u540c\u610f\u4ecd\u53ef\u4f7f\u7528\u539f\u751f\u5b98\u7f51\uff0c\u672c\u673a\u6570\u636e\u4fdd\u7559\u3002"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    iget v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 48
    .line 49
    const/4 v8, 0x1

    .line 50
    if-ne v1, v8, :cond_1

    .line 51
    .line 52
    const-string v1, "\u505c\u6b62\u670d\u52a1\u5668\u5904\u7406"

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    const-string v1, "\u4e0d\u540c\u610f"

    .line 56
    .line 57
    :goto_0
    const/4 v2, 0x0

    .line 58
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    iget v1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 63
    .line 64
    if-ne v1, v8, :cond_2

    .line 65
    .line 66
    const-string v1, "\u4fdd\u6301\u542f\u7528"

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    const-string v1, "\u540c\u610f\u5e76\u542f\u7528"

    .line 70
    .line 71
    :goto_1
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    iput-object v7, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentPanel:Landroid/app/AlertDialog;

    .line 80
    .line 81
    new-instance v1, Lba0;

    .line 82
    .line 83
    move-object v2, p0

    .line 84
    invoke-direct/range {v1 .. v7}, Lba0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/lang/String;Landroid/app/AlertDialog;)V

    .line 85
    .line 86
    .line 87
    new-instance p0, Lca0;

    .line 88
    .line 89
    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, v2, v7, v0}, Lca0;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;I)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v7, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 94
    .line 95
    .line 96
    new-instance p0, Lda0;

    .line 97
    .line 98
    invoke-direct {p0, v2, v1}, Lda0;-><init>(Lcom/local/deepseekshell/MainActivity;Lba0;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v7, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 102
    .line 103
    .line 104
    invoke-static {v7}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 105
    .line 106
    .line 107
    const/4 p0, -0x1

    .line 108
    invoke-virtual {v7, p0}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    new-instance v2, Lea0;

    .line 113
    .line 114
    invoke-direct {v2, v1, v0}, Lea0;-><init>(Lba0;I)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    .line 119
    .line 120
    const/4 p0, -0x2

    .line 121
    invoke-virtual {v7, p0}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    new-instance v0, Lea0;

    .line 126
    .line 127
    invoke-direct {v0, v1, v8}, Lea0;-><init>(Lba0;I)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    .line 132
    .line 133
    :cond_3
    :goto_2
    return-void
.end method

.method public H1()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 2
    .line 3
    instance-of v1, v0, Lcom/local/deepseekshell/e;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    check-cast v0, Lcom/local/deepseekshell/e;

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/local/deepseekshell/e;->a()V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 16
    .line 17
    .line 18
    :cond_1
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 21
    .line 22
    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    const/4 v1, 0x0

    .line 30
    :goto_1
    if-ge v1, p0, :cond_3

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    add-int/lit8 v1, v1, 0x1

    .line 37
    .line 38
    check-cast v2, Landroid/app/AlertDialog;

    .line 39
    .line 40
    instance-of v3, v2, Lcom/local/deepseekshell/b1;

    .line 41
    .line 42
    if-eqz v3, :cond_2

    .line 43
    .line 44
    check-cast v2, Lcom/local/deepseekshell/b1;

    .line 45
    .line 46
    invoke-virtual {v2}, Lcom/local/deepseekshell/b1;->h()V

    .line 47
    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_2
    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_3
    return-void
.end method

.method public H4(Ljava/lang/String;)V
    .locals 13

    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_offline_no_login

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    :cond_offline_no_login
    return-void

    .line 1
    new-instance v0, Landroid/widget/LinearLayout;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 7
    .line 8
    const/4 v9, 0x1

    .line 9
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 13
    .line 14
    const/16 v2, 0x1a

    .line 15
    .line 16
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/16 v4, 0x24

    .line 21
    .line 22
    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    const/16 v5, 0x18

    .line 31
    .line 32
    invoke-virtual {p0, v5}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 40
    .line 41
    const v2, -0xa0804

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 45
    .line 46
    .line 47
    new-instance v0, Landroid/widget/TextView;

    .line 48
    .line 49
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    .line 51
    .line 52
    const-string v2, "DeepSeek Shell"

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    .line 56
    .line 57
    const/high16 v2, 0x41d80000    # 27.0f

    .line 58
    .line 59
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    .line 61
    .line 62
    const v2, -0xdbc6a8

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    .line 67
    .line 68
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 69
    .line 70
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 71
    .line 72
    .line 73
    new-instance v0, Landroid/widget/TextView;

    .line 74
    .line 75
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 76
    .line 77
    .line 78
    const-string v2, "\u4f7f\u7528 Shell \u8d26\u53f7\u767b\u5f55\uff0cDeepSeek \u8d26\u53f7\u5728\u4e0b\u4e00\u6b65\u767b\u5f55\u3002"

    .line 79
    .line 80
    :try_start_0
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 81
    .line 82
    const-string v4, "legacy-owner"

    .line 83
    .line 84
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    if-nez v3, :cond_1

    .line 89
    .line 90
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 91
    .line 92
    const-string v4, "api-sessions"

    .line 93
    .line 94
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v3

    .line 98
    if-nez v3, :cond_0

    .line 99
    .line 100
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 101
    .line 102
    const-string v4, "official-retention"

    .line 103
    .line 104
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v3

    .line 108
    if-eqz v3, :cond_1

    .line 109
    .line 110
    :cond_0
    const-string v2, "\u4f7f\u7528 Shell \u8d26\u53f7\u767b\u5f55\uff0cDeepSeek \u8d26\u53f7\u5728\u4e0b\u4e00\u6b65\u767b\u5f55\u3002\n\u9996\u6b21\u767b\u5f55\u5c06\u5173\u8054\u672c\u673a\u65e7\u6570\u636e\u3002"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    .line 112
    :catch_0
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    .line 114
    .line 115
    const/16 v2, 0x10

    .line 116
    .line 117
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 118
    .line 119
    .line 120
    move-result v2

    .line 121
    const/16 v3, 0x14

    .line 122
    .line 123
    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    const/4 v5, 0x0

    .line 128
    invoke-virtual {v0, v5, v2, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    .line 130
    .line 131
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 132
    .line 133
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 134
    .line 135
    .line 136
    new-instance v6, Landroid/widget/TextView;

    .line 137
    .line 138
    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    .line 143
    .line 144
    const v0, -0x62ceca

    .line 145
    .line 146
    .line 147
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6, v9}, Landroid/view/View;->setAccessibilityLiveRegion(I)V

    .line 151
    .line 152
    .line 153
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 154
    .line 155
    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 156
    .line 157
    .line 158
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 159
    .line 160
    const-string v2, "Shell \u8d26\u53f7"

    .line 161
    .line 162
    const-string v4, ""

    .line 163
    .line 164
    invoke-virtual {p0, v0, v2, v4, v5}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 169
    .line 170
    .line 171
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 172
    .line 173
    const-string v7, "\u5bc6\u7801"

    .line 174
    .line 175
    invoke-virtual {p0, v2, v7, v4, v9}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    const-string v7, "Shell \u5bc6\u7801"

    .line 180
    .line 181
    invoke-virtual {v2, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 182
    .line 183
    .line 184
    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 185
    .line 186
    const-string v8, "\u9080\u8bf7\u7801\uff08\u4ec5\u6ce8\u518c\u9700\u8981\uff09"

    .line 187
    .line 188
    invoke-virtual {p0, v7, v8, v4, v5}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 189
    .line 190
    .line 191
    move-result-object v4

    .line 192
    const-string v7, "Shell \u9080\u8bf7\u7801"

    .line 193
    .line 194
    invoke-virtual {v4, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 195
    .line 196
    .line 197
    const/16 v7, 0x8

    .line 198
    .line 199
    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    .line 200
    .line 201
    .line 202
    new-instance v7, Landroid/widget/Switch;

    .line 203
    .line 204
    invoke-direct {v7, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 205
    .line 206
    .line 207
    const-string v8, "\u4f7f\u7528\u9080\u8bf7\u7801\u6ce8\u518c\u65b0\u8d26\u53f7"

    .line 208
    .line 209
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    .line 211
    .line 212
    iget-object v8, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 213
    .line 214
    invoke-virtual {v8, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 215
    .line 216
    .line 217
    new-instance v8, Lza0;

    .line 218
    .line 219
    invoke-direct {v8, v4, v2}, Lza0;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {v7, v8}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 223
    .line 224
    .line 225
    move-object v8, v4

    .line 226
    move-object v4, v7

    .line 227
    new-instance v7, Landroid/widget/Button;

    .line 228
    .line 229
    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 230
    .line 231
    .line 232
    const-string v10, "\u767b\u5f55 / \u6ce8\u518c"

    .line 233
    .line 234
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    .line 236
    .line 237
    const v10, -0xbfa032

    .line 238
    .line 239
    .line 240
    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 241
    .line 242
    .line 243
    move-result-object v10

    .line 244
    invoke-virtual {v7, v10}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 245
    .line 246
    .line 247
    const/4 v10, -0x1

    .line 248
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 249
    .line 250
    .line 251
    iget-object v10, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 252
    .line 253
    invoke-virtual {v10, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 254
    .line 255
    .line 256
    move-object v10, v8

    .line 257
    new-instance v8, Landroid/widget/Button;

    .line 258
    .line 259
    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 260
    .line 261
    .line 262
    const-string v11, "\u91cd\u8bd5\u8fde\u63a5"

    .line 263
    .line 264
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    .line 266
    .line 267
    const v11, -0x161107

    .line 268
    .line 269
    .line 270
    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 271
    .line 272
    .line 273
    move-result-object v11

    .line 274
    invoke-virtual {v8, v11}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 275
    .line 276
    .line 277
    const v11, -0xcfb064

    .line 278
    .line 279
    .line 280
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 281
    .line 282
    .line 283
    iget-object v11, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 284
    .line 285
    invoke-virtual {v11, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 286
    .line 287
    .line 288
    new-instance v11, Lta0;

    .line 289
    .line 290
    const/4 v12, 0x3

    .line 291
    invoke-direct {v11, p0, v12}, Lta0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {v8, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    .line 296
    .line 297
    new-instance v11, Landroid/widget/TextView;

    .line 298
    .line 299
    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 300
    .line 301
    .line 302
    const-string v12, "Shell \u5bc6\u7801\u4ec5\u4ea4\u7ed9\u6388\u6743\u670d\u52a1\u5668\u3002\u589e\u5f3a\u529f\u80fd\u9700\u53e6\u884c\u540c\u610f\u670d\u52a1\u5668\u5904\u7406\u56de\u590d\u6587\u672c\uff1b\u4e0d\u4f1a\u4e0a\u4f20\u539f\u95ee\u9898\u3001\u9644\u4ef6\u6587\u4ef6\u3001DeepSeek \u5bc6\u7801\u6216\u6a21\u578b Key\u3002\u6388\u6743\u5931\u6548\u4e0d\u4f1a\u6e05\u9664\u672c\u673a\u804a\u5929\u3002"

    .line 303
    .line 304
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    .line 306
    .line 307
    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 308
    .line 309
    .line 310
    move-result v3

    .line 311
    invoke-virtual {v11, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 312
    .line 313
    .line 314
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 315
    .line 316
    invoke-virtual {v3, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 317
    .line 318
    .line 319
    move-object v3, v2

    .line 320
    move-object v2, v0

    .line 321
    new-instance v0, Lab0;

    .line 322
    .line 323
    move-object v1, p0

    .line 324
    move-object v5, v10

    .line 325
    invoke-direct/range {v0 .. v8}, Lab0;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;)V

    .line 326
    .line 327
    .line 328
    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 329
    .line 330
    .line 331
    new-instance v0, Landroid/widget/ScrollView;

    .line 332
    .line 333
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 337
    .line 338
    .line 339
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->loginLayout:Landroid/widget/LinearLayout;

    .line 340
    .line 341
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 342
    .line 343
    .line 344
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 345
    .line 346
    .line 347
    new-instance v1, Loa0;

    .line 348
    .line 349
    invoke-direct {v1, v9}, Loa0;-><init>(I)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 353
    .line 354
    .line 355
    return-void
.end method

.method public I1(Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    instance-of p0, p1, Lcom/local/deepseekshell/b1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lcom/local/deepseekshell/b1;

    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/local/deepseekshell/b1;->m()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public I4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 18

    .line 1
    move-object/from16 v1, p0

    const-string v10, "native_request_started"

    const/4 v11, 0x0

    invoke-static {v1, v10, v11}, Lcom/local/deepseekshell/ToolDiagnostics;->nativePhase(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 2
    .line 3
    move-object/from16 v8, p5

    .line 4
    .line 5
    move-object/from16 v2, p6

    .line 6
    .line 7
    move-object/from16 v0, p7

    .line 8
    .line 9
    const-string v3, "text/event-stream"

    .line 10
    .line 11
    const-string v4, "model"

    .line 12
    .line 13
    const-string v5, "key"

    .line 14
    .line 15
    const-string v9, "text"

    .line 16
    .line 17
    const-string v6, "API \u8fd4\u56de HTTP "

    .line 18
    .line 19
    const-string v7, "Bearer "

    .line 20
    .line 21
    const/4 v10, 0x0

    .line 22
    :try_start_0
    iget-object v11, v1, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 23
    .line 24
    invoke-virtual {v11}, Lcom/local/deepseekshell/c;->c()Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    iget-object v11, v2, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 28
    .line 29
    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 30
    .line 31
    .line 32
    move-result v11

    .line 33
    if-nez v11, :cond_10

    .line 34
    .line 35
    iget-wide v11, v1, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 36
    .line 37
    cmp-long v11, p2, v11

    .line 38
    .line 39
    if-nez v11, :cond_10

    .line 40
    .line 41
    iget-boolean v11, v1, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 42
    .line 43
    if-eqz v11, :cond_10

    .line 44
    .line 45
    iget-object v11, v1, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 46
    .line 47
    iget-object v12, v1, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 48
    .line 49
    invoke-static {v0, v8}, Lcom/local/deepseekshell/AgentApiRequest;->imageDeliveryMode(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v13

    .line 55
    move-object/from16 v14, p8

    .line 56
    .line 57
    invoke-virtual {v11, v12, v14, v13}, Lcom/local/deepseekshell/g;->f(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONArray;

    .line 58
    .line 59
    .line 60
    move-result-object v11

    .line 61
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v12

    .line 65
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v13

    .line 69
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    .line 70
    .line 71
    .line 72
    move-result v13

    .line 73
    if-nez v13, :cond_f

    .line 74
    .line 75
    const-string v13, "\n"

    .line 76
    .line 77
    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 78
    .line 79
    .line 80
    move-result v13

    .line 81
    if-nez v13, :cond_f

    .line 82
    .line 83
    const-string v13, "\r"

    .line 84
    .line 85
    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 86
    .line 87
    .line 88
    move-result v13

    .line 89
    if-nez v13, :cond_f

    .line 90
    .line 91
    invoke-static {v1, v0, v11, v8}, Lcom/local/deepseekshell/AgentApiRequest;->body(Landroid/app/Activity;Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 117
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 122
    .line 123
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 124
    .line 125
    .line 126
    move-result-object v4

    .line 127
    array-length v14, v4

    .line 128
    const/high16 v15, 0x2000000

    .line 129
    .line 130
    if-gt v14, v15, :cond_e

    .line 131
    .line 132
    new-instance v14, Ljava/net/URL;

    .line 133
    .line 134
    invoke-static {v0, v8}, Lcom/local/deepseekshell/OfflineApiRequest;->url(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-direct {v14, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    iget-object v15, v1, Lcom/local/deepseekshell/MainActivity;->streamSource:Lcom/local/deepseekshell/l1;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 148
    .line 149
    const/4 v13, 0x1

    const-wide/16 v16, 0x0

    .line 150
    .line 151
    if-eqz v15, :cond_1

    .line 152
    .line 153
    :try_start_1
    new-array v5, v13, [J

    .line 154
    .line 155
    aput-wide v16, v5, v10

    .line 156
    .line 157
    new-instance v0, Lcom/local/deepseekshell/l0;

    .line 158
    .line 159
    move-object/from16 v6, p1

    .line 160
    .line 161
    move-wide/from16 v3, p2

    .line 162
    .line 163
    move-object/from16 v7, p4

    .line 164
    .line 165
    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/l0;-><init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 166
    .line 167
    .line 168
    move-object v9, v2

    .line 169
    :try_start_2
    new-instance v2, Lcom/local/deepseekshell/m0;

    .line 170
    .line 171
    invoke-direct {v2, v1, v9, v3, v4}, Lcom/local/deepseekshell/m0;-><init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J)V

    .line 172
    .line 173
    .line 174
    invoke-interface {v15, v11, v0, v2}, Lcom/local/deepseekshell/l1;->a(Lorg/json/JSONArray;Ljava/util/function/Consumer;Ljava/util/function/BooleanSupplier;)V

    .line 175
    .line 176
    .line 177
    const-string v6, "end"

    .line 178
    .line 179
    new-instance v7, Lorg/json/JSONObject;

    .line 180
    .line 181
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 182
    .line 183
    .line 184
    move-object/from16 v2, p1

    .line 185
    .line 186
    move-object/from16 v5, p4

    .line 187
    .line 188
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 189
    .line 190
    .line 191
    iget-object v0, v9, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 192
    .line 193
    if-eqz v0, :cond_0

    .line 194
    .line 195
    iget-object v0, v9, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 196
    .line 197
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 198
    .line 199
    .line 200
    :cond_0
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 201
    .line 202
    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    return-void

    .line 206
    :catchall_0
    move-exception v0

    .line 207
    :goto_0
    move-object v11, v9

    .line 208
    goto/16 :goto_d

    .line 209
    .line 210
    :catch_0
    move-exception v0

    .line 211
    :goto_1
    move-object v11, v9

    .line 212
    goto/16 :goto_9

    .line 213
    .line 214
    :catchall_1
    move-exception v0

    .line 215
    move-object v9, v2

    .line 216
    goto :goto_0

    .line 217
    :catch_1
    move-exception v0

    .line 218
    move-object v9, v2

    .line 219
    goto :goto_1

    .line 220
    :cond_1
    move-object v11, v2

    .line 221
    :try_start_3
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 222
    .line 223
    .line 224
    move-result-object v0

    .line 225
    check-cast v0, Ljava/net/HttpURLConnection;

    .line 226
    .line 227
    iput-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 228
    .line 229
    invoke-virtual {v0, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 230
    .line 231
    .line 232
    const/16 v2, 0x3a98

    .line 233
    .line 234
    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 235
    .line 236
    .line 237
    const v2, 0xea60

    .line 238
    .line 239
    .line 240
    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 241
    .line 242
    .line 243
    const-string v2, "POST"

    .line 244
    .line 245
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v0, v13}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 249
    .line 250
    .line 251
    array-length v2, v4

    .line 252
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 253
    .line 254
    .line 255
    const-string v2, "Content-Type"

    .line 256
    .line 257
    const-string v13, "application/json"

    .line 258
    .line 259
    invoke-virtual {v0, v2, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    const-string v2, "Accept"

    .line 263
    .line 264
    invoke-virtual {v0, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-static/range {p7 .. p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p7

    move-object/from16 v13, p5

    invoke-static {v2, v13}, Lcom/local/deepseekshell/OfflineApiRequest;->isAnthropic(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :offline_bearer_headers

    const-string v2, "x-api-key"

    invoke-virtual {v0, v2, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "anthropic-version"

    const-string v13, "2023-06-01"

    invoke-virtual {v0, v2, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :offline_auth_headers_done

    :offline_bearer_headers
    const-string v2, "Authorization"

    .line 268
    .line 269
    invoke-virtual {v7, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v7

    .line 273
    invoke-virtual {v0, v2, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :offline_auth_headers_done

    .line 274
    .line 275
    .line 276
    iget-object v2, v11, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 277
    .line 278
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 279
    .line 280
    .line 281
    move-result v2

    .line 282
    if-nez v2, :cond_d

    .line 283
    .line 284
    invoke-virtual {v0}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 285
    .line 286
    .line 287
    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 288
    :try_start_4
    invoke-virtual {v2, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 289
    .line 290
    .line 291
    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 292
    .line 293
    .line 294
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 295
    .line 296
    .line 297
    move-result v2

    invoke-static {v1, v2}, Lcom/local/deepseekshell/ToolDiagnostics;->nativeResponse(Landroid/app/Activity;I)V

    .line 298
    const/16 v4, 0xc8

    .line 299
    .line 300
    if-lt v2, v4, :cond_a

    .line 301
    .line 302
    const/16 v4, 0x12c

    .line 303
    .line 304
    if-lt v2, v4, :cond_2

    .line 305
    .line 306
    goto/16 :goto_7

    .line 307
    .line 308
    :cond_2
    invoke-virtual {v0}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    if-eqz v2, :cond_8

    .line 313
    .line 314
    invoke-virtual {v0}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    move-result-object v2

    .line 318
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 319
    .line 320
    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    move-result-object v2

    .line 324
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    if-nez v2, :cond_3

    .line 329
    .line 330
    goto/16 :goto_6

    .line 331
    .line 332
    :cond_3
    new-instance v12, Ljava/io/InputStreamReader;

    .line 333
    .line 334
    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 335
    .line 336
    .line 337
    move-result-object v0

    .line 338
    invoke-direct {v12, v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 339
    .line 340
    .line 341
    const/16 v0, 0x800

    .line 342
    .line 343
    :try_start_6
    new-array v0, v0, [C

    .line 344
    .line 345
    :goto_2
    invoke-virtual {v12, v0}, Ljava/io/Reader;->read([C)I

    .line 346
    .line 347
    .line 348
    move-result v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 349
    const/4 v3, -0x1

    .line 350
    if-eq v2, v3, :cond_6

    .line 351
    .line 352
    :try_start_7
    iget-object v3, v11, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 353
    .line 354
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 355
    .line 356
    .line 357
    move-result v3

    .line 358
    if-nez v3, :cond_5

    .line 359
    .line 360
    iget-wide v3, v1, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 361
    .line 362
    cmp-long v3, p2, v3

    .line 363
    .line 364
    if-nez v3, :cond_5

    .line 365
    .line 366
    int-to-long v3, v2

    .line 367
    add-long v16, v16, v3

    .line 368
    .line 369
    const-wide/32 v3, 0x1800000

    .line 370
    .line 371
    .line 372
    cmp-long v3, v16, v3

    .line 373
    .line 374
    if-gtz v3, :cond_4

    .line 375
    .line 376
    const-string v6, "data"

    .line 377
    .line 378
    new-instance v3, Lorg/json/JSONObject;

    .line 379
    .line 380
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 381
    .line 382
    .line 383
    new-instance v4, Ljava/lang/String;

    .line 384
    .line 385
    invoke-direct {v4, v0, v10, v2}, Ljava/lang/String;-><init>([CII)V

    .line 386
    .line 387
    .line 388
    invoke-virtual {v3, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    .line 390
    .line 391
    move-result-object v7

    .line 392
    move-object/from16 v2, p1

    .line 393
    .line 394
    move-wide/from16 v3, p2

    .line 395
    .line 396
    move-object/from16 v5, p4

    .line 397
    .line 398
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 399
    .line 400
    .line 401
    move-object/from16 v1, p0

    .line 402
    .line 403
    goto :goto_2

    .line 404
    :catchall_2
    move-exception v0

    .line 405
    move-object/from16 v1, p0

    .line 406
    .line 407
    :goto_3
    move-object v2, v0

    .line 408
    goto :goto_4

    .line 409
    :cond_4
    new-instance v0, Ljava/io/IOException;

    .line 410
    .line 411
    const-string v1, "limit"

    .line 412
    .line 413
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    throw v0

    .line 417
    :cond_5
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 418
    .line 419
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 420
    .line 421
    .line 422
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 423
    :cond_6
    :try_start_8
    invoke-virtual {v12}, Ljava/io/Reader;->close()V

    .line 424
    .line 425
    .line 426
    const-string v6, "end"

    .line 427
    .line 428
    new-instance v7, Lorg/json/JSONObject;

    .line 429
    .line 430
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 431
    .line 432
    .line 433
    move-object/from16 v1, p0

    .line 434
    .line 435
    move-object/from16 v2, p1

    .line 436
    .line 437
    move-wide/from16 v3, p2

    .line 438
    .line 439
    move-object/from16 v5, p4

    .line 440
    .line 441
    :try_start_9
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 442
    .line 443
    .line 444
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 445
    .line 446
    if-eqz v0, :cond_7

    .line 447
    .line 448
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 449
    .line 450
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 451
    .line 452
    .line 453
    :cond_7
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 454
    .line 455
    invoke-virtual {v0, v8, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    return-void

    .line 459
    :catchall_3
    move-exception v0

    .line 460
    goto/16 :goto_d

    .line 461
    .line 462
    :catch_2
    move-exception v0

    .line 463
    goto/16 :goto_9

    .line 464
    .line 465
    :catchall_4
    move-exception v0

    .line 466
    move-object/from16 v1, p0

    .line 467
    .line 468
    goto/16 :goto_d

    .line 469
    .line 470
    :catch_3
    move-exception v0

    .line 471
    move-object/from16 v1, p0

    .line 472
    .line 473
    goto/16 :goto_9

    .line 474
    .line 475
    :catchall_5
    move-exception v0

    .line 476
    goto :goto_3

    .line 477
    :goto_4
    :try_start_a
    invoke-virtual {v12}, Ljava/io/Reader;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 478
    .line 479
    .line 480
    goto :goto_5

    .line 481
    :catchall_6
    move-exception v0

    .line 482
    :try_start_b
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 483
    .line 484
    .line 485
    :goto_5
    throw v2

    .line 486
    :cond_8
    :goto_6
    const-string v6, "API \u672a\u8fd4\u56de SSE \u6d41\uff1b\u5f53\u524d\u7248\u672c\u9700\u542f\u7528\u6d41\u5f0f Chat Completions"

    .line 487
    .line 488
    move-object/from16 v2, p1

    .line 489
    .line 490
    move-wide/from16 v3, p2

    .line 491
    .line 492
    move-object/from16 v5, p4

    .line 493
    .line 494
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 495
    .line 496
    .line 497
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 498
    .line 499
    if-eqz v0, :cond_9

    .line 500
    .line 501
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 502
    .line 503
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 504
    .line 505
    .line 506
    :cond_9
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 507
    .line 508
    invoke-virtual {v0, v8, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 509
    .line 510
    .line 511
    return-void

    .line 512
    :cond_a
    :goto_7
    :try_start_c
    invoke-static {v2}, Lcom/local/deepseekshell/ApiHttpErrors;->message(I)Ljava/lang/String;

    .line 513
    .line 514
    move-result-object v6

    .line 529
    move-object/from16 v2, p1

    .line 530
    .line 531
    move-wide/from16 v3, p2

    .line 532
    .line 533
    move-object/from16 v5, p4

    .line 534
    .line 535
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 536
    .line 537
    .line 538
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 539
    .line 540
    if-eqz v0, :cond_b

    .line 541
    .line 542
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 543
    .line 544
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 545
    .line 546
    .line 547
    :cond_b
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 548
    .line 549
    invoke-virtual {v0, v8, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 550
    .line 551
    .line 552
    return-void

    .line 553
    :catchall_7
    move-exception v0

    .line 554
    move-object v3, v0

    .line 555
    if-eqz v2, :cond_c

    .line 556
    .line 557
    :try_start_d
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 558
    .line 559
    .line 560
    goto :goto_8

    .line 561
    :catchall_8
    move-exception v0

    .line 562
    :try_start_e
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 563
    .line 564
    .line 565
    :cond_c
    :goto_8
    throw v3

    .line 566
    :cond_d
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 567
    .line 568
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 569
    .line 570
    .line 571
    throw v0

    .line 572
    :catchall_9
    move-exception v0

    .line 573
    move-object v11, v2

    .line 574
    goto/16 :goto_d

    .line 575
    .line 576
    :catch_4
    move-exception v0

    .line 577
    move-object v11, v2

    .line 578
    goto :goto_9

    .line 579
    :cond_e
    move-object v11, v2

    .line 580
    new-instance v0, Ljava/io/IOException;

    .line 581
    .line 582
    const-string v2, "\u9644\u4ef6\u4e0a\u4e0b\u6587\u8d85\u8fc7 32 MB\uff0c\u8bf7\u51cf\u5c11\u9644\u4ef6\u6216\u65b0\u5efa\u4f1a\u8bdd"

    .line 583
    .line 584
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 585
    .line 586
    .line 587
    throw v0

    .line 588
    :cond_f
    move-object v11, v2

    .line 589
    new-instance v0, Ljava/io/IOException;

    .line 590
    .line 591
    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 592
    .line 593
    .line 594
    throw v0

    .line 595
    :cond_10
    move-object v11, v2

    .line 596
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 597
    .line 598
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 599
    .line 600
    .line 601
    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 602
    :goto_9
    :try_start_f
    instance-of v2, v0, Lcom/local/deepseekshell/c$a;

    .line 603
    .line 604
    if-eqz v2, :cond_11

    .line 605
    .line 606
    iget-object v2, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 607
    .line 608
    new-instance v3, Lbb0;

    .line 609
    .line 610
    invoke-direct {v3, v1, v0, v10}, Lbb0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Exception;I)V

    .line 611
    .line 612
    .line 613
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 614
    .line 615
    .line 616
    :cond_11
    iget-object v2, v11, Lcom/local/deepseekshell/MainActivity$f;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 617
    .line 618
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 619
    .line 620
    .line 621
    move-result v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 622
    if-eqz v2, :cond_12

    .line 623
    .line 624
    :try_start_10
    const-string v6, "cancel"

    .line 625
    .line 626
    new-instance v7, Lorg/json/JSONObject;

    .line 627
    .line 628
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 629
    .line 630
    .line 631
    move-object/from16 v2, p1

    .line 632
    .line 633
    move-wide/from16 v3, p2

    .line 634
    .line 635
    move-object/from16 v5, p4

    .line 636
    .line 637
    invoke-virtual/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    .line 638
    .line 639
    .line 640
    :catch_5
    move-object/from16 v1, p0

    .line 641
    .line 642
    goto :goto_c

    .line 643
    :cond_12
    :try_start_11
    instance-of v1, v0, Ljava/io/IOException;

    .line 644
    .line 645
    if-eqz v1, :cond_13

    .line 646
    .line 647
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 648
    .line 649
    .line 650
    move-result-object v0

    .line 651
    :goto_a
    move-object/from16 v1, p0

    .line 652
    .line 653
    move-object/from16 v2, p1

    .line 654
    .line 655
    move-wide/from16 v3, p2

    .line 656
    .line 657
    move-object/from16 v5, p4

    .line 658
    .line 659
    move-object v6, v0

    .line 660
    goto :goto_b

    .line 661
    :cond_13
    const-string v0, "API \u8bf7\u6c42\u5931\u8d25\u6216\u8d85\u65f6\uff0c\u5df2\u6536\u5230\u5185\u5bb9\u4fdd\u7559\uff1b\u672a\u81ea\u52a8\u91cd\u8bd5"
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 662
    .line 663
    goto :goto_a

    .line 664
    :goto_b
    :try_start_12
    invoke-virtual/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    .line 665
    .line 666
    .line 667
    :goto_c
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 668
    .line 669
    if-eqz v0, :cond_14

    .line 670
    .line 671
    iget-object v0, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 672
    .line 673
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 674
    .line 675
    .line 676
    :cond_14
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 677
    .line 678
    invoke-virtual {v0, v8, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 679
    .line 680
    .line 681
    return-void

    .line 682
    :goto_d
    iget-object v2, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 683
    .line 684
    if-eqz v2, :cond_15

    .line 685
    .line 686
    iget-object v2, v11, Lcom/local/deepseekshell/MainActivity$f;->b:Ljava/net/HttpURLConnection;

    .line 687
    .line 688
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 689
    .line 690
    .line 691
    :cond_15
    iget-object v1, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 692
    .line 693
    invoke-virtual {v1, v8, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 694
    .line 695
    .line 696
    throw v0
.end method

.method public J1(I)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 6
    .line 7
    const-string v3, "dockLeft"

    .line 8
    .line 9
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    const-wide/16 v2, 0x0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 19
    .line 20
    :goto_0
    const-string v4, "dockX"

    .line 21
    .line 22
    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 23
    .line 24
    .line 25
    move-result-wide v1

    .line 26
    double-to-float v1, v1

    .line 27
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 28
    .line 29
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 30
    .line 31
    const-string v3, "dockFraction"

    .line 32
    .line 33
    const-wide v4, 0x3fd1eb851eb851ecL    # 0.28

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    const-string p0, "dockY"

    .line 43
    .line 44
    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 45
    .line 46
    .line 47
    move-result-wide v2

    .line 48
    double-to-float p0, v2

    .line 49
    invoke-virtual {v0, p1, v1, p0}, Lcom/local/deepseekshell/a0;->i(IFF)V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public J4(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v1, Ll7;

    .line 4
    .line 5
    const/16 v2, 0xd

    .line 6
    .line 7
    invoke-direct {v1, v2, p0, p1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public K1()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->U1()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Lw90;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-direct {v0, p0, v1}, Lw90;-><init>(Ljava/lang/Object;I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->B1(Landroid/webkit/ValueCallback;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public K4(Landroid/app/AlertDialog;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    new-instance v0, Lca0;

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-direct {v0, p0, p1, v1}, Lca0;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public L1()Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 7
    .line 8
    const-string v2, "endpoint"

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, "\n"

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 23
    .line 24
    const-string v3, "model"

    .line 25
    .line 26
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 37
    .line 38
    const-string v1, "key"

    .line 39
    .line 40
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    const-string v0, "SHA-256"

    .line 52
    .line 53
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 58
    .line 59
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    .line 71
    .line 72
    array-length v1, p0

    .line 73
    const/4 v2, 0x0

    .line 74
    :goto_0
    if-ge v2, v1, :cond_0

    .line 75
    .line 76
    aget-byte v3, p0, v2

    .line 77
    .line 78
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 79
    .line 80
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    const-string v5, "%02x"

    .line 89
    .line 90
    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    add-int/lit8 v2, v2, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    return-object p0
.end method

.method public M4(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 7
    .line 8
    const-string v2, "api-sessions-"

    .line 9
    .line 10
    invoke-static {v2, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v1, v2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-string v2, "id"

    .line 19
    .line 20
    if-eqz v1, :cond_2

    .line 21
    .line 22
    new-instance v3, Lorg/json/JSONObject;

    .line 23
    .line 24
    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string v1, "preinjections"

    .line 28
    .line 29
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    if-eqz v1, :cond_2

    .line 34
    .line 35
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    if-eqz v4, :cond_2

    .line 44
    .line 45
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    check-cast v4, Ljava/lang/String;

    .line 50
    .line 51
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    if-nez v4, :cond_1

    .line 56
    .line 57
    const/4 v4, 0x0

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    const-string v5, "file"

    .line 60
    .line 61
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    :goto_1
    if-eqz v4, :cond_0

    .line 66
    .line 67
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    if-nez v5, :cond_0

    .line 76
    .line 77
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_2
    new-instance v1, Lorg/json/JSONArray;

    .line 86
    .line 87
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 88
    .line 89
    .line 90
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 91
    .line 92
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/g;->o(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    const/4 p1, 0x0

    .line 97
    :goto_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    if-ge p1, v3, :cond_4

    .line 102
    .line 103
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    if-nez v3, :cond_3

    .line 116
    .line 117
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 118
    .line 119
    .line 120
    move-result-object v3

    .line 121
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 122
    .line 123
    .line 124
    :cond_3
    add-int/lit8 p1, p1, 0x1

    .line 125
    .line 126
    goto :goto_2

    .line 127
    :cond_4
    return-object v1
.end method

.method public O1(Ljava/lang/String;Lcom/local/deepseekshell/v0;)V
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    const-string v2, "info"

    .line 6
    .line 7
    iget-boolean v3, v1, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-eqz v3, :cond_18

    .line 10
    .line 11
    if-eqz v0, :cond_18

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    const v4, 0xf42400

    .line 18
    .line 19
    .line 20
    if-le v3, v4, :cond_0

    .line 21
    .line 22
    goto/16 :goto_6

    .line 23
    .line 24
    :cond_0
    iget-wide v3, v1, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 25
    .line 26
    iget-boolean v6, v1, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 27
    .line 28
    move-object v5, v2

    .line 29
    move-wide v2, v3

    .line 30
    iget-object v4, v1, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 31
    .line 32
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    .line 33
    .line 34
    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const-string v0, "action"

    .line 38
    .line 39
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v10

    .line 43
    const-string v0, "id"

    .line 44
    .line 45
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    const-string v0, "[A-Za-z0-9-]{1,100}"

    .line 50
    .line 51
    invoke-virtual {v9, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-nez v0, :cond_1

    .line 56
    .line 57
    goto/16 :goto_6

    .line 58
    .line 59
    :cond_1
    move-object/from16 v0, p2
    invoke-static {v1, v7, v0}, Lcom/local/deepseekshell/SkillBridge;->handleMessage(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :shell_skill_bridge_continue

    return-void

    :shell_skill_bridge_continue
    invoke-static {v1, v7, v6}, Lcom/local/deepseekshell/OfficialAccounts;->tagArchive(Landroid/app/Activity;Lorg/json/JSONObject;Z)V
    const-string v0, "settings"

    .line 60
    .line 61
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_2

    .line 66
    .line 67
    invoke-virtual {v1}, Lcom/local/deepseekshell/MainActivity;->y4()V

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    const-string v0, "core-consent"

    .line 72
    .line 73
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    const/4 v11, 0x0

    .line 78
    const/4 v8, 0x1

    .line 79
    if-eqz v0, :cond_4

    .line 80
    .line 81
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 82
    .line 83
    new-instance v4, Laa0;

    .line 84
    .line 85
    const/16 v5, 0xa

    .line 86
    .line 87
    invoke-direct {v4, v1, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 91
    .line 92
    .line 93
    const-string v5, "result"

    .line 94
    .line 95
    new-instance v0, Lorg/json/JSONObject;

    .line 96
    .line 97
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 98
    .line 99
    .line 100
    const-string v4, "accepted"

    .line 101
    .line 102
    iget v6, v1, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 103
    .line 104
    if-ne v6, v8, :cond_3

    .line 105
    .line 106
    move v11, v8

    .line 107
    :cond_3
    invoke-virtual {v0, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 108
    .line 109
    .line 110
    move-result-object v6

    .line 111
    move-object v0, v1

    .line 112
    move-object v4, v9

    .line 113
    move-object/from16 v1, p2

    .line 114
    .line 115
    invoke-virtual/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :cond_4
    const-string v0, "appearance-theme"

    .line 120
    .line 121
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    if-eqz v0, :cond_5

    .line 126
    .line 127
    const-string v0, "dark"

    .line 128
    .line 129
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    iput-boolean v0, v1, Lcom/local/deepseekshell/MainActivity;->darkBackground:Z

    invoke-static {v1, v0}, Lcom/local/deepseekshell/ShellTheme;->set(Landroid/app/Activity;Z)V

    .line 134
    .line 135
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 136
    .line 137
    const-string v2, "backgroundShade"

    .line 138
    .line 139
    const/16 v3, 0x52

    .line 140
    .line 141
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/MainActivity;->D4(I)V

    .line 146
    .line 147
    .line 148
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 149
    .line 150
    invoke-virtual {v0}, Lcom/local/deepseekshell/a0;->w()V

    .line 151
    .line 152
    .line 153
    return-void

    .line 154
    :cond_5
    const-string v0, "status-brief"

    .line 155
    .line 156
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    move-result v0

    .line 160
    if-eqz v0, :cond_9

    .line 161
    .line 162
    const-string v0, "kind"

    .line 163
    .line 164
    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    iget-object v1, v1, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 169
    .line 170
    const-string v2, "text"

    .line 171
    .line 172
    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    const-string v3, "ShellDebug"
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v4
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v4
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    move-result v3

    .line 176
    const-string v3, "success"

    .line 177
    .line 178
    const-string v4, "warning"

    .line 179
    .line 180
    filled-new-array {v5, v3, v4}, [Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    new-instance v4, Ljava/util/HashSet;

    .line 185
    .line 186
    const/4 v6, 0x3

    .line 187
    invoke-direct {v4, v6}, Ljava/util/HashSet;-><init>(I)V

    .line 188
    .line 189
    .line 190
    :goto_0
    if-ge v11, v6, :cond_7

    .line 191
    .line 192
    aget-object v7, v3, v11

    .line 193
    .line 194
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v4, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v8

    .line 201
    if-eqz v8, :cond_6

    .line 202
    .line 203
    add-int/lit8 v11, v11, 0x1

    .line 204
    .line 205
    goto :goto_0

    .line 206
    :cond_6
    const-string v3, "duplicate element: "

    .line 207
    .line 208
    invoke-static {v7, v3}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v3

    .line 212
    invoke-static {v3}, Lw9;->i(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    const/4 v3, 0x0

    .line 216
    goto :goto_1

    .line 217
    :cond_7
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 218
    .line 219
    .line 220
    move-result-object v3

    .line 221
    :goto_1
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    move-result v3

    .line 225
    if-eqz v3, :cond_8

    .line 226
    .line 227
    goto :goto_2

    .line 228
    :cond_8
    move-object v0, v5

    .line 229
    :goto_2
    invoke-virtual {v1, v2, v0}, Lcom/local/deepseekshell/a0;->q(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    return-void

    .line 233
    :cond_9
    const-string v0, "offline-usage-disabled"

    .line 234
    .line 235
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-result v0

    .line 239
    if-eqz v0, :cond_a

    .line 240
    .line 241
    const-string v0, "event"

    .line 242
    .line 243
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 244
    .line 245
    .line 246
    move-result-object v5

    .line 247
    iget-object v8, v1, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 248
    .line 249
    new-instance v0, Lcom/local/deepseekshell/o0;

    .line 250
    .line 251
    move-object/from16 v6, p2

    .line 252
    .line 253
    move-object v7, v9

    .line 254
    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/o0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 255
    .line 256
    .line 257
    invoke-interface {v8, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 258
    .line 259
    .line 260
    return-void

    .line 261
    :cond_a
    const-string v0, "authorize"

    .line 262
    .line 263
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v0

    .line 267
    if-eqz v0, :cond_b

    .line 268
    .line 269
    iget-object v6, v1, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 270
    .line 271
    new-instance v0, Lcom/local/deepseekshell/p0;

    .line 272
    .line 273
    move-wide v3, v2

    .line 274
    move-object v5, v9

    .line 275
    move-object/from16 v2, p2

    .line 276
    .line 277
    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/p0;-><init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 278
    .line 279
    .line 280
    invoke-interface {v6, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 281
    .line 282
    .line 283
    return-void

    .line 284
    :cond_b
    const-string v0, "core-request"

    .line 285
    .line 286
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 290
    const-string v5, "core_consent_required"

    .line 291
    .line 292
    if-nez v0, :cond_c

    .line 293
    .line 294
    :try_start_1
    const-string v0, "core"

    .line 295
    .line 296
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    if-eqz v0, :cond_d

    .line 301
    .line 302
    :cond_c
    move-object v0, v4

    .line 303
    move-wide v14, v2

    .line 304
    move-object v2, v5

    .line 305
    move-wide v4, v14

    .line 306
    goto/16 :goto_4

    .line 307
    .line 308
    :cond_d
    const-string v0, "attachment-"

    .line 309
    .line 310
    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 311
    .line 312
    .line 313
    move-result v0

    .line 314
    if-eqz v0, :cond_e

    .line 315
    .line 316
    if-nez v6, :shell_attachment_allowed

    invoke-static {v1, v7}, Lcom/local/deepseekshell/ContinuationConsent;->allowsAttachment(Landroid/app/Activity;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_e

    :shell_attachment_allowed

    .line 317
    .line 318
    iget-object v11, v1, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 319
    .line 320
    new-instance v0, Lcom/local/deepseekshell/r0;

    .line 321
    .line 322
    move-object v6, v7

    .line 323
    move-object v8, v9

    .line 324
    move-object v5, v10

    .line 325
    move-object/from16 v7, p2

    .line 326
    .line 327
    invoke-direct/range {v0 .. v8}, Lcom/local/deepseekshell/r0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    invoke-interface {v11, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 331
    .line 332
    .line 333
    return-void

    .line 334
    :cond_e
    const-string v0, "cancel"

    .line 335
    .line 336
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 340
    const-string v12, "call"

    .line 341
    .line 342
    if-eqz v0, :cond_f

    .line 343
    .line 344
    :try_start_2
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 345
    .line 346
    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    check-cast v0, Lcom/local/deepseekshell/MainActivity$f;

    .line 355
    .line 356
    if-eqz v0, :cond_18

    .line 357
    .line 358
    invoke-virtual {v0}, Lcom/local/deepseekshell/MainActivity$f;->a()V

    .line 359
    .line 360
    .line 361
    return-void

    .line 362
    :cond_f
    const-string v0, "prompt-resolve"

    .line 363
    .line 364
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 365
    .line 366
    .line 367
    move-result v0

    .line 368
    if-eqz v0, :cond_10

    .line 369
    .line 370
    move-wide v4, v2

    .line 371
    new-instance v2, Lorg/json/JSONObject;

    .line 372
    .line 373
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 374
    .line 375
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 376
    .line 377
    .line 378
    move-result-object v0

    .line 379
    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 380
    .line 381
    .line 382
    iget-object v7, v1, Lcom/local/deepseekshell/MainActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 383
    .line 384
    new-instance v0, Lcom/local/deepseekshell/s0;

    .line 385
    .line 386
    move-object/from16 v3, p2

    .line 387
    .line 388
    move-object v6, v9

    .line 389
    invoke-direct/range {v0 .. v6}, Lcom/local/deepseekshell/s0;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 390
    .line 391
    .line 392
    invoke-interface {v7, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 393
    .line 394
    .line 395
    return-void

    .line 396
    :cond_10
    move-object v0, v4

    .line 397
    move-wide v14, v2

    .line 398
    move-object v2, v5

    .line 399
    move-wide v4, v14

    .line 400
    const-string v3, "stream"

    .line 401
    .line 402
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 403
    .line 404
    .line 405
    move-result v3

    .line 406
    if-eqz v3, :cond_15

    goto :cond_11

    .line 407
    .line 408
    iget v0, v1, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 409
    .line 410
    if-eq v0, v8, :cond_11

    .line 411
    .line 412
    move-wide v3, v4

    .line 413
    new-instance v5, Lcom/local/deepseekshell/c$a;

    .line 414
    .line 415
    const-string v0, "\u8bf7\u5148\u540c\u610f\u670d\u52a1\u5668\u5904\u7406\u8bf4\u660e\uff1b\u672a\u53d1\u9001\u95ee\u9898"

    .line 416
    .line 417
    invoke-direct {v5, v2, v0, v11}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 418
    .line 419
    .line 420
    move-object v0, v1

    .line 421
    move-wide v2, v3

    .line 422
    move-object v4, v9

    .line 423
    move-object/from16 v1, p2

    .line 424
    .line 425
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->t4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/Exception;)V

    .line 426
    .line 427
    .line 428
    return-void

    .line 429
    :cond_11
    move-wide v2, v4

    .line 430
    if-nez v6, :shell_stream_allowed
    invoke-static {v1, v7}, Lcom/local/deepseekshell/ContinuationConsent;->consume(Landroid/app/Activity;Lorg/json/JSONObject;)Z
    move-result v0
    if-eqz v0, :cond_14
    :shell_stream_allowed

    .line 431
    .line 432
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 433
    .line 434
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    .line 435
    .line 436
    .line 437
    move-result v0

    .line 438
    if-lt v0, v8, :cond_12

    .line 439
    .line 440
    goto :goto_3

    .line 441
    :cond_12
    new-instance v8, Lorg/json/JSONObject;

    .line 442
    .line 443
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 444
    .line 445
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v0

    .line 449
    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v6

    .line 456
    const-string v0, "messages"

    .line 457
    .line 458
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 459
    .line 460
    .line 461
    move-result-object v0

    .line 462
    new-instance v7, Lcom/local/deepseekshell/MainActivity$f;

    .line 463
    .line 464
    invoke-direct {v7, v11}, Lcom/local/deepseekshell/MainActivity$f;-><init>(I)V

    .line 465
    .line 466
    .line 467
    iget-object v4, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 468
    .line 469
    invoke-virtual {v4, v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    .line 471
    .line 472
    move-result-object v4

    .line 473
    if-eqz v4, :cond_13

    .line 474
    .line 475
    goto/16 :goto_6

    .line 476
    .line 477
    :cond_13
    iget-object v10, v1, Lcom/local/deepseekshell/MainActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 478
    .line 479
    move-object v4, v9

    .line 480
    move-object v9, v0

    .line 481
    new-instance v0, Lcom/local/deepseekshell/t0;

    .line 482
    .line 483
    move-object v5, v4

    .line 484
    move-wide v3, v2

    .line 485
    move-object/from16 v2, p2

    .line 486
    .line 487
    invoke-direct/range {v0 .. v9}, Lcom/local/deepseekshell/t0;-><init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V

    .line 488
    .line 489
    .line 490
    invoke-interface {v10, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 491
    .line 492
    .line 493
    return-void

    .line 494
    :cond_14
    :goto_3
    const-string v5, "error"

    .line 495
    .line 496
    new-instance v0, Lorg/json/JSONObject;

    .line 497
    .line 498
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 499
    .line 500
    .line 501
    const-string v1, "message"

    .line 502
    .line 503
    const-string v4, "\u8fde\u63a5\u72b6\u6001\u4e0d\u5141\u8bb8\u53d1\u9001"

    .line 504
    .line 505
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 506
    .line 507
    .line 508
    move-result-object v6

    .line 509
    move-object/from16 v0, p0

    .line 510
    .line 511
    move-object/from16 v1, p2

    .line 512
    .line 513
    move-object v4, v9

    .line 514
    invoke-virtual/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 515
    .line 516
    .line 517
    return-void

    .line 518
    :cond_15
    move-wide v2, v4

    .line 519
    iget-object v11, v1, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 520
    .line 521
    move-object v4, v0

    .line 522
    new-instance v0, Lcom/local/deepseekshell/u0;

    .line 523
    .line 524
    move-object/from16 v8, p2

    .line 525
    .line 526
    move-object v5, v10

    .line 527
    invoke-direct/range {v0 .. v9}, Lcom/local/deepseekshell/u0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 528
    .line 529
    .line 530
    invoke-interface {v11, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 531
    .line 532
    .line 533
    return-void

    .line 534
    :goto_4
    const-string v3, "operation"

    .line 535
    .line 536
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 537
    .line 538
    .line 539
    move-result-object v3

    .line 540
    const-string v6, "input"

    .line 541
    .line 542
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 543
    .line 544
    .line 545
    move-result-object v6

    .line 546
    const-string v7, "core.capabilities"

    .line 547
    .line 548
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 549
    .line 550
    .line 551
    move-result v7

    .line 552
    if-eqz v7, :cond_16

    .line 553
    .line 554
    if-eqz v6, :cond_16

    .line 555
    .line 556
    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    .line 557
    .line 558
    .line 559
    move-result v7

    .line 560
    if-nez v7, :cond_16

    .line 561
    .line 562
    move v7, v8

    .line 563
    goto :goto_5

    .line 564
    :cond_16
    move v7, v11

    .line 565
    :goto_5
    iget v12, v1, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 566
    .line 567
    if-eq v12, v8, :cond_17

    .line 568
    .line 569
    if-nez v7, :cond_17

    .line 570
    .line 571
    move-wide v12, v4

    .line 572
    new-instance v5, Lcom/local/deepseekshell/c$a;

    .line 573
    .line 574
    const-string v0, "\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u540c\u610f\u670d\u52a1\u5668\u5904\u7406\u8bf4\u660e\u540e\u4f7f\u7528\u589e\u5f3a\u529f\u80fd"

    .line 575
    .line 576
    invoke-direct {v5, v2, v0, v11}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 577
    .line 578
    .line 579
    move-object v0, v1

    .line 580
    move-object v4, v9

    .line 581
    move-wide v2, v12

    .line 582
    move-object/from16 v1, p2

    .line 583
    .line 584
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->t4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/Exception;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 585
    .line 586
    .line 587
    return-void

    .line 588
    :cond_17
    :try_start_3
    iget-object v12, v1, Lcom/local/deepseekshell/MainActivity;->coreNetwork:Ljava/util/concurrent/ExecutorService;

    .line 589
    .line 590
    move-object v2, v3

    .line 591
    move-object v3, v6

    .line 592
    move-object v6, v0

    .line 593
    new-instance v0, Lcom/local/deepseekshell/q0;

    .line 594
    .line 595
    move-object/from16 v8, p2

    .line 596
    .line 597
    invoke-direct/range {v0 .. v10}, Lcom/local/deepseekshell/q0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;JLjava/lang/String;ZLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 598
    .line 599
    .line 600
    move-wide v2, v4

    .line 601
    :try_start_4
    invoke-interface {v12, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 602
    .line 603
    .line 604
    return-void

    .line 605
    :catch_0
    move-wide v2, v4

    .line 606
    :catch_1
    :try_start_5
    new-instance v5, Lcom/local/deepseekshell/c$a;

    .line 607
    .line 608
    const-string v0, "core_busy"

    .line 609
    .line 610
    const-string v1, "\u5904\u7406\u961f\u5217\u5df2\u6ee1\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 611
    .line 612
    invoke-direct {v5, v0, v1, v11}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 613
    .line 614
    .line 615
    move-object/from16 v0, p0

    .line 616
    .line 617
    move-object/from16 v1, p2

    .line 618
    .line 619
    move-object v4, v9

    .line 620
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->t4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/Exception;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 621
    .line 622
    .line 623
    :catch_2
    :cond_18
    :goto_6
    return-void
.end method

.method public P1(I)I
    .locals 0

    .line 1
    int-to-float p1, p1

    .line 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 11
    .line 12
    mul-float/2addr p1, p0

    .line 13
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public Q1(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p2, :cond_0

    .line 3
    .line 4
    move-object v2, v0

    .line 5
    goto :goto_0

    .line 6
    :cond_0
    :try_start_0
    invoke-static/range {p1 .. p2}, Lcom/local/deepseekshell/j0;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    :goto_0
    if-eqz p2, :cond_2

    .line 11
    .line 12
    if-eqz v2, :cond_1

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 16
    .line 17
    const-string v2, "\u9884\u8bbe\u4e0d\u5b58\u5728"

    .line 18
    .line 19
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    :catch_0
    move-exception v0

    .line 24
    goto/16 :goto_5

    .line 25
    .line 26
    :cond_2
    :goto_1
    const-string v3, "\u672c\u5730\u9884\u8bbe\u7f16\u8f91"

    .line 27
    .line 28
    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v4, "\u540d\u79f0"

    .line 33
    .line 34
    invoke-virtual {p0, v3, v4}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const-string v4, ""

    .line 38
    .line 39
    if-nez v2, :cond_3

    .line 40
    .line 41
    move-object v5, v4

    .line 42
    goto :goto_2

    .line 43
    :cond_3
    const-string v5, "title"

    .line 44
    .line 45
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    :goto_2
    const-string v6, "\u9884\u8bbe\u540d\u79f0"

    .line 50
    .line 51
    const/4 v7, 0x0

    .line 52
    invoke-virtual {p0, v3, v6, v5, v7}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    invoke-virtual {v5, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 57
    .line 58
    .line 59
    new-instance v6, Landroid/text/InputFilter$LengthFilter;

    .line 60
    .line 61
    const/16 v8, 0x28

    .line 62
    .line 63
    invoke-direct {v6, v8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    .line 64
    .line 65
    .line 66
    const/4 v8, 0x1

    .line 67
    new-array v8, v8, [Landroid/text/InputFilter;

    .line 68
    .line 69
    aput-object v6, v8, v7

    .line 70
    .line 71
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 72
    .line 73
    .line 74
    const-string v6, "\u63d0\u793a\u8bcd\uff08\u8f83\u957f\u5185\u5bb9\u5efa\u8bae\u4f7f\u7528\u6587\u4ef6\u9884\u8bbe\uff09"

    .line 75
    .line 76
    invoke-virtual {p0, v3, v6}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    move-object v6, v4

    .line 80
    move-object v4, v5

    .line 81
    new-instance v5, Landroid/widget/EditText;

    .line 82
    .line 83
    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 84
    .line 85
    .line 86
    const-string v7, "\u9884\u8bbe\u5185\u5bb9"

    .line 87
    .line 88
    invoke-virtual {v5, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41600000    # 14.0f
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v7, 0x0
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setAllCaps(Z)V
    const/4 v7, 0x2
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 89
    .line 90
    .line 91
    const-string v7, "\u8f93\u5165\u6216\u7c98\u8d34\u63d0\u793a\u8bcd"

    .line 92
    .line 93
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 94
    .line 95
    .line 96
    if-nez v2, :cond_4

    .line 97
    .line 98
    move-object v2, v6

    .line 99
    goto :goto_3

    .line 100
    :cond_4
    const-string v6, "content"

    .line 101
    .line 102
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    :goto_3
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    .line 108
    .line 109
    const v2, 0x24001

    .line 110
    .line 111
    .line 112
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setInputType(I)V

    .line 113
    .line 114
    .line 115
    const/16 v2, 0x30

    .line 116
    .line 117
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    .line 119
    .line 120
    const/4 v2, 0x6

    .line 121
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setMinLines(I)V

    .line 122
    .line 123
    .line 124
    const/16 v2, 0xc

    .line 125
    .line 126
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 127
    .line 128
    .line 129
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 130
    .line 131
    const/4 v6, -0x2

    .line 132
    const/4 v7, -0x1

    .line 133
    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v3, v5, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    .line 138
    .line 139
    new-instance v2, Landroid/widget/ScrollView;

    .line 140
    .line 141
    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 145
    .line 146
    .line 147
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    if-nez p2, :cond_5

    .line 152
    .line 153
    const-string v6, "\u65b0\u5efa\u672c\u5730\u9884\u8bbe"

    .line 154
    .line 155
    goto :goto_4

    .line 156
    :cond_5
    const-string v6, "\u7f16\u8f91\u672c\u5730\u9884\u8bbe"

    .line 157
    .line 158
    :goto_4
    invoke-virtual {v3, v6}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 159
    .line 160
    .line 161
    move-result-object v3

    .line 162
    invoke-virtual {v3, v2}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    const-string v3, "\u53d6\u6d88"

    .line 167
    .line 168
    invoke-virtual {v2, v3, v0}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    const-string v3, "\u786e\u5b9a"

    .line 173
    .line 174
    invoke-virtual {v2, v3, v0}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    invoke-virtual {v0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    invoke-static {v0}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 186
    .line 187
    .line 188
    move-result-object v2

    .line 189
    const/16 v3, 0x10

    .line 190
    .line 191
    invoke-virtual {v2, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v0, v7}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 195
    .line 196
    .line 197
    move-result-object v8

    .line 198
    move-object v7, v0

    .line 199
    new-instance v0, Lo90;

    .line 200
    .line 201
    move-object v1, p0

    .line 202
    move-object v2, p1

    .line 203
    move-object v3, p2

    .line 204
    move-object v6, p3

    .line 205
    invoke-direct/range {v0 .. v7}, Lo90;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    .line 210
    .line 211
    return-void

    .line 212
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    return-void
.end method

.method public S1()V
    .locals 7

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageSending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 21
    .line 22
    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 23
    .line 24
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 25
    .line 26
    new-instance v1, Lt90;

    .line 27
    .line 28
    const/4 v6, 0x1

    .line 29
    move-object v2, p0

    .line 30
    invoke-direct/range {v1 .. v6}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;JI)V

    .line 31
    .line 32
    .line 33
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    :goto_0
    return-void
.end method

.method public T1(Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dialogs:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public U1()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    return p0

    .line 12
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 13
    return p0
.end method

.method public V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 1

    .line 1
    new-instance v0, Landroid/widget/EditText;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    .line 11
    .line 12
    const/high16 p0, 0x41600000    # 14.0f

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 15
    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 19
    .line 20
    .line 21
    if-eqz p4, :cond_0

    .line 22
    .line 23
    const/16 p0, 0x81

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const p0, 0x80001

    .line 27
    .line 28
    .line 29
    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setInputType(I)V

    .line 30
    .line 31
    .line 32
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    .line 33
    .line 34
    const/4 p2, -0x1

    .line 35
    const/4 p3, -0x2

    .line 36
    invoke-direct {p0, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    .line 41
    .line 42
    return-object v0
.end method

.method public e4(Ljava/lang/String;)V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 3
    .line 4
    iput v0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 5
    .line 6
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 7
    .line 8
    const-wide/16 v2, 0x1

    .line 9
    .line 10
    add-long/2addr v0, v2

    .line 11
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 12
    .line 13
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 14
    .line 15
    add-long/2addr v0, v2

    .line 16
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 17
    .line 18
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 19
    .line 20
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->E1()V

    .line 26
    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->exportAttachmentId:Ljava/lang/String;

    .line 30
    .line 31
    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 32
    .line 33
    add-long/2addr v4, v2

    .line 34
    iput-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 35
    .line 36
    iget-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->ballGeneration:J

    .line 37
    .line 38
    add-long/2addr v4, v2

    .line 39
    iput-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->ballGeneration:J

    .line 40
    .line 41
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundPickerOwner:Ljava/lang/String;

    .line 42
    .line 43
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->ballPickerOwner:Ljava/lang/String;

    .line 44
    .line 45
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 46
    .line 47
    invoke-virtual {v1}, Lcom/local/deepseekshell/a0;->g()V

    .line 48
    .line 49
    .line 50
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 51
    .line 52
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/a0;->t(Landroid/graphics/Bitmap;)V

    .line 53
    .line 54
    .line 55
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 56
    .line 57
    if-eqz v1, :cond_0

    .line 58
    .line 59
    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 60
    .line 61
    .line 62
    :cond_0
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 63
    .line 64
    if-eqz v1, :cond_1

    .line 65
    .line 66
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 67
    .line 68
    .line 69
    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->H1()V

    .line 70
    .line 71
    .line 72
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 73
    .line 74
    if-eqz v1, :cond_2

    .line 75
    .line 76
    invoke-interface {v1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 80
    .line 81
    :cond_2
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->G1()V

    .line 82
    .line 83
    .line 84
    if-nez p1, :cond_3

    .line 85
    .line 86
    const-string p1, "\u8bf7\u91cd\u65b0\u767b\u5f55"

    .line 87
    .line 88
    :cond_3
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->H4(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method public f4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 13

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    new-instance v1, Ll90;

    .line 4
    .line 5
    move-object v2, p0

    .line 6
    move-object v3, p1

    .line 7
    move-object v4, p2

    .line 8
    move-object/from16 v5, p3

    .line 9
    .line 10
    move/from16 v8, p4

    .line 11
    .line 12
    move-wide/from16 v6, p5

    .line 13
    .line 14
    move-object/from16 v9, p7

    .line 15
    .line 16
    move-object/from16 v10, p8

    .line 17
    .line 18
    move-object/from16 v11, p9

    .line 19
    .line 20
    move-object/from16 v12, p10

    .line 21
    .line 22
    invoke-direct/range {v1 .. v12}, Ll90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public g4(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 9

    .line 1
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0, p1, v1, p3}, Lcom/local/deepseekshell/MainActivity;->Q1(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v2, "\u672c\u5730\u9884\u8bbe"

    .line 17
    .line 18
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v2, "\u7f16\u8f91\u5f53\u524d\u9884\u8bbe"

    .line 23
    .line 24
    const-string v3, "\u5220\u9664\u5f53\u524d\u9884\u8bbe"

    .line 25
    .line 26
    const-string v4, "\u65b0\u5efa\u9884\u8bbe"

    .line 27
    .line 28
    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    new-instance v3, Lpa0;

    .line 33
    .line 34
    const/4 v8, 0x1

    .line 35
    move-object v4, p0

    .line 36
    move-object v5, p1

    .line 37
    move-object v6, p2

    .line 38
    move-object v7, p3

    .line 39
    invoke-direct/range {v3 .. v8}, Lpa0;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2, v3}, Lcom/local/deepseekshell/b1$b;->f([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    const-string p1, "\u5173\u95ed"

    .line 47
    .line 48
    invoke-virtual {p0, p1, v1}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public h4()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->darkBackground:Z

    .line 2
    .line 3
    return p0
.end method

.method public i4()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/local/deepseekshell/MainActivity;->j4(Lorg/json/JSONObject;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public k4(Z)V
    .locals 13
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .line 1
    const-string v0, "\n"

    .line 2
    .line 3
    iget-boolean v1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->E1()V

    .line 9
    .line 10
    .line 11
    iget-wide v1, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 12
    .line 13
    const-wide/16 v3, 0x1

    .line 14
    .line 15
    add-long/2addr v1, v3

    .line 16
    iput-wide v1, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    const/4 v2, 0x1

    .line 20
    if-eqz p1, :cond_1

    .line 21
    .line 22
    iget p1, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 23
    .line 24
    if-ne p1, v2, :cond_1

    .line 25
    .line 26
    move p1, v2

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    move p1, v1

    .line 29
    :goto_0
    iput-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    invoke-static {p0}, Lcom/local/deepseekshell/AccountHealth;->onPageChanged(Landroid/app/Activity;)V

    .line 30
    .line 31
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    if-eqz p1, :cond_2

    .line 35
    .line 36
    invoke-interface {p1, v3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    iput-object v3, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 40
    .line 41
    :cond_2
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->G1()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->i4()Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_3

    .line 49
    .line 50
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->l4(Z)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_3
    new-instance p1, Landroid/webkit/WebView;

    .line 57
    .line 58
    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 59
    .line 60
    .line 61
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    invoke-static {p0, p1}, Lcom/local/deepseekshell/SkillBridge;->install(Landroid/app/Activity;Landroid/webkit/WebView;)V

    .line 62
    .line 63
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 64
    .line 65
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 66
    .line 67
    .line 68
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 69
    .line 70
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 71
    .line 72
    iget-object v5, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 73
    .line 74
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    .line 75
    .line 76
    .line 77
    move-result v5

    .line 78
    sub-int/2addr v5, v2

    .line 79
    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 84
    .line 85
    const/4 v7, -0x1

    .line 86
    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1, v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 90
    .line 91
    .line 92
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 93
    .line 94
    invoke-virtual {p1}, Lcom/local/deepseekshell/a0;->g()V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->q4()V

    .line 98
    .line 99
    .line 100
    iput-boolean v1, p0, Lcom/local/deepseekshell/MainActivity;->darkBackground:Z

    .line 101
    .line 102
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->p4()V

    .line 103
    .line 104
    .line 105
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 106
    .line 107
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 124
    .line 125
    .line 126
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    .line 127
    .line 128
    .line 129
    move-result-object p1

    .line 130
    invoke-virtual {p1, v2}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 131
    .line 132
    .line 133
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 138
    .line 139
    invoke-virtual {p1, v4, v1}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 140
    .line 141
    .line 142
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 143
    .line 144
    const-string v4, "https://appassets.androidplatform.net"

    .line 145
    .line 146
    const-string v5, "https://chat.deepseek.com"

    .line 147
    .line 148
    filled-new-array {v4, v5}, [Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v6

    .line 152
    new-instance v7, Ljava/util/HashSet;

    .line 153
    .line 154
    const/4 v8, 0x2

    .line 155
    invoke-direct {v7, v8}, Ljava/util/HashSet;-><init>(I)V

    .line 156
    .line 157
    .line 158
    move v9, v1

    .line 159
    :goto_1
    const-string v10, "duplicate element: "

    .line 160
    .line 161
    if-ge v9, v8, :cond_5

    .line 162
    .line 163
    aget-object v11, v6, v9

    .line 164
    .line 165
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v7, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 169
    .line 170
    .line 171
    move-result v12

    .line 172
    if-eqz v12, :cond_4

    .line 173
    .line 174
    add-int/lit8 v9, v9, 0x1

    .line 175
    .line 176
    goto :goto_1

    .line 177
    :cond_4
    invoke-static {v11, v10}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    return-void

    .line 185
    :cond_5
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 186
    .line 187
    .line 188
    move-result-object v6

    .line 189
    new-instance v7, Laa;

    .line 190
    .line 191
    const/16 v9, 0x16

    .line 192
    .line 193
    invoke-direct {v7, p0, v9}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 194
    .line 195
    .line 196
    sget-boolean v9, Lz31;->a:Z

    .line 197
    .line 198
    sget-object v9, Lc41;->c:Lj4;

    .line 199
    .line 200
    invoke-virtual {v9}, Lk4;->b()Z

    .line 201
    .line 202
    .line 203
    move-result v9

    .line 204
    if-eqz v9, :cond_b

    .line 205
    .line 206
    invoke-static {p1}, Lz31;->b(Landroid/webkit/WebView;)Le41;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    new-array v9, v1, [Ljava/lang/String;

    .line 211
    .line 212
    invoke-interface {v6, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    move-result-object v6

    .line 216
    check-cast v6, [Ljava/lang/String;

    .line 217
    .line 218
    iget-object p1, p1, Le41;->a:Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;

    .line 219
    .line 220
    new-instance v9, Ly31;

    .line 221
    .line 222
    invoke-direct {v9, v7, v1}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 223
    .line 224
    .line 225
    new-instance v7, Lld;

    .line 226
    .line 227
    invoke-direct {v7, v9}, Lld;-><init>(Ly31;)V

    .line 228
    .line 229
    .line 230
    const-string v9, "ShellNative"

    .line 231
    .line 232
    invoke-interface {p1, v9, v6, v7}, Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;->addWebMessageListener(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/reflect/InvocationHandler;)V

    .line 233
    .line 234
    .line 235
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 236
    .line 237
    const-string v6, "bridge.js"

    .line 238
    .line 239
    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v6

    .line 243
    filled-new-array {v4, v5}, [Ljava/lang/Object;

    .line 244
    .line 245
    .line 246
    move-result-object v4

    .line 247
    new-instance v7, Ljava/util/HashSet;

    .line 248
    .line 249
    invoke-direct {v7, v8}, Ljava/util/HashSet;-><init>(I)V

    .line 250
    .line 251
    .line 252
    move v9, v1

    .line 253
    :goto_2
    if-ge v9, v8, :cond_7

    .line 254
    .line 255
    aget-object v11, v4, v9

    .line 256
    .line 257
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    invoke-virtual {v7, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v12

    .line 264
    if-eqz v12, :cond_6

    .line 265
    .line 266
    add-int/lit8 v9, v9, 0x1

    .line 267
    .line 268
    goto :goto_2

    .line 269
    :cond_6
    invoke-static {v11, v10}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v4

    .line 273
    invoke-static {v4}, Lw9;->i(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    move-object v4, v3

    .line 277
    goto :goto_3

    .line 278
    :cond_7
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 279
    .line 280
    .line 281
    move-result-object v4

    .line 282
    :goto_3
    invoke-static {p1, v6, v4}, Lz31;->a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;)V

    .line 283
    .line 284
    .line 285
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 286
    .line 287
    new-instance v4, Ljava/lang/StringBuilder;

    .line 288
    .line 289
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 290
    .line 291
    .line 292
    iget v6, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 293
    .line 294
    if-ne v6, v2, :cond_8

    .line 295
    .line 296
    new-instance v6, Ljava/lang/StringBuilder;

    .line 297
    .line 298
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 299
    .line 300
    .line 301
    const-string v7, "protocol.js"

    .line 302
    .line 303
    invoke-virtual {p0, v7}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object v7

    .line 307
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    .line 309
    .line 310
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "skill-runtime.js"

    invoke-virtual {p0, v7}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    .line 312
    .line 313
    const-string v7, "official.js"

    .line 314
    .line 315
    invoke-virtual {p0, v7}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v7

    .line 319
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    .line 321
    .line 322
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    goto :goto_4

    .line 330
    :cond_8
    const-string v0, ""

    .line 331
    .line 332
    :goto_4
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "protocol-guard.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "oneshot-prompt.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "readaloud.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    .line 334
    .line 335
    const-string v0, "appearance.js"

    .line 336
    .line 337
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-static {p0}, Lcom/local/deepseekshell/BeautyAssets;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    .line 344
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    move-result-object v4

    .line 352
    new-instance v5, Ljava/util/HashSet;

    .line 353
    .line 354
    invoke-direct {v5, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 355
    .line 356
    .line 357
    aget-object v1, v4, v1

    .line 358
    .line 359
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v5, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    if-eqz v2, :cond_9

    .line 367
    .line 368
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 369
    .line 370
    .line 371
    move-result-object v3

    .line 372
    goto :goto_5

    .line 373
    :cond_9
    invoke-static {v1, v10}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v1

    .line 377
    invoke-static {v1}, Lw9;->i(Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    :goto_5
    invoke-static {p1, v0, v3}, Lz31;->a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;)V

    # API HTML loads its adapter separately. Install presentation on its local
    # origin without also installing official-site request hooks there.
    const-string v0, "https://appassets.androidplatform.net"

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-static {p0}, Lcom/local/deepseekshell/BeautyAssets;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Lz31;->a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 381
    .line 382
    .line 383
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 384
    .line 385
    new-instance v0, Lcom/local/deepseekshell/MainActivity$d;

    .line 386
    .line 387
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MainActivity$d;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 388
    .line 389
    .line 390
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 391
    .line 392
    .line 393
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 394
    .line 395
    new-instance v0, Lcom/local/deepseekshell/MainActivity$e;

    .line 396
    .line 397
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MainActivity$e;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 401
    .line 402
    .line 403
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 404
    .line 405
    iget-boolean p0, p0, Lcom/local/deepseekshell/MainActivity;->api:Z

    .line 406
    .line 407
    if-eqz p0, :cond_a

    .line 408
    .line 409
    const-string p0, "https://appassets.androidplatform.net/"

    .line 410
    .line 411
    goto :goto_6

    .line 412
    :cond_a
    const-string p0, "https://chat.deepseek.com/"

    .line 413
    .line 414
    :goto_6
    invoke-virtual {p1, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    return-void

    .line 418
    :catch_0
    const-string p1, "\u5185\u7f6e\u8d44\u6e90\u7f3a\u5931"

    .line 419
    .line 420
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    return-void

    .line 424
    :cond_b
    const-string p0, "This method is not supported by the current version of the framework and the current WebView APK"

    .line 425
    .line 426
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    return-void
.end method

.method public l4(Z)V
    .locals 10

    .line 1
    const-string v0, "\n"

    .line 2
    .line 3
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 4
    .line 5
    move-object v5, v3

    .line 6
    iget-wide v3, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    :try_start_0
    new-instance v1, Lcom/local/deepseekshell/i1;

    .line 11
    .line 12
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->rendererAssets:Lcom/local/deepseekshell/g1;

    .line 13
    .line 14
    new-instance v6, Lcom/local/deepseekshell/n0;

    .line 15
    .line 16
    invoke-direct {v6, v3, v4, p0, v5}, Lcom/local/deepseekshell/n0;-><init>(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-direct {v1, p0, v2, v6}, Lcom/local/deepseekshell/i1;-><init>(Landroid/content/Context;Lcom/local/deepseekshell/g1;Lcom/local/deepseekshell/i1$a;)V

    .line 20
    .line 21
    .line 22
    :goto_0
    move-object v7, v1

    .line 23
    goto :goto_1

    .line 24
    :catch_0
    move-object v2, p0

    .line 25
    goto/16 :goto_4

    .line 26
    .line 27
    :cond_0
    const/4 v1, 0x0

    .line 28
    goto :goto_0

    .line 29
    :goto_1
    const/4 v8, 0x1

    .line 30
    new-array v6, v8, [Lcom/local/deepseekshell/e0;

    .line 31
    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    .line 36
    .line 37
    const-string v2, "gecko-extension/page.js"

    .line 38
    .line 39
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v2, "bridge.js"

    .line 50
    .line 51
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    iget v2, p0, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 62
    .line 63
    if-ne v2, v8, :cond_2

    .line 64
    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 68
    .line 69
    .line 70
    const-string v9, "protocol.js"

    .line 71
    .line 72
    invoke-virtual {p0, v9}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v9

    .line 76
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "skill-runtime.js"

    invoke-virtual {p0, v9}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    if-eqz p1, :cond_1

    .line 83
    .line 84
    const-string v9, "adapter.js"

    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_1
    const-string v9, "official.js"

    .line 88
    .line 89
    :goto_2
    invoke-virtual {p0, v9}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v9

    .line 93
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    goto :goto_3

    .line 104
    :cond_2
    const-string v0, ""

    .line 105
    .line 106
    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "protocol-guard.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "oneshot-prompt.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "readaloud.js"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string v0, "appearance.js"

    .line 110
    .line 111
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->y1(Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    invoke-static {p0}, Lcom/local/deepseekshell/BeautyAssets;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    new-instance v9, Lcom/local/deepseekshell/e0;

    .line 123
    .line 124
    new-instance v1, Lcom/local/deepseekshell/MainActivity$c;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    .line 126
    move-object v2, p0

    .line 127
    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity$c;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;[Lcom/local/deepseekshell/e0;)V

    .line 128
    .line 129
    .line 130
    move-object p0, v6

    .line 131
    move v4, p1

    .line 132
    move-object v6, v0

    .line 133
    move-object v3, v5

    .line 134
    invoke-static {v2, v3, v4}, Lcom/local/deepseekshell/OfficialAccounts;->browserScope(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v3
    move-object v5, v7

    .line 135
    move-object v7, v1

    .line 136
    move-object v1, v9

    .line 137
    invoke-direct/range {v1 .. v7}, Lcom/local/deepseekshell/e0;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/local/deepseekshell/i1;Ljava/lang/String;Lcom/local/deepseekshell/e0$g;)V

    .line 138
    .line 139
    .line 140
    const/4 p1, 0x0

    .line 141
    aput-object v1, p0, p1

    .line 142
    .line 143
    iput-object v1, v2, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 144
    .line 145
    iget-object p0, v2, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 146
    .line 147
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 148
    .line 149
    .line 150
    move-result v0

    .line 151
    sub-int/2addr v0, v8

    .line 152
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 157
    .line 158
    const/4 v4, -0x1

    .line 159
    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {p0, v1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 163
    .line 164
    .line 165
    iget-object p0, v2, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 166
    .line 167
    invoke-virtual {p0}, Lcom/local/deepseekshell/a0;->g()V

    .line 168
    .line 169
    .line 170
    invoke-virtual {v2}, Lcom/local/deepseekshell/MainActivity;->q4()V

    .line 171
    .line 172
    .line 173
    iput-boolean p1, v2, Lcom/local/deepseekshell/MainActivity;->darkBackground:Z

    .line 174
    .line 175
    invoke-virtual {v2}, Lcom/local/deepseekshell/MainActivity;->p4()V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v1}, Lcom/local/deepseekshell/e0;->d0()V

    .line 179
    .line 180
    .line 181
    iget-boolean p0, v2, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 182
    .line 183
    invoke-virtual {v1, p0}, Lcom/local/deepseekshell/e0;->J(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 184
    .line 185
    .line 186
    return-void

    .line 187
    :catch_1
    :goto_4
    const-string p0, "\u517c\u5bb9\u5185\u6838\u542f\u52a8\u5931\u8d25\uff0c\u672a\u6e05\u9664\u672c\u673a\u6570\u636e"

    .line 188
    .line 189
    invoke-virtual {v2, p0}, Lcom/local/deepseekshell/MainActivity;->C1(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    return-void
.end method

.method public O4()V
    .locals 2
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z
    if-eqz v0, :done
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z
    move-result v0
    if-nez v0, :open
    const-string v0, "\u8bf7\u5148\u505c\u6b62\u751f\u6210"
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    return-void
    :open
    :try_start
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;
    invoke-static {v0}, Lcom/local/deepseekshell/d1;->c(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->v1(Lorg/json/JSONObject;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    return-void
    :failed
    const-string v0, "API \u8bbe\u7f6e\u8bfb\u53d6\u5931\u8d25"
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    :done
    return-void
.end method

.method public Q4()V
    .locals 4
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;
    const/4 v1, 0x0
    if-eqz v0, :webview
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    const-string v3, "beauty-open"
    invoke-virtual {v0, v3, v2, v1}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    return-void
    :webview
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :missing
    const-string v2, "window.__shellOpenBeauty?.()"
    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    return-void
    :missing
    const-string v0, "\u7f8e\u5316\u9875\u9762\u5c1a\u672a\u5c31\u7eea"
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    return-void
.end method

.method public R4()V
    .locals 0
    invoke-static {p0}, Lcom/local/deepseekshell/OfflineAbout;->show(Lcom/local/deepseekshell/MainActivity;)V
    return-void
.end method

.method public T4()V
    .locals 0
    return-void
.end method


.method public V4()V
    .locals 4

    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    const-string v1, "mode"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "api"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :ready

    const-string v0, "请先保存设置并进入自接 API 模式"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    return-void

    :ready
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    const/4 v1, 0x0

    if-eqz v0, :webview

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "context-compress-arm"

    invoke-virtual {v0, v3, v2, v1}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V

    return-void

    :webview
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :missing

    const-string v2, "window.__shellArmContextCompact?.()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    :missing
    const-string v0, "API 页面尚未就绪，请稍后重试"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    return-void
.end method

.method public n4()Lcom/local/deepseekshell/b1$b;
    .locals 3

    .line 1
    new-instance v0, Lcom/local/deepseekshell/b1$b;

    .line 2
    .line 3
    new-instance v1, Leb0;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v1, p0, v2}, Leb0;-><init>(Ljava/lang/Object;I)V

    .line 7
    .line 8
    .line 9
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/b1$b;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/function/Supplier;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public W4()V
    .locals 3
    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener;
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/UpdateCheckListener;-><init>(Landroid/app/Activity;)V
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/UpdateCheckListener;->onClick(Landroid/content/DialogInterface;I)V
    return-void
.end method

.method public o4()V
    .locals 15

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->U1()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_1

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_1

    .line 22
    .line 23
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    const-string v0, "\u5feb\u6377\u8bbe\u7f6e"

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const/16 v2, 0xa

    .line 36
    .line 37
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 46
    .line 47
    .line 48
    move-result v5

    .line 49
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 54
    .line 55
    .line 56
    invoke-static {p0}, Lcom/local/deepseekshell/k1;->p(Landroid/content/Context;)I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    const/16 v4, 0x16

    .line 61
    .line 62
    invoke-static {p0, v3, v4}, Lcom/local/deepseekshell/k1;->n(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 67
    .line 68
    .line 69
    const/4 v3, 0x1

    .line 70
    invoke-virtual {v1, v3}, Landroid/view/View;->setClipToOutline(Z)V

    .line 71
    .line 72
    .line 73
    new-instance v4, Landroid/widget/TextView;

    .line 74
    .line 75
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->titleSize(Lorg/json/JSONObject;)I

    move-result v0

    int-to-float v0, v0

    .line 82
    .line 83
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    .line 85
    .line 86
    invoke-static {p0}, Lcom/local/deepseekshell/k1;->l(Landroid/content/Context;)I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    .line 92
    .line 93
    const/16 v0, 0xc

    .line 94
    .line 95
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    const/4 v6, 0x4

    .line 100
    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 101
    .line 102
    .line 103
    move-result v7

    .line 104
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 105
    .line 106
    .line 107
    move-result v8

    .line 108
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    invoke-virtual {v4, v5, v7, v8, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 116
    .line 117
    .line 118
    const/4 v6, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const/4 v5, 0x0
    const-string v4, "\u63d0\u793a\u8bcd\u4e0e\u589e\u5f3a\n\u63d0\u793a\u8bcd\u3001SKILL \u4e0e\u8bb0\u5fc6"
    aput-object v4, v2, v5

    const/4 v5, 0x1
    const-string v4, "API \u4e0e\u5185\u6838\n\u8fde\u63a5\u3001\u6a21\u578b\u4e0e\u4e0a\u4e0b\u6587"
    aput-object v4, v2, v5

    const/4 v5, 0x2
    const-string v4, "\u5916\u89c2\u4e0e\u80cc\u666f\n\u804a\u5929\u6837\u5f0f\u4e0e\u80cc\u666f"
    aput-object v4, v2, v5

    const/4 v5, 0x3
    const-string v4, "\u5237\u65b0\u9875\u9762\n\u91cd\u8f7d\u5f53\u524d\u4f1a\u8bdd\u9875\u9762"
    aput-object v4, v2, v5

    const/4 v5, 0x4
    const-string v4, "\u5173\u4e8e\n\u7248\u672c\u8bb0\u5f55\u3001\u5e2e\u52a9\u4e0e\u58f0\u660e"
    aput-object v4, v2, v5

    new-array v9, v6, [Ljava/lang/Runnable;

    const/4 v10, 0x0

    new-instance v4, Laa0;
    const/4 v5, 0x6
    invoke-direct {v4, p0, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V
    aput-object v4, v9, v10

    new-instance v4, Laa0;
    const/16 v5, 0xb
    invoke-direct {v4, p0, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V
    aput-object v4, v9, v3

    new-instance v4, Laa0;
    const/4 v5, 0x7
    invoke-direct {v4, p0, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V
    const/4 v5, 0x2
    aput-object v4, v9, v5

    new-instance v4, Laa0;
    const/16 v5, 0x8
    invoke-direct {v4, p0, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V
    const/4 v5, 0x3
    aput-object v4, v9, v5

    new-instance v4, Laa0;
    const/16 v5, 0xc
    invoke-direct {v4, p0, v5}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V
    const/4 v5, 0x4
    aput-object v4, v9, v5
    move v4, v10

    .line 170
    :goto_0
    if-ge v4, v6, :cond_2

    .line 171
    .line 172
    new-instance v5, Landroid/widget/Button;

    .line 173
    .line 174
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 175
    .line 176
    .line 177
    invoke-static {v5, v10}, Lcom/local/deepseekshell/k1;->c(Landroid/widget/Button;Z)V

    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-static {v7}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 178
    .line 179
    .line 180
    new-instance v7, Ljava/lang/StringBuilder;

    .line 181
    .line 182
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    .line 184
    .line 185
    aget-object v8, v2, v4

    .line 186
    .line 187
    const-string v12, "\n"

    invoke-virtual {v8, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    invoke-static {p0}, Lcom/local/deepseekshell/k1;->l(Landroid/content/Context;)I

    move-result v12

    const v11, 0xffffff

    and-int/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v12, v8, v10

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "#%06X"

    invoke-static {v14, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v11, "<b>"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v11, v13, v10

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\u00a0\u00a0\u00a0\u203a</b><br><small><font color=\""

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\">"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x1

    aget-object v11, v13, v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "</font></small>"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v7

    .line 199
    invoke-static {v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x2

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 200
    .line 201
    .line 202
    aget-object v7, v2, v4

    .line 203
    .line 204
    invoke-virtual {v5, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 205
    .line 206
    .line 207
    const v7, 0x800013

    .line 208
    .line 209
    .line 210
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 211
    .line 212
    .line 213
    invoke-static {p0, v10, v0}, Lcom/local/deepseekshell/k1;->m(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    .line 214
    .line 215
    .line 216
    move-result-object v7

    .line 217
    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 218
    .line 219
    .line 220
    aget-object v7, v9, v4

    .line 221
    .line 222
    new-instance v8, Lwa0;

    .line 223
    .line 224
    invoke-direct {v8, p0, v7, v3}, Lwa0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Object;I)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {v5, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    .line 229
    .line 230
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 231
    .line 232
    const/16 v8, 0x3c

    .line 233
    .line 234
    invoke-virtual {p0, v8}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 235
    .line 236
    .line 237
    move-result v8

    .line 238
    const/4 v11, -0x1

    .line 239
    invoke-direct {v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x4

    invoke-virtual {p0, v8}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    move-result v8

    iput v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 240
    .line 241
    .line 242
    invoke-virtual {v1, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    .line 244
    .line 245
    add-int/lit8 v4, v4, 0x1

    .line 246
    .line 247
    goto :goto_0

    .line 248
    :cond_2
    invoke-static {p0, v1}, Lcom/local/deepseekshell/PersonaMarketLauncher;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    new-instance v0, Lcom/local/deepseekshell/e;

    .line 249
    .line 250
    invoke-direct {v0, v1}, Lcom/local/deepseekshell/e;-><init>(Landroid/view/View;)V

    .line 251
    .line 252
    .line 253
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 254
    .line 255
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 256
    .line 257
    invoke-virtual {v1, v3}, Lcom/local/deepseekshell/a0;->l(Z)V

    .line 258
    .line 259
    .line 260
    new-instance v1, Lcb0;

    .line 261
    .line 262
    invoke-direct {v1, p0}, Lcb0;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 266
    .line 267
    .line 268
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 269
    .line 270
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 271
    .line 272
    iget-object p0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 273
    .line 274
    invoke-virtual {v0, v1, p0}, Lcom/local/deepseekshell/e;->b(Landroid/view/View;Landroid/view/View;)V

    .line 275
    .line 276
    .line 277
    :cond_3
    :goto_1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 11

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0xfcc

    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-ne p1, v0, :cond_1

    .line 9
    .line 10
    iget-object v7, p0, Lcom/local/deepseekshell/MainActivity;->ballPickerOwner:Ljava/lang/String;

    .line 11
    .line 12
    iput-object v2, p0, Lcom/local/deepseekshell/MainActivity;->ballPickerOwner:Ljava/lang/String;

    .line 13
    .line 14
    if-ne p2, v1, :cond_5

    .line 15
    .line 16
    if-eqz p3, :cond_5

    .line 17
    .line 18
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    if-eqz p1, :cond_5

    .line 23
    .line 24
    iget-boolean p1, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 25
    .line 26
    if-eqz p1, :cond_5

    .line 27
    .line 28
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 29
    .line 30
    invoke-static {v7, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    if-nez p1, :cond_0

    .line 35
    .line 36
    goto/16 :goto_0

    .line 37
    .line 38
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    iget-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 43
    .line 44
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 45
    .line 46
    new-instance v3, Lx90;

    .line 47
    .line 48
    const/4 v9, 0x0

    .line 49
    move-object v4, p0

    .line 50
    invoke-direct/range {v3 .. v9}, Lx90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/net/Uri;I)V

    .line 51
    .line 52
    .line 53
    invoke-interface {p1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_1
    move-object v4, p0

    .line 58
    const/16 p0, 0xfcb

    .line 59
    .line 60
    if-ne p1, p0, :cond_3

    .line 61
    .line 62
    iget-object v8, v4, Lcom/local/deepseekshell/MainActivity;->backgroundPickerOwner:Ljava/lang/String;

    .line 63
    .line 64
    iput-object v2, v4, Lcom/local/deepseekshell/MainActivity;->backgroundPickerOwner:Ljava/lang/String;

    .line 65
    .line 66
    if-ne p2, v1, :cond_5

    .line 67
    .line 68
    if-eqz p3, :cond_5

    .line 69
    .line 70
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    if-eqz p0, :cond_5

    .line 75
    .line 76
    iget-boolean p0, v4, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 77
    .line 78
    if-eqz p0, :cond_5

    .line 79
    .line 80
    iget-object p0, v4, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 81
    .line 82
    invoke-static {v8, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-nez p0, :cond_2

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 90
    .line 91
    .line 92
    move-result-object v9

    .line 93
    iget-wide v6, v4, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 94
    .line 95
    iget-object p0, v4, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 96
    .line 97
    move-object v5, v4

    .line 98
    new-instance v4, Lx90;

    .line 99
    .line 100
    const/4 v10, 0x1

    .line 101
    invoke-direct/range {v4 .. v10}, Lx90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/net/Uri;I)V

    .line 102
    .line 103
    .line 104
    invoke-interface {p0, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :cond_3
    const/16 p0, 0xfca

    .line 109
    .line 110
    if-ne p1, p0, :cond_4

    .line 111
    .line 112
    iget-object v8, v4, Lcom/local/deepseekshell/MainActivity;->exportAttachmentId:Ljava/lang/String;

    .line 113
    .line 114
    iput-object v2, v4, Lcom/local/deepseekshell/MainActivity;->exportAttachmentId:Ljava/lang/String;

    .line 115
    .line 116
    if-ne p2, v1, :cond_5

    .line 117
    .line 118
    if-eqz p3, :cond_5

    .line 119
    .line 120
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    if-eqz p0, :cond_5

    .line 125
    .line 126
    if-eqz v8, :cond_5

    .line 127
    .line 128
    iget-boolean p0, v4, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 129
    .line 130
    if-eqz p0, :cond_5

    .line 131
    .line 132
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 133
    .line 134
    .line 135
    move-result-object v9

    .line 136
    iget-object v7, v4, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 137
    .line 138
    iget-object p0, v4, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 139
    .line 140
    move-object v5, v4

    .line 141
    new-instance v4, Lzy;

    .line 142
    .line 143
    move-object v6, v5

    .line 144
    const/4 v5, 0x2

    .line 145
    invoke-direct/range {v4 .. v9}, Lzy;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 146
    .line 147
    .line 148
    invoke-interface {p0, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 149
    .line 150
    .line 151
    return-void

    .line 152
    :cond_4
    const/16 p0, 0xfc9

    .line 153
    .line 154
    if-ne p1, p0, :cond_5

    .line 155
    .line 156
    iget-object p0, v4, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 157
    .line 158
    if-eqz p0, :cond_5

    .line 159
    .line 160
    iput-object v2, v4, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 161
    .line 162
    invoke-static {v4, p2, p3}, Lcom/local/deepseekshell/AttachmentPicker;->parseResult(Landroid/app/Activity;ILandroid/content/Intent;)[Landroid/net/Uri;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    :cond_5
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-static {p0}, Lcom/local/deepseekshell/OnboardingOverlay;->handleBack(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :cond_onboarding_continue
    return-void
    :cond_onboarding_continue

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/local/deepseekshell/e0;->L()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/local/deepseekshell/e0;->R()V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 22
    .line 23
    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 30
    .line 31
    invoke-virtual {p0}, Landroid/webkit/WebView;->goBack()V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 1
    const-string v0, "\u5173\u95ed"

    .line 2
    .line 3
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    :try_start_0
    invoke-static {p1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    .line 9
    .line 10
    :catch_0
    const/4 v1, 0x1

    .line 11
    :try_start_1
    invoke-static {p0}, Lcom/local/deepseekshell/w0;->b(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 12
    .line 13
    .line 14
    :try_start_2
    new-instance v2, Lcom/local/deepseekshell/n1;

    .line 15
    .line 16
    invoke-direct {v2, p0}, Lcom/local/deepseekshell/n1;-><init>(Landroid/content/Context;)V

    .line 17
    .line 18
    .line 19
    iput-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 20
    .line 21
    const-string v3, "config"

    .line 22
    .line 23
    invoke-virtual {v2, v3}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-nez v2, :cond_0

    .line 28
    .line 29
    invoke-static {}, Lcom/local/deepseekshell/MainActivity;->M1()Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    .line 35
    .line 36
    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    move-object v2, v3

    .line 40
    :goto_0
    iput-object v2, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 41
    .line 42
    :try_start_3
    new-instance v0, Lcom/local/deepseekshell/c;

    .line 43
    .line 44
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 45
    .line 46
    new-instance v3, Lcom/local/deepseekshell/t;

    .line 47
    .line 48
    invoke-direct {v3, p0, v2}, Lcom/local/deepseekshell/t;-><init>(Landroid/content/Context;Lcom/local/deepseekshell/n1;)V

    .line 49
    .line 50
    .line 51
    invoke-direct {v0, v2, v3}, Lcom/local/deepseekshell/c;-><init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;)V

    .line 52
    .line 53
    .line 54
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->accountClient:Lcom/local/deepseekshell/c;

    .line 55
    .line 56
    new-instance v0, Lcom/local/deepseekshell/g;

    .line 57
    .line 58
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 59
    .line 60
    invoke-direct {v0, p0, v2}, Lcom/local/deepseekshell/g;-><init>(Landroid/content/Context;Lcom/local/deepseekshell/n1;)V

    .line 61
    .line 62
    .line 63
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 64
    .line 65
    new-instance v0, Lcom/local/deepseekshell/g1;

    .line 66
    .line 67
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/g1;-><init>(Landroid/content/Context;)V

    .line 68
    .line 69
    .line 70
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->rendererAssets:Lcom/local/deepseekshell/g1;

    .line 71
    .line 72
    new-instance v0, Lcom/local/deepseekshell/r;

    .line 73
    .line 74
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 75
    .line 76
    invoke-direct {v0, v2}, Lcom/local/deepseekshell/r;-><init>(Lcom/local/deepseekshell/n1;)V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->coreConsent:Lcom/local/deepseekshell/r;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 80
    .line 81
    new-instance v0, Lcom/local/deepseekshell/m1;

    .line 82
    .line 83
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 84
    .line 85
    invoke-direct {v0, v2}, Lcom/local/deepseekshell/m1;-><init>(Lcom/local/deepseekshell/n1;)V

    .line 86
    .line 87
    .line 88
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->usageOutbox:Lcom/local/deepseekshell/m1;

    .line 89
    .line 90
    new-instance v0, Lcom/local/deepseekshell/h;

    .line 91
    .line 92
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 93
    .line 94
    invoke-direct {v0, v2}, Lcom/local/deepseekshell/h;-><init>(Lcom/local/deepseekshell/n1;)V

    .line 95
    .line 96
    .line 97
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->backgrounds:Lcom/local/deepseekshell/h;

    .line 98
    .line 99
    new-instance v0, Lcom/local/deepseekshell/h;

    .line 100
    .line 101
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 102
    .line 103
    invoke-direct {v0, v2, v1}, Lcom/local/deepseekshell/h;-><init>(Lcom/local/deepseekshell/n1;Z)V

    .line 104
    .line 105
    .line 106
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->ballImages:Lcom/local/deepseekshell/h;

    .line 107
    .line 108
    new-instance v0, Landroid/widget/FrameLayout;

    .line 109
    .line 110
    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 111
    .line 112
    .line 113
    iput-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 114
    .line 115
    const/4 v2, -0x1

    .line 116
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 117
    .line 118
    .line 119
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 120
    .line 121
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 122
    .line 123
    .line 124
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 125
    .line 126
    new-instance v3, Loa0;

    .line 127
    .line 128
    invoke-direct {v3, p1}, Loa0;-><init>(I)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 132
    .line 133
    .line 134
    new-instance p1, Landroid/widget/ImageView;

    .line 135
    .line 136
    invoke-direct {p1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 137
    .line 138
    .line 139
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 140
    .line 141
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 142
    .line 143
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 144
    .line 145
    .line 146
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 147
    .line 148
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 149
    .line 150
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 151
    .line 152
    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {p1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    .line 157
    .line 158
    new-instance p1, Landroid/view/View;

    .line 159
    .line 160
    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 161
    .line 162
    .line 163
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->wallpaperShade:Landroid/view/View;

    .line 164
    .line 165
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 166
    .line 167
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 168
    .line 169
    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    .line 174
    .line 175
    new-instance p1, Lcom/local/deepseekshell/a0;

    .line 176
    .line 177
    new-instance v0, Laa0;

    .line 178
    .line 179
    const/4 v3, 0x4

    .line 180
    invoke-direct {v0, p0, v3}, Laa0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 181
    .line 182
    .line 183
    new-instance v3, Lcom/local/deepseekshell/k0;

    .line 184
    .line 185
    invoke-direct {v3, p0}, Lcom/local/deepseekshell/k0;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 186
    .line 187
    .line 188
    invoke-direct {p1, p0, v0, v3}, Lcom/local/deepseekshell/a0;-><init>(Landroid/content/Context;Ljava/lang/Runnable;Lcom/local/deepseekshell/a0$a;)V

    .line 189
    .line 190
    .line 191
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 192
    .line 193
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->layout:Landroid/widget/FrameLayout;

    .line 194
    .line 195
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 196
    .line 197
    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v0, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    .line 202
    .line 203
    const-string p1, "\u6b63\u5728\u51c6\u5907\u5b98\u7f51\u6a21\u5f0f\u2026"

    .line 204
    .line 205
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->H4(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->F1(Z)V

    # Dev-6 temporarily uses the existing website entry instead of first-run onboarding.

    .line 209
    .line 210
    .line 211
    return-void

    .line 212
    :catch_1
    const-string p1, "\u672c\u673a\u8d26\u53f7\u6216\u8d44\u6e90\u6570\u636e\u65e0\u6cd5\u8bfb\u53d6\uff0c\u672a\u6e05\u9664\u6570\u636e"

    .line 213
    .line 214
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 218
    .line 219
    .line 220
    return-void

    .line 221
    :catch_2
    iput-boolean v1, p0, Lcom/local/deepseekshell/MainActivity;->failed:Z

    .line 222
    .line 223
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 224
    .line 225
    .line 226
    move-result-object p1

    .line 227
    const-string v1, "\u672c\u673a\u52a0\u5bc6\u6570\u636e\u6682\u4e0d\u53ef\u8bfb"

    .line 228
    .line 229
    invoke-virtual {p1, v1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 230
    .line 231
    .line 232
    move-result-object p1

    .line 233
    const-string v1, "\u672a\u6e05\u7a7a\u6570\u636e\u6216\u91cd\u5efa\u5bc6\u94a5\u3002\u8bf7\u52ff\u5378\u8f7d\u6216\u6e05\u9664\u5e94\u7528\u6570\u636e\u3002"

    .line 234
    .line 235
    invoke-virtual {p1, v1}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 236
    .line 237
    .line 238
    move-result-object p1

    .line 239
    new-instance v1, Lna0;

    .line 240
    .line 241
    const/4 v2, 0x2

    .line 242
    invoke-direct {v1, p0, v2}, Lna0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {p1, v0, v1}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 246
    .line 247
    .line 248
    move-result-object p0

    .line 249
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 250
    .line 251
    .line 252
    return-void

    .line 253
    :catch_3
    iput-boolean v1, p0, Lcom/local/deepseekshell/MainActivity;->failed:Z

    .line 254
    .line 255
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 256
    .line 257
    .line 258
    move-result-object p1

    .line 259
    const-string v2, "\u5b89\u88c5\u5305\u6821\u9a8c\u5931\u8d25"

    .line 260
    .line 261
    invoke-virtual {p1, v2}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 262
    .line 263
    .line 264
    move-result-object p1

    .line 265
    const-string v2, "\u8bf7\u4f7f\u7528\u539f\u7b7e\u540d\u5b89\u88c5\u5305\u8986\u76d6\u5b89\u88c5\u3002\u672a\u6e05\u9664\u672c\u673a\u6570\u636e\u3002"

    .line 266
    .line 267
    invoke-virtual {p1, v2}, Lcom/local/deepseekshell/b1$b;->g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    new-instance v2, Lna0;

    .line 272
    .line 273
    invoke-direct {v2, p0, v1}, Lna0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {p1, v0, v2}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 277
    .line 278
    .line 279
    move-result-object p0

    .line 280
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 281
    .line 282
    .line 283
    return-void
.end method

.method public onDestroy()V
    .locals 4

    invoke-static {p0}, Lcom/local/deepseekshell/OnboardingOverlay;->onDestroy(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/local/deepseekshell/ToolRunService;->dispose(Landroid/app/Activity;)V

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 2
    .line 3
    const-wide/16 v2, 0x1

    .line 4
    .line 5
    add-long/2addr v0, v2

    .line 6
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 7
    .line 8
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 9
    .line 10
    add-long/2addr v0, v2

    .line 11
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->epoch:J

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 15
    .line 16
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 17
    .line 18
    add-long/2addr v0, v2

    .line 19
    iput-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 20
    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->quickPanel:Landroid/widget/PopupWindow;

    .line 22
    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 29
    .line 30
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 36
    .line 37
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 40
    .line 41
    .line 42
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->authNetwork:Ljava/util/concurrent/ExecutorService;

    .line 43
    .line 44
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 45
    .line 46
    .line 47
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->coreNetwork:Ljava/util/concurrent/ExecutorService;

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 50
    .line 51
    .line 52
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->attachments:Lcom/local/deepseekshell/g;

    .line 53
    .line 54
    if-eqz v0, :cond_1

    .line 55
    .line 56
    invoke-virtual {v0}, Lcom/local/deepseekshell/g;->c()V

    .line 57
    .line 58
    .line 59
    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->H1()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->E1()V

    .line 63
    .line 64
    .line 65
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 66
    .line 67
    if-eqz v0, :cond_2

    .line 68
    .line 69
    const/4 v1, 0x0

    .line 70
    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    iput-object v1, p0, Lcom/local/deepseekshell/MainActivity;->fileSelection:Landroid/webkit/ValueCallback;

    .line 74
    .line 75
    :cond_2
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->G1()V

    .line 76
    .line 77
    .line 78
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 79
    .line 80
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 81
    .line 82
    .line 83
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 84
    .line 85
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 86
    .line 87
    .line 88
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z
    invoke-static {p0, v0}, Lcom/local/deepseekshell/ToolRunService;->visibility(Landroid/app/Activity;Z)V

    .line 3
    .line 4
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 5
    .line 6
    if-eqz v1, :cond_0
    invoke-static {p0}, Lcom/local/deepseekshell/ToolRunService;->active(Landroid/app/Activity;)Z
    move-result v0
    if-nez v0, :cond_0
    const/4 v0, 0x0

    .line 7
    .line 8
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/e0;->J(Z)V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->recheck:Ljava/lang/Runnable;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 19
    .line 20
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 23
    .line 24
    .line 25
    :try_start_cookie_flush
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_cookie_flush
    .catch Ljava/lang/RuntimeException; {:try_start_cookie_flush .. :try_end_cookie_flush} :catch_cookie_flush

    goto :cookie_flush_done

    :catch_cookie_flush
    nop

    :cookie_flush_done
    invoke-static {p0}, Lcom/local/deepseekshell/AccountHealth;->onPause(Landroid/app/Activity;)V
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    invoke-static {p0}, Lcom/local/deepseekshell/LegacyBackupMigration;->onResume(Landroid/app/Activity;)V
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onResume()V
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/local/deepseekshell/ToolRunService;->visibility(Landroid/app/Activity;Z)V

    invoke-static {p0}, Lcom/local/deepseekshell/LegacyBackupMigration;->onResume(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/local/deepseekshell/OnboardingOverlay;->onResume(Landroid/app/Activity;)V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    invoke-static {p0}, Lcom/local/deepseekshell/AccountHealth;->onResume(Landroid/app/Activity;)V

    .line 6
    .line 7
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/e0;->J(Z)V

    .line 12
    .line 13
    .line 14
    :cond_0
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->F1(Z)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->w4()V

    .line 23
    .line 24
    .line 25
    :cond_1


    invoke-static {p0}, Lcom/local/deepseekshell/UpdateCheckListener;->checkOnEntry(Landroid/app/Activity;)V

    return-void
.end method

.method public p4()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->U1()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v3, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 13
    .line 14
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 15
    .line 16
    const-wide/16 v4, 0x1

    .line 17
    .line 18
    add-long/2addr v4, v0

    .line 19
    iput-wide v4, p0, Lcom/local/deepseekshell/MainActivity;->backgroundGeneration:J

    .line 20
    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 22
    .line 23
    const-string v1, "backgroundEnabled"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 30
    .line 31
    const-string v2, "backgroundShade"

    .line 32
    .line 33
    const/16 v6, 0x52

    .line 34
    .line 35
    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->D4(I)V

    .line 40
    .line 41
    .line 42
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 43
    .line 44
    invoke-static {v1}, Lcom/local/deepseekshell/j;->e(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->x1(Lorg/json/JSONObject;)V

    .line 49
    .line 50
    .line 51
    if-nez v0, :cond_1

    .line 52
    .line 53
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 54
    .line 55
    const/4 v1, 0x0

    .line 56
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 57
    .line 58
    .line 59
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaper:Landroid/widget/ImageView;

    .line 60
    .line 61
    const/16 v1, 0x8

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 64
    .line 65
    .line 66
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->wallpaperShade:Landroid/view/View;

    .line 67
    .line 68
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 73
    .line 74
    new-instance v1, Lt90;

    .line 75
    .line 76
    const/4 v6, 0x4

    .line 77
    move-object v2, p0

    .line 78
    invoke-direct/range {v1 .. v6}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;JI)V

    .line 79
    .line 80
    .line 81
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 82
    .line 83
    .line 84
    :cond_2
    :goto_0
    return-void
.end method

.method public q4()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 2
    .line 3
    const-string v1, "ballSize"

    .line 4
    .line 5
    const/16 v2, 0x30

    .line 6
    .line 7
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->J1(I)V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->dock:Lcom/local/deepseekshell/a0;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/a0;->t(Landroid/graphics/Bitmap;)V

    .line 18
    .line 19
    .line 20
    iget-object v4, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 21
    .line 22
    iget-wide v0, p0, Lcom/local/deepseekshell/MainActivity;->ballGeneration:J

    .line 23
    .line 24
    const-wide/16 v2, 0x1

    .line 25
    .line 26
    add-long v5, v0, v2

    .line 27
    .line 28
    iput-wide v5, p0, Lcom/local/deepseekshell/MainActivity;->ballGeneration:J

    .line 29
    .line 30
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 31
    .line 32
    const-string v1, "ballImageEnabled"

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-nez v0, :cond_0

    .line 39
    .line 40
    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->disk:Ljava/util/concurrent/ExecutorService;

    .line 42
    .line 43
    new-instance v2, Lt90;

    .line 44
    .line 45
    const/4 v7, 0x7

    .line 46
    move-object v3, p0

    .line 47
    invoke-direct/range {v2 .. v7}, Lt90;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;JI)V

    .line 48
    .line 49
    .line 50
    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method public r4()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/local/deepseekshell/e0;->b0()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 15
    .line 16
    if-eqz v0, :cond_2

    .line 17
    .line 18
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/webkit/WebView;->reload()V

    .line 21
    .line 22
    .line 23
    :cond_2
    :goto_0
    return-void
.end method

.method public s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v1, Lcom/local/deepseekshell/o0;

    .line 4
    .line 5
    move-object v2, p0

    .line 6
    move-object v8, p1

    .line 7
    move-wide v3, p2

    .line 8
    move-object v6, p4

    .line 9
    move-object v7, p5

    .line 10
    move-object v5, p6

    .line 11
    invoke-direct/range {v1 .. v8}, Lcom/local/deepseekshell/o0;-><init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/v0;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public t4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/Exception;)V
    .locals 9

    .line 1
    instance-of v0, p5, Lcom/local/deepseekshell/c$a;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v1, p5

    .line 6
    check-cast v1, Lcom/local/deepseekshell/c$a;

    .line 7
    .line 8
    iget-object v1, v1, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    instance-of v1, p5, Lorg/json/JSONException;

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    const-string v1, "invalid_core_input"

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    const-string v1, "core_error"

    .line 19
    .line 20
    :goto_0
    if-eqz v0, :cond_2

    .line 21
    .line 22
    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p5

    .line 26
    goto :goto_1

    .line 27
    :cond_2
    const-string p5, "\u6838\u5fc3\u5904\u7406\u672a\u5b8c\u6210\uff0c\u5df2\u6536\u5230\u5185\u5bb9\u4fdd\u7559"

    .line 28
    .line 29
    :goto_1
    const-string v0, "core_network"

    .line 30
    .line 31
    const-string v2, "core_busy"

    .line 32
    .line 33
    const-string v3, "core_unavailable"

    .line 34
    .line 35
    const-string v4, "rate_limited"

    .line 36
    .line 37
    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    new-instance v2, Ljava/util/HashSet;

    .line 42
    .line 43
    const/4 v3, 0x4

    .line 44
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    .line 45
    .line 46
    .line 47
    const/4 v4, 0x0

    .line 48
    :goto_2
    if-ge v4, v3, :cond_4

    .line 49
    .line 50
    aget-object v5, v0, v4

    .line 51
    .line 52
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v6

    .line 59
    if-eqz v6, :cond_3

    .line 60
    .line 61
    add-int/lit8 v4, v4, 0x1

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_3
    const-string p0, "duplicate element: "

    .line 65
    .line 66
    invoke-static {v5, p0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :cond_4
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    :try_start_0
    const-string v7, "error"

    .line 83
    .line 84
    new-instance v2, Lorg/json/JSONObject;

    .line 85
    .line 86
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 87
    .line 88
    .line 89
    const-string v3, "message"

    .line 90
    .line 91
    invoke-virtual {v2, v3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    .line 93
    .line 94
    move-result-object p5

    .line 95
    const-string v2, "code"

    .line 96
    .line 97
    invoke-virtual {p5, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    .line 99
    .line 100
    move-result-object p5

    .line 101
    const-string v1, "retryable"

    .line 102
    .line 103
    invoke-virtual {p5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object v8

    .line 107
    move-object v2, p0

    .line 108
    move-object v3, p1

    .line 109
    move-wide v4, p2

    .line 110
    move-object v6, p4

    .line 111
    invoke-virtual/range {v2 .. v8}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    .line 113
    .line 114
    :catch_0
    return-void
.end method

.method public u4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1
    :try_start_0
    const-string v5, "error"

    .line 2
    .line 3
    new-instance v0, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string v1, "message"

    .line 9
    .line 10
    invoke-virtual {v0, v1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v6

    .line 14
    move-object v0, p0

    .line 15
    move-object v1, p1

    .line 16
    move-wide v2, p2

    .line 17
    move-object v4, p4

    .line 18
    invoke-virtual/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->s4(Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    .line 21
    :catch_0
    return-void
.end method

.method public v1(Lorg/json/JSONObject;)V
    .locals 14

    .line 1
    const-string v0, "API \u4e0e\u5185\u6838"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const-string v2, "mode"

    .line 8
    .line 9
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const-string v3, "api"

    .line 14
    .line 15
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    move v10, v2

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    if-eqz v2, :mode_official

    const-string v4, "\u5b98\u7f51\u6a21\u5f0f"

    goto :mode_apply

    :mode_official
    const-string v4, "API \u6a21\u5f0f"

    :mode_apply
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v4, 0x30

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v6, v3

    .line 25
    const-string v2, "embeddedEngine"

    .line 26
    .line 27
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    const-string v3, "\u4f18\u5148\u4f7f\u7528\u5185\u7f6e\u5185\u6838"

    .line 32
    .line 33
    invoke-virtual {p0, v1, v3, v2}, Lcom/local/deepseekshell/MainActivity;->C4(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Switch;

    .line 34
    .line 35
    .line 36
    move-result-object v11

    .line 37
    const-string v2, "\u9ed8\u8ba4\u81ea\u52a8\u9009\u62e9\uff1b\u5207\u6362\u5185\u6838\u53ef\u80fd\u9700\u8981\u91cd\u65b0\u767b\u5f55 DeepSeek\u3002"

    .line 38
    .line 39
    invoke-virtual {p0, v1, v2}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 40
    .line 41
    .line 42
    new-instance v2, Landroid/widget/LinearLayout;

    .line 43
    .line 44
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    .line 46
    .line 47
    const/4 v3, 0x1

    .line 48
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 52
    .line 53
    .line 54
    const-string v4, "API \u5730\u5740"

    .line 55
    .line 56
    invoke-virtual {p0, v2, v4}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const-string v5, "endpoint"

    .line 60
    .line 61
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    const-string v7, "https://api.deepseek.com/v1"

    .line 66
    .line 67
    const/4 v8, 0x0

    .line 68
    invoke-virtual {p0, v2, v7, v5, v8}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    invoke-virtual {v7, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 73
    .line 74
    .line 75
    const-string v4, "\u6a21\u578b"

    .line 76
    .line 77
    invoke-virtual {p0, v2, v4}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string v4, "model"

    .line 81
    .line 82
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    const-string v5, "\u6a21\u578b\u540d\u79f0"

    .line 87
    .line 88
    invoke-virtual {p0, v2, v5, v4, v8}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 89
    .line 90
    .line 91
    move-result-object v9

    .line 92
    const-string v4, "API \u6a21\u578b"

    .line 93
    .line 94
    invoke-virtual {v9, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 95
    .line 96
    .line 97
    const-string v4, "API Key"

    .line 98
    .line 99
    invoke-virtual {p0, v2, v4}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    const-string v5, "key"

    .line 103
    .line 104
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    invoke-virtual {p0, v2, v4, v5, v3}, Lcom/local/deepseekshell/MainActivity;->V1(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    .line 109
    .line 110
    .line 111
    move-result-object v5

    .line 112
    invoke-virtual {v5, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-static {p0, v2, v7, v5}, Lcom/local/deepseekshell/OfflineApiBalanceSettings;->add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-static {p0, v2, p1}, Lcom/local/deepseekshell/OfflineApiFeatureSettings;->add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    invoke-static {p0, v1, v10}, Lcom/local/deepseekshell/OfflineContextCompressSettings;->add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Z)V

    .line 113
    .line 114
    .line 115
    const-string v4, "\u56fe\u7247\u53d1\u9001"

    .line 116
    .line 117
    invoke-virtual {p0, v2, v4}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    new-instance v12, Lcom/local/deepseekshell/q;

    .line 121
    .line 122
    invoke-direct {v12, p0}, Lcom/local/deepseekshell/q;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v12, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 126
    .line 127
    .line 128
    const-string v4, "\u539f\u56fe\uff08\u9700\u89c6\u89c9\u6a21\u578b\uff09"

    .line 129
    .line 130
    const-string v10, "\u4ec5\u8bc6\u522b\u6587\u5b57"

    .line 131
    .line 132
    filled-new-array {v4, v10}, [Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    invoke-static {p0, v4}, Lcom/local/deepseekshell/q;->b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    invoke-virtual {v12, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 145
    .line 146
    .line 147
    const-string v4, "imageMode"

    .line 148
    .line 149
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v4

    .line 153
    const-string v10, "vision"

    .line 154
    .line 155
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v4

    .line 159
    xor-int/2addr v3, v4

    .line 160
    invoke-virtual {v12, v3}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 161
    .line 162
    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 164
    .line 165
    const/16 v4, 0x30

    .line 166
    .line 167
    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 168
    .line 169
    .line 170
    move-result v4

    .line 171
    const/4 v10, -0x1

    .line 172
    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v2, v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    .line 177
    .line 178
    const-string v3, "\u6d88\u606f\u548c\u9644\u4ef6\u5c06\u53d1\u9001\u81f3\u6b64 API \u5730\u5740\u3002"

    .line 179
    .line 180
    invoke-virtual {p0, v2, v3}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 181
    .line 182
    .line 183
    .line 205
    .line 206
    .line 207
    new-instance v2, Landroid/widget/ScrollView;

    .line 208
    .line 209
    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 213
    .line 214
    .line 215
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 224
    .line 225
    .line 226
    move-result-object v0

    .line 227
    const-string v1, "\u53d6\u6d88"

    .line 228
    .line 229
    const/4 v2, 0x0

    .line 230
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 231
    .line 232
    .line 233
    move-result-object v0

    .line 234
    const-string v1, "\u786e\u5b9a"

    .line 235
    .line 236
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-virtual {v0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 241
    .line 242
    .line 243
    move-result-object v13

    .line 244
    invoke-static {v13}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v13, v10}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    new-instance v4, Lka0;

    .line 252
    .line 253
    move-object v10, p1

    .line 254
    move-object v8, v5

    .line 255
    move-object v5, p0

    .line 256
    invoke-direct/range {v4 .. v13}, Lka0;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/Switch;Landroid/widget/Spinner;Landroid/app/AlertDialog;)V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    .line 261
    .line 262
    new-instance v0, Lcom/local/deepseekshell/ToggleModeClickListener;

    invoke-direct {v0, p0, v13}, Lcom/local/deepseekshell/ToggleModeClickListener;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public v4(Lorg/json/JSONObject;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->vault:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "config-"

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 27
    .line 28
    return-void
.end method

.method public w1()V
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-boolean v0, v1, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v4, v1, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 9
    .line 10
    iget-wide v2, v1, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 11
    .line 12
    const-string v0, "\u5916\u89c2\u4e0e\u80cc\u666f"

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 15
    .line 16
    .line 17
    move-result-object v5

    .line 18
    new-instance v8, Landroid/widget/Button;

    .line 19
    .line 20
    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 21
    .line 22
    .line 23
    const-string v6, "\u9009\u62e9\u80cc\u666f\u56fe\u7247"

    .line 24
    .line 25
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    .line 27
    .line 28
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 29
    .line 30
    const/16 v7, 0x30

    .line 31
    .line 32
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 33
    .line 34
    .line 35
    move-result v9

    .line 36
    const/4 v10, -0x1

    .line 37
    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v5, v8, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    .line 42
    .line 43
    const-string v6, "\u80cc\u666f\u906e\u7f69 \u00b7 \u8d8a\u9ad8\u8d8a\u6de1"

    .line 44
    .line 45
    invoke-virtual {v1, v5, v6}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    new-instance v6, Landroid/widget/SeekBar;

    .line 49
    .line 50
    invoke-direct {v6, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 51
    .line 52
    .line 53
    const-string v9, "\u80cc\u666f\u906e\u7f69\u5f3a\u5ea6"

    .line 54
    .line 55
    invoke-virtual {v6, v9}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 56
    .line 57
    .line 58
    const/16 v9, 0x50

    .line 59
    .line 60
    invoke-virtual {v6, v9}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 61
    .line 62
    .line 63
    iget-object v9, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 64
    .line 65
    const-string v11, "backgroundShade"

    .line 66
    .line 67
    const/16 v12, 0x52

    .line 68
    .line 69
    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 70
    .line 71
    .line 72
    move-result v9

    .line 73
    add-int/lit8 v9, v9, -0xf

    .line 74
    .line 75
    invoke-virtual {v6, v9}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 76
    .line 77
    .line 78
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 79
    .line 80
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 81
    .line 82
    .line 83
    move-result v11

    .line 84
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v5, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    .line 89
    .line 90
    new-instance v9, Lcom/local/deepseekshell/MainActivity$a;

    .line 91
    .line 92
    invoke-direct {v9, v1}, Lcom/local/deepseekshell/MainActivity$a;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v6, v9}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 96
    .line 97
    .line 98
    new-instance v9, Landroid/widget/Button;

    .line 99
    .line 100
    invoke-direct {v9, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 101
    .line 102
    .line 103
    const-string v11, "\u6062\u590d\u9ed8\u8ba4\u80cc\u666f"

    .line 104
    .line 105
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    .line 107
    .line 108
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 109
    .line 110
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 111
    .line 112
    .line 113
    move-result v12

    .line 114
    invoke-direct {v11, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v5, v9, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    .line 119
    .line 120
    new-instance v11, Landroid/widget/Button;

    .line 121
    .line 122
    invoke-direct {v11, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 123
    .line 124
    .line 125
    const-string v12, "\u6c14\u6ce1\u914d\u8272"

    .line 126
    .line 127
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    .line 129
    .line 130
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 131
    .line 132
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 133
    .line 134
    .line 135
    move-result v13

    .line 136
    invoke-direct {v12, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v5, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    .line 141
    .line 142
    new-instance v12, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    const-string v13, "\u60ac\u6d6e\u7403\u5927\u5c0f \u00b7 "

    .line 145
    .line 146
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    iget-object v13, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 150
    .line 151
    const-string v14, "ballSize"

    .line 152
    .line 153
    invoke-virtual {v13, v14, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 154
    .line 155
    .line 156
    move-result v13

    .line 157
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v12

    .line 164
    invoke-virtual {v1, v5, v12}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 165
    .line 166
    .line 167
    move-result-object v12

    .line 168
    move-object v13, v6

    .line 169
    new-instance v6, Landroid/widget/SeekBar;

    .line 170
    .line 171
    invoke-direct {v6, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 172
    .line 173
    .line 174
    const-string v15, "\u60ac\u6d6e\u7403\u5927\u5c0f"

    .line 175
    .line 176
    invoke-virtual {v6, v15}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 180
    .line 181
    .line 182
    iget-object v15, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 183
    .line 184
    invoke-virtual {v15, v14, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 185
    .line 186
    .line 187
    move-result v14

    .line 188
    add-int/lit8 v14, v14, -0x28

    .line 189
    .line 190
    invoke-virtual {v6, v14}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 191
    .line 192
    .line 193
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 194
    .line 195
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 196
    .line 197
    .line 198
    move-result v15

    .line 199
    invoke-direct {v14, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v5, v6, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    .line 204
    .line 205
    new-instance v14, Lcom/local/deepseekshell/MainActivity$b;

    .line 206
    .line 207
    invoke-direct {v14, v1, v12}, Lcom/local/deepseekshell/MainActivity$b;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/TextView;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v6, v14}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const-string v14, "\u60ac\u6d6e\u7a97\u83dc\u5355\u5b57\u4f53\u5927\u5c0f"

    invoke-virtual {v1, v5, v14}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    iget-object v15, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    invoke-static {v5, v1, v14, v15}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->add(Landroid/widget/LinearLayout;Landroid/app/Activity;Landroid/widget/TextView;Lorg/json/JSONObject;)V

    .line 211
    .line 212
    .line 213
    new-instance v12, Landroid/widget/Button;

    .line 214
    .line 215
    invoke-direct {v12, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 216
    .line 217
    .line 218
    const-string v14, "\u9009\u62e9\u60ac\u6d6e\u7403\u56fe\u7247"

    .line 219
    .line 220
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    .line 222
    .line 223
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 224
    .line 225
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 226
    .line 227
    .line 228
    move-result v15

    .line 229
    invoke-direct {v14, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    .line 231
    .line 232
    invoke-virtual {v5, v12, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    .line 234
    .line 235
    new-instance v14, Landroid/widget/Button;

    .line 236
    .line 237
    invoke-direct {v14, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 238
    .line 239
    .line 240
    const-string v15, "\u6062\u590d\u9ed8\u8ba4\u60ac\u6d6e\u7403"

    .line 241
    .line 242
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    .line 244
    .line 245
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    .line 246
    .line 247
    move-wide/from16 v16, v2

    .line 248
    .line 249
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 250
    .line 251
    .line 252
    move-result v2

    .line 253
    invoke-direct {v15, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v5, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    .line 258
    .line 259
    new-instance v15, Landroid/widget/Button;

    .line 260
    .line 261
    invoke-direct {v15, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 262
    .line 263
    .line 264
    const-string v2, "\u91cd\u7f6e\u60ac\u6d6e\u7403\u4f4d\u7f6e"

    .line 265
    .line 266
    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    .line 268
    .line 269
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 270
    .line 271
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    invoke-direct {v2, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v5, v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    .line 280
    .line 281
    new-instance v2, Landroid/widget/ScrollView;

    .line 282
    .line 283
    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 284
    .line 285
    .line 286
    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 287
    .line 288
    .line 289
    invoke-direct {v1}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 290
    .line 291
    .line 292
    move-result-object v3

    .line 293
    invoke-virtual {v3, v0}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    invoke-virtual {v0, v2}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    new-instance v2, Lna0;

    .line 302
    .line 303
    const/4 v3, 0x4

    .line 304
    invoke-direct {v2, v1, v3}, Lna0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 305
    .line 306
    .line 307
    const-string v3, "\u53d6\u6d88"

    .line 308
    .line 309
    invoke-virtual {v0, v3, v2}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    const-string v2, "\u4fdd\u5b58"

    .line 314
    .line 315
    const/4 v3, 0x0

    .line 316
    invoke-virtual {v0, v2, v3}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 317
    .line 318
    .line 319
    move-result-object v0

    .line 320
    invoke-virtual {v0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 321
    .line 322
    .line 323
    move-result-object v5

    .line 324
    invoke-static {v5}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {v1, v5}, Lcom/local/deepseekshell/MainActivity;->I1(Landroid/app/AlertDialog;)V

    .line 328
    invoke-static {v1, v5}, Lcom/local/deepseekshell/BeautyAssets;->attach(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 329
    .line 330
    invoke-virtual {v5, v10}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 331
    .line 332
    .line 333
    move-result-object v10

    .line 334
    new-instance v0, Ljb0;

    .line 335
    .line 336
    move-object v7, v5

    .line 337
    move-object v5, v13

    .line 338
    move-wide/from16 v2, v16

    .line 339
    .line 340
    invoke-direct/range {v0 .. v7}, Ljb0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;)V

    .line 341
    .line 342
    .line 343
    move-object/from16 v18, v7

    .line 344
    .line 345
    move-object v7, v6

    .line 346
    move-object/from16 v6, v18

    .line 347
    .line 348
    invoke-virtual {v10, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 349
    .line 350
    .line 351
    new-instance v0, Lj90;

    .line 352
    .line 353
    const/4 v5, 0x1

    .line 354
    move-object/from16 v1, p0

    .line 355
    .line 356
    invoke-direct/range {v0 .. v5}, Lj90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Object;I)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {v11, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 360
    .line 361
    .line 362
    new-instance v0, Li90;

    .line 363
    .line 364
    move-object v5, v6

    .line 365
    const/4 v6, 0x0

    .line 366
    invoke-direct/range {v0 .. v6}, Li90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;I)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    .line 371
    .line 372
    new-instance v0, Li90;

    .line 373
    .line 374
    const/4 v6, 0x1

    .line 375
    invoke-direct/range {v0 .. v6}, Li90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;I)V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    .line 380
    .line 381
    new-instance v0, Li90;

    .line 382
    .line 383
    const/4 v6, 0x2

    .line 384
    invoke-direct/range {v0 .. v6}, Li90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;I)V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v12, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    .line 389
    .line 390
    new-instance v0, Li90;

    .line 391
    .line 392
    const/4 v6, 0x3

    .line 393
    invoke-direct/range {v0 .. v6}, Li90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;I)V

    .line 394
    .line 395
    .line 396
    move-object v6, v5

    .line 397
    invoke-virtual {v14, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 398
    .line 399
    .line 400
    new-instance v0, Lj90;

    .line 401
    .line 402
    const/4 v5, 0x0

    .line 403
    move-object v4, v7

    .line 404
    invoke-direct/range {v0 .. v5}, Lj90;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Object;I)V

    .line 405
    .line 406
    .line 407
    invoke-virtual {v15, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 408
    .line 409
    .line 410
    new-instance v0, Lk90;

    .line 411
    .line 412
    invoke-direct {v0, v1, v6, v2, v3}, Lk90;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;J)V

    .line 413
    .line 414
    .line 415
    invoke-virtual {v6, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 416
    .line 417
    .line 418
    return-void
.end method

.method public w4()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->foreground:Z

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->main:Landroid/os/Handler;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->usageFlush:Ljava/lang/Runnable;

    .line 19
    .line 20
    const-wide/16 v1, 0x5dc

    .line 21
    .line 22
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public x1(Lorg/json/JSONObject;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->embedded:Lcom/local/deepseekshell/e0;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const-string p0, "appearance"

    .line 12
    .line 13
    invoke-virtual {v0, p0, p1, v1}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 18
    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->web:Landroid/webkit/WebView;

    .line 22
    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v2, "window.__shellAppearance?.("

    .line 26
    .line 27
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string p1, ")"

    .line 34
    .line 35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-virtual {p0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 43
    .line 44
    .line 45
    :cond_2
    :goto_0
    return-void
.end method

.method public x4(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const-string p1, "-"

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public y1(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    .line 10
    .line 11
    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    .line 13
    .line 14
    const/16 v0, 0x2000

    .line 15
    .line 16
    :try_start_1
    new-array v0, v0, [B

    .line 17
    .line 18
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    const/4 v2, -0x1

    .line 23
    if-eq v1, v2, :cond_0

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catchall_0
    move-exception v0

    .line 31
    goto :goto_1

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/String;

    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 39
    .line 40
    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    .line 42
    .line 43
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 47
    .line 48
    .line 49
    return-object v0

    .line 50
    :catchall_1
    move-exception p1

    .line 51
    goto :goto_3

    .line 52
    :goto_1
    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 53
    .line 54
    .line 55
    goto :goto_2

    .line 56
    :catchall_2
    move-exception p1

    .line 57
    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 58
    .line 59
    .line 60
    :goto_2
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 61
    :goto_3
    if-eqz p0, :cond_1

    .line 62
    .line 63
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 64
    .line 65
    .line 66
    goto :goto_4

    .line 67
    :catchall_3
    move-exception p0

    .line 68
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 69
    .line 70
    .line 71
    :cond_1
    :goto_4
    throw p1
.end method

.method public y4()V
    .locals 35

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-boolean v0, v1, Lcom/local/deepseekshell/MainActivity;->failed:Z

    .line 4
    .line 5
    if-nez v0, :cond_5

    .line 6
    .line 7
    iget-boolean v0, v1, Lcom/local/deepseekshell/MainActivity;->accountReady:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_2

    .line 12
    .line 13
    :cond_0
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->calls:Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    const-string v0, "\u8bf7\u5148\u505c\u6b62\u751f\u6210"

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    :try_start_0
    iget-object v0, v1, Lcom/local/deepseekshell/MainActivity;->config:Lorg/json/JSONObject;

    .line 28
    .line 29
    invoke-static {v0}, Lcom/local/deepseekshell/d1;->c(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    invoke-static {v1, v2}, Lcom/local/deepseekshell/BuiltinPromptResources;->applySelection(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    iget-object v9, v1, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 34
    .line 35
    iget-wide v7, v1, Lcom/local/deepseekshell/MainActivity;->accountEpoch:J

    .line 36
    .line 37
    const-string v0, "\u5e38\u7528\u8bbe\u7f6e"

    .line 38
    .line 39
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 40
    .line 41
    .line 42
    move-result-object v10

    .line 43
    const-string v0, "retention"

    .line 44
    .line 45
    const/4 v11, 0x1

    .line 46
    invoke-virtual {v2, v0, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    const-string v3, "\u9632\u64a4\u56de"

    .line 51
    .line 52
    invoke-virtual {v1, v10, v3, v0}, Lcom/local/deepseekshell/MainActivity;->C4(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Switch;

    .line 53
    .line 54
    .line 55
    move-result-object v15

    .line 56
    const-string v0, "promptEnabled"

    .line 57
    .line 58
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    const-string v3, "\u542f\u7528\u63d0\u793a\u8bcd"

    .line 63
    .line 64
    invoke-virtual {v1, v10, v3, v0}, Lcom/local/deepseekshell/MainActivity;->C4(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Switch;

    .line 65
    .line 66
    .line 67
    move-result-object v18

    .line 68
    new-instance v12, Landroid/widget/LinearLayout;

    .line 69
    .line 70
    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v10, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 77
    .line 78
    .line 79
    new-instance v13, Landroid/widget/RadioGroup;

    .line 80
    .line 81
    invoke-direct {v13, v1}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 82
    .line 83
    .line 84
    const/4 v14, 0x0

    .line 85
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    .line 87
    .line 88
    const-string v0, "\u63d0\u793a\u8bcd\u6765\u6e90"

    .line 89
    .line 90
    invoke-virtual {v13, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v12, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 94
    .line 95
    .line 96
    new-instance v0, Landroid/widget/RadioButton;

    .line 97
    .line 98
    invoke-direct {v0, v1}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 99
    .line 100
    .line 101
    invoke-static {}, Landroid/view/View;->generateViewId()I

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    invoke-virtual {v0, v3}, Landroid/view/View;->setId(I)V

    .line 106
    .line 107
    .line 108
    const-string v3, "\u5185\u7f6e / \u81ea\u5b9a\u4e49"

    .line 109
    .line 110
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    .line 112
    .line 113
    const-string v3, "\u5185\u7f6e\u63d0\u793a\u8bcd\u6765\u6e90"

    .line 114
    .line 115
    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 116
    .line 117
    .line 118
    new-instance v3, Landroid/widget/RadioGroup$LayoutParams;

    .line 119
    .line 120
    const/16 v4, 0x30

    .line 121
    .line 122
    invoke-virtual {v1, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    const/high16 v6, 0x3f800000    # 1.0f

    .line 127
    .line 128
    invoke-direct {v3, v14, v5, v6}, Landroid/widget/RadioGroup$LayoutParams;-><init>(IIF)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v13, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    .line 133
    .line 134
    new-instance v3, Landroid/widget/RadioButton;

    .line 135
    .line 136
    invoke-direct {v3, v1}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 137
    .line 138
    .line 139
    invoke-static {}, Landroid/view/View;->generateViewId()I

    .line 140
    .line 141
    .line 142
    move-result v5

    .line 143
    invoke-virtual {v3, v5}, Landroid/view/View;->setId(I)V

    .line 144
    .line 145
    .line 146
    const-string v5, "\u672c\u5730\u9884\u8bbe"

    .line 147
    .line 148
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    .line 150
    .line 151
    const-string v11, "\u672c\u5730\u9884\u8bbe\u6765\u6e90"

    .line 152
    .line 153
    invoke-virtual {v3, v11}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 154
    .line 155
    .line 156
    new-instance v11, Landroid/widget/RadioGroup$LayoutParams;

    .line 157
    .line 158
    move-object/from16 v20, v0

    .line 159
    .line 160
    invoke-virtual {v1, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 161
    .line 162
    .line 163
    move-result v0

    .line 164
    invoke-direct {v11, v14, v0, v6}, Landroid/widget/RadioGroup$LayoutParams;-><init>(IIF)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v13, v3, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    .line 169
    .line 170
    const-string v0, "promptSource"

    .line 171
    .line 172
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    const-string v11, "local-preset"

    .line 177
    .line 178
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v0

    .line 182
    if-eqz v0, :cond_2

    .line 183
    .line 184
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    .line 185
    .line 186
    .line 187
    move-result v0

    .line 188
    goto :goto_0

    .line 189
    :cond_2
    invoke-virtual/range {v20 .. v20}, Landroid/view/View;->getId()I

    .line 190
    .line 191
    .line 192
    move-result v0

    .line 193
    :goto_0
    invoke-virtual {v13, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 194
    .line 195
    .line 196
    new-instance v11, Landroid/widget/LinearLayout;

    .line 197
    .line 198
    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    .line 200
    .line 201
    const/4 v0, 0x1

    .line 202
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v12, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 206
    .line 207
    .line 208
    const-string v0, "\u63d0\u793a\u8bcd\u6a21\u5f0f"

    .line 209
    .line 210
    invoke-virtual {v1, v11, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    new-instance v6, Landroid/widget/LinearLayout;

    .line 214
    .line 215
    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 216
    .line 217
    .line 218
    const/16 v14, 0x10

    .line 219
    .line 220
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v11, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 224
    .line 225
    .line 226
    new-instance v14, Lcom/local/deepseekshell/q;

    .line 227
    .line 228
    invoke-direct {v14, v1}, Lcom/local/deepseekshell/q;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v14, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 232
    .line 233
    .line 234
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 235
    .line 236
    move-object/from16 v19, v2

    .line 237
    .line 238
    invoke-virtual {v1, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 239
    .line 240
    .line 241
    move-result v2

    .line 242
    move-object/from16 v22, v3

    .line 243
    .line 244
    const/4 v3, 0x0

    .line 245
    const/high16 v4, 0x3f800000    # 1.0f

    .line 246
    .line 247
    invoke-direct {v0, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 248
    .line 249
    .line 250
    invoke-virtual {v6, v14, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    .line 252
    .line 253
    new-instance v0, Landroid/widget/Button;

    .line 254
    .line 255
    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 256
    .line 257
    .line 258
    const-string v2, "\u5237\u65b0"

    .line 259
    .line 260
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    .line 262
    .line 263
    const-string v2, "\u5237\u65b0\u63d0\u793a\u8bcd"

    .line 264
    .line 265
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 266
    .line 267
    .line 268
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 269
    .line 270
    const/16 v3, 0x4c

    .line 271
    .line 272
    invoke-virtual {v1, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 273
    .line 274
    .line 275
    move-result v4

    .line 276
    move-wide/from16 v26, v7

    .line 277
    .line 278
    const/16 v3, 0x30

    .line 279
    .line 280
    invoke-virtual {v1, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 281
    .line 282
    .line 283
    move-result v7

    .line 284
    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 285
    .line 286
    .line 287
    invoke-virtual {v6, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    .line 289
    .line 290
    const-string v7, ""

    .line 291
    .line 292
    invoke-virtual {v1, v11, v7}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 293
    .line 294
    .line 295
    move-result-object v8

    .line 296
    const/16 v2, 0x8

    .line 297
    .line 298
    invoke-virtual {v8, v2}, Landroid/view/View;->setVisibility(I)V

    .line 299
    .line 300
    .line 301
    const/4 v2, 0x1

    .line 302
    invoke-virtual {v8, v2}, Landroid/view/View;->setAccessibilityLiveRegion(I)V

    move-object/from16 v3, v19

    invoke-static {v1, v11, v3}, Lcom/local/deepseekshell/OfflinePromptSettings;->add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    invoke-static {v1, v11, v3}, Lcom/local/deepseekshell/PersonaSettings;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 303
    .line 304
    .line 305
    new-instance v3, Landroid/widget/LinearLayout;

    .line 306
    .line 307
    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 314
    .line 315
    .line 316
    invoke-virtual {v1, v3, v5}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    new-instance v2, Landroid/widget/LinearLayout;

    .line 320
    .line 321
    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    .line 323
    .line 324
    const/16 v4, 0x10

    .line 325
    .line 326
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 327
    .line 328
    .line 329
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 330
    .line 331
    .line 332
    new-instance v6, Lcom/local/deepseekshell/q;

    .line 333
    .line 334
    invoke-direct {v6, v1}, Lcom/local/deepseekshell/q;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 335
    .line 336
    .line 337
    const-string v4, "\u9009\u62e9\u672c\u5730\u9884\u8bbe"

    .line 338
    .line 339
    invoke-virtual {v6, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 340
    .line 341
    .line 342
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 343
    .line 344
    move-object/from16 v24, v0

    .line 345
    .line 346
    const/16 v5, 0x30

    .line 347
    .line 348
    invoke-virtual {v1, v5}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 349
    .line 350
    .line 351
    move-result v0

    .line 352
    move-object/from16 v16, v3

    .line 353
    .line 354
    const/4 v3, 0x0

    .line 355
    const/high16 v5, 0x3f800000    # 1.0f

    .line 356
    .line 357
    invoke-direct {v4, v3, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 358
    .line 359
    .line 360
    invoke-virtual {v2, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    .line 362
    .line 363
    new-instance v0, Landroid/widget/Button;

    .line 364
    .line 365
    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 366
    .line 367
    .line 368
    const-string v3, "\u7ba1\u7406"

    .line 369
    .line 370
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    .line 372
    .line 373
    const-string v3, "\u7ba1\u7406\u672c\u5730\u9884\u8bbe"

    .line 374
    .line 375
    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 376
    .line 377
    .line 378
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 379
    .line 380
    const/16 v4, 0x4c

    .line 381
    .line 382
    invoke-virtual {v1, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 383
    .line 384
    .line 385
    move-result v4

    .line 386
    move-object/from16 v28, v8

    .line 387
    .line 388
    const/16 v5, 0x30

    .line 389
    .line 390
    invoke-virtual {v1, v5}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 391
    .line 392
    .line 393
    move-result v8

    .line 394
    invoke-direct {v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    .line 399
    .line 400
    new-instance v2, Ljava/util/ArrayList;

    .line 401
    .line 402
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 403
    .line 404
    .line 405
    new-instance v4, Ljava/util/ArrayList;

    .line 406
    .line 407
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 408
    .line 409
    .line 410
    move/from16 v21, v5

    .line 411
    .line 412
    invoke-static {v1, v4}, Lcom/local/deepseekshell/q;->b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;

    .line 413
    .line 414
    .line 415
    move-result-object v5

    .line 416
    invoke-virtual {v6, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 417
    .line 418
    .line 419
    move-object v3, v0

    .line 420
    new-instance v0, Lqa0;

    .line 421
    .line 422
    move-object v8, v3

    .line 423
    move-object/from16 v29, v9

    .line 424
    .line 425
    move/from16 v9, v21

    .line 426
    .line 427
    move-object v3, v2

    .line 428
    move-object/from16 v2, v19

    .line 429
    .line 430
    invoke-direct/range {v0 .. v6}, Lqa0;-><init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V

    .line 431
    .line 432
    .line 433
    move-object v5, v0

    .line 434
    move-object v0, v3

    .line 435
    move-object v3, v6

    .line 436
    invoke-virtual {v5}, Lqa0;->run()V

    .line 437
    .line 438
    .line 439
    move-object v2, v0

    .line 440
    new-instance v0, Lsa0;

    .line 441
    .line 442
    move-object/from16 v1, p0

    .line 443
    .line 444
    move-object/from16 v4, v19

    .line 445
    .line 446
    invoke-direct/range {v0 .. v5}, Lsa0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Lqa0;)V

    .line 447
    .line 448
    .line 449
    move-object/from16 v31, v2

    .line 450
    .line 451
    move-object/from16 v30, v3

    .line 452
    .line 453
    move-object v2, v0

    .line 454
    move-object v0, v4

    .line 455
    invoke-virtual {v8, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 456
    .line 457
    .line 458
    const-string v2, "默认仅新会话预注入；开启“每次发送携带提示词”后，每次提问都会附带提示词文件，不改写用户正文。"

    .line 459
    .line 460
    invoke-virtual {v1, v12, v2}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 461
    .line 462
    .line 463
    new-instance v2, Landroid/widget/Button;

    .line 464
    .line 465
    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 466
    .line 467
    .line 468
    iget v3, v1, Lcom/local/deepseekshell/MainActivity;->coreConsentDecision:I

    .line 469
    .line 470
    const/4 v4, 0x1

    .line 471
    if-ne v3, v4, :cond_3

    .line 472
    .line 473
    const-string v3, "\u672c\u5730\u589e\u5f3a \u00b7 \u5df2\u542f\u7528"

    .line 474
    .line 475
    goto :goto_1

    .line 476
    :cond_3
    const-string v3, "\u672c\u5730\u589e\u5f3a \u00b7 \u5df2\u542f\u7528"

    .line 477
    .line 478
    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    .line 480
    .line 481
    const-string v3, "\u672c\u5730\u5904\u7406\u8bf4\u660e"

    .line 482
    .line 483
    invoke-virtual {v2, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 484
    .line 485
    .line 486
    new-instance v3, Lta0;

    .line 487
    .line 488
    const/4 v4, 0x0

    .line 489
    invoke-direct {v3, v1, v4}, Lta0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 490
    .line 491
    .line 492
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 493
    .line 494
    .line 495
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 496
    .line 497
    invoke-virtual {v1, v9}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 498
    .line 499
    .line 500
    move-result v4

    .line 501
    const/4 v5, -0x1

    .line 502
    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 503
    .line 504
    .line 505
    invoke-virtual {v10, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    .line 507
    .line 508
    new-instance v6, Ljava/util/ArrayList;

    .line 509
    .line 510
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 511
    .line 512
    .line 513
    move-object/from16 v17, v12

    .line 514
    .line 515
    new-instance v12, Ljava/util/ArrayList;

    .line 516
    .line 517
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 518
    .line 519
    .line 520
    new-instance v2, Ljava/util/HashSet;

    .line 521
    .line 522
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 523
    .line 524
    .line 525
    move-object/from16 v19, v11

    .line 526
    .line 527
    const/4 v4, 0x1

    .line 528
    new-array v11, v4, [Z

    .line 529
    .line 530
    const/16 v25, 0x0

    .line 531
    .line 532
    aput-boolean v25, v11, v25

    .line 533
    .line 534
    new-array v3, v4, [Z

    .line 535
    .line 536
    aput-boolean v25, v3, v25

    .line 537
    .line 538
    const-string v4, "promptId"

    .line 539
    .line 540
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 541
    .line 542
    .line 543
    move-result-object v4

    .line 544
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 545
    .line 546
    .line 547
    const-string v7, "\u7a7a"

    .line 548
    .line 549
    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 550
    .line 551
    .line 552
    invoke-static {v4}, Lcom/local/deepseekshell/d1;->h(Ljava/lang/String;)Z

    .line 553
    .line 554
    .line 555
    move-result v7

    .line 556
    if-eqz v7, :cond_4

    .line 557
    .line 558
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 559
    .line 560
    .line 561
    const-string v7, "promptTitle"

    .line 562
    .line 563
    const-string v8, "\u5df2\u9009\u62e9"

    .line 564
    .line 565
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v7

    .line 569
    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 570
    .line 571
    .line 572
    :cond_4
    invoke-static {v1, v12}, Lcom/local/deepseekshell/q;->b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;

    .line 573
    .line 574
    .line 575
    move-result-object v7

    .line 576
    invoke-virtual {v14, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 577
    .line 578
    .line 579
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 580
    .line 581
    .line 582
    move-result v4

    .line 583
    const/4 v8, 0x0

    .line 584
    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    .line 585
    .line 586
    .line 587
    move-result v4

    .line 588
    invoke-virtual {v14, v4}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 589
    .line 590
    .line 591
    move-object/from16 v21, v16

    .line 592
    .line 593
    new-instance v16, Lua0;

    .line 594
    .line 595
    move-object/from16 v23, v3

    .line 596
    .line 597
    invoke-direct/range {v16 .. v24}, Lua0;-><init>(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;Landroid/widget/LinearLayout;Landroid/widget/RadioButton;[ZLandroid/widget/Button;)V

    .line 598
    .line 599
    .line 600
    move-object/from16 v4, v16

    .line 601
    .line 602
    move-object/from16 v3, v18

    .line 603
    .line 604
    new-instance v8, Lja0;

    .line 605
    .line 606
    const/4 v5, 0x1

    .line 607
    invoke-direct {v8, v4, v5}, Lja0;-><init>(Ljava/lang/Runnable;I)V

    .line 608
    .line 609
    .line 610
    invoke-virtual {v3, v8}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 611
    .line 612
    .line 613
    new-instance v5, Lva0;

    .line 614
    .line 615
    invoke-direct {v5, v4}, Lva0;-><init>(Lua0;)V

    .line 616
    .line 617
    .line 618
    invoke-virtual {v13, v5}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 619
    .line 620
    .line 621
    new-instance v5, Landroid/widget/LinearLayout;

    .line 622
    .line 623
    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 624
    .line 625
    .line 626
    invoke-virtual {v10, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 627
    .line 628
    .line 629
    move-object/from16 v17, v2

    .line 665
    .line 666
    .line 667
    new-instance v2, Landroid/widget/Button;

    .line 668
    .line 669
    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 670
    .line 671
    .line 672
    const-string v3, "\u9644\u4ef6"

    .line 673
    .line 674
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 675
    .line 676
    .line 677
    new-instance v3, Lta0;

    .line 678
    .line 679
    const/4 v8, 0x2

    .line 680
    invoke-direct {v3, v1, v8}, Lta0;-><init>(Lcom/local/deepseekshell/MainActivity;I)V

    .line 681
    .line 682
    .line 683
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 684
    .line 685
    .line 686
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 687
    .line 688
    const/16 v9, 0x30

    .line 689
    .line 690
    invoke-virtual {v1, v9}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 691
    .line 692
    .line 693
    move-result v8

    .line 694
    const/4 v9, 0x0

    .line 695
    const/high16 v13, 0x3f800000    # 1.0f

    .line 696
    .line 697
    invoke-direct {v3, v9, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 698
    .line 699
    .line 700
    invoke-virtual {v5, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 701
    .line 702
    .line 703
    new-instance v2, Landroid/widget/ScrollView;

    .line 743
    .line 744
    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 745
    .line 746
    .line 747
    invoke-virtual {v2, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 748
    .line 749
    .line 750
    invoke-direct {v1}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 751
    .line 752
    .line 753
    move-result-object v3

    .line 754
    const-string v5, "\u8bbe\u7f6e"

    .line 755
    .line 756
    invoke-virtual {v3, v5}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 757
    .line 758
    .line 759
    move-result-object v3

    .line 760
    invoke-virtual {v3, v2}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 761
    .line 762
    .line 763
    move-result-object v2

    .line 764
    const-string v3, "\u53d6\u6d88"

    .line 765
    .line 766
    const/4 v5, 0x0

    .line 767
    invoke-virtual {v2, v3, v5}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 768
    .line 769
    .line 770
    move-result-object v2

    .line 771
    const-string v3, "\u4fdd\u5b58"

    .line 772
    .line 773
    invoke-virtual {v2, v3, v5}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 774
    .line 775
    .line 776
    move-result-object v2

    .line 777
    invoke-virtual {v2}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 778
    .line 779
    .line 780
    move-result-object v16

    .line 781
    move-object v2, v0

    .line 782
    new-instance v0, Lxa0;

    .line 783
    .line 784
    move-object/from16 v19, v2

    .line 785
    .line 786
    move-object v5, v6

    .line 787
    move-object v13, v7

    .line 788
    move-object/from16 v6, v16

    .line 789
    .line 790
    move-object/from16 v10, v17

    .line 791
    .line 792
    move-object/from16 v2, v23

    .line 793
    .line 794
    move-object/from16 v3, v24

    .line 795
    .line 796
    move-object/from16 v9, v29

    .line 797
    .line 798
    move-object/from16 v17, v4

    .line 799
    .line 800
    move-object v4, v14

    .line 801
    move-object/from16 v16, v15

    .line 802
    .line 803
    move-object/from16 v14, v28

    .line 804
    .line 805
    const/4 v15, -0x1

    .line 806
    move-wide/from16 v7, v26

    .line 807
    .line 808
    invoke-direct/range {v0 .. v14}, Lxa0;-><init>(Lcom/local/deepseekshell/MainActivity;[ZLandroid/widget/Button;Landroid/widget/Spinner;Ljava/util/ArrayList;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/HashSet;[ZLjava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;)V

    .line 809
    .line 810
    .line 811
    move-wide/from16 v33, v7

    .line 812
    .line 813
    move-object v8, v0

    .line 814
    move-object v0, v3

    .line 815
    move-wide/from16 v2, v33

    .line 816
    .line 817
    move-object v7, v6

    .line 818
    move-object v6, v5

    .line 819
    move-object v5, v4

    .line 820
    move-object v4, v9

    .line 821
    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 822
    .line 823
    .line 824
    invoke-static {v7}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 825
    .line 826
    .line 827
    invoke-virtual {v1, v7}, Lcom/local/deepseekshell/MainActivity;->I1(Landroid/app/AlertDialog;)V

    .line 828
    .line 829
    .line 830
    invoke-virtual {v7, v15}, Lcom/local/deepseekshell/b1;->getButton(I)Landroid/widget/Button;

    .line 831
    .line 832
    .line 833
    move-result-object v0

    .line 834
    move-object v8, v0

    .line 835
    new-instance v0, Lra0;

    .line 836
    .line 837
    move-object/from16 v32, v8

    .line 838
    .line 839
    move-object v13, v10

    .line 840
    move-object v14, v12

    .line 841
    move-object/from16 v15, v16

    .line 842
    .line 843
    move-object/from16 v9, v18

    .line 844
    .line 845
    move-object/from16 v10, v22

    .line 846
    .line 847
    move-object/from16 v8, v30

    .line 848
    .line 849
    move-object/from16 v16, v7

    .line 850
    .line 851
    move-object v12, v11

    .line 852
    move-object/from16 v11, v19

    .line 853
    .line 854
    move-object/from16 v7, v31

    .line 855
    .line 856
    invoke-direct/range {v0 .. v16}, Lra0;-><init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/HashSet;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;)V

    .line 857
    .line 858
    .line 859
    move-object/from16 v8, v32

    .line 860
    .line 861
    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 862
    .line 863
    .line 864
    invoke-virtual/range {v17 .. v17}, Lua0;->run()V

    move-object v0, v5
    move-object/from16 v1, v30
    move-object/from16 v2, v18
    move-object/from16 v3, v22
    move-object/from16 v4, v19
    invoke-static {v0, v1, v2, v3, v4}, Lcom/local/deepseekshell/PromptSelectionBinding;->bind(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V

    .line 865
    .line 866
    .line 867
    return-void

    .line 868
    :catch_0
    const-string v0, "\u8bbe\u7f6e\u8bfb\u53d6\u5931\u8d25"

    .line 869
    .line 870
    invoke-virtual {v1, v0}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 871
    .line 872
    .line 873
    :cond_5
    :goto_2
    return-void
.end method

.method public z1(Lorg/json/JSONObject;)V
    .locals 6

    .line 1
    const-string v0, "id"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/local/deepseekshell/MainActivity;->dataScope:Ljava/lang/String;

    .line 8
    .line 9
    const-string v2, "\u91cd\u65b0\u89e3\u6790"

    .line 10
    .line 11
    const-string v3, "\u5220\u9664"

    .line 12
    .line 13
    const-string v4, "\u9884\u89c8"

    .line 14
    .line 15
    const-string v5, "\u5bfc\u51fa"

    .line 16
    .line 17
    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-direct {p0}, Lcom/local/deepseekshell/MainActivity;->N1()Lcom/local/deepseekshell/b1$b;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    const-string v4, "file_name"

    .line 26
    .line 27
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    new-instance v4, Lpa0;

    .line 36
    .line 37
    invoke-direct {v4, p0, v0, p1, v1}, Lpa0;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v3, v2, v4}, Lcom/local/deepseekshell/b1$b;->f([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const-string p1, "\u5173\u95ed"

    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public z4(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1
    new-instance v0, Landroid/widget/LinearLayout;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 8
    .line 9
    .line 10
    const/16 v1, 0x14

    .line 11
    .line 12
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const/16 v3, 0x8

    .line 17
    .line 18
    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const/16 v4, 0xc

    .line 27
    .line 28
    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    invoke-virtual {v0, v2, v3, v1, p0}, Landroid/view/View;->setPadding(IIII)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method

