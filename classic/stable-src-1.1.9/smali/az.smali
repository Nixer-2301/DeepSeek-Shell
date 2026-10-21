.class public final synthetic Laz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoRuntime;

.field public final synthetic k:Lorg/mozilla/geckoview/WebNotification;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;I)V
    .locals 0

    .line 1
    iput p3, p0, Laz;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Laz;->j:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 4
    .line 5
    iput-object p2, p0, Laz;->k:Lorg/mozilla/geckoview/WebNotification;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget v0, p0, Laz;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Laz;->k:Lorg/mozilla/geckoview/WebNotification;

    .line 4
    .line 5
    iget-object p0, p0, Laz;->j:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->f(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-static {p0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->e(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
