.class Lorg/mozilla/geckoview/WebExtensionController$DelegateController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$DelegateController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DelegateController"
.end annotation


# instance fields
.field private final mExtension:Lorg/mozilla/geckoview/WebExtension;

.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public getActionDelegate()Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Listener;->getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 14
    .line 15
    return-object p0
.end method

.method public onActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->setActionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public onBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->setBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->v(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 19
    .line 20
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lmg0;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 41
    .line 42
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 43
    .line 44
    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v3, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 47
    .line 48
    iget-object v4, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 49
    .line 50
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 51
    .line 52
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 53
    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 57
    .line 58
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->v(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 63
    .line 64
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 65
    .line 66
    iget-object p1, p1, Lmg0;->a:Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    check-cast p0, Ljava/util/List;

    .line 73
    .line 74
    return-void
.end method

.method public onDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->setDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->w(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 19
    .line 20
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lmg0;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 41
    .line 42
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 43
    .line 44
    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v3, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 47
    .line 48
    iget-object v4, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 49
    .line 50
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 51
    .line 52
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 53
    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 57
    .line 58
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->w(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 63
    .line 64
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 65
    .line 66
    iget-object p1, p1, Lmg0;->a:Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    check-cast p0, Ljava/util/List;

    .line 73
    .line 74
    return-void
.end method

.method public onMessageDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, p0, p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public onTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtensionController;->u(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->setTabDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->x(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 19
    .line 20
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lmg0;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 41
    .line 42
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 43
    .line 44
    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v3, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 47
    .line 48
    iget-object v4, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 49
    .line 50
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 51
    .line 52
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 53
    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 57
    .line 58
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController;->x(Lorg/mozilla/geckoview/WebExtensionController;)Lmg0;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 63
    .line 64
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 65
    .line 66
    iget-object p1, p1, Lmg0;->a:Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    check-cast p0, Ljava/util/List;

    .line 73
    .line 74
    return-void
.end method
