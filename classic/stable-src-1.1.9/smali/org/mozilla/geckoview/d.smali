.class public final synthetic Lorg/mozilla/geckoview/d;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/gecko/util/EventCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/EventCallback;I)V
    .locals 0

    .line 1
    iput p2, p0, Lorg/mozilla/geckoview/d;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/d;->j:Lorg/mozilla/gecko/util/EventCallback;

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
    iget v0, p0, Lorg/mozilla/geckoview/d;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/d;->j:Lorg/mozilla/gecko/util/EventCallback;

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
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_1
    check-cast p1, Lorg/mozilla/geckoview/WebPushSubscription;

    .line 15
    .line 16
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->d(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/WebPushSubscription;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_2
    check-cast p1, Ljava/lang/Throwable;

    .line 21
    .line 22
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/PromptController;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_3
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 27
    .line 28
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/PromptController;->a(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_4
    check-cast p1, Ljava/lang/Void;

    .line 33
    .line 34
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->e(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_5
    check-cast p1, Ljava/lang/Void;

    .line 39
    .line 40
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->f(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_6
    check-cast p1, Ljava/lang/Void;

    .line 45
    .line 46
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->a(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_7
    check-cast p1, Lorg/json/JSONObject;

    .line 51
    .line 52
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->d(Lorg/mozilla/gecko/util/EventCallback;Lorg/json/JSONObject;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_8
    check-cast p1, Ljava/lang/Throwable;

    .line 57
    .line 58
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$3;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_9
    check-cast p1, Ljava/lang/Throwable;

    .line 63
    .line 64
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->c(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :pswitch_a
    check-cast p1, Ljava/lang/Boolean;

    .line 69
    .line 70
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->f(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_b
    check-cast p1, Ljava/lang/Throwable;

    .line 75
    .line 76
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->d(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :pswitch_c
    check-cast p1, [Z

    .line 81
    .line 82
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->e(Lorg/mozilla/gecko/util/EventCallback;[Z)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :pswitch_d
    check-cast p1, Ljava/lang/Throwable;

    .line 87
    .line 88
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->a(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :pswitch_e
    check-cast p1, Ljava/lang/Boolean;

    .line 93
    .line 94
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    nop

    .line 99
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/d;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/d;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 4
    .line 5
    sparse-switch v0, :sswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->h(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :sswitch_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->c(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :sswitch_1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :sswitch_2
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->g(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :sswitch_3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->a(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0

    .line 33
    :sswitch_4
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    nop

    .line 39
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_4
        0x3 -> :sswitch_3
        0xc -> :sswitch_2
        0xe -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/d;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/d;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 4
    .line 5
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->c(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->d(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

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
