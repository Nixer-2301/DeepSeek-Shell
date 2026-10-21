.class public final synthetic Lqy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    .line 1
    iput p2, p0, Lqy;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lqy;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lqy;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lqy;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :pswitch_0
    check-cast p1, Ljava/lang/Throwable;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->d(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_1
    check-cast p1, Lorg/mozilla/geckoview/AllowOrDeny;

    .line 15
    .line 16
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->g(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_2
    check-cast p1, Ljava/lang/Throwable;

    .line 21
    .line 22
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->b(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_3
    check-cast p1, Landroid/content/Intent;

    .line 27
    .line 28
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->d(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_4
    check-cast p1, Ljava/lang/Integer;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    iget-object p0, p0, Lqy;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->g(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
