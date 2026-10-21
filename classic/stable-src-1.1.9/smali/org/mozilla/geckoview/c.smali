.class public final synthetic Lorg/mozilla/geckoview/c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lorg/mozilla/geckoview/c;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/c;->j:Ljava/lang/Object;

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
    iget v0, p0, Lorg/mozilla/geckoview/c;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/c;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ld7;

    .line 9
    .line 10
    check-cast p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 11
    .line 12
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->b(Ld7;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    check-cast p0, Ljava/util/ArrayList;

    .line 17
    .line 18
    check-cast p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 19
    .line 20
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->a(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_1
    check-cast p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    .line 25
    .line 26
    check-cast p1, Ljava/io/InputStream;

    .line 27
    .line 28
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->b(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;Ljava/io/InputStream;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_2
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    .line 33
    .line 34
    check-cast p1, Ljava/lang/Throwable;

    .line 35
    .line 36
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->l(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;Ljava/lang/Throwable;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    nop

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/c;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 4
    .line 5
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->a(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
