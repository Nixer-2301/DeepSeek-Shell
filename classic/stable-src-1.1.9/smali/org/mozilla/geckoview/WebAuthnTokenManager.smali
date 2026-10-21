.class Lorg/mozilla/geckoview/WebAuthnTokenManager;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnTokenManager"

.field private static final SUPPORTED_ALGORITHMS:[Lr3;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/16 v0, 0xb

    .line 2
    .line 3
    new-array v0, v0, [Lr3;

    .line 4
    .line 5
    sget-object v1, Lor;->l:Lor;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    aput-object v1, v0, v2

    .line 9
    .line 10
    sget-object v1, Lor;->m:Lor;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    aput-object v1, v0, v2

    .line 14
    .line 15
    sget-object v1, Lor;->n:Lor;

    .line 16
    .line 17
    const/4 v2, 0x2

    .line 18
    aput-object v1, v0, v2

    .line 19
    .line 20
    sget-object v1, Lor;->j:Lor;

    .line 21
    .line 22
    const/4 v2, 0x3

    .line 23
    aput-object v1, v0, v2

    .line 24
    .line 25
    sget-object v1, Lor;->k:Lor;

    .line 26
    .line 27
    const/4 v2, 0x4

    .line 28
    aput-object v1, v0, v2

    .line 29
    .line 30
    sget-object v1, Lmn0;->m:Lmn0;

    .line 31
    .line 32
    const/4 v2, 0x5

    .line 33
    aput-object v1, v0, v2

    .line 34
    .line 35
    sget-object v1, Lmn0;->n:Lmn0;

    .line 36
    .line 37
    const/4 v2, 0x6

    .line 38
    aput-object v1, v0, v2

    .line 39
    .line 40
    sget-object v1, Lmn0;->o:Lmn0;

    .line 41
    .line 42
    const/4 v2, 0x7

    .line 43
    aput-object v1, v0, v2

    .line 44
    .line 45
    sget-object v1, Lmn0;->j:Lmn0;

    .line 46
    .line 47
    const/16 v2, 0x8

    .line 48
    .line 49
    aput-object v1, v0, v2

    .line 50
    .line 51
    sget-object v1, Lmn0;->k:Lmn0;

    .line 52
    .line 53
    const/16 v2, 0x9

    .line 54
    .line 55
    aput-object v1, v0, v2

    .line 56
    .line 57
    sget-object v1, Lmn0;->l:Lmn0;

    .line 58
    .line 59
    const/16 v2, 0xa

    .line 60
    .line 61
    aput-object v1, v0, v2

    .line 62
    .line 63
    sput-object v0, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lr3;

    .line 64
    .line 65
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic A(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$13(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic B(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$7(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic C(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$6(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p7}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$8(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p8}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$9(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 1
    move-object v0, p5

    .line 2
    move-object p5, p0

    .line 3
    move-object p0, p1

    .line 4
    move-object p1, p2

    .line 5
    move-object p2, p3

    .line 6
    move-object p3, p4

    .line 7
    move-object p4, v0

    .line 8
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$20(Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$21(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$18(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$hasCredentialInGMS$28(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$makeCredential$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static getAssertion([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[",
            "Lv31;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    const-string v0, "isWebAuthn"

    .line 5
    .line 6
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    new-instance p0, Lu31;

    .line 13
    .line 14
    const-string p1, "NOT_SUPPORTED_ERR"

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 27
    .line 28
    .line 29
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForGetAssertion([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lim0;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string p1, "origin"

    .line 34
    .line 35
    const/4 p3, 0x0

    .line 36
    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    const/4 v1, 0x0

    .line 55
    const/4 v2, 0x1

    .line 56
    if-eqz p2, :cond_1

    .line 57
    .line 58
    move p2, v2

    .line 59
    goto :goto_0

    .line 60
    :cond_1
    move p2, v1

    .line 61
    :goto_0
    const-string v3, "origin scheme must be non-empty"

    .line 62
    .line 63
    invoke-static {v3, p2}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    if-eqz p2, :cond_2

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_2
    move v2, v1

    .line 74
    :goto_1
    const-string p2, "origin authority must be non-empty"

    .line 75
    .line 76
    invoke-static {p2, v2}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 77
    .line 78
    .line 79
    new-instance p2, Lud;

    .line 80
    .line 81
    invoke-direct {p2, p0, p1, p3}, Lud;-><init>(Lim0;Landroid/net/Uri;[B)V

    .line 82
    .line 83
    .line 84
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-static {p0}, Ld12;->a(Landroid/content/Context;)Ljv;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-static {}, Lbc;->b()Lbc;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    new-instance p3, Lqz0;

    .line 97
    .line 98
    const/16 v2, 0x19

    .line 99
    .line 100
    invoke-direct {p3, v2, p0, p2}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    iput-object p3, p1, Lbc;->d:Ljava/lang/Object;

    .line 104
    .line 105
    const/16 p2, 0x1525

    .line 106
    .line 107
    iput p2, p1, Lbc;->c:I

    .line 108
    .line 109
    invoke-virtual {p1}, Lbc;->a()Lbc;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-virtual {p0, v1, p1}, Lb00;->b(ILbc;)Lwz2;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 118
    .line 119
    const/4 p2, 0x7

    .line 120
    invoke-direct {p1, v0, p2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    sget-object p2, Lzw0;->a:Lx00;

    .line 127
    .line 128
    invoke-virtual {p0, p2, p1}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    .line 130
    .line 131
    return-object v0

    .line 132
    :catch_0
    move-exception p0

    .line 133
    const-string p1, "WebAuthnTokenManager"

    .line 134
    .line 135
    const-string p2, "Couldn\'t make credential"

    .line 136
    .line 137
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 138
    .line 139
    .line 140
    new-instance p0, Lu31;

    .line 141
    .line 142
    const-string p1, "UNKNOWN_ERR"

    .line 143
    .line 144
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    return-object p0
.end method

.method private static getRequestOptionsForGetAssertion([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lim0;
    .locals 20

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    new-instance v4, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    array-length v3, v0

    .line 13
    const/4 v5, 0x0

    .line 14
    :goto_0
    if-ge v5, v3, :cond_0

    .line 15
    .line 16
    aget-object v6, v0, v5

    .line 17
    .line 18
    new-instance v7, Lfm0;

    .line 19
    .line 20
    iget-object v8, v6, Lv31;->a:[B

    .line 21
    .line 22
    iget-byte v6, v6, Lv31;->b:B

    .line 23
    .line 24
    invoke-static {v6}, Lorg/mozilla/gecko/util/a;->c(B)Ljava/util/ArrayList;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    const-string v9, "public-key"

    .line 29
    .line 30
    invoke-direct {v7, v9, v8, v6}, Lfm0;-><init>(Ljava/lang/String;[BLjava/util/ArrayList;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    add-int/lit8 v5, v5, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const-string v0, "fidoAppId"

    .line 40
    .line 41
    invoke-virtual {v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    const/4 v5, 0x0

    .line 46
    if-eqz v3, :cond_1

    .line 47
    .line 48
    new-instance v3, Lkv;

    .line 49
    .line 50
    invoke-virtual {v2, v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-direct {v3, v0}, Lkv;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    move-object v7, v3

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    move-object v7, v5

    .line 60
    :goto_1
    new-instance v6, Lfa;

    .line 61
    .line 62
    const/16 v18, 0x0

    .line 63
    .line 64
    const/4 v8, 0x0

    .line 65
    const/4 v9, 0x0

    .line 66
    const/4 v10, 0x0

    .line 67
    const/4 v11, 0x0

    .line 68
    const/4 v12, 0x0

    .line 69
    const/4 v13, 0x0

    .line 70
    const/4 v14, 0x0

    .line 71
    const/4 v15, 0x0

    .line 72
    const/16 v16, 0x0

    .line 73
    .line 74
    const/16 v17, 0x0

    .line 75
    .line 76
    const/16 v19, 0x0

    .line 77
    .line 78
    invoke-direct/range {v6 .. v19}, Lfa;-><init>(Lkv;Lav2;Lz01;Lh23;Lvq1;Lzr1;Lxx2;Lot1;Lj00;Leu1;Lfv1;Lxt1;Lwj0;)V

    .line 79
    .line 80
    .line 81
    invoke-static/range {p0 .. p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    const-string v0, "timeout"

    .line 85
    .line 86
    const-wide/16 v2, 0x0

    .line 87
    .line 88
    invoke-virtual {v1, v2, v3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 89
    .line 90
    .line 91
    move-result-wide v2

    .line 92
    long-to-double v2, v2

    .line 93
    const-wide v7, 0x408f400000000000L    # 1000.0

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    div-double/2addr v2, v7

    .line 99
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    const-string v0, "rpId"

    .line 104
    .line 105
    invoke-virtual {v1, v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-static {v3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    new-instance v0, Lim0;

    .line 113
    .line 114
    const/4 v5, 0x0

    .line 115
    move-object v8, v6

    .line 116
    const/4 v6, 0x0

    .line 117
    const/4 v7, 0x0

    .line 118
    move-object/from16 v1, p0

    .line 119
    .line 120
    invoke-direct/range {v0 .. v12}, Lim0;-><init>([BLjava/lang/Double;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/Long;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;)V

    .line 121
    .line 122
    .line 123
    return-object v0
.end method

.method private static getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lem0;
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v2, p4

    .line 6
    .line 7
    move-object/from16 v3, p5

    .line 8
    .line 9
    new-instance v4, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    sget-object v5, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lr3;

    .line 15
    .line 16
    array-length v6, v5

    .line 17
    const/4 v7, 0x0

    .line 18
    move v8, v7

    .line 19
    :goto_0
    const-string v9, "public-key"

    .line 20
    .line 21
    if-ge v8, v6, :cond_0

    .line 22
    .line 23
    aget-object v10, v5, v8

    .line 24
    .line 25
    new-instance v11, Lhm0;

    .line 26
    .line 27
    invoke-interface {v10}, Lr3;->a()I

    .line 28
    .line 29
    .line 30
    move-result v10

    .line 31
    invoke-direct {v11, v9, v10}, Lhm0;-><init>(Ljava/lang/String;I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    add-int/lit8 v8, v8, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    const-string v5, "user"

    .line 41
    .line 42
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    new-instance v6, Lmm0;

    .line 47
    .line 48
    const-string v8, "name"

    .line 49
    .line 50
    const-string v10, ""

    .line 51
    .line 52
    invoke-virtual {v5, v8, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v11

    .line 56
    const-string v12, "displayName"

    .line 57
    .line 58
    invoke-virtual {v5, v12, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    move-object/from16 v12, p1

    .line 63
    .line 64
    invoke-direct {v6, v11, v10, v5, v12}, Lmm0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 65
    .line 66
    .line 67
    const-string v5, "attestation"

    .line 68
    .line 69
    const-string v11, "NONE"

    .line 70
    .line 71
    invoke-virtual {v0, v5, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    const-string v11, "DIRECT"

    .line 76
    .line 77
    invoke-virtual {v5, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 78
    .line 79
    .line 80
    move-result v11

    .line 81
    if-eqz v11, :cond_1

    .line 82
    .line 83
    sget-object v5, Lw7;->l:Lw7;

    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_1
    const-string v11, "INDIRECT"

    .line 87
    .line 88
    invoke-virtual {v5, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    if-eqz v5, :cond_2

    .line 93
    .line 94
    sget-object v5, Lw7;->k:Lw7;

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_2
    sget-object v5, Lw7;->j:Lw7;

    .line 98
    .line 99
    :goto_1
    const-string v11, "authenticatorAttachment"

    .line 100
    .line 101
    invoke-virtual {v2, v11, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v11

    .line 105
    const-string v12, "platform"

    .line 106
    .line 107
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v12

    .line 111
    const/4 v13, 0x0

    .line 112
    if-eqz v12, :cond_3

    .line 113
    .line 114
    sget-object v11, Lu7;->j:Lu7;

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_3
    const-string v12, "cross-platform"

    .line 118
    .line 119
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v11

    .line 123
    if-eqz v11, :cond_4

    .line 124
    .line 125
    sget-object v11, Lu7;->k:Lu7;

    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_4
    move-object v11, v13

    .line 129
    :goto_2
    const-string v12, "residentKey"

    .line 130
    .line 131
    invoke-virtual {v2, v12, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    const-string v12, "required"

    .line 136
    .line 137
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result v12

    .line 141
    if-eqz v12, :cond_5

    .line 142
    .line 143
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 144
    .line 145
    sget-object v12, Lgp0;->l:Lgp0;

    .line 146
    .line 147
    :goto_3
    move v14, v7

    .line 148
    goto :goto_4

    .line 149
    :cond_5
    const-string v12, "preferred"

    .line 150
    .line 151
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result v12

    .line 155
    if-eqz v12, :cond_6

    .line 156
    .line 157
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 158
    .line 159
    sget-object v12, Lgp0;->k:Lgp0;

    .line 160
    .line 161
    goto :goto_3

    .line 162
    :cond_6
    const-string v12, "discouraged"

    .line 163
    .line 164
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result v2

    .line 168
    if-eqz v2, :cond_7

    .line 169
    .line 170
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 171
    .line 172
    sget-object v12, Lgp0;->j:Lgp0;

    .line 173
    .line 174
    goto :goto_3

    .line 175
    :cond_7
    move v14, v7

    .line 176
    move-object v2, v13

    .line 177
    move-object v12, v2

    .line 178
    :goto_4
    new-instance v7, Lma;

    .line 179
    .line 180
    if-nez v11, :cond_8

    .line 181
    .line 182
    move-object v11, v13

    .line 183
    goto :goto_5

    .line 184
    :cond_8
    iget-object v11, v11, Lu7;->c:Ljava/lang/String;

    .line 185
    .line 186
    :goto_5
    if-nez v12, :cond_9

    .line 187
    .line 188
    move-object v12, v13

    .line 189
    goto :goto_6

    .line 190
    :cond_9
    iget-object v12, v12, Lgp0;->c:Ljava/lang/String;

    .line 191
    .line 192
    :goto_6
    invoke-direct {v7, v11, v2, v13, v12}, Lma;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    const-string v2, "fidoAppId"

    .line 196
    .line 197
    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 198
    .line 199
    .line 200
    move-result v11

    .line 201
    if-eqz v11, :cond_a

    .line 202
    .line 203
    new-instance v11, Lkv;

    .line 204
    .line 205
    invoke-virtual {v3, v2, v13}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-direct {v11, v2}, Lkv;-><init>(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    move-object/from16 v16, v11

    .line 213
    .line 214
    goto :goto_7

    .line 215
    :cond_a
    move-object/from16 v16, v13

    .line 216
    .line 217
    :goto_7
    new-instance v11, Lfa;

    .line 218
    .line 219
    const/16 v27, 0x0

    .line 220
    .line 221
    const/16 v17, 0x0

    .line 222
    .line 223
    const/16 v18, 0x0

    .line 224
    .line 225
    const/16 v19, 0x0

    .line 226
    .line 227
    const/16 v20, 0x0

    .line 228
    .line 229
    const/16 v21, 0x0

    .line 230
    .line 231
    const/16 v22, 0x0

    .line 232
    .line 233
    const/16 v23, 0x0

    .line 234
    .line 235
    const/16 v24, 0x0

    .line 236
    .line 237
    const/16 v25, 0x0

    .line 238
    .line 239
    const/16 v26, 0x0

    .line 240
    .line 241
    const/16 v28, 0x0

    .line 242
    .line 243
    move-object v15, v11

    .line 244
    invoke-direct/range {v15 .. v28}, Lfa;-><init>(Lkv;Lav2;Lz01;Lh23;Lvq1;Lzr1;Lxx2;Lot1;Lj00;Leu1;Lfv1;Lxt1;Lwj0;)V

    .line 245
    .line 246
    .line 247
    move-object v2, v6

    .line 248
    new-instance v6, Ljava/util/ArrayList;

    .line 249
    .line 250
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 251
    .line 252
    .line 253
    array-length v3, v1

    .line 254
    :goto_8
    if-ge v14, v3, :cond_b

    .line 255
    .line 256
    aget-object v12, v1, v14

    .line 257
    .line 258
    new-instance v15, Lfm0;

    .line 259
    .line 260
    iget-object v13, v12, Lv31;->a:[B

    .line 261
    .line 262
    iget-byte v12, v12, Lv31;->b:B

    .line 263
    .line 264
    invoke-static {v12}, Lorg/mozilla/gecko/util/a;->c(B)Ljava/util/ArrayList;

    .line 265
    .line 266
    .line 267
    move-result-object v12

    .line 268
    invoke-direct {v15, v9, v13, v12}, Lfm0;-><init>(Ljava/lang/String;[BLjava/util/ArrayList;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    add-int/lit8 v14, v14, 0x1

    .line 275
    .line 276
    const/4 v13, 0x0

    .line 277
    goto :goto_8

    .line 278
    :cond_b
    const-string v1, "rp"

    .line 279
    .line 280
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 281
    .line 282
    .line 283
    move-result-object v1

    .line 284
    new-instance v3, Ljm0;

    .line 285
    .line 286
    const-string v9, "id"

    .line 287
    .line 288
    const/4 v12, 0x0

    .line 289
    invoke-virtual {v1, v9, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    move-result-object v9

    .line 293
    invoke-virtual {v1, v8, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    invoke-direct {v3, v9, v1, v10}, Ljm0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    invoke-static/range {p2 .. p2}, Lxa2;->f(Ljava/lang/Object;)V

    .line 301
    .line 302
    .line 303
    const-string v1, "timeout"

    .line 304
    .line 305
    const-wide/16 v8, 0x0

    .line 306
    .line 307
    invoke-virtual {v0, v8, v9, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 308
    .line 309
    .line 310
    move-result-wide v0

    .line 311
    long-to-double v0, v0

    .line 312
    const-wide v8, 0x408f400000000000L    # 1000.0

    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    div-double/2addr v0, v8

    .line 318
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    move-object v1, v0

    .line 323
    new-instance v0, Lem0;

    .line 324
    .line 325
    iget-object v10, v5, Lw7;->c:Ljava/lang/String;

    .line 326
    .line 327
    const/4 v12, 0x0

    .line 328
    const/4 v13, 0x0

    .line 329
    const/4 v8, 0x0

    .line 330
    const/4 v9, 0x0

    .line 331
    const/4 v14, 0x0

    .line 332
    const/4 v15, 0x0

    .line 333
    move-object v5, v1

    .line 334
    move-object v1, v3

    .line 335
    move-object/from16 v3, p2

    .line 336
    .line 337
    invoke-direct/range {v0 .. v15}, Lem0;-><init>(Ljm0;Lmm0;[BLjava/util/ArrayList;Ljava/lang/Double;Ljava/util/ArrayList;Lma;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 338
    .line 339
    .line 340
    return-object v0
.end method

.method public static synthetic h(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$24(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static hasCredentialInGMS(Ljava/lang/String;[Lv31;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Lv31;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x22

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 15
    .line 16
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 17
    .line 18
    .line 19
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {v1}, Ld12;->a(Landroid/content/Context;)Ljv;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {}, Lbc;->b()Lbc;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    new-instance v3, Lqz0;

    .line 32
    .line 33
    const/16 v4, 0x1a

    .line 34
    .line 35
    invoke-direct {v3, v4, v1, p0}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iput-object v3, v2, Lbc;->d:Ljava/lang/Object;

    .line 39
    .line 40
    const/16 p0, 0x1536

    .line 41
    .line 42
    iput p0, v2, Lbc;->c:I

    .line 43
    .line 44
    invoke-virtual {v2}, Lbc;->a()Lbc;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    const/4 v2, 0x0

    .line 49
    invoke-virtual {v1, v2, p0}, Lb00;->b(ILbc;)Lwz2;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    new-instance v1, Lorg/mozilla/geckoview/f;

    .line 54
    .line 55
    invoke-direct {v1, p1, v0}, Lorg/mozilla/geckoview/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    sget-object p1, Lzw0;->a:Lx00;

    .line 62
    .line 63
    invoke-virtual {p0, p1, v1}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V

    .line 64
    .line 65
    .line 66
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 67
    .line 68
    const/16 v1, 0xa

    .line 69
    .line 70
    invoke-direct {p1, v0, v1}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, p1}, Lwz2;->a(Lji0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    .line 75
    .line 76
    return-object v0

    .line 77
    :catch_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 78
    .line 79
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0
.end method

.method public static synthetic i(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$makeCredential$0(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic j(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$16(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic k(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$25(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic l(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$5(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static lambda$getAssertion$10(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 6

    .line 1
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const-string v2, "UNKNOWN_ERR"

    .line 8
    .line 9
    const-string v3, "WebAuthnTokenManager"

    .line 10
    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const-string p1, "Failed to get credential data in FIDO intent"

    .line 14
    .line 15
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    new-instance p1, Lu31;

    .line 19
    .line 20
    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    sget-object v0, Ldm0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 32
    .line 33
    invoke-static {v0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    array-length v4, p1

    .line 41
    const/4 v5, 0x0

    .line 42
    invoke-virtual {v1, p1, v5, v4}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 46
    .line 47
    .line 48
    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    check-cast p1, Lkq0;

    .line 53
    .line 54
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 55
    .line 56
    .line 57
    check-cast p1, Ldm0;

    .line 58
    .line 59
    iget-object v0, p1, Ldm0;->l:Lja;

    .line 60
    .line 61
    if-eqz v0, :cond_1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    iget-object v0, p1, Ldm0;->m:Lia;

    .line 65
    .line 66
    if-eqz v0, :cond_2

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_2
    iget-object v0, p1, Ldm0;->n:Lka;

    .line 70
    .line 71
    if-eqz v0, :cond_7

    .line 72
    .line 73
    :goto_0
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lla;)Lu31;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    if-eqz v1, :cond_3

    .line 78
    .line 79
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_3
    instance-of v1, v0, Lia;

    .line 84
    .line 85
    if-nez v1, :cond_4

    .line 86
    .line 87
    const-string p1, "Failed to get assertion response in FIDO intent"

    .line 88
    .line 89
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    new-instance p1, Lu31;

    .line 93
    .line 94
    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_4
    check-cast v0, Lia;

    .line 102
    .line 103
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 104
    .line 105
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    iget-object v2, v0, Lia;->j:Llq1;

    .line 109
    .line 110
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->a:[B

    .line 115
    .line 116
    iget-object v2, p1, Ldm0;->k:Llq1;

    .line 117
    .line 118
    const/4 v4, 0x0

    .line 119
    if-nez v2, :cond_5

    .line 120
    .line 121
    move-object v2, v4

    .line 122
    goto :goto_1

    .line 123
    :cond_5
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    :goto_1
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->b:[B

    .line 128
    .line 129
    iget-object v2, v0, Lia;->k:Llq1;

    .line 130
    .line 131
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->c:[B

    .line 136
    .line 137
    iget-object v2, v0, Lia;->l:Llq1;

    .line 138
    .line 139
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->d:[B

    .line 144
    .line 145
    iget-object v0, v0, Lia;->m:Llq1;

    .line 146
    .line 147
    if-nez v0, :cond_6

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_6
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 151
    .line 152
    .line 153
    move-result-object v4

    .line 154
    :goto_2
    iput-object v4, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->e:[B

    .line 155
    .line 156
    iget-object p1, p1, Ldm0;->p:Ljava/lang/String;

    .line 157
    .line 158
    iput-object p1, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->f:Ljava/lang/String;

    .line 159
    .line 160
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    .line 161
    .line 162
    invoke-direct {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V

    .line 163
    .line 164
    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    .line 166
    .line 167
    const-string v1, "GetAssertionResponse: "

    .line 168
    .line 169
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :cond_7
    const-string p0, "No response set."

    .line 191
    .line 192
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    return-void
.end method

.method private static lambda$getAssertion$11(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    const-string v0, "WebAuthnTokenManager"

    .line 2
    .line 3
    const-string v1, "Failed to get FIDO intent"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    new-instance p1, Lu31;

    .line 9
    .line 10
    const-string v0, "UNKNOWN_ERR"

    .line 11
    .line 12
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static synthetic lambda$getAssertion$12(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    new-instance v0, Lorg/mozilla/geckoview/q;

    .line 10
    .line 11
    const/16 v1, 0xf

    .line 12
    .line 13
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 14
    .line 15
    .line 16
    new-instance v1, Lorg/mozilla/geckoview/q;

    .line 17
    .line 18
    const/16 v2, 0x10

    .line 19
    .line 20
    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method private static lambda$hasCredentialInGMS$27([Lv31;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V
    .locals 5

    .line 1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_3

    .line 10
    .line 11
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Llv;

    .line 16
    .line 17
    iget-boolean v1, v0, Llv;->m:Z

    .line 18
    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    array-length v1, p0

    .line 23
    const/4 v2, 0x0

    .line 24
    :goto_1
    if-ge v2, v1, :cond_0

    .line 25
    .line 26
    aget-object v3, p0, v2

    .line 27
    .line 28
    iget-object v4, v0, Llv;->l:Llq1;

    .line 29
    .line 30
    invoke-virtual {v4}, Lmq1;->m()[B

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    iget-object v3, v3, Lv31;->a:[B

    .line 35
    .line 36
    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_2

    .line 41
    .line 42
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 43
    .line 44
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_3
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 52
    .line 53
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method private static synthetic lambda$hasCredentialInGMS$28(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private static lambda$makeCredential$0(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 6

    .line 1
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const-string v2, "UNKNOWN_ERR"

    .line 8
    .line 9
    const-string v3, "WebAuthnTokenManager"

    .line 10
    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const-string p1, "Failed to get credential data in FIDO intent"

    .line 14
    .line 15
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    new-instance p1, Lu31;

    .line 19
    .line 20
    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    sget-object v0, Ldm0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 32
    .line 33
    invoke-static {v0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    array-length v4, p1

    .line 41
    const/4 v5, 0x0

    .line 42
    invoke-virtual {v1, p1, v5, v4}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 46
    .line 47
    .line 48
    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    check-cast p1, Lkq0;

    .line 53
    .line 54
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 55
    .line 56
    .line 57
    check-cast p1, Ldm0;

    .line 58
    .line 59
    iget-object v0, p1, Ldm0;->l:Lja;

    .line 60
    .line 61
    if-eqz v0, :cond_1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    iget-object v0, p1, Ldm0;->m:Lia;

    .line 65
    .line 66
    if-eqz v0, :cond_2

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_2
    iget-object v0, p1, Ldm0;->n:Lka;

    .line 70
    .line 71
    if-eqz v0, :cond_7

    .line 72
    .line 73
    :goto_0
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lla;)Lu31;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    if-eqz v1, :cond_3

    .line 78
    .line 79
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_3
    instance-of v1, v0, Lja;

    .line 84
    .line 85
    if-nez v1, :cond_4

    .line 86
    .line 87
    const-string p1, "Failed to get attestation response in FIDO intent"

    .line 88
    .line 89
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    new-instance p1, Lu31;

    .line 93
    .line 94
    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_4
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 102
    .line 103
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 104
    .line 105
    .line 106
    iget-object v2, p1, Ldm0;->o:Lga;

    .line 107
    .line 108
    if-eqz v2, :cond_5

    .line 109
    .line 110
    iget-object v2, v2, Lga;->k:Lha;

    .line 111
    .line 112
    if-eqz v2, :cond_5

    .line 113
    .line 114
    iget-boolean v2, v2, Lha;->c:Z

    .line 115
    .line 116
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->f:Ljava/lang/Boolean;

    .line 121
    .line 122
    :cond_5
    check-cast v0, Lja;

    .line 123
    .line 124
    iget-object v2, p1, Ldm0;->k:Llq1;

    .line 125
    .line 126
    if-nez v2, :cond_6

    .line 127
    .line 128
    const/4 v2, 0x0

    .line 129
    goto :goto_1

    .line 130
    :cond_6
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    :goto_1
    iput-object v2, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->b:[B

    .line 135
    .line 136
    iget-object p1, p1, Ldm0;->p:Ljava/lang/String;

    .line 137
    .line 138
    iput-object p1, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->e:Ljava/lang/String;

    .line 139
    .line 140
    iget-object p1, v0, Lja;->j:Llq1;

    .line 141
    .line 142
    invoke-virtual {p1}, Lmq1;->m()[B

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    iput-object p1, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->a:[B

    .line 147
    .line 148
    iget-object p1, v0, Lja;->k:Llq1;

    .line 149
    .line 150
    invoke-virtual {p1}, Lmq1;->m()[B

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    iput-object p1, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->c:[B

    .line 155
    .line 156
    iget-object p1, v0, Lja;->l:[Ljava/lang/String;

    .line 157
    .line 158
    iput-object p1, v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->d:[Ljava/lang/String;

    .line 159
    .line 160
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    .line 161
    .line 162
    invoke-direct {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V

    .line 163
    .line 164
    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    .line 166
    .line 167
    const-string v1, "MakeCredentialResponse: "

    .line 168
    .line 169
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :cond_7
    const-string p0, "No response set."

    .line 191
    .line 192
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    return-void
.end method

.method private static lambda$makeCredential$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    const-string v0, "WebAuthnTokenManager"

    .line 2
    .line 3
    const-string v1, "Failed to launch activity: "

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    new-instance p1, Lu31;

    .line 9
    .line 10
    const-string v0, "ABORT_ERR"

    .line 11
    .line 12
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static synthetic lambda$makeCredential$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    new-instance v0, Lorg/mozilla/geckoview/q;

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lorg/mozilla/geckoview/q;

    .line 16
    .line 17
    const/4 v2, 0x4

    .line 18
    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method private static lambda$makeCredential$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 1
    const-string v0, "WebAuthnTokenManager"

    .line 2
    .line 3
    const-string v1, "Failed to get FIDO intent"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    new-instance p1, Lu31;

    .line 9
    .line 10
    const-string v0, "ABORT_ERR"

    .line 11
    .line 12
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$13(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$14(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$15(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$16(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$17(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$18(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$19(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-static {p0}, Lp1;->b(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance p2, Lorg/mozilla/geckoview/q;

    .line 8
    .line 9
    const/16 p3, 0x13

    .line 10
    .line 11
    invoke-direct {p2, p1, p3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 12
    .line 13
    .line 14
    new-instance p3, Lorg/mozilla/geckoview/q;

    .line 15
    .line 16
    const/4 p4, 0x0

    .line 17
    invoke-direct {p3, p1, p4}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    new-instance p2, Lorg/mozilla/geckoview/q;

    .line 29
    .line 30
    const/4 p3, 0x1

    .line 31
    invoke-direct {p2, p1, p3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 32
    .line 33
    .line 34
    new-instance p3, Lorg/mozilla/geckoview/q;

    .line 35
    .line 36
    const/4 p4, 0x2

    .line 37
    invoke-direct {p3, p1, p4}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$20(Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)V
    .locals 7

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/u;

    .line 2
    .line 3
    move-object v2, p0

    .line 4
    move-object v3, p1

    .line 5
    move-object v4, p2

    .line 6
    move-object v5, p3

    .line 7
    move-object v6, p4

    .line 8
    move-object v1, p5

    .line 9
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/u;-><init>(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 10
    .line 11
    .line 12
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$21(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static lambda$webAuthnGetAssertion$22(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 12
    .line 13
    const/16 p2, 0x8

    .line 14
    .line 15
    invoke-direct {p1, p5, p2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 16
    .line 17
    .line 18
    new-instance p2, Lorg/mozilla/geckoview/q;

    .line 19
    .line 20
    const/16 p3, 0xd

    .line 21
    .line 22
    invoke-direct {p2, p5, p3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    const-string p0, "origin"

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    invoke-virtual {p3, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-static {p6, p0, p7}, Lp1;->j([BLjava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    move-object p6, p4

    .line 41
    move-object p4, p2

    .line 42
    move-object p2, p5

    .line 43
    move-object p5, p3

    .line 44
    move-object p3, p1

    .line 45
    new-instance p1, Lorg/mozilla/geckoview/w;

    .line 46
    .line 47
    invoke-direct/range {p1 .. p6}, Lorg/mozilla/geckoview/w;-><init>(Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 48
    .line 49
    .line 50
    new-instance p3, Lorg/mozilla/geckoview/q;

    .line 51
    .line 52
    const/16 p4, 0xe

    .line 53
    .line 54
    invoke-direct {p3, p2, p4}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method private static synthetic lambda$webAuthnGetAssertion$23([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;Ljava/lang/Boolean;)V
    .locals 9

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/v;

    .line 2
    .line 3
    move-object v2, p0

    .line 4
    move-object v3, p1

    .line 5
    move-object v4, p2

    .line 6
    move-object v5, p3

    .line 7
    move-object v6, p4

    .line 8
    move-object v7, p5

    .line 9
    move-object v8, p6

    .line 10
    move-object/from16 v1, p7

    .line 11
    .line 12
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/v;-><init>(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static lambda$webAuthnGetAssertion$24(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 9

    .line 1
    const-string v0, "rpId"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->hasCredentialInGMS(Ljava/lang/String;[Lv31;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Lorg/mozilla/geckoview/p;

    .line 13
    .line 14
    move-object v2, p0

    .line 15
    move-object v3, p1

    .line 16
    move-object v4, p2

    .line 17
    move-object v5, p3

    .line 18
    move-object v6, p4

    .line 19
    move-object v7, p5

    .line 20
    move-object v8, p6

    .line 21
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/p;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method private static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$25(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$26(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 1
    const-string v0, "WebAuthnTokenManager"

    .line 2
    .line 3
    const-string v1, "isUserVerifyingPlatformAuthenticatorAvailable is failed"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method private static synthetic lambda$webAuthnMakeCredential$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnMakeCredential$5(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnMakeCredential$6(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$webAuthnMakeCredential$7(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 6
    .line 7
    const/4 p2, 0x5

    .line 8
    invoke-direct {p1, p6, p2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 9
    .line 10
    .line 11
    new-instance p2, Lorg/mozilla/geckoview/q;

    .line 12
    .line 13
    const/4 p3, 0x6

    .line 14
    invoke-direct {p2, p6, p3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private static synthetic lambda$webAuthnMakeCredential$8(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    invoke-virtual {p7}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "NOT_SUPPORTED_ERR"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0, p7}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    move-object p7, p0

    .line 18
    new-instance p0, Lorg/mozilla/geckoview/s;

    .line 19
    .line 20
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/geckoview/s;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 21
    .line 22
    .line 23
    invoke-static {p0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method private static lambda$webAuthnMakeCredential$9(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 9

    .line 1
    const-string v0, "origin"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {p1, v0, p2}, Lp1;->i([BLjava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    new-instance p2, Lorg/mozilla/geckoview/q;

    .line 13
    .line 14
    const/16 v0, 0x9

    .line 15
    .line 16
    invoke-direct {p2, p3, v0}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 17
    .line 18
    .line 19
    new-instance v1, Lorg/mozilla/geckoview/p;

    .line 20
    .line 21
    move-object v2, p0

    .line 22
    move-object v8, p3

    .line 23
    move-object v3, p4

    .line 24
    move-object v4, p5

    .line 25
    move-object v5, p6

    .line 26
    move-object/from16 v6, p7

    .line 27
    .line 28
    move-object/from16 v7, p8

    .line 29
    .line 30
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/p;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public static synthetic m(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$getAssertion$10(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B[B[",
            "Lv31;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    const-string v0, "isWebAuthn"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    new-instance p0, Lu31;

    .line 13
    .line 14
    const-string p1, "NOT_SUPPORTED_ERR"

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 27
    .line 28
    .line 29
    :try_start_0
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lem0;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    const-string p2, "origin"

    .line 34
    .line 35
    const/4 p3, 0x0

    .line 36
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    const/4 p4, 0x0

    .line 52
    const/4 p5, 0x1

    .line 53
    if-eqz p2, :cond_1

    .line 54
    .line 55
    move p2, p5

    .line 56
    goto :goto_0

    .line 57
    :cond_1
    move p2, p4

    .line 58
    :goto_0
    const-string v1, "origin scheme must be non-empty"

    .line 59
    .line 60
    invoke-static {v1, p2}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    if-eqz p2, :cond_2

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_2
    move p5, p4

    .line 71
    :goto_1
    const-string p2, "origin authority must be non-empty"

    .line 72
    .line 73
    invoke-static {p2, p5}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 74
    .line 75
    .line 76
    new-instance p2, Ltd;

    .line 77
    .line 78
    invoke-direct {p2, p1, p0, p3, p3}, Ltd;-><init>(Lem0;Landroid/net/Uri;[BLandroid/os/Bundle;)V

    .line 79
    .line 80
    .line 81
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {p0}, Ld12;->a(Landroid/content/Context;)Ljv;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-static {}, Lbc;->b()Lbc;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    new-instance p3, Lqz0;

    .line 94
    .line 95
    const/16 p5, 0x1c

    .line 96
    .line 97
    invoke-direct {p3, p5, p0, p2}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    iput-object p3, p1, Lbc;->d:Ljava/lang/Object;

    .line 101
    .line 102
    const/16 p2, 0x1524

    .line 103
    .line 104
    iput p2, p1, Lbc;->c:I

    .line 105
    .line 106
    invoke-virtual {p1}, Lbc;->a()Lbc;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-virtual {p0, p4, p1}, Lb00;->b(ILbc;)Lwz2;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 115
    .line 116
    const/16 p2, 0xb

    .line 117
    .line 118
    invoke-direct {p1, v0, p2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    .line 123
    .line 124
    sget-object p2, Lzw0;->a:Lx00;

    .line 125
    .line 126
    invoke-virtual {p0, p2, p1}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V

    .line 127
    .line 128
    .line 129
    new-instance p1, Lorg/mozilla/geckoview/q;

    .line 130
    .line 131
    const/16 p2, 0xc

    .line 132
    .line 133
    invoke-direct {p1, v0, p2}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0, p1}, Lwz2;->a(Lji0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .line 138
    .line 139
    return-object v0

    .line 140
    :catch_0
    move-exception v0

    .line 141
    move-object p0, v0

    .line 142
    const-string p1, "WebAuthnTokenManager"

    .line 143
    .line 144
    const-string p2, "Couldn\'t make credential"

    .line 145
    .line 146
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    .line 148
    .line 149
    new-instance p0, Lu31;

    .line 150
    .line 151
    const-string p1, "UNKNOWN_ERR"

    .line 152
    .line 153
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    return-object p0
.end method

.method public static synthetic n(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$17(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic o(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$getAssertion$11(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic p(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$15(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static parseErrorResponse(Lla;)Lu31;
    .locals 4

    .line 1
    instance-of v0, p0, Lka;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    check-cast p0, Lka;

    .line 8
    .line 9
    iget-object v0, p0, Lka;->c:Lct;

    .line 10
    .line 11
    new-instance v1, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v2, "errorCode.name: "

    .line 14
    .line 15
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    const-string v2, "WebAuthnTokenManager"

    .line 26
    .line 27
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string v3, "errorMessage: "

    .line 33
    .line 34
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lka;->j:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    new-instance p0, Lu31;

    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    return-object p0
.end method

.method public static synthetic q(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 1

    .line 1
    move-object v0, p7

    .line 2
    move-object p7, p0

    .line 3
    move-object p0, p1

    .line 4
    move-object p1, p2

    .line 5
    move-object p2, p3

    .line 6
    move-object p3, p4

    .line 7
    move-object p4, p5

    .line 8
    move-object p5, p6

    .line 9
    move-object p6, v0

    .line 10
    invoke-static/range {p0 .. p7}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$23([B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;Ljava/lang/Boolean;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static synthetic r([Lv31;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$hasCredentialInGMS$27([Lv31;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic s(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p7}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$22(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic t(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$makeCredential$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic u(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic v(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$makeCredential$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic w(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$14(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static webAuthnGetAssertion(Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v4, v0, [B

    .line 6
    .line 7
    invoke-virtual {p5}, Ljava/nio/Buffer;->remaining()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    new-array v7, v0, [B

    .line 12
    .line 13
    :try_start_0
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p5, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 17
    .line 18
    .line 19
    invoke-static {p1, p2}, Lv31;->a([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 20
    .line 21
    .line 22
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    array-length p1, p1

    .line 24
    new-array v3, p1, [Lv31;

    .line 25
    .line 26
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    new-instance v6, Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    invoke-direct {v6}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 32
    .line 33
    .line 34
    new-instance v1, Lorg/mozilla/geckoview/s;

    .line 35
    .line 36
    move-object v2, p3

    .line 37
    move-object v5, p4

    .line 38
    move-object v8, p6

    .line 39
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/s;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 43
    .line 44
    .line 45
    return-object v6

    .line 46
    :catch_0
    move-exception v0

    .line 47
    move-object p0, v0

    .line 48
    const-string p1, "WebAuthnTokenManager"

    .line 49
    .line 50
    const-string p2, "Couldn\'t extract nio byte arrays!"

    .line 51
    .line 52
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    new-instance p0, Lu31;

    .line 56
    .line 57
    const-string p1, "UNKNOWN_ERR"

    .line 58
    .line 59
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    return-object p0
.end method

.method private static webAuthnIsUserVerifyingPlatformAuthenticatorAvailable()Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Ld12;->a(Landroid/content/Context;)Ljv;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {}, Lbc;->b()Lbc;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Lkx1;

    .line 14
    .line 15
    const/4 v3, 0x5

    .line 16
    invoke-direct {v2, v0, v3}, Lkx1;-><init>(Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    iput-object v2, v1, Lbc;->d:Ljava/lang/Object;

    .line 20
    .line 21
    sget-object v2, Lpv1;->a:Lhv;

    .line 22
    .line 23
    filled-new-array {v2}, [Lhv;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    iput-object v2, v1, Lbc;->e:Ljava/lang/Object;

    .line 28
    .line 29
    const/16 v2, 0x1528

    .line 30
    .line 31
    iput v2, v1, Lbc;->c:I

    .line 32
    .line 33
    invoke-virtual {v1}, Lbc;->a()Lbc;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    const/4 v2, 0x0

    .line 38
    invoke-virtual {v0, v2, v1}, Lb00;->b(ILbc;)Lwz2;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 43
    .line 44
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 45
    .line 46
    .line 47
    new-instance v2, Lorg/mozilla/geckoview/q;

    .line 48
    .line 49
    const/16 v3, 0x11

    .line 50
    .line 51
    invoke-direct {v2, v1, v3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    sget-object v3, Lzw0;->a:Lx00;

    .line 58
    .line 59
    invoke-virtual {v0, v3, v2}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V

    .line 60
    .line 61
    .line 62
    new-instance v2, Lorg/mozilla/geckoview/q;

    .line 63
    .line 64
    const/16 v3, 0x12

    .line 65
    .line 66
    invoke-direct {v2, v1, v3}, Lorg/mozilla/geckoview/q;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0, v2}, Lwz2;->a(Lji0;)V

    .line 70
    .line 71
    .line 72
    return-object v1
.end method

.method private static webAuthnMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[ILjava/nio/ByteBuffer;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[I",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p2}, Ljava/nio/Buffer;->remaining()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v7, v0, [B

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    new-array v6, v0, [B

    .line 12
    .line 13
    invoke-virtual/range {p8 .. p8}, Ljava/nio/Buffer;->remaining()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    new-array v3, v0, [B

    .line 18
    .line 19
    :try_start_0
    invoke-virtual {p2, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 23
    .line 24
    .line 25
    move-object/from16 p1, p8

    .line 26
    .line 27
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 28
    .line 29
    .line 30
    invoke-static/range {p3 .. p4}, Lv31;->a([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 31
    .line 32
    .line 33
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    array-length p2, p3

    .line 35
    new-array v8, p2, [Lv31;

    .line 36
    .line 37
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    new-instance v5, Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    invoke-direct {v5}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 43
    .line 44
    .line 45
    new-instance v1, Lorg/mozilla/geckoview/t;

    .line 46
    .line 47
    move-object v2, p0

    .line 48
    move-object/from16 v9, p5

    .line 49
    .line 50
    move-object/from16 v10, p6

    .line 51
    .line 52
    move-object/from16 v4, p9

    .line 53
    .line 54
    invoke-direct/range {v1 .. v10}, Lorg/mozilla/geckoview/t;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 55
    .line 56
    .line 57
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 58
    .line 59
    .line 60
    return-object v5

    .line 61
    :catch_0
    move-exception v0

    .line 62
    move-object p0, v0

    .line 63
    const-string p1, "WebAuthnTokenManager"

    .line 64
    .line 65
    const-string p2, "Couldn\'t extract nio byte arrays!"

    .line 66
    .line 67
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .line 69
    .line 70
    new-instance p0, Lu31;

    .line 71
    .line 72
    const-string p1, "UNKNOWN_ERR"

    .line 73
    .line 74
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0
.end method

.method public static synthetic x(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$getAssertion$12(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic y(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$26(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic z(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$19(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
