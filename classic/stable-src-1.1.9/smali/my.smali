.class public final Lmy;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Lorg/mozilla/gecko/GeckoNetworkManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/GeckoNetworkManager;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lmy;->a:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 1

    .line 1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v0, 0x1c

    .line 4
    .line 5
    if-lt p1, v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lmy;->a:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 8
    .line 9
    invoke-virtual {p2}, Landroid/net/LinkProperties;->isPrivateDnsActive()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->a(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lmy;->a:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->a(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
