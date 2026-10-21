.class public Lorg/mozilla/geckoview/WebExtensionController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;,
        Lorg/mozilla/geckoview/WebExtensionController$Message;,
        Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$Internals;,
        Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSource;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSources;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallationMethod;,
        Lorg/mozilla/geckoview/WebExtensionController$DelegateController;
    }
.end annotation


# static fields
.field public static final INSTALLATION_METHOD_FROM_FILE:Ljava/lang/String; = "install-from-file"

.field public static final INSTALLATION_METHOD_MANAGER:Ljava/lang/String; = "manager"

.field public static final INSTALLATION_METHOD_ONBOARDING:Ljava/lang/String; = "onboarding"

.field public static final INSTALLATION_METHOD_RTAMO:Ljava/lang/String; = "rtamo"

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field private mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

.field private mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

.field final mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

.field private final mDownloads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/WebExtension$Download;",
            ">;"
        }
    .end annotation
.end field

.field private mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

.field private mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

.field private mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

.field private final mListener:Lorg/mozilla/geckoview/WebExtension$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/WebExtension$Listener<",
            "Lorg/mozilla/geckoview/WebExtension$TabDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingBrowsingData:Lmg0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmg0;"
        }
    .end annotation
.end field

.field private final mPendingDownload:Lmg0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmg0;"
        }
    .end annotation
.end field

.field private final mPendingMessages:Lmg0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmg0;"
        }
    .end annotation
.end field

.field private final mPendingNewTab:Lmg0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmg0;"
        }
    .end annotation
.end field

.field private mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 11
    .line 12
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 13
    .line 14
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 18
    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$1;

    .line 20
    .line 21
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$1;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 25
    .line 26
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 27
    .line 28
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 32
    .line 33
    new-instance p1, Lmg0;

    .line 34
    .line 35
    invoke-direct {p1}, Lmg0;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lmg0;

    .line 39
    .line 40
    new-instance p1, Lmg0;

    .line 41
    .line 42
    invoke-direct {p1}, Lmg0;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lmg0;

    .line 46
    .line 47
    new-instance p1, Lmg0;

    .line 48
    .line 49
    invoke-direct {p1}, Lmg0;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lmg0;

    .line 53
    .line 54
    new-instance p1, Lmg0;

    .line 55
    .line 56
    invoke-direct {p1}, Lmg0;-><init>()V

    .line 57
    .line 58
    .line 59
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lmg0;

    .line 60
    .line 61
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 62
    .line 63
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 64
    .line 65
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V

    .line 66
    .line 67
    .line 68
    new-instance p1, Landroid/util/SparseArray;

    .line 69
    .line 70
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    .line 74
    .line 75
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method

