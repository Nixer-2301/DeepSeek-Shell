.class public final synthetic Lorg/mozilla/geckoview/i;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoSession$5;

.field public final synthetic k:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;I)V
    .locals 0

    .line 1
    iput p3, p0, Lorg/mozilla/geckoview/i;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/i;->j:Lorg/mozilla/geckoview/GeckoSession$5;

    .line 4
    .line 5
    iput-object p2, p0, Lorg/mozilla/geckoview/i;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/i;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Boolean;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/i;->j:Lorg/mozilla/geckoview/GeckoSession$5;

    .line 6
    .line 7
    invoke-static {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->d(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/i;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/i;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/i;->j:Lorg/mozilla/geckoview/GeckoSession$5;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->c(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->b(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
