.class public final synthetic Lw31;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;I)V
    .locals 0

    .line 1
    iput p2, p0, Lw31;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lw31;->j:Lorg/mozilla/geckoview/WebExtensionController;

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
    iget v0, p0, Lw31;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lw31;->j:Lorg/mozilla/geckoview/WebExtensionController;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->b(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->a(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0

    .line 22
    :pswitch_1
    check-cast p1, Lorg/mozilla/geckoview/WebExtension;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0

    .line 29
    :pswitch_2
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 30
    .line 31
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->q(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_3
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 37
    .line 38
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->t(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :pswitch_4
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 44
    .line 45
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->e(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    return-object p0

    .line 50
    :pswitch_5
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 51
    .line 52
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->o(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_6
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 58
    .line 59
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->f(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    return-object p0

    .line 64
    :pswitch_7
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 65
    .line 66
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->g(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    return-object p0

    .line 71
    :pswitch_8
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 72
    .line 73
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->j(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0

    .line 78
    :pswitch_9
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 79
    .line 80
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->r(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    return-object p0

    .line 85
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
