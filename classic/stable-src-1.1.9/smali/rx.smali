.class public final synthetic Lrx;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V
    .locals 0

    .line 1
    iput p2, p0, Lrx;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lrx;->b:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lrx;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lrx;->b:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->d(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :pswitch_0
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->b(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
