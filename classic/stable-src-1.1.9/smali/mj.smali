.class public final synthetic Lmj;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/ContentBlockingController;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/ContentBlockingController;I)V
    .locals 0

    .line 1
    iput p2, p0, Lmj;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lmj;->j:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lmj;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lmj;->j:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 4
    .line 5
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->d(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->b(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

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
