.class public final Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSessionSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    return-void
.end method


# virtual methods
.method public allowJavascript(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setAllowJavascript(Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public chromeUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->a(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public contextId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->b(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public displayMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setDisplayMode(I)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public fullAccessibilityTree(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setFullAccessibilityTree(Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public screenId(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->c(Lorg/mozilla/geckoview/GeckoSessionSettings;I)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public suspendMediaWhenInactive(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setSuspendMediaWhenInactive(Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->d(Lorg/mozilla/geckoview/GeckoSessionSettings;Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public useTrackingProtection(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUseTrackingProtection(Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public userAgentMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public userAgentOverride(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentOverride(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public viewportMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method
