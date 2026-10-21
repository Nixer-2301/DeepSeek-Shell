.class public final synthetic Lorg/mozilla/geckoview/j;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lorg/mozilla/geckoview/j;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/j;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/j;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/j;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/lang/Double;

    .line 9
    .line 10
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->l(Ljava/lang/Double;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 15
    .line 16
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->N(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_1
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 21
    .line 22
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->M(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
