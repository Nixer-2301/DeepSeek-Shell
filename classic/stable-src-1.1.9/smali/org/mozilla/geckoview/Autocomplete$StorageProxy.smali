.class final Lorg/mozilla/geckoview/Autocomplete$StorageProxy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StorageProxy"
.end annotation


# static fields
.field private static final FETCH_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Address"

.field private static final FETCH_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:CreditCard"

.field private static final FETCH_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Login"

.field private static final SAVE_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Address"

.field private static final SAVE_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:CreditCard"

.field private static final SAVE_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Login"

.field private static final USED_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Used:Login"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->lambda$handleMessage$0([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->lambda$handleMessage$2([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$0([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    array-length v1, p0

    .line 8
    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    :goto_0
    array-length v2, p0

    .line 11
    if-ge v0, v2, :cond_1

    .line 12
    .line 13
    aget-object v2, p0, v0

    .line 14
    .line 15
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    aput-object v2, v1, v0

    .line 20
    .line 21
    add-int/lit8 v0, v0, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    return-object v1
.end method

.method private static synthetic lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    array-length v1, p0

    .line 8
    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    :goto_0
    array-length v2, p0

    .line 11
    if-ge v0, v2, :cond_1

    .line 12
    .line 13
    aget-object v2, p0, v0

    .line 14
    .line 15
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    aput-object v2, v1, v0

    .line 20
    .line 21
    add-int/lit8 v0, v0, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    return-object v1
.end method

