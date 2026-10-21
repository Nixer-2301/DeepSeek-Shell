.class public final synthetic Lorg/mozilla/geckoview/l;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic k:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;I)V
    .locals 0

    .line 1
    iput p3, p0, Lorg/mozilla/geckoview/l;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/l;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    iput-object p2, p0, Lorg/mozilla/geckoview/l;->k:Ljava/lang/Runnable;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/l;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/geckoview/l;->k:Ljava/lang/Runnable;

    .line 7
    .line 8
    check-cast p1, Ljava/lang/Throwable;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/l;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    invoke-static {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Window$1;->b(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/Throwable;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/geckoview/l;->k:Ljava/lang/Runnable;

    .line 17
    .line 18
    check-cast p1, Lorg/mozilla/geckoview/AllowOrDeny;

    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/l;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    invoke-static {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Window$1;->a(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Lorg/mozilla/geckoview/AllowOrDeny;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
