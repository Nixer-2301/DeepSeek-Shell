.class public final synthetic Lorg/mozilla/geckoview/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/a;->c:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->a(Ljava/lang/Throwable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->b(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/a;->c:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    check-cast p1, Lorg/mozilla/geckoview/WebPushSubscription;

    .line 7
    .line 8
    invoke-static {p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->a(Lorg/mozilla/geckoview/WebPushSubscription;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :pswitch_1
    check-cast p1, Ljava/lang/Void;

    .line 14
    .line 15
    invoke-static {p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->c(Ljava/lang/Void;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :pswitch_2
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;->a(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Boolean;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :pswitch_3
    check-cast p1, Ljava/lang/String;

    .line 28
    .line 29
    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->g(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    :pswitch_4
    check-cast p1, Ljava/lang/String;

    .line 35
    .line 36
    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->e(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0

    .line 41
    :pswitch_5
    check-cast p1, Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$4;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    :pswitch_6
    check-cast p1, Lorg/mozilla/geckoview/AllowOrDeny;

    .line 49
    .line 50
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$4;->a(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :pswitch_7
    check-cast p1, Lorg/mozilla/geckoview/AllowOrDeny;

    .line 56
    .line 57
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$12;->a(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    :pswitch_8
    check-cast p1, [Lorg/mozilla/geckoview/Autocomplete$Address;

    .line 63
    .line 64
    invoke-static {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->c([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    return-object p0

    .line 69
    :pswitch_9
    check-cast p1, [Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 70
    .line 71
    invoke-static {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->a([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    return-object p0

    .line 76
    :pswitch_a
    check-cast p1, [Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    .line 77
    .line 78
    invoke-static {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->b([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0

    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 83
    check-cast p1, Ljava/lang/Void;

    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->h(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
