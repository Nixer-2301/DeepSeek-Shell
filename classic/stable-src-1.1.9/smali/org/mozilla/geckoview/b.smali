.class public final synthetic Lorg/mozilla/geckoview/b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, Lorg/mozilla/geckoview/b;->c:I

    .line 2
    .line 3
    iput-object p3, p0, Lorg/mozilla/geckoview/b;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/b;->j:I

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
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/b;->c:I

    .line 2
    .line 3
    iget v1, p0, Lorg/mozilla/geckoview/b;->j:I

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/b;->k:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$7;

    .line 11
    .line 12
    check-cast p1, Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 13
    .line 14
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$7;->a(Lorg/mozilla/geckoview/GeckoSession$7;ILorg/mozilla/geckoview/SlowScriptResponse;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    .line 19
    .line 20
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->m(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;ILjava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    nop

    .line 25
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
