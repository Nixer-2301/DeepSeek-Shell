.class public final synthetic Lorg/mozilla/geckoview/q;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lmi0;
.implements Lji0;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    .line 1
    iput p2, p0, Lorg/mozilla/geckoview/q;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lorg/mozilla/geckoview/q;->j:Lorg/mozilla/geckoview/GeckoResult;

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
    iget v0, p0, Lorg/mozilla/geckoview/q;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/q;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :pswitch_0
    check-cast p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->p(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_1
    check-cast p1, Ljava/lang/Throwable;

    .line 15
    .line 16
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->o(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_2
    check-cast p1, Landroid/content/Intent;

    .line 21
    .line 22
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->m(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_3
    check-cast p1, Ljava/lang/Throwable;

    .line 27
    .line 28
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->d(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_4
    check-cast p1, Ljava/lang/Throwable;

    .line 33
    .line 34
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->w(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_5
    check-cast p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    .line 39
    .line 40
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->u(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_6
    check-cast p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    .line 45
    .line 46
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->A(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_7
    check-cast p1, Ljava/lang/Throwable;

    .line 51
    .line 52
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->C(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_8
    check-cast p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    .line 57
    .line 58
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->l(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_9
    check-cast p1, Ljava/lang/Throwable;

    .line 63
    .line 64
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->v(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :pswitch_a
    check-cast p1, Landroid/content/Intent;

    .line 69
    .line 70
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->i(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_b
    check-cast p1, Ljava/lang/Throwable;

    .line 75
    .line 76
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->e(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :pswitch_c
    check-cast p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    .line 81
    .line 82
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->n(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :pswitch_d
    check-cast p1, Ljava/lang/Throwable;

    .line 87
    .line 88
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->j(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    nop

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public k(Ljava/lang/Exception;)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/q;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/q;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :pswitch_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->y(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->t(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_2
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->f(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public m(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/q;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/q;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    sparse-switch v0, :sswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Ljava/lang/Boolean;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->k(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :sswitch_0
    check-cast p1, Landroid/app/PendingIntent;

    .line 15
    .line 16
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->g(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :sswitch_1
    check-cast p1, Landroid/app/PendingIntent;

    .line 21
    .line 22
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->x(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_1
        0xb -> :sswitch_0
    .end sparse-switch
.end method
