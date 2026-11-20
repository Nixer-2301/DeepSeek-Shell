.class final Lcom/local/deepseekshell/e0;
.super Landroid/widget/FrameLayout;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/e0$g;
    }
.end annotation


# static fields
.field private static final B:Ljava/lang/String; = "shell-engine@local.deepseekshell"

.field private static final C:Ljava/lang/String; = "https://chat.deepseek.com"

.field private static D:Lorg/mozilla/geckoview/GeckoRuntime;

.field private static E:Lorg/mozilla/geckoview/WebExtension$Port;

.field private static F:Lcom/local/deepseekshell/e0;


# instance fields
.field private A:Lorg/json/JSONObject;

.field private final c:Lorg/mozilla/geckoview/GeckoSession;

.field private final j:Lorg/mozilla/geckoview/GeckoView;

.field private final k:Lcom/local/deepseekshell/e0$g;

.field private final l:Landroid/os/Handler;

.field private final m:Lcom/local/deepseekshell/i1;

.field private final n:Z

.field private o:Ljava/lang/String;

.field private final p:Ljava/lang/String;

.field private q:Z

.field private final r:Lcom/local/deepseekshell/v;

.field private final s:Ljava/util/concurrent/ExecutorService;

.field private t:J

.field private final u:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private v:Lorg/mozilla/geckoview/WebExtension$Port;

.field private w:Z

.field private x:Z

.field private volatile y:Z

.field private z:Ljava/lang/String;

.field private startupStatus:Lcom/local/deepseekshell/GeckoStartupStatus;

# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZLcom/local/deepseekshell/i1;Ljava/lang/String;Lcom/local/deepseekshell/e0$g;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 14
    .line 15
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->p:Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->s:Ljava/util/concurrent/ExecutorService;

    .line 30
    .line 31
    new-instance v0, Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 37
    .line 38
    const-string v0, ""

    .line 39
    .line 40
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->z:Ljava/lang/String;

    .line 41
    .line 42
    iput-boolean p3, p0, Lcom/local/deepseekshell/e0;->n:Z

    .line 43
    .line 44
    iput-object p4, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 45
    .line 46
    iput-object p6, p0, Lcom/local/deepseekshell/e0;->k:Lcom/local/deepseekshell/e0$g;

    .line 47
    .line 48
    iput-object p5, p0, Lcom/local/deepseekshell/e0;->o:Ljava/lang/String;

    .line 49
    .line 50
    new-instance p4, Lcom/local/deepseekshell/v;

    .line 51
    .line 52
    invoke-direct {p4, p1}, Lcom/local/deepseekshell/v;-><init>(Landroid/content/Context;)V

    .line 53
    .line 54
    .line 55
    iput-object p4, p0, Lcom/local/deepseekshell/e0;->r:Lcom/local/deepseekshell/v;

    .line 56
    .line 57
    new-instance p4, Lorg/mozilla/geckoview/GeckoView;

    .line 58
    .line 59
    invoke-direct {p4, p1}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    .line 60
    .line 61
    .line 62
    iput-object p4, p0, Lcom/local/deepseekshell/e0;->j:Lorg/mozilla/geckoview/GeckoView;

    .line 63
    .line 64
    const/4 p1, 0x2

    .line 65
    invoke-virtual {p4, p1}, Lorg/mozilla/geckoview/GeckoView;->setViewBackend(I)V

    .line 66
    .line 67
    .line 68
    const/4 p1, 0x0

    .line 69
    invoke-virtual {p4, p1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p4, p1}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaint(I)V

    invoke-virtual {p4, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/TextureView;

    if-eqz v1, :wallpaper_texture_ready

    check-cast v0, Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setOpaque(Z)V

    :wallpaper_texture_ready

    .line 70
    .line 71
    .line 72
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 73
    .line 74
    const/4 p5, -0x1

    .line 75
    invoke-direct {p1, p5, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/local/deepseekshell/GeckoStartupStatus;
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/GeckoStartupStatus;-><init>(Landroid/widget/FrameLayout;)V
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->startupStatus:Lcom/local/deepseekshell/GeckoStartupStatus;

    .line 79
    .line 80
    .line 81
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 82
    .line 83
    new-instance p4, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    .line 84
    .line 85
    invoke-direct {p4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;-><init>()V

    .line 86
    .line 87
    .line 88
    new-instance p5, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-string v0, "shell-"

    .line 91
    .line 92
    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {p4, p2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->contextId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->build()Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 111
    .line 112
    .line 113
    iput-object p1, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 114
    .line 115
    new-instance p2, Lcom/local/deepseekshell/e0$a;

    .line 116
    .line 117
    invoke-direct {p2, p0, p6}, Lcom/local/deepseekshell/e0$a;-><init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 121
    .line 122
    .line 123
    new-instance p2, Lcom/local/deepseekshell/e0$b;

    .line 124
    .line 125
    invoke-direct {p2, p0, p6}, Lcom/local/deepseekshell/e0$b;-><init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 129
    .line 130
    .line 131
    new-instance p2, Lcom/local/deepseekshell/e0$c;

    .line 132
    .line 133
    invoke-direct {p2, p0, p6}, Lcom/local/deepseekshell/e0$c;-><init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 137
    .line 138
    .line 139
    new-instance p2, Lcom/local/deepseekshell/e0$d;

    .line 140
    .line 141
    invoke-direct {p2, p0, p6, p3}, Lcom/local/deepseekshell/e0$d;-><init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;Z)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 145
    .line 146
    .line 147
    return-void
.end method

.method public static bridge synthetic A(Lcom/local/deepseekshell/e0;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic B(Lcom/local/deepseekshell/e0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/e0;->q:Z

    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic C(Lcom/local/deepseekshell/e0;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->Q(Lorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic D(Lcom/local/deepseekshell/e0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->T()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic E(Lcom/local/deepseekshell/e0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->U()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic F()Lcom/local/deepseekshell/e0;
    .locals 1

    .line 1
    sget-object v0, Lcom/local/deepseekshell/e0;->F:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    return-object v0
.end method

.method public static bridge synthetic G()Lorg/mozilla/geckoview/WebExtension$Port;
    .locals 1

    .line 1
    sget-object v0, Lcom/local/deepseekshell/e0;->E:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    return-object v0
.end method

.method public static bridge synthetic H(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 1
    sput-object p0, Lcom/local/deepseekshell/e0;->E:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    return-void
.end method

.method public static M(Ljava/lang/String;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/local/deepseekshell/e0;->D:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    sget-object v0, Lcom/local/deepseekshell/e0;->D:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getStorageController()Lorg/mozilla/geckoview/StorageController;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v1, "shell-"

    .line 18
    .line 19
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/StorageController;->clearDataForSessionContext(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    return-void
.end method

.method private P(Lorg/json/JSONObject;)V
    .locals 3

    .line 1
    const-string v0, "id"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "[a-f0-9-]{36}"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    const-string v1, "signed_path"

    .line 16
    .line 17
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 24
    .line 25
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/i1;->p(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    :cond_0
    return-void
.end method

.method private Q(Lorg/json/JSONObject;)V
    .locals 8

    .line 1
    const-string v0, "file"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/e0;->P(Lorg/json/JSONObject;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    const-string v0, "files"

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    const/4 v1, 0x0

    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    move v2, v1

    .line 22
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    if-ge v2, v3, :cond_2

    .line 27
    .line 28
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    if-eqz v3, :cond_1

    .line 33
    .line 34
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/e0;->P(Lorg/json/JSONObject;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const-string v0, "data"

    .line 41
    .line 42
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    const/4 v0, 0x0

    .line 47
    if-nez p1, :cond_3

    .line 48
    .line 49
    move-object p1, v0

    .line 50
    goto :goto_1

    .line 51
    :cond_3
    const-string v2, "sessions"

    .line 52
    .line 53
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    :goto_1
    if-eqz p1, :cond_9

    .line 58
    .line 59
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 64
    .line 65
    .line 66
    move-result v3

    .line 67
    if-eqz v3, :cond_9

    .line 68
    .line 69
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    check-cast v3, Ljava/lang/String;

    .line 74
    .line 75
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    if-nez v3, :cond_5

    .line 80
    .line 81
    move-object v3, v0

    .line 82
    goto :goto_2

    .line 83
    :cond_5
    const-string v4, "messages"

    .line 84
    .line 85
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    :goto_2
    if-eqz v3, :cond_4

    .line 90
    .line 91
    move v4, v1

    .line 92
    :goto_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 93
    .line 94
    .line 95
    move-result v5

    .line 96
    if-ge v4, v5, :cond_4

    .line 97
    .line 98
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 99
    .line 100
    .line 101
    move-result-object v5

    .line 102
    if-nez v5, :cond_6

    .line 103
    .line 104
    move-object v5, v0

    .line 105
    goto :goto_4

    .line 106
    :cond_6
    const-string v6, "attachment_info"

    .line 107
    .line 108
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 109
    .line 110
    .line 111
    move-result-object v5

    .line 112
    :goto_4
    if-eqz v5, :cond_8

    .line 113
    .line 114
    move v6, v1

    .line 115
    :goto_5
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    if-ge v6, v7, :cond_8

    .line 120
    .line 121
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 122
    .line 123
    .line 124
    move-result-object v7

    .line 125
    if-eqz v7, :cond_7

    .line 126
    .line 127
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/e0;->P(Lorg/json/JSONObject;)V

    .line 128
    .line 129
    .line 130
    :cond_7
    add-int/lit8 v6, v6, 0x1

    .line 131
    .line 132
    goto :goto_5

    .line 133
    :cond_8
    add-int/lit8 v4, v4, 0x1

    .line 134
    .line 135
    goto :goto_3

    .line 136
    :cond_9
    return-void
.end method

.method private T()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    sget-object v0, Lcom/local/deepseekshell/e0;->F:Lcom/local/deepseekshell/e0;

    .line 6
    .line 7
    if-ne v0, p0, :cond_2

    .line 8
    .line 9
    sget-object v0, Lcom/local/deepseekshell/e0;->E:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 10
    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->o:Ljava/lang/String;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    goto :goto_1

    .line 18
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    .line 19
    .line 20
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string v2, "id"

    .line 24
    .line 25
    iget-object v3, p0, Lcom/local/deepseekshell/e0;->p:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "type"

    .line 32
    .line 33
    const-string v3, "install"

    .line 34
    .line 35
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    const-string v2, "origin"

    .line 40
    .line 41
    iget-boolean v3, p0, Lcom/local/deepseekshell/e0;->n:Z

    .line 42
    .line 43
    if-eqz v3, :cond_1

    .line 44
    .line 45
    iget-object v3, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 46
    .line 47
    iget-object v3, v3, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    const-string v3, "https://chat.deepseek.com"

    .line 51
    .line 52
    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    const-string v2, "code"

    .line 57
    .line 58
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->o:Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    .line 66
    .line 67
    :catch_0
    :cond_2
    :goto_1
    return-void
.end method

.method private U()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-object v1, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnect()V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Landroid/webkit/ValueCallback;

    .line 32
    .line 33
    const-string v2, "true"

    .line 34
    .line 35
    invoke-interface {v1, v2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 40
    .line 41
    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method private synthetic V(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/webkit/ValueCallback;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const-string p1, "true"

    .line 12
    .line 13
    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method private synthetic W()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->q:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->k:Lcom/local/deepseekshell/e0$g;

    .line 10
    .line 11
    const-string v0, "\u6388\u6743\u529f\u80fd\u8f7d\u5165\u8d85\u65f6\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u9875\u9762"

    .line 12
    .line 13
    invoke-interface {p0, v0}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method private synthetic X(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Lcom/local/deepseekshell/e0$e;

    .line 13
    .line 14
    invoke-direct {v1, p0}, Lcom/local/deepseekshell/e0$e;-><init>(Lcom/local/deepseekshell/e0;)V

    .line 15
    .line 16
    .line 17
    const-string v2, "shell"

    .line 18
    .line 19
    invoke-virtual {v0, p1, v1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    sput-object p0, Lcom/local/deepseekshell/e0;->F:Lcom/local/deepseekshell/e0;

    .line 23
    .line 24
    new-instance v0, Lcom/local/deepseekshell/e0$f;

    .line 25
    .line 26
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/e0$f;-><init>(Lcom/local/deepseekshell/e0;)V

    .line 27
    .line 28
    .line 29
    const-string v1, "shell_bootstrap"

    .line 30
    .line 31
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/WebExtension;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->T()V

    .line 35
    .line 36
    .line 37
    iget-object p1, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 38
    .line 39
    new-instance v0, Lcom/local/deepseekshell/d0;

    .line 40
    .line 41
    const/4 v1, 0x0

    .line 42
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/d0;-><init>(Lcom/local/deepseekshell/e0;I)V

    .line 43
    .line 44
    .line 45
    const-wide/16 v1, 0x7530

    .line 46
    .line 47
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method private synthetic Y(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v1, Lcom/local/deepseekshell/b0;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    invoke-direct {v1, v2, p0, p1}, Lcom/local/deepseekshell/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private synthetic Z()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->k:Lcom/local/deepseekshell/e0$g;

    .line 6
    .line 7
    const-string v0, "\u517c\u5bb9\u5185\u6838\u521d\u59cb\u5316\u5931\u8d25\uff0c\u672a\u66f4\u6539\u672c\u673a\u6570\u636e"

    .line 8
    .line 9
    invoke-interface {p0, v0}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/e0;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->Y(Lorg/mozilla/geckoview/WebExtension;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic a0(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v0, Lcom/local/deepseekshell/d0;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/d0;-><init>(Lcom/local/deepseekshell/e0;I)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public static synthetic b(Lcom/local/deepseekshell/e0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->V(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/e0;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->a0(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static declared-synchronized c0(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 3

    .line 1
    const-class v0, Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lcom/local/deepseekshell/e0;->D:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 13
    .line 14
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->useMaxScreenDepth(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 15
    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->aboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 35
    .line 36
    invoke-static {p0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    sput-object p0, Lcom/local/deepseekshell/e0;->D:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    goto :goto_1

    .line 45
    :cond_0
    :goto_0
    sget-object p0, Lcom/local/deepseekshell/e0;->D:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    .line 47
    monitor-exit v0

    .line 48
    return-object p0

    .line 49
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    throw p0
.end method

.method public static synthetic d(Lcom/local/deepseekshell/e0;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->X(Lorg/mozilla/geckoview/WebExtension;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lcom/local/deepseekshell/e0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->W()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private e0(Ljava/lang/String;)Z
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    invoke-virtual {p1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    iget-boolean v1, p0, Lcom/local/deepseekshell/e0;->n:Z

    .line 13
    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const-string p0, "https://chat.deepseek.com"

    .line 22
    .line 23
    :goto_0
    invoke-static {p1}, Lcom/local/deepseekshell/MainActivity;->m4(Landroid/net/Uri;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    if-eqz p0, :cond_1

    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    return p0

    .line 35
    :catch_0
    :cond_1
    return v0
.end method

.method public static synthetic f(Lcom/local/deepseekshell/e0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->Z()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic g(Lcom/local/deepseekshell/e0;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->n:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic h(Lcom/local/deepseekshell/e0;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->p:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic i(Lcom/local/deepseekshell/e0;)Ljava/util/Map;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic j(Lcom/local/deepseekshell/e0;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic k(Lcom/local/deepseekshell/e0;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->z:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic l(Lcom/local/deepseekshell/e0;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->s:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic m(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/v;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->r:Lcom/local/deepseekshell/v;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic n(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/i1;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic o(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/e0$g;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->k:Lcom/local/deepseekshell/e0$g;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic p(Lcom/local/deepseekshell/e0;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic q(Lcom/local/deepseekshell/e0;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/e0;->t:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public static bridge synthetic r(Lcom/local/deepseekshell/e0;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->A:Lorg/json/JSONObject;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic s(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/WebExtension$Port;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic t(Lcom/local/deepseekshell/e0;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->q:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic u(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic v(Lcom/local/deepseekshell/e0;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/local/deepseekshell/e0;->x:Z

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic w(Lcom/local/deepseekshell/e0;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0;->z:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic x(Lcom/local/deepseekshell/e0;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->o:Ljava/lang/String;

    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic y(Lcom/local/deepseekshell/e0;J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/local/deepseekshell/e0;->t:J

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic z(Lcom/local/deepseekshell/e0;Z)V
    .locals 1

    .line 1
    iput-boolean p1, p0, Lcom/local/deepseekshell/e0;->y:Z

    if-eqz p1, :paint_done
    iget-boolean p1, p0, Lcom/local/deepseekshell/e0;->q:Z
    if-eqz p1, :paint_done
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->z:Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/e0;->e0(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :paint_done
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->startupStatus:Lcom/local/deepseekshell/GeckoStartupStatus;
    if-eqz v0, :paint_done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->startupStatus:Lcom/local/deepseekshell/GeckoStartupStatus;

    :paint_done
    .line 2
    .line 3
    return-void
.end method


# virtual methods
.method public I(Lorg/mozilla/geckoview/WebExtension$MessageSender;)Z
    .locals 2

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    if-ne v0, v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    const-string v1, "shell-engine@local.deepseekshell"

    .line 20
    .line 21
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 30
    .line 31
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->e0(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-eqz p0, :cond_0

    .line 36
    .line 37
    const/4 p0, 0x1

    .line 38
    return p0

    .line 39
    :cond_0
    const/4 p0, 0x0

    .line 40
    return p0
.end method

.method public J(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 14
    .line 15
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public K(Ljava/lang/String;)Z
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    goto/16 :goto_3

    .line 7
    .line 8
    :cond_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/e0;->e0(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    goto :goto_2

    .line 15
    :cond_1
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->n:Z

    .line 16
    .line 17
    if-eqz p0, :cond_2

    .line 18
    .line 19
    goto :goto_3

    .line 20
    :cond_2
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-string p1, "https"

    .line 25
    .line 26
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    if-eqz p1, :cond_6

    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    if-nez p1, :cond_6

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    const/4 v0, -0x1

    .line 47
    if-eq p1, v0, :cond_3

    .line 48
    .line 49
    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    const/16 v0, 0x1bb

    .line 54
    .line 55
    if-ne p1, v0, :cond_6

    .line 56
    .line 57
    :cond_3
    const-string p1, "accounts.google.com"

    .line 58
    .line 59
    const-string v0, "appleid.apple.com"

    .line 60
    .line 61
    const-string v2, "open.weixin.qq.com"

    .line 62
    .line 63
    filled-new-array {p1, v0, v2}, [Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    new-instance v0, Ljava/util/HashSet;

    .line 68
    .line 69
    const/4 v2, 0x3

    .line 70
    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 71
    .line 72
    .line 73
    move v3, v1

    .line 74
    :goto_0
    if-ge v3, v2, :cond_5

    .line 75
    .line 76
    aget-object v4, p1, v3

    .line 77
    .line 78
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    if-eqz v5, :cond_4

    .line 86
    .line 87
    add-int/lit8 v3, v3, 0x1

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_4
    const-string p1, "duplicate element: "

    .line 91
    .line 92
    invoke-static {v4, p1}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-static {p1}, Lw9;->i(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    const/4 p1, 0x0

    .line 100
    goto :goto_1

    .line 101
    :cond_5
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    :goto_1
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    if-eqz p0, :cond_6

    .line 114
    .line 115
    :goto_2
    const/4 p0, 0x1

    .line 116
    return p0

    .line 117
    :catch_0
    :cond_6
    :goto_3
    return v1
.end method

.method public L()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->x:Z

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public N()V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/local/deepseekshell/e0;->o:Ljava/lang/String;

    .line 6
    .line 7
    iget-wide v1, p0, Lcom/local/deepseekshell/e0;->t:J

    .line 8
    .line 9
    const-wide/16 v3, 0x1

    .line 10
    .line 11
    add-long/2addr v1, v3

    .line 12
    iput-wide v1, p0, Lcom/local/deepseekshell/e0;->t:J

    .line 13
    .line 14
    invoke-direct {p0}, Lcom/local/deepseekshell/e0;->U()V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 18
    .line 19
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 23
    .line 24
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_0

    .line 29
    .line 30
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 31
    .line 32
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 33
    .line 34
    .line 35
    :cond_0
    sget-object v1, Lcom/local/deepseekshell/e0;->F:Lcom/local/deepseekshell/e0;

    .line 36
    .line 37
    if-ne v1, p0, :cond_1

    .line 38
    .line 39
    sput-object v0, Lcom/local/deepseekshell/e0;->F:Lcom/local/deepseekshell/e0;

    .line 40
    .line 41
    sget-object v0, Lcom/local/deepseekshell/e0;->E:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 42
    .line 43
    if-eqz v0, :cond_1

    .line 44
    .line 45
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    .line 46
    .line 47
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 48
    .line 49
    .line 50
    const-string v2, "type"

    .line 51
    .line 52
    const-string v3, "clear"

    .line 53
    .line 54
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    const-string v2, "id"

    .line 59
    .line 60
    iget-object v3, p0, Lcom/local/deepseekshell/e0;->p:Ljava/lang/String;

    .line 61
    .line 62
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .line 68
    .line 69
    :catch_0
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->m:Lcom/local/deepseekshell/i1;

    .line 70
    .line 71
    if-eqz v0, :cond_2

    .line 72
    .line 73
    invoke-virtual {v0}, Lcom/local/deepseekshell/i1;->close()V

    .line 74
    .line 75
    .line 76
    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->r:Lcom/local/deepseekshell/v;

    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/local/deepseekshell/v;->close()V

    .line 79
    .line 80
    .line 81
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->s:Ljava/util/concurrent/ExecutorService;

    .line 82
    .line 83
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 84
    .line 85
    .line 86
    return-void
.end method

.method public O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    const-string v0, "appearance"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iput-object p2, p0, Lcom/local/deepseekshell/e0;->A:Lorg/json/JSONObject;

    .line 10
    .line 11
    :cond_0
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 12
    .line 13
    const-string v1, "true"

    .line 14
    .line 15
    if-nez v0, :cond_3

    .line 16
    .line 17
    iget-object v0, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-eqz p3, :cond_2

    .line 31
    .line 32
    iget-object v2, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 33
    .line 34
    invoke-interface {v2, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    iget-object p3, p0, Lcom/local/deepseekshell/e0;->l:Landroid/os/Handler;

    .line 38
    .line 39
    new-instance v2, Lcom/local/deepseekshell/b0;

    .line 40
    .line 41
    const/4 v3, 0x0

    .line 42
    invoke-direct {v2, v3, p0, v0}, Lcom/local/deepseekshell/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    const-wide/16 v3, 0x1388

    .line 46
    .line 47
    invoke-virtual {p3, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 48
    .line 49
    .line 50
    :cond_2
    :try_start_0
    iget-object p3, p0, Lcom/local/deepseekshell/e0;->v:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 51
    .line 52
    new-instance v2, Lorg/json/JSONObject;

    .line 53
    .line 54
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 55
    .line 56
    .line 57
    const-string v3, "type"

    .line 58
    .line 59
    const-string v4, "control"

    .line 60
    .line 61
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    const-string v3, "id"

    .line 66
    .line 67
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    const-string v3, "command"

    .line 72
    .line 73
    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    const-string v2, "value"

    .line 78
    .line 79
    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {p3, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :catch_0
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->u:Ljava/util/Map;

    .line 88
    .line 89
    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    check-cast p0, Landroid/webkit/ValueCallback;

    .line 94
    .line 95
    if-eqz p0, :cond_4

    .line 96
    .line 97
    invoke-interface {p0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_3
    :goto_0
    if-eqz p3, :cond_4

    .line 102
    .line 103
    invoke-interface {p3, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    :cond_4
    :goto_1
    return-void
.end method

.method public R()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public S()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/e0;->y:Z

    .line 2
    .line 3
    return p0
.end method

.method public b0()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e0;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public d0()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->c0(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 12
    .line 13
    .line 14
    iget-object v1, p0, Lcom/local/deepseekshell/e0;->j:Lorg/mozilla/geckoview/GeckoView;

    .line 15
    .line 16
    iget-object v2, p0, Lcom/local/deepseekshell/e0;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-string v1, "resource://android/assets/gecko-extension/"

    .line 26
    .line 27
    const-string v2, "shell-engine@local.deepseekshell"

    .line 28
    .line 29
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtensionController;->ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    new-instance v1, Lcom/local/deepseekshell/c0;

    .line 34
    .line 35
    const/4 v2, 0x0

    .line 36
    invoke-direct {v1, p0, v2}, Lcom/local/deepseekshell/c0;-><init>(Ljava/lang/Object;I)V

    .line 37
    .line 38
    .line 39
    new-instance v2, Lcom/local/deepseekshell/c0;

    .line 40
    .line 41
    const/4 v3, 0x1

    .line 42
    invoke-direct {v2, p0, v3}, Lcom/local/deepseekshell/c0;-><init>(Ljava/lang/Object;I)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 46
    .line 47
    .line 48
    return-void
.end method
