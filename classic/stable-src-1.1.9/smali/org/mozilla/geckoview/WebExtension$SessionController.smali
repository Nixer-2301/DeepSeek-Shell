.class public Lorg/mozilla/geckoview/WebExtension$SessionController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionController"
.end annotation


# instance fields
.field private final mListener:Lorg/mozilla/geckoview/WebExtension$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/WebExtension$Listener<",
            "Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public setActionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->setActionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/WebExtension$Listener;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setRuntime(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 4
    .line 5
    return-void
.end method

.method public setTabDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$SessionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->setTabDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
