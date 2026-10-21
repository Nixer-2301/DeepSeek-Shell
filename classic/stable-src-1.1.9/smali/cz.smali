.class public final Lcz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# virtual methods
.method public final onDisplayAdded(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onDisplayChanged(I)V
    .locals 2

    .line 1
    sget p0, Lorg/mozilla/gecko/GeckoAppShell;->t:I

    .line 2
    .line 3
    if-eq p1, p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    new-instance p0, Lorg/mozilla/gecko/e;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    const-wide/16 v0, 0x64

    .line 12
    .line 13
    sget-object p1, Lux0;->b:Landroid/os/Handler;

    .line 14
    .line 15
    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final onDisplayRemoved(I)V
    .locals 0

    .line 1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->s:Lkx;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lkx;->onDisplayRemoved(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