.method private static synthetic lambda$handleMessage$2([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    array-length v1, p0

    .line 8
    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    :goto_0
    array-length v2, p0

    .line 11
    if-ge v0, v2, :cond_1

    .line 12
    .line 13
    aget-object v2, p0, v0

    .line 14
    .line 15
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$Address;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    aput-object v2, v1, v0

    .line 20
    .line 21
    add-int/lit8 v0, v0, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    return-object v1
.end method

.method private registerListener()V
    .locals 8

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "GeckoView:StorageDelegate:Attached"

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v6, "GeckoView:Autocomplete:Save:Address"

    .line 16
    .line 17
    const-string v7, "GeckoView:Autocomplete:Used:Login"

    .line 18
    .line 19
    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    .line 20
    .line 21
    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    .line 22
    .line 23
    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    .line 24
    .line 25
    const-string v4, "GeckoView:Autocomplete:Save:Login"

    .line 26
    .line 27
    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    .line 28
    .line 29
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method private unregisterListener()V
    .locals 8

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v6, "GeckoView:Autocomplete:Save:Address"

    .line 6
    .line 7
    const-string v7, "GeckoView:Autocomplete:Used:Login"

    .line 8
    .line 9
    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    .line 10
    .line 11
    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    .line 12
    .line 13
    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    .line 14
    .line 15
    const-string v4, "GeckoView:Autocomplete:Save:Login"

    .line 16
    .line 17
    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    .line 18
    .line 19
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-object v0

    .line 6
    :catchall_0
    move-exception v0

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 3
    .line 4
    if-nez v0, :cond_1

    .line 5
    .line 6
    if-eqz p3, :cond_0

    .line 7
    .line 8
    const-string p1, "No StorageDelegate attached"

    .line 9
    .line 10
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    goto/16 :goto_3

    .line 16
    .line 17
    :cond_0
    :goto_0
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :cond_1
    :try_start_1
    const-string v0, "GeckoView:Autocomplete:Fetch:Login"

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v1, 0x0

    .line 26
    if-eqz v0, :cond_4

    .line 27
    .line 28
    const-string p1, "domain"

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 36
    .line 37
    if-eqz p1, :cond_2

    .line 38
    .line 39
    :try_start_2
    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    goto :goto_1

    .line 44
    :cond_2
    invoke-interface {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch()Lorg/mozilla/geckoview/GeckoResult;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    :goto_1
    if-nez p1, :cond_3

    .line 49
    .line 50
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 51
    .line 52
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-void

    .line 57
    :cond_3
    :try_start_3
    new-instance p2, Lorg/mozilla/geckoview/a;

    .line 58
    .line 59
    invoke-direct {p2, v1}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 67
    .line 68
    .line 69
    goto/16 :goto_2

    .line 70
    .line 71
    :cond_4
    const-string v0, "GeckoView:Autocomplete:Fetch:CreditCard"

    .line 72
    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_6

    .line 78
    .line 79
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 80
    .line 81
    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardFetch()Lorg/mozilla/geckoview/GeckoResult;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    if-nez p1, :cond_5

    .line 86
    .line 87
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 88
    .line 89
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 90
    .line 91
    .line 92
    monitor-exit p0

    .line 93
    return-void

    .line 94
    :cond_5
    :try_start_4
    new-instance p2, Lorg/mozilla/geckoview/a;

    .line 95
    .line 96
    const/4 v0, 0x1

    .line 97
    invoke-direct {p2, v0}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 105
    .line 106
    .line 107
    goto/16 :goto_2

    .line 108
    .line 109
    :cond_6
    const-string v0, "GeckoView:Autocomplete:Fetch:Address"

    .line 110
    .line 111
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-eqz v0, :cond_8

    .line 116
    .line 117
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 118
    .line 119
    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressFetch()Lorg/mozilla/geckoview/GeckoResult;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    if-nez p1, :cond_7

    .line 124
    .line 125
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 126
    .line 127
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 128
    .line 129
    .line 130
    monitor-exit p0

    .line 131
    return-void

    .line 132
    :cond_7
    :try_start_5
    new-instance p2, Lorg/mozilla/geckoview/a;

    .line 133
    .line 134
    const/4 v0, 0x2

    .line 135
    invoke-direct {p2, v0}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 143
    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_8
    const-string p3, "GeckoView:Autocomplete:Save:Login"

    .line 147
    .line 148
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result p3

    .line 152
    if-eqz p3, :cond_9

    .line 153
    .line 154
    const-string p1, "login"

    .line 155
    .line 156
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    .line 161
    .line 162
    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 163
    .line 164
    .line 165
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 166
    .line 167
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginSave(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V

    .line 168
    .line 169
    .line 170
    goto :goto_2

    .line 171
    :cond_9
    const-string p3, "GeckoView:Autocomplete:Save:CreditCard"

    .line 172
    .line 173
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result p3

    .line 177
    if-eqz p3, :cond_a

    .line 178
    .line 179
    const-string p1, "creditCard"

    .line 180
    .line 181
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 186
    .line 187
    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 188
    .line 189
    .line 190
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 191
    .line 192
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V

    .line 193
    .line 194
    .line 195
    goto :goto_2

    .line 196
    :cond_a
    const-string p3, "GeckoView:Autocomplete:Save:Address"

    .line 197
    .line 198
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    move-result p3

    .line 202
    if-eqz p3, :cond_b

    .line 203
    .line 204
    const-string p1, "address"

    .line 205
    .line 206
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$Address;

    .line 211
    .line 212
    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$Address;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 213
    .line 214
    .line 215
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 216
    .line 217
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressSave(Lorg/mozilla/geckoview/Autocomplete$Address;)V

    .line 218
    .line 219
    .line 220
    goto :goto_2

    .line 221
    :cond_b
    const-string p3, "GeckoView:Autocomplete:Used:Login"

    .line 222
    .line 223
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    move-result p1

    .line 227
    if-eqz p1, :cond_c

    .line 228
    .line 229
    const-string p1, "login"

    .line 230
    .line 231
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    new-instance p3, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    .line 236
    .line 237
    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 238
    .line 239
    .line 240
    const-string p1, "usedFields"

    .line 241
    .line 242
    invoke-virtual {p2, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 243
    .line 244
    .line 245
    move-result p1

    .line 246
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 247
    .line 248
    invoke-interface {p2, p3, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginUsed(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 249
    .line 250
    .line 251
    :cond_c
    :goto_2
    monitor-exit p0

    .line 252
    return-void

    .line 253
    :goto_3
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 254
    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-ne v0, p1, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    if-eqz v0, :cond_1

    .line 9
    .line 10
    :try_start_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->unregisterListener()V

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    goto :goto_1

    .line 16
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 17
    .line 18
    if-eqz p1, :cond_2

    .line 19
    .line 20
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    .line 22
    .line 23
    :cond_2
    monitor-exit p0

    .line 24
    return-void

    .line 25
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    throw p1
.end method
