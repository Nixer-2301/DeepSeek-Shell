.class final Lorg/mozilla/geckoview/WebExtension$Listener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Listener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<TabDelegate:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lzd;"
    }
.end annotation


# instance fields
.field private mActionDelegateRegistered:Z

.field private final mActionDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$ActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mBrowsingDataDelegateRegistered:Z

.field private final mBrowsingDataDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mDownloadDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mMessageDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/geckoview/WebExtension$Sender;",
            "Lorg/mozilla/geckoview/WebExtension$MessageDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mTabDelegateRegistered:Z

.field private final mTabDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "TTabDelegate;>;"
        }
    .end annotation
.end field

.field public runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 4

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 86
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v0, "GeckoView:WebExtension:CloseTab"

    const-string v1, "GeckoView:WebExtension:OpenOptionsPage"

    const-string v2, "GeckoView:WebExtension:NewTab"

    const-string v3, "GeckoView:WebExtension:UpdateTab"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 87
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegateRegistered:Z

    .line 8
    .line 9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    .line 17
    .line 18
    new-instance v0, Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    .line 24
    .line 25
    new-instance v0, Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    .line 31
    .line 32
    new-instance v0, Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    .line 38
    .line 39
    new-instance v0, Ljava/util/HashMap;

    .line 40
    .line 41
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    .line 45
    .line 46
    if-eqz p1, :cond_0

    .line 47
    .line 48
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    goto :goto_0

    .line 53
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    :goto_0
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 58
    .line 59
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 60
    .line 61
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 62
    .line 63
    const-string v6, "GeckoView:BrowsingData:Clear"

    .line 64
    .line 65
    const-string v7, "GeckoView:WebExtension:Download"

    .line 66
    .line 67
    const-string v1, "GeckoView:WebExtension:Message"

    .line 68
    .line 69
    const-string v2, "GeckoView:WebExtension:PortMessage"

    .line 70
    .line 71
    const-string v3, "GeckoView:WebExtension:Connect"

    .line 72
    .line 73
    const-string v4, "GeckoView:WebExtension:Disconnect"

    .line 74
    .line 75
    const-string v5, "GeckoView:BrowsingData:GetSettings"

    .line 76
    .line 77
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    return-void
.end method


# virtual methods
.method public getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 10
    .line 11
    return-object p0
.end method

.method public getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    .line 10
    .line 11
    return-object p0
.end method

.method public getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    .line 10
    .line 11
    return-object p0
.end method

.method public getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Sender;

    .line 4
    .line 5
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 6
    .line 7
    invoke-direct {v0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Sender;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 15
    .line 16
    return-object p0
.end method

.method public getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")TTabDelegate;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2, p3, p0}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public setActionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    const-string v1, "GeckoView:PageAction:Update"

    .line 10
    .line 11
    const-string v2, "GeckoView:PageAction:OpenPopup"

    .line 12
    .line 13
    const-string v3, "GeckoView:BrowserAction:Update"

    .line 14
    .line 15
    const-string v4, "GeckoView:BrowserAction:OpenPopup"

    .line 16
    .line 17
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    .line 26
    .line 27
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    .line 28
    .line 29
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public setBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public setDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Sender;

    .line 4
    .line 5
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 6
    .line 7
    invoke-direct {v1, v2, p3}, Lorg/mozilla/geckoview/WebExtension$Sender;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    if-eqz p2, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 24
    .line 25
    invoke-virtual {p2, p1, p3, p0}, Lorg/mozilla/geckoview/WebExtensionController;->releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    return-void
.end method

.method public setTabDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "TTabDelegate;)V"
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    const-string v1, "GeckoView:WebExtension:CloseTab"

    .line 10
    .line 11
    const-string v2, "GeckoView:WebExtension:OpenOptionsPage"

    .line 12
    .line 13
    const-string v3, "GeckoView:WebExtension:NewTab"

    .line 14
    .line 15
    const-string v4, "GeckoView:WebExtension:UpdateTab"

    .line 16
    .line 17
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 26
    .line 27
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    .line 28
    .line 29
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    .line 2
    .line 3
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    .line 9
    .line 10
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    .line 16
    .line 17
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    .line 23
    .line 24
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    .line 30
    .line 31
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    return-void
.end method