.method private actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 3

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    if-nez p0, :cond_1

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    .line 14
    .line 15
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    const-string v2, "action"

    .line 18
    .line 19
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-direct {v0, p3, v1, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 24
    .line 25
    .line 26
    const/4 v1, 0x1

    .line 27
    if-ne p3, v1, :cond_2

    .line 28
    .line 29
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 30
    .line 31
    invoke-interface {p0, p2, p1, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onBrowserAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_2
    const/4 v1, 0x2

    .line 36
    if-ne p3, v1, :cond_3

    .line 37
    .line 38
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 39
    .line 40
    invoke-interface {p0, p2, p1, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onPageAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    .line 41
    .line 42
    .line 43
    :cond_3
    :goto_0
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lmg0;

    .line 10
    .line 11
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p0, p2, p1}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    const-string p2, "since"

    .line 20
    .line 21
    const-wide/16 v1, 0x0

    .line 22
    .line 23
    invoke-virtual {p0, v1, v2, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 24
    .line 25
    .line 26
    move-result-wide v1

    .line 27
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 28
    .line 29
    const-string p2, "dataType"

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    invoke-virtual {p0, p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    const-string p2, "downloads"

    .line 37
    .line 38
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    if-eqz p2, :cond_1

    .line 43
    .line 44
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearDownloads(J)Lorg/mozilla/geckoview/GeckoResult;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const-string p2, "formData"

    .line 50
    .line 51
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result p2

    .line 55
    if-eqz p2, :cond_2

    .line 56
    .line 57
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearFormData(J)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    goto :goto_0

    .line 62
    :cond_2
    const-string p2, "history"

    .line 63
    .line 64
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result p2

    .line 68
    if-eqz p2, :cond_3

    .line 69
    .line 70
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearHistory(J)Lorg/mozilla/geckoview/GeckoResult;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    goto :goto_0

    .line 75
    :cond_3
    const-string p2, "passwords"

    .line 76
    .line 77
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result p2

    .line 81
    if-eqz p2, :cond_4

    .line 82
    .line 83
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearPasswords(J)Lorg/mozilla/geckoview/GeckoResult;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 88
    .line 89
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :cond_4
    const-string p1, "Illegal clear data type: "

    .line 94
    .line 95
    invoke-static {p1, p0}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    return-void
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 2

    .line 1
    const-wide/16 v0, -0x1

    .line 2
    .line 3
    cmp-long v0, p2, v0

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 8
    .line 9
    const-string p1, "Missing portId."

    .line 10
    .line 11
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port;

    .line 16
    .line 17
    invoke-direct {v0, p1, p2, p3, p5}, Lorg/mozilla/geckoview/WebExtension$Port;-><init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 18
    .line 19
    .line 20
    iget-object p2, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 21
    .line 22
    invoke-direct {p0, p1, p5, p2}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    if-nez p2, :cond_1

    .line 27
    .line 28
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lmg0;

    .line 29
    .line 30
    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 31
    .line 32
    iget-object p3, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 33
    .line 34
    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 35
    .line 36
    iget-object p5, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 37
    .line 38
    invoke-direct {p2, p1, p3, p5}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, p2, p4}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_1
    invoke-interface {p2, v0}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 46
    .line 47
    .line 48
    iget-object p0, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 49
    .line 50
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 51
    .line 52
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$download$15(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v0, "extensionId"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public static synthetic f(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;
    .locals 10

    .line 1
    const/4 p0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    return-object p0

    .line 5
    :cond_0
    const-string v0, "envType"

    .line 6
    .line 7
    invoke-virtual {p2, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "content_child"

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x1

    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    const/4 v0, 0x2

    .line 22
    move v8, v0

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const-string v1, "addon_child"

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_2

    .line 31
    .line 32
    move v8, v3

    .line 33
    goto :goto_0

    .line 34
    :cond_2
    move v8, v2

    .line 35
    :goto_0
    if-nez v8, :cond_3

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_3
    const-string v0, "url"

    .line 39
    .line 40
    invoke-virtual {p2, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v7

    .line 44
    if-eqz p3, :cond_9

    .line 45
    .line 46
    if-ne v8, v3, :cond_4

    .line 47
    .line 48
    goto :goto_3

    .line 49
    :cond_4
    const-string v1, "frameId"

    .line 50
    .line 51
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    const/4 v5, -0x1

    .line 56
    if-eqz v4, :cond_5

    .line 57
    .line 58
    invoke-virtual {p2, v5, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    if-eq v4, v5, :cond_5

    .line 63
    .line 64
    move v4, v3

    .line 65
    goto :goto_1

    .line 66
    :cond_5
    move v4, v2

    .line 67
    :goto_1
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-eqz v4, :cond_8

    .line 72
    .line 73
    if-nez v0, :cond_6

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_6
    invoke-virtual {p2, v5, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    if-nez p0, :cond_7

    .line 81
    .line 82
    move v2, v3

    .line 83
    :cond_7
    move v9, v2

    .line 84
    goto :goto_4

    .line 85
    :cond_8
    :goto_2
    return-object p0

    .line 86
    :cond_9
    :goto_3
    move v9, v3

    .line 87
    :goto_4
    new-instance v4, Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 88
    .line 89
    move-object v5, p1

    .line 90
    move-object v6, p3

    .line 91
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/geckoview/WebExtension$MessageSender;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V

    .line 92
    .line 93
    .line 94
    return-object v4
.end method

.method public static synthetic g(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 5

    .line 1
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    iget-wide v1, v0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    .line 4
    .line 5
    const-wide/16 v3, 0x1

    .line 6
    .line 7
    and-long/2addr v1, v3

    .line 8
    const-wide/16 v3, 0x0

    .line 9
    .line 10
    cmp-long v1, v1, v3

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    iget v1, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 16
    .line 17
    const/4 v3, 0x2

    .line 18
    if-ne v1, v3, :cond_0

    .line 19
    .line 20
    const-string p0, "This NativeApp can\'t receive messages from Content Scripts."

    .line 21
    .line 22
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-object v2

    .line 26
    :cond_0
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 27
    .line 28
    if-eqz p3, :cond_1

    .line 29
    .line 30
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 35
    .line 36
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0

    .line 41
    :cond_1
    iget p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 42
    .line 43
    const/4 p3, 0x1

    .line 44
    if-ne p2, p3, :cond_2

    .line 45
    .line 46
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 47
    .line 48
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :cond_2
    return-object v2
.end method

.method public static getMenu(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$Menu;",
            ">;>;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method private getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongThread"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lmg0;

    .line 10
    .line 11
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p0, p2, p1}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onGetSettings()Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    if-nez p0, :cond_1

    .line 22
    .line 23
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 24
    .line 25
    const-string p1, "browsingData.settings is not supported"

    .line 26
    .line 27
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 32
    .line 33
    new-instance p2, Ls31;

    .line 34
    .line 35
    const/16 v0, 0xc

    .line 36
    .line 37
    invoke-direct {p2, v0}, Ls31;-><init>(I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public static synthetic h(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$updateTab$17(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic i(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1
    const-string v0, "extension"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "WebExtension"

    .line 8
    .line 9
    if-eqz v0, :cond_3

    .line 10
    .line 11
    const-string v2, "webExtensionId"

    .line 12
    .line 13
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_3

    .line 18
    .line 19
    const-string v2, "locationURI"

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-nez v2, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension;

    .line 29
    .line 30
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 31
    .line 32
    invoke-direct {v2, v3, v0}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 33
    .line 34
    .line 35
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 36
    .line 37
    if-nez p0, :cond_1

    .line 38
    .line 39
    new-instance p0, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string p1, "Tried to install extension "

    .line 42
    .line 43
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    iget-object p1, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " but no delegate is registered"

    .line 52
    .line 53
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_1
    const-string v0, "permissions"

    .line 65
    .line 66
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    const-string v1, "origins"

    .line 71
    .line 72
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    const-string v3, "dataCollectionPermissions"

    .line 77
    .line 78
    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-interface {p0, v2, v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onInstallPromptRequest(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    if-nez p0, :cond_2

    .line 87
    .line 88
    return-void

    .line 89
    :cond_2
    new-instance p1, Ls31;

    .line 90
    .line 91
    const/4 v0, 0x7

    .line 92
    invoke-direct {p1, v0}, Ls31;-><init>(I)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    invoke-interface {p2, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :cond_3
    :goto_0
    const-string p0, "Missing webExtensionId or locationURI"

    .line 104
    .line 105
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    return-void
.end method

.method public static synthetic j(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic k(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$optionalPrompt$13(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic l(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$updatePrompt$12(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private synthetic lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private static synthetic lambda$closeTab$18(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p0, v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 8
    .line 9
    const-string v0, "tabs.remove is not supported"

    .line 10
    .line 11
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    throw p0
.end method

.method private synthetic lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private static synthetic lambda$download$15(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    .line 4
    .line 5
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtension$Download;->downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    .line 10
    .line 11
    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    .line 12
    .line 13
    const-string v1, "id"

    .line 14
    .line 15
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-object v0

    .line 19
    :cond_0
    const-string p0, "WebExtension"

    .line 20
    .line 21
    const-string v0, "onDownload returned invalid null value"

    .line 22
    .line 23
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    const-string p0, "downloads.download is not supported"

    .line 27
    .line 28
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    return-object p0
.end method

.method private synthetic lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private synthetic lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private static synthetic lambda$getSettings$14(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 5

    .line 1
    const-string v0, "GeckoView:WebExtension:NewTab"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdateTab"

    .line 14
    .line 15
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_1
    const-string v0, "GeckoView:WebExtension:CloseTab"

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_2

    .line 32
    .line 33
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_2
    const-string v0, "GeckoView:BrowserAction:Update"

    .line 38
    .line 39
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const/4 v1, 0x1

    .line 44
    if-eqz v0, :cond_3

    .line 45
    .line 46
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_3
    const-string v0, "GeckoView:PageAction:Update"

    .line 51
    .line 52
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    const/4 v2, 0x2

    .line 57
    if-eqz v0, :cond_4

    .line 58
    .line 59
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_4
    const-string v0, "GeckoView:BrowserAction:OpenPopup"

    .line 64
    .line 65
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-eqz v0, :cond_5

    .line 70
    .line 71
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 72
    .line 73
    .line 74
    return-void

    .line 75
    :cond_5
    const-string v0, "GeckoView:PageAction:OpenPopup"

    .line 76
    .line 77
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_6

    .line 82
    .line 83
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :cond_6
    const-string v0, "GeckoView:WebExtension:OpenOptionsPage"

    .line 88
    .line 89
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-eqz v0, :cond_7

    .line 94
    .line 95
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :cond_7
    const-string v0, "GeckoView:BrowsingData:GetSettings"

    .line 100
    .line 101
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-eqz v0, :cond_8

    .line 106
    .line 107
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 108
    .line 109
    .line 110
    return-void

    .line 111
    :cond_8
    const-string v0, "GeckoView:BrowsingData:Clear"

    .line 112
    .line 113
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_9

    .line 118
    .line 119
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :cond_9
    const-string v0, "GeckoView:WebExtension:Download"

    .line 124
    .line 125
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    if-eqz v0, :cond_a

    .line 130
    .line 131
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 132
    .line 133
    .line 134
    return-void

    .line 135
    :cond_a
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    .line 136
    .line 137
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    if-eqz v0, :cond_b

    .line 142
    .line 143
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :cond_b
    const-string v0, "nativeApp"

    .line 148
    .line 149
    const/4 v1, 0x0

    .line 150
    invoke-virtual {p3, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v0

    .line 154
    if-nez v0, :cond_c

    .line 155
    .line 156
    const-string p0, "Missing nativeApp parameter."

    .line 157
    .line 158
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    return-void

    .line 162
    :cond_c
    const-string v1, "sender"

    .line 163
    .line 164
    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    invoke-direct {p0, p6, v2, p5}, Lorg/mozilla/geckoview/WebExtensionController;->fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 169
    .line 170
    .line 171
    move-result-object p5

    .line 172
    if-nez p5, :cond_d

    .line 173
    .line 174
    if-eqz p4, :cond_f

    .line 175
    .line 176
    new-instance p0, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    const-string p1, "Could not find recipient for "

    .line 179
    .line 180
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 184
    .line 185
    .line 186
    move-result-object p1

    .line 187
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :cond_d
    const-string p4, "GeckoView:WebExtension:Connect"

    .line 199
    .line 200
    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result p4

    .line 204
    if-eqz p4, :cond_e

    .line 205
    .line 206
    const-string p1, "portId"

    .line 207
    .line 208
    const-wide/16 v1, -0x1

    .line 209
    .line 210
    invoke-virtual {p3, v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 211
    .line 212
    .line 213
    move-result-wide p3

    .line 214
    move-wide v3, p3

    .line 215
    move-object p4, p2

    .line 216
    move-wide p2, v3

    .line 217
    move-object p1, v0

    .line 218
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/geckoview/WebExtensionController;->connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :cond_e
    move-object p4, p2

    .line 223
    move-object p2, v0

    .line 224
    const-string p3, "GeckoView:WebExtension:Message"

    .line 225
    .line 226
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result p1

    .line 230
    if-eqz p1, :cond_f

    .line 231
    .line 232
    invoke-direct {p0, p2, p4, p5}, Lorg/mozilla/geckoview/WebExtensionController;->message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 233
    .line 234
    .line 235
    :cond_f
    return-void
.end method

.method private synthetic lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private synthetic lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private static lambda$installPromptRequest$11(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    iget-object v2, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 13
    .line 14
    const-string v3, "allow"

    .line 15
    .line 16
    invoke-virtual {v2, v3, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 22
    .line 23
    .line 24
    const-string v3, "privateBrowsingAllowed"

    .line 25
    .line 26
    invoke-virtual {v2, v3, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isTechnicalAndInteractionDataGranted:Ljava/lang/Boolean;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 32
    .line 33
    .line 34
    const-string v1, "isTechnicalAndInteractionDataGranted"

    .line 35
    .line 36
    invoke-virtual {v2, v1, p0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    return-object v0
.end method

.method private synthetic lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 15
    .line 16
    invoke-virtual {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    const-string p0, "Must use an unopened GeckoSession instance"

    .line 23
    .line 24
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    return-object p0
.end method

.method private static synthetic lambda$optionalPrompt$13(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 8
    .line 9
    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    const-string v1, "allow"

    .line 14
    .line 15
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method private synthetic lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private synthetic lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private synthetic lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method private static synthetic lambda$updatePrompt$12(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 8
    .line 9
    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    const-string v1, "allow"

    .line 14
    .line 15
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method private static synthetic lambda$updateTab$17(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p0, v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 8
    .line 9
    const-string v0, "tabs.update is not supported"

    .line 10
    .line 11
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    throw p0
.end method

.method private listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v0, "extensions"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    .line 8
    .line 9
    array-length v1, p1

    .line 10
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 11
    .line 12
    .line 13
    array-length v1, p1

    .line 14
    const/4 v2, 0x0

    .line 15
    :goto_0
    if-ge v2, v1, :cond_0

    .line 16
    .line 17
    aget-object v3, p1, v2

    .line 18
    .line 19
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v4, v5, v3}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtensionController;->registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    add-int/lit8 v2, v2, 0x1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    return-object v0
.end method

.method public static synthetic m(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$closeTab$18(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 3

    .line 1
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 2
    .line 3
    :try_start_0
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    invoke-virtual {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v2, "data"

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    invoke-direct {p0, p1, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lmg0;

    .line 22
    .line 23
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 24
    .line 25
    iget-object v1, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 26
    .line 27
    iget-object v1, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 28
    .line 29
    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 30
    .line 31
    invoke-direct {v0, p1, v1, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, v0, p2}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_0
    invoke-interface {v2, p1, v1, p3}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onMessage(Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$MessageSender;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    if-nez p0, :cond_1

    .line 43
    .line 44
    const/4 p0, 0x0

    .line 45
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :catch_0
    move-exception p0

    .line 54
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    return-void
.end method

.method public static synthetic n(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$getSettings$14(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic o(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onDisabledProcessSpawning()V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string v0, "no extension process delegate registered"

    .line 8
    .line 9
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;->onDisabledProcessSpawning()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "error"

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const-string v1, "extension"

    .line 21
    .line 22
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    const-string v2, "addonId"

    .line 27
    .line 28
    const/4 v3, 0x0

    .line 29
    invoke-virtual {p1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    const-string v4, "addonName"

    .line 34
    .line 35
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    const-string v5, "addonVersion"

    .line 40
    .line 41
    invoke-virtual {p1, v5, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    if-eqz v1, :cond_1

    .line 46
    .line 47
    new-instance v3, Lorg/mozilla/geckoview/WebExtension;

    .line 48
    .line 49
    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 50
    .line 51
    invoke-direct {v3, v5, v1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 52
    .line 53
    .line 54
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 55
    .line 56
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$InstallException;

    .line 57
    .line 58
    invoke-direct {v1, v0, v2, v4, p1}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-interface {p0, v3, v1}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstallationFailed(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$InstallException;)V

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method private onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onOptionalPermissionsChanged(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onReady(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, "WebExtension"

    .line 6
    .line 7
    const-string p1, "no AddonManager delegate registered"

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "extension"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 22
    .line 23
    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 3

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    .line 5
    .line 6
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    const-string v2, "action"

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, p3, v1, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 15
    .line 16
    .line 17
    iget-object p3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    const-string v1, "popupUri"

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-virtual {p3, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p3

    .line 26
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 27
    .line 28
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    if-nez p0, :cond_1

    .line 33
    .line 34
    :goto_0
    return-void

    .line 35
    :cond_1
    invoke-interface {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onOpenPopup(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/GeckoResult;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {v0, p0, p3}, Lorg/mozilla/geckoview/WebExtension$Action;->openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method private optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance p0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string p1, "Tried to request optional permissions for extension "

    .line 8
    .line 9
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p1, " but no delegate is registered"

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string p1, "WebExtension"

    .line 27
    .line 28
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 33
    .line 34
    const-string v1, "permissions"

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 45
    .line 46
    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    const-string v3, "origins"

    .line 51
    .line 52
    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 57
    .line 58
    invoke-virtual {v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    const-string v3, "data_collection"

    .line 63
    .line 64
    invoke-virtual {v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 69
    .line 70
    invoke-interface {p0, p2, v0, v2, v1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onOptionalPrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    if-nez p0, :cond_1

    .line 75
    .line 76
    return-void

    .line 77
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 78
    .line 79
    new-instance p2, Ls31;

    .line 80
    .line 81
    const/16 v0, 0xb

    .line 82
    .line 83
    invoke-direct {p2, v0}, Ls31;-><init>(I)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 91
    .line 92
    .line 93
    return-void
.end method

.method public static synthetic p(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$installPromptRequest$11(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic q(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic r(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic s(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic t(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static bridge synthetic u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    return-object p0
.end method

.method private updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 4
    .line 5
    const-string v2, "extension"

    .line 6
    .line 7
    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "newPermissions"

    .line 15
    .line 16
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "newOrigins"

    .line 21
    .line 22
    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    const-string v3, "newDataCollectionPermissions"

    .line 27
    .line 28
    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 33
    .line 34
    if-nez p0, :cond_0

    .line 35
    .line 36
    new-instance p0, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string p1, "Tried to update extension "

    .line 39
    .line 40
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iget-object p1, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string p1, " but no delegate is registered"

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    const-string p1, "WebExtension"

    .line 58
    .line 59
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_0
    invoke-interface {p0, v0, v1, v2, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onUpdatePrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    if-nez p0, :cond_1

    .line 68
    .line 69
    return-void

    .line 70
    :cond_1
    new-instance p1, Ls31;

    .line 71
    .line 72
    const/16 v0, 0x9

    .line 73
    .line 74
    invoke-direct {p1, v0}, Ls31;-><init>(I)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-interface {p2, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 82
    .line 83
    .line 84
    return-void
.end method

.method public static bridge synthetic v(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lmg0;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic w(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lmg0;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic x(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lmg0;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public addOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "extensionId"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "permissions"

    .line 16
    .line 17
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p1, "origins"

    .line 21
    .line 22
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string p1, "dataCollectionPermissions"

    .line 26
    .line 27
    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const-string p2, "GeckoView:WebExtension:AddOptionalPermissions"

    .line 35
    .line 36
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    new-instance p2, Lw31;

    .line 41
    .line 42
    const/4 p3, 0x7

    .line 43
    invoke-direct {p2, p0, p3}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    new-instance p2, Lw31;

    .line 51
    .line 52
    const/16 p3, 0x8

    .line 53
    .line 54
    invoke-direct {p2, p0, p3}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0
.end method

.method public closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 14
    .line 15
    invoke-interface {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onCloseTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 25
    .line 26
    new-instance p2, Ls31;

    .line 27
    .line 28
    const/16 v0, 0xa

    .line 29
    .line 30
    invoke-direct {p2, v0}, Ls31;-><init>(I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public createDownload(I)Lorg/mozilla/geckoview/WebExtension$Download;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-gez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Download;

    .line 10
    .line 11
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Download;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    return-object v0

    .line 20
    :cond_0
    const-string p0, "Download with this id already exists"

    .line 21
    .line 22
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0
.end method

.method public disable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "webExtensionId"

    .line 11
    .line 12
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const-string p1, "source"

    .line 18
    .line 19
    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    const-string p2, "GeckoView:WebExtension:Disable"

    .line 31
    .line 32
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    new-instance p2, Lw31;

    .line 37
    .line 38
    const/4 v0, 0x3

    .line 39
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    new-instance p2, Lw31;

    .line 47
    .line 48
    const/16 v0, 0x8

    .line 49
    .line 50
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0
.end method

.method public disableExtensionProcessSpawning()V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "GeckoView:WebExtension:DisableProcessSpawning"

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lmg0;

    .line 10
    .line 11
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p0, p2, p1}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    const-string v1, "options"

    .line 20
    .line 21
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-interface {v0, p2, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;->onDownload(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 34
    .line 35
    if-nez p0, :cond_1

    .line 36
    .line 37
    const-string p0, "downloads.download is not supported"

    .line 38
    .line 39
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_1
    new-instance p2, Ls31;

    .line 44
    .line 45
    const/16 v0, 0xe

    .line 46
    .line 47
    invoke-direct {p2, v0}, Ls31;-><init>(I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public enable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "webExtensionId"

    .line 11
    .line 12
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const-string p1, "source"

    .line 18
    .line 19
    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    const-string p2, "GeckoView:WebExtension:Enable"

    .line 31
    .line 32
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    new-instance p2, Lw31;

    .line 37
    .line 38
    const/4 v0, 0x4

    .line 39
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    new-instance p2, Lw31;

    .line 47
    .line 48
    const/16 v0, 0x8

    .line 49
    .line 50
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0
.end method

.method public enableExtensionProcessSpawning()V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "GeckoView:WebExtension:EnableProcessSpawning"

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "locationUri"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "webExtensionId"

    .line 16
    .line 17
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string p2, "GeckoView:WebExtension:EnsureBuiltIn"

    .line 25
    .line 26
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    new-instance p2, Lw31;

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 34
    .line 35
    .line 36
    new-instance v0, Ls31;

    .line 37
    .line 38
    const/16 v1, 0xd

    .line 39
    .line 40
    invoke-direct {v0, v1}, Ls31;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    new-instance p2, Lw31;

    .line 48
    .line 49
    const/16 v0, 0x8

    .line 50
    .line 51
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    return-object p0
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    new-instance v3, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 2
    .line 3
    invoke-direct {v3, p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebExtensionController$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v1, "handleMessage "

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const-string v1, "WebExtension"

    .line 21
    .line 22
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    :try_start_0
    const-string v0, "GeckoView:WebExtension:InstallPrompt"

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v0
    :try_end_0
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_0 .. :try_end_0} :catch_1

    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    :try_start_1
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    :try_end_1
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1 .. :try_end_1} :catch_0

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :catch_0
    move-exception v0

    .line 38
    move-object p0, v0

    .line 39
    move-object v2, p1

    .line 40
    move-object v5, p3

    .line 41
    goto/16 :goto_0

    .line 42
    .line 43
    :cond_0
    :try_start_2
    const-string v0, "GeckoView:WebExtension:UpdatePrompt"

    .line 44
    .line 45
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v0
    :try_end_2
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_2 .. :try_end_2} :catch_1

    .line 49
    if-eqz v0, :cond_1

    .line 50
    .line 51
    :try_start_3
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    :try_end_3
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_3 .. :try_end_3} :catch_0

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_1
    :try_start_4
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    .line 56
    .line 57
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v0
    :try_end_4
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_4 .. :try_end_4} :catch_1

    .line 61
    if-eqz v0, :cond_2

    .line 62
    .line 63
    :try_start_5
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 64
    .line 65
    if-eqz p0, :cond_f

    .line 66
    .line 67
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;->onExtensionListUpdated()V
    :try_end_5
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_5 .. :try_end_5} :catch_0

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    :try_start_6
    const-string v0, "GeckoView:WebExtension:OnDisabling"

    .line 72
    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0
    :try_end_6
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_6 .. :try_end_6} :catch_1

    .line 77
    if-eqz v0, :cond_3

    .line 78
    .line 79
    :try_start_7
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_7
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_7 .. :try_end_7} :catch_0

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_3
    :try_start_8
    const-string v0, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    .line 84
    .line 85
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v0
    :try_end_8
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_8 .. :try_end_8} :catch_1

    .line 89
    if-eqz v0, :cond_4

    .line 90
    .line 91
    :try_start_9
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_9
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_9 .. :try_end_9} :catch_0

    .line 92
    .line 93
    .line 94
    return-void

    .line 95
    :cond_4
    :try_start_a
    const-string v0, "GeckoView:WebExtension:OnDisabled"

    .line 96
    .line 97
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v0
    :try_end_a
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_a .. :try_end_a} :catch_1

    .line 101
    if-eqz v0, :cond_5

    .line 102
    .line 103
    :try_start_b
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_b
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_b .. :try_end_b} :catch_0

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :cond_5
    :try_start_c
    const-string v0, "GeckoView:WebExtension:OnEnabling"

    .line 108
    .line 109
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v0
    :try_end_c
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_c .. :try_end_c} :catch_1

    .line 113
    if-eqz v0, :cond_6

    .line 114
    .line 115
    :try_start_d
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_d
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_d .. :try_end_d} :catch_0

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :cond_6
    :try_start_e
    const-string v0, "GeckoView:WebExtension:OnEnabled"

    .line 120
    .line 121
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v0
    :try_end_e
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_e .. :try_end_e} :catch_1

    .line 125
    if-eqz v0, :cond_7

    .line 126
    .line 127
    :try_start_f
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_f
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_f .. :try_end_f} :catch_0

    .line 128
    .line 129
    .line 130
    return-void

    .line 131
    :cond_7
    :try_start_10
    const-string v0, "GeckoView:WebExtension:OnUninstalling"

    .line 132
    .line 133
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v0
    :try_end_10
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_10 .. :try_end_10} :catch_1

    .line 137
    if-eqz v0, :cond_8

    .line 138
    .line 139
    :try_start_11
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_11
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_11 .. :try_end_11} :catch_0

    .line 140
    .line 141
    .line 142
    return-void

    .line 143
    :cond_8
    :try_start_12
    const-string v0, "GeckoView:WebExtension:OnUninstalled"

    .line 144
    .line 145
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v0
    :try_end_12
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_12 .. :try_end_12} :catch_1

    .line 149
    if-eqz v0, :cond_9

    .line 150
    .line 151
    :try_start_13
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_13
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_13 .. :try_end_13} :catch_0

    .line 152
    .line 153
    .line 154
    return-void

    .line 155
    :cond_9
    :try_start_14
    const-string v0, "GeckoView:WebExtension:OnInstalling"

    .line 156
    .line 157
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    move-result v0
    :try_end_14
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_14 .. :try_end_14} :catch_1

    .line 161
    if-eqz v0, :cond_a

    .line 162
    .line 163
    :try_start_15
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_15
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_15 .. :try_end_15} :catch_0

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :cond_a
    :try_start_16
    const-string v0, "GeckoView:WebExtension:OnInstalled"

    .line 168
    .line 169
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    move-result v0
    :try_end_16
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_16 .. :try_end_16} :catch_1

    .line 173
    if-eqz v0, :cond_b

    .line 174
    .line 175
    :try_start_17
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_17
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_17 .. :try_end_17} :catch_0

    .line 176
    .line 177
    .line 178
    return-void

    .line 179
    :cond_b
    :try_start_18
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    .line 180
    .line 181
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result v0
    :try_end_18
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_18 .. :try_end_18} :catch_1

    .line 185
    if-eqz v0, :cond_c

    .line 186
    .line 187
    :try_start_19
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabledProcessSpawning()V
    :try_end_19
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_19 .. :try_end_19} :catch_0

    .line 188
    .line 189
    .line 190
    return-void

    .line 191
    :cond_c
    :try_start_1a
    const-string v0, "GeckoView:WebExtension:OnInstallationFailed"

    .line 192
    .line 193
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    move-result v0
    :try_end_1a
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1a .. :try_end_1a} :catch_1

    .line 197
    if-eqz v0, :cond_d

    .line 198
    .line 199
    :try_start_1b
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_1b
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1b .. :try_end_1b} :catch_0

    .line 200
    .line 201
    .line 202
    return-void

    .line 203
    :cond_d
    :try_start_1c
    const-string v0, "GeckoView:WebExtension:OnReady"

    .line 204
    .line 205
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v0
    :try_end_1c
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1c .. :try_end_1c} :catch_1

    .line 209
    if-eqz v0, :cond_e

    .line 210
    .line 211
    :try_start_1d
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_1d
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1d .. :try_end_1d} :catch_0

    .line 212
    .line 213
    .line 214
    return-void

    .line 215
    :cond_e
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 216
    .line 217
    .line 218
    move-result-object v7

    .line 219
    new-instance v0, Lorg/mozilla/geckoview/x;

    .line 220
    .line 221
    move-object v1, p0

    .line 222
    move-object v2, p1

    .line 223
    move-object v4, p2

    .line 224
    move-object v5, p3

    .line 225
    move-object v6, p4

    .line 226
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/x;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v7, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 230
    .line 231
    .line 232
    return-void

    .line 233
    :catch_1
    move-exception v0

    .line 234
    move-object v2, p1

    .line 235
    move-object v5, p3

    .line 236
    move-object p0, v0

    .line 237
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    .line 238
    .line 239
    const-string p2, "Unexpected invalid bundle data on event "

    .line 240
    .line 241
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object p1

    .line 251
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 252
    .line 253
    .line 254
    if-eqz v5, :cond_f

    .line 255
    .line 256
    new-instance p0, Ljava/lang/StringBuilder;

    .line 257
    .line 258
    const-string p1, "Unexpected invalid WebExtensions metaData on event "

    .line 259
    .line 260
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    .line 265
    .line 266
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object p0

    .line 270
    invoke-interface {v5, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 271
    .line 272
    .line 273
    :cond_f
    return-void
.end method

.method public install(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 74
    invoke-static {}, Lux0;->a()V

    const/4 v0, 0x0

    .line 75
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtensionController;->install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    const/4 v2, 0x3

    .line 12
    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const-string v2, "locationUri"

    .line 16
    .line 17
    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p1, "installId"

    .line 21
    .line 22
    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;->installId:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v1, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string p1, "installMethod"

    .line 28
    .line 29
    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    const-string p2, "GeckoView:WebExtension:Install"

    .line 37
    .line 38
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    new-instance p2, Lw31;

    .line 43
    .line 44
    const/4 v1, 0x6

    .line 45
    invoke-direct {p2, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 46
    .line 47
    .line 48
    new-instance v1, Ls31;

    .line 49
    .line 50
    const/16 v2, 0xd

    .line 51
    .line 52
    invoke-direct {v1, v2}, Ls31;-><init>(I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    new-instance p2, Lw31;

    .line 60
    .line 61
    const/16 v1, 0x8

    .line 62
    .line 63
    invoke-direct {p2, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V

    .line 71
    .line 72
    .line 73
    return-object p0
.end method

.method public installBuiltIn(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "locationUri"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v1, "GeckoView:WebExtension:InstallBuiltIn"

    .line 20
    .line 21
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    new-instance v0, Lw31;

    .line 26
    .line 27
    const/16 v1, 0x9

    .line 28
    .line 29
    invoke-direct {v0, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 30
    .line 31
    .line 32
    new-instance v1, Ls31;

    .line 33
    .line 34
    const/16 v2, 0xd

    .line 35
    .line 36
    invoke-direct {v1, v2}, Ls31;-><init>(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    new-instance v0, Lw31;

    .line 44
    .line 45
    const/16 v1, 0x8

    .line 46
    .line 47
    invoke-direct {v0, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0
.end method

.method public list()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const-string v1, "GeckoView:WebExtension:List"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    new-instance v1, Lw31;

    .line 15
    .line 16
    const/16 v2, 0xa

    .line 17
    .line 18
    invoke-direct {v1, p0, v2}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongThread"
        }
    .end annotation

    .line 1
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    invoke-virtual {v1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 10
    .line 11
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;

    .line 12
    .line 13
    const-string v3, "createProperties"

    .line 14
    .line 15
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 20
    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-interface {v1, p2, v2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onNewTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    if-nez p2, :cond_0

    .line 29
    .line 30
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 31
    .line 32
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 33
    .line 34
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 39
    .line 40
    const-string v1, "newSessionId"

    .line 41
    .line 42
    const/4 v2, 0x0

    .line 43
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 48
    .line 49
    new-instance v1, Lqm;

    .line 50
    .line 51
    const/16 v2, 0x8

    .line 52
    .line 53
    invoke-direct {v1, v2, p0, v0}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lmg0;

    .line 65
    .line 66
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {p0, p2, p1}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    invoke-interface {p0, p2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onOpenOptionsPage(Lorg/mozilla/geckoview/WebExtension;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 18
    .line 19
    const-string p2, "runtime.openOptionsPage is not supported"

    .line 20
    .line 21
    invoke-interface {p0, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    :goto_0
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 4
    .line 5
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-object p1
.end method

.method public releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "releasePendingMessages: extension="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 9
    .line 10
    const-string v2, " nativeApp="

    .line 11
    .line 12
    const-string v3, " session="

    .line 13
    .line 14
    invoke-static {v0, v1, v2, p2, v3}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v1, "WebExtension"

    .line 25
    .line 26
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lmg0;

    .line 30
    .line 31
    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 32
    .line 33
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 34
    .line 35
    invoke-direct {v1, p2, p1, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, v0, Lmg0;->a:Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    check-cast p1, Ljava/util/List;

    .line 45
    .line 46
    if-nez p1, :cond_0

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result p2

    .line 57
    if-eqz p2, :cond_1

    .line 58
    .line 59
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    check-cast p2, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 64
    .line 65
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 66
    .line 67
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 68
    .line 69
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 70
    .line 71
    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 72
    .line 73
    invoke-virtual {p0, p3, v0, v1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 74
    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_1
    :goto_1
    return-void
.end method

.method public removeOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "extensionId"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "permissions"

    .line 16
    .line 17
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p1, "origins"

    .line 21
    .line 22
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string p1, "dataCollectionPermissions"

    .line 26
    .line 27
    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const-string p2, "GeckoView:WebExtension:RemoveOptionalPermissions"

    .line 35
    .line 36
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    new-instance p2, Lw31;

    .line 41
    .line 42
    const/4 p3, 0x5

    .line 43
    invoke-direct {p2, p0, p3}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    new-instance p2, Lw31;

    .line 51
    .line 52
    const/16 p3, 0x8

    .line 53
    .line 54
    invoke-direct {p2, p0, p3}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0
.end method

.method public setAddonManagerDelegate(Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;)V
    .locals 13

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 12
    .line 13
    const-string v11, "GeckoView:WebExtension:OnInstalled"

    .line 14
    .line 15
    const-string v12, "GeckoView:WebExtension:OnReady"

    .line 16
    .line 17
    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    .line 18
    .line 19
    const-string v3, "GeckoView:WebExtension:OnDisabling"

    .line 20
    .line 21
    const-string v4, "GeckoView:WebExtension:OnDisabled"

    .line 22
    .line 23
    const-string v5, "GeckoView:WebExtension:OnEnabling"

    .line 24
    .line 25
    const-string v6, "GeckoView:WebExtension:OnEnabled"

    .line 26
    .line 27
    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    .line 28
    .line 29
    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    .line 30
    .line 31
    const-string v9, "GeckoView:WebExtension:OnInstalling"

    .line 32
    .line 33
    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    .line 34
    .line 35
    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    if-eqz p1, :cond_1

    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 46
    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 54
    .line 55
    const-string v11, "GeckoView:WebExtension:OnInstalled"

    .line 56
    .line 57
    const-string v12, "GeckoView:WebExtension:OnReady"

    .line 58
    .line 59
    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    .line 60
    .line 61
    const-string v3, "GeckoView:WebExtension:OnDisabling"

    .line 62
    .line 63
    const-string v4, "GeckoView:WebExtension:OnDisabled"

    .line 64
    .line 65
    const-string v5, "GeckoView:WebExtension:OnEnabling"

    .line 66
    .line 67
    const-string v6, "GeckoView:WebExtension:OnEnabled"

    .line 68
    .line 69
    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    .line 70
    .line 71
    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    .line 72
    .line 73
    const-string v9, "GeckoView:WebExtension:OnInstalling"

    .line 74
    .line 75
    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    .line 76
    .line 77
    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 85
    .line 86
    return-void
.end method

.method public setAllowedInPrivateBrowsing(Lorg/mozilla/geckoview/WebExtension;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "extensionId"

    .line 11
    .line 12
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const-string p1, "allowed"

    .line 18
    .line 19
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string p2, "GeckoView:WebExtension:SetPBAllowed"

    .line 27
    .line 28
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    new-instance p2, Lw31;

    .line 33
    .line 34
    const/4 v0, 0x0

    .line 35
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    new-instance p2, Lw31;

    .line 43
    .line 44
    const/16 v0, 0x8

    .line 45
    .line 46
    invoke-direct {p2, p0, v0}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    return-object p0
.end method

.method public setDebuggerDelegate(Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;)V
    .locals 3

    .line 1
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 14
    .line 15
    filled-new-array {v0}, [Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    if-eqz p1, :cond_1

    .line 24
    .line 25
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 26
    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 34
    .line 35
    filled-new-array {v0}, [Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 43
    .line 44
    return-void
.end method

.method public setExtensionProcessDelegate(Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;)V
    .locals 3

    .line 1
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 14
    .line 15
    filled-new-array {v0}, [Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    if-eqz p1, :cond_1

    .line 24
    .line 25
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 26
    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 34
    .line 35
    filled-new-array {v0}, [Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 43
    .line 44
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;)V
    .locals 5

    .line 1
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    .line 2
    .line 3
    const-string v1, "GeckoView:WebExtension:UpdatePrompt"

    .line 4
    .line 5
    const-string v2, "GeckoView:WebExtension:InstallPrompt"

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 10
    .line 11
    if-eqz v3, :cond_0

    .line 12
    .line 13
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 18
    .line 19
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 30
    .line 31
    if-nez v3, :cond_1

    .line 32
    .line 33
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 38
    .line 39
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 47
    .line 48
    return-void
.end method

.method public setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    .line 1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v0, "active"

    .line 8
    .line 9
    invoke-virtual {p0, v0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    const-string p2, "GeckoView:WebExtension:SetTabActive"

    .line 17
    .line 18
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public uninstall(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "webExtensionId"

    .line 11
    .line 12
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    const-string v2, "GeckoView:WebExtension:Uninstall"

    .line 22
    .line 23
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-instance v1, Lqm;

    .line 28
    .line 29
    const/16 v2, 0x9

    .line 30
    .line 31
    invoke-direct {v1, v2, p0, p1}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 2
    .line 3
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->remove(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "webExtensionId"

    .line 11
    .line 12
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const-string v1, "GeckoView:WebExtension:Update"

    .line 22
    .line 23
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    new-instance v0, Lw31;

    .line 28
    .line 29
    const/4 v1, 0x2

    .line 30
    invoke-direct {v0, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 31
    .line 32
    .line 33
    new-instance v1, Ls31;

    .line 34
    .line 35
    const/16 v2, 0xd

    .line 36
    .line 37
    invoke-direct {v1, v2}, Ls31;-><init>(I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    new-instance v0, Lw31;

    .line 45
    .line 46
    const/16 v1, 0x8

    .line 47
    .line 48
    invoke-direct {v0, p0, v1}, Lw31;-><init>(Lorg/mozilla/geckoview/WebExtensionController;I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0
.end method

.method public updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1
    iget-object p0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    const-string p0, "tabs.update is not supported"

    .line 16
    .line 17
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;

    .line 22
    .line 23
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 24
    .line 25
    const-string v3, "updateProperties"

    .line 26
    .line 27
    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 32
    .line 33
    .line 34
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 35
    .line 36
    invoke-interface {p0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onUpdateTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    new-instance p1, Ls31;

    .line 41
    .line 42
    const/16 p2, 0x8

    .line 43
    .line 44
    invoke-direct {p1, p2}, Ls31;-><init>(I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method
