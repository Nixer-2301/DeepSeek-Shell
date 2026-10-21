.class public Lorg/mozilla/gecko/GeckoNetworkManager;
.super Landroid/content/BroadcastReceiver;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static j:Lorg/mozilla/gecko/GeckoNetworkManager; = null

.field public static volatile k:Z = false


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lmy;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I


# direct methods
.method public static a(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V
    .locals 0

    .line 1
    sget-boolean p0, Lorg/mozilla/gecko/GeckoNetworkManager;->k:Z

    .line 2
    .line 3
    if-ne p1, p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    sput-boolean p1, Lorg/mozilla/gecko/GeckoNetworkManager;->k:Z

    .line 7
    .line 8
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 9
    .line 10
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    const-string p1, "changed"

    .line 15
    .line 16
    if-eqz p0, :cond_1

    .line 17
    .line 18
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    const-class p0, Ljava/lang/String;

    .line 23
    .line 24
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "onStatusChanged"

    .line 29
    .line 30
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoThread;->g(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public static b()Lorg/mozilla/gecko/GeckoNetworkManager;
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->j:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 8
    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 12
    .line 13
    const/4 v1, 0x6

    .line 14
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->d:I

    .line 15
    .line 16
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->e:I

    .line 17
    .line 18
    const/4 v1, 0x7

    .line 19
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 20
    .line 21
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->g:I

    .line 22
    .line 23
    const/4 v1, 0x3

    .line 24
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->h:I

    .line 25
    .line 26
    iput v1, v0, Lorg/mozilla/gecko/GeckoNetworkManager;->i:I

    .line 27
    .line 28
    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->j:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 29
    .line 30
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->j:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 31
    .line 32
    return-object v0
.end method

.method public static i(Landroid/content/Context;)I
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v1, "wifi"

    .line 10
    .line 11
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 16
    .line 17
    if-nez p0, :cond_1

    .line 18
    .line 19
    return v0

    .line 20
    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-nez p0, :cond_2

    .line 25
    .line 26
    return v0

    .line 27
    :cond_2
    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    return p0

    .line 30
    :catch_0
    return v0
.end method

.method private static isPrivateDnsActive()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-boolean v0, Lorg/mozilla/gecko/GeckoNetworkManager;->k:Z

    .line 2
    .line 3
    return v0
.end method

.method private static native onConnectionChanged(ILjava/lang/String;ZI)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native onStatusChanged(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public final c(Landroid/content/Context;)V
    .locals 9

    .line 1
    iget p0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 2
    .line 3
    const/4 v0, 0x3

    .line 4
    if-eq p0, v0, :cond_0

    .line 5
    .line 6
    const/4 v0, 0x4

    .line 7
    if-eq p0, v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const-string p0, "connectivity"

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, Landroid/net/ConnectivityManager;

    .line 17
    .line 18
    if-nez p0, :cond_1

    .line 19
    .line 20
    :goto_0
    return-void

    .line 21
    :cond_1
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string p1, "onProxyChanged"

    .line 26
    .line 27
    const-string v0, ""

    .line 28
    .line 29
    if-nez p0, :cond_3

    .line 30
    .line 31
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 32
    .line 33
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    const/4 v1, 0x0

    .line 38
    if-eqz p0, :cond_2

    .line 39
    .line 40
    new-array p0, v1, [Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {v0, v1, v0, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    const-class v7, [Ljava/lang/String;

    .line 51
    .line 52
    new-array v8, v1, [Ljava/lang/String;

    .line 53
    .line 54
    const-class v2, Ljava/lang/String;

    .line 55
    .line 56
    const-string v3, ""

    .line 57
    .line 58
    const-class v5, Ljava/lang/String;

    .line 59
    .line 60
    const-string v6, ""

    .line 61
    .line 62
    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoThread;->g(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :cond_3
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getPort()I

    .line 75
    .line 76
    .line 77
    move-result v2

    .line 78
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v6

    .line 82
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    if-eqz v3, :cond_4

    .line 87
    .line 88
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    :cond_4
    move-object v4, v0

    .line 97
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 98
    .line 99
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 100
    .line 101
    .line 102
    move-result p0

    .line 103
    if-eqz p0, :cond_5

    .line 104
    .line 105
    invoke-static {v1, v2, v4, v6}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_5
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    const-class v3, Ljava/lang/String;

    .line 114
    .line 115
    const-class v5, [Ljava/lang/String;

    .line 116
    .line 117
    const-class v0, Ljava/lang/String;

    .line 118
    .line 119
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoThread;->g(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    return-void
.end method

.method public final declared-synchronized d(I)V
    .locals 10

    .line 1
    const-string v0, "Context is not available while processing event "

    .line 2
    .line 3
    const-string v1, "Invalid event "

    .line 4
    .line 5
    const-string v2, "Incoming event "

    .line 6
    .line 7
    monitor-enter p0

    .line 8
    :try_start_0
    iget v3, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 9
    .line 10
    invoke-static {v3}, Lqt0;->x(I)I

    .line 11
    .line 12
    .line 13
    move-result v4

    .line 14
    const/4 v5, 0x0

    .line 15
    const/4 v6, 0x2

    .line 16
    const/4 v7, 0x3

    .line 17
    if-eqz v4, :cond_5

    .line 18
    .line 19
    const/4 v8, 0x4

    .line 20
    const/4 v9, 0x1

    .line 21
    if-eq v4, v9, :cond_2

    .line 22
    .line 23
    if-eq v4, v6, :cond_1

    .line 24
    .line 25
    if-ne v4, v7, :cond_0

    .line 26
    .line 27
    invoke-static {p1}, Lqt0;->x(I)I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eq v3, v9, :cond_6

    .line 32
    .line 33
    if-eq v3, v7, :cond_7

    .line 34
    .line 35
    if-eq v3, v8, :cond_4

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 39
    .line 40
    invoke-static {v3}, Lyh;->r(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const-string v1, "Unknown current state: "

    .line 45
    .line 46
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1

    .line 54
    :cond_1
    invoke-static {p1}, Lqt0;->x(I)I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    if-eq v3, v9, :cond_3

    .line 59
    .line 60
    if-eq v3, v6, :cond_4

    .line 61
    .line 62
    if-eq v3, v8, :cond_7

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_2
    invoke-static {p1}, Lqt0;->x(I)I

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    if-eqz v3, :cond_4

    .line 70
    .line 71
    if-eq v3, v7, :cond_3

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_3
    move v5, v9

    .line 75
    goto :goto_0

    .line 76
    :cond_4
    move v5, v8

    .line 77
    goto :goto_0

    .line 78
    :cond_5
    invoke-static {p1}, Lqt0;->x(I)I

    .line 79
    .line 80
    .line 81
    move-result v3

    .line 82
    if-eqz v3, :cond_7

    .line 83
    .line 84
    if-eq v3, v6, :cond_6

    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_6
    move v5, v6

    .line 88
    goto :goto_0

    .line 89
    :cond_7
    move v5, v7

    .line 90
    :goto_0
    const-string v3, "GeckoNetworkManager"

    .line 91
    .line 92
    new-instance v4, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-static {p1}, Lyh;->t(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    const-string v2, " for state "

    .line 105
    .line 106
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    iget v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 110
    .line 111
    invoke-static {v2}, Lyh;->u(I)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-string v2, " -> "

    .line 119
    .line 120
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-static {v5}, Lyh;->u(I)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    .line 136
    .line 137
    if-nez v5, :cond_8

    .line 138
    .line 139
    const-string v0, "GeckoNetworkManager"

    .line 140
    .line 141
    new-instance v2, Ljava/lang/StringBuilder;

    .line 142
    .line 143
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    invoke-static {p1}, Lyh;->t(I)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string p1, " for state "

    .line 154
    .line 155
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    iget p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 159
    .line 160
    invoke-static {p1}, Lyh;->u(I)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    .line 173
    .line 174
    monitor-exit p0

    .line 175
    return-void

    .line 176
    :catchall_0
    move-exception p1

    .line 177
    goto :goto_2

    .line 178
    :cond_8
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->a:Landroid/content/Context;

    .line 179
    .line 180
    if-eqz v1, :cond_9

    .line 181
    .line 182
    goto :goto_1

    .line 183
    :cond_9
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 184
    .line 185
    .line 186
    move-result-object v1

    .line 187
    :goto_1
    if-nez v1, :cond_a

    .line 188
    .line 189
    const-string v1, "GeckoNetworkManager"

    .line 190
    .line 191
    new-instance v2, Ljava/lang/StringBuilder;

    .line 192
    .line 193
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    invoke-static {p1}, Lyh;->t(I)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p1

    .line 200
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    const-string p1, " for state "

    .line 204
    .line 205
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    iget p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 209
    .line 210
    invoke-static {p1}, Lyh;->u(I)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object p1

    .line 221
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 222
    .line 223
    .line 224
    monitor-exit p0

    .line 225
    return-void

    .line 226
    :cond_a
    :try_start_2
    iget v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I

    .line 227
    .line 228
    invoke-virtual {p0, v1, v0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->e(Landroid/content/Context;II)V

    .line 229
    .line 230
    .line 231
    iput v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->c:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 232
    .line 233
    monitor-exit p0

    .line 234
    return-void

    .line 235
    :goto_2
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 236
    throw p1
.end method

.method public final e(Landroid/content/Context;II)V
    .locals 6

    .line 1
    invoke-static {p2}, Lqt0;->x(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x3

    .line 6
    const/4 v2, 0x1

    .line 7
    if-eqz v0, :cond_a

    .line 8
    .line 9
    if-eq v0, v2, :cond_9

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const-string v3, "connectivity"

    .line 13
    .line 14
    const/4 v4, 0x2

    .line 15
    const/4 v5, 0x5

    .line 16
    if-eq v0, v4, :cond_4

    .line 17
    .line 18
    if-ne v0, v1, :cond_3

    .line 19
    .line 20
    if-ne p3, v5, :cond_0

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->h(Landroid/content/Context;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->g(Landroid/content/Context;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    if-ne p3, v4, :cond_c

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 31
    .line 32
    .line 33
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 34
    .line 35
    if-nez p2, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    check-cast p1, Landroid/net/ConnectivityManager;

    .line 43
    .line 44
    if-eqz p1, :cond_2

    .line 45
    .line 46
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 47
    .line 48
    invoke-virtual {p1, p2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    .line 50
    .line 51
    :catch_0
    :cond_2
    iput-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 52
    .line 53
    return-void

    .line 54
    :cond_3
    invoke-static {p2}, Lyh;->r(I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    const-string p1, "Unknown current state: "

    .line 59
    .line 60
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :cond_4
    if-ne p3, v5, :cond_5

    .line 69
    .line 70
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->h(Landroid/content/Context;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->g(Landroid/content/Context;)V

    .line 74
    .line 75
    .line 76
    :cond_5
    if-ne p3, v1, :cond_6

    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->h(Landroid/content/Context;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->f(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager;)V

    .line 82
    .line 83
    .line 84
    :cond_6
    if-ne p3, v4, :cond_c

    .line 85
    .line 86
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 87
    .line 88
    .line 89
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 90
    .line 91
    if-nez p2, :cond_7

    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_7
    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Landroid/net/ConnectivityManager;

    .line 99
    .line 100
    if-eqz p1, :cond_8

    .line 101
    .line 102
    :try_start_1
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 103
    .line 104
    invoke-virtual {p1, p2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 105
    .line 106
    .line 107
    :catch_1
    :cond_8
    iput-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 108
    .line 109
    return-void

    .line 110
    :cond_9
    if-ne p3, v2, :cond_c

    .line 111
    .line 112
    invoke-virtual {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->f(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager;)V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :cond_a
    if-ne p3, v2, :cond_b

    .line 117
    .line 118
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->h(Landroid/content/Context;)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->f(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager;)V

    .line 122
    .line 123
    .line 124
    :cond_b
    if-ne p3, v1, :cond_c

    .line 125
    .line 126
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->h(Landroid/content/Context;)V

    .line 127
    .line 128
    .line 129
    :cond_c
    :goto_0
    return-void
.end method

.method public final f(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager;)V
    .locals 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.action.PROXY_CHANGE"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 14
    .line 15
    .line 16
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;

    .line 17
    .line 18
    if-eqz p2, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const-string p2, "connectivity"

    .line 22
    .line 23
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, Landroid/net/ConnectivityManager;

    .line 28
    .line 29
    if-nez p1, :cond_1

    .line 30
    .line 31
    :goto_0
    return-void

    .line 32
    :cond_1
    new-instance p2, Lmy;

    .line 33
    .line 34
    invoke-direct {p2, p0}, Lmy;-><init>(Lorg/mozilla/gecko/GeckoNetworkManager;)V

    .line 35
    .line 36
    .line 37
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 38
    .line 39
    .line 40
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->b:Lmy;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    .line 42
    return-void

    .line 43
    :catch_0
    move-exception p0

    .line 44
    const-string p1, "GeckoNetworkManager"

    .line 45
    .line 46
    const-string p2, "Failed to register default network callback"

    .line 47
    .line 48
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 49
    .line 50
    .line 51
    return-void
.end method

.method public final g(Landroid/content/Context;)V
    .locals 6

    .line 1
    iget v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->d:I

    .line 2
    .line 3
    iget v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->e:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    iget v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 10
    .line 11
    iget v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->g:I

    .line 12
    .line 13
    if-eq v1, v4, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    move v1, v3

    .line 17
    goto :goto_1

    .line 18
    :cond_1
    :goto_0
    move v1, v2

    .line 19
    :goto_1
    const-class v4, Ljava/lang/String;

    .line 20
    .line 21
    if-eqz v1, :cond_5

    .line 22
    .line 23
    iput v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->e:I

    .line 24
    .line 25
    iget v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 26
    .line 27
    iput v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->g:I

    .line 28
    .line 29
    const/4 v5, 0x4

    .line 30
    if-ne v0, v5, :cond_2

    .line 31
    .line 32
    move v0, v2

    .line 33
    goto :goto_2

    .line 34
    :cond_2
    move v0, v3

    .line 35
    :goto_2
    if-nez v0, :cond_3

    .line 36
    .line 37
    goto :goto_3

    .line 38
    :cond_3
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->i(Landroid/content/Context;)I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    :goto_3
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 43
    .line 44
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    iget v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->d:I

    .line 49
    .line 50
    if-eqz p1, :cond_4

    .line 51
    .line 52
    invoke-static {v5}, Lqt0;->x(I)I

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    iget v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 57
    .line 58
    invoke-static {v5}, Lyh;->a(I)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    invoke-static {p1, v5, v0, v3}, Lorg/mozilla/gecko/GeckoNetworkManager;->onConnectionChanged(ILjava/lang/String;ZI)V

    .line 63
    .line 64
    .line 65
    goto :goto_4

    .line 66
    :cond_4
    invoke-static {v5}, Lqt0;->x(I)I

    .line 67
    .line 68
    .line 69
    move-result p1

    .line 70
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    iget v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 75
    .line 76
    invoke-static {v5}, Lyh;->a(I)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    filled-new-array {p1, v4, v5, v0, v3}, [Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    const-string v0, "onConnectionChanged"

    .line 93
    .line 94
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoThread;->g(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    :cond_5
    :goto_4
    iget p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->h:I

    .line 98
    .line 99
    iget v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->i:I

    .line 100
    .line 101
    if-ne p1, v0, :cond_6

    .line 102
    .line 103
    if-nez v1, :cond_6

    .line 104
    .line 105
    return-void

    .line 106
    :cond_6
    if-ne p1, v0, :cond_7

    .line 107
    .line 108
    const-string p0, "changed"

    .line 109
    .line 110
    goto :goto_5

    .line 111
    :cond_7
    iput p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->i:I

    .line 112
    .line 113
    if-eq p1, v2, :cond_a

    .line 114
    .line 115
    const/4 p0, 0x2

    .line 116
    if-eq p1, p0, :cond_9

    .line 117
    .line 118
    const/4 p0, 0x3

    .line 119
    if-ne p1, p0, :cond_8

    .line 120
    .line 121
    const-string p0, "unknown"

    .line 122
    .line 123
    goto :goto_5

    .line 124
    :cond_8
    const/4 p0, 0x0

    .line 125
    throw p0

    .line 126
    :cond_9
    const-string p0, "down"

    .line 127
    .line 128
    goto :goto_5

    .line 129
    :cond_a
    const-string p0, "up"

    .line 130
    .line 131
    :goto_5
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 132
    .line 133
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    if-eqz p1, :cond_b

    .line 138
    .line 139
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    return-void

    .line 143
    :cond_b
    const-string p1, "onStatusChanged"

    .line 144
    .line 145
    filled-new-array {v4, p0}, [Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoThread;->g(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    return-void
.end method

.method public final h(Landroid/content/Context;)V
    .locals 10

    .line 1
    const-string v0, "connectivity"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, Landroid/net/ConnectivityManager;

    .line 8
    .line 9
    const-string v0, "GeckoNetworkManager"

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    const-string v1, "ConnectivityManager does not exist."

    .line 14
    .line 15
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    :cond_0
    const/4 v1, 0x4

    .line 19
    const/4 v2, 0x5

    .line 20
    const/4 v3, 0x7

    .line 21
    const/4 v4, 0x2

    .line 22
    const/4 v5, 0x3

    .line 23
    const/16 v6, 0x9

    .line 24
    .line 25
    const/4 v7, 0x6

    .line 26
    const/4 v8, 0x1

    .line 27
    if-nez p1, :cond_1

    .line 28
    .line 29
    :goto_0
    move v9, v7

    .line 30
    goto :goto_1

    .line 31
    :cond_1
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 32
    .line 33
    .line 34
    move-result-object v9

    .line 35
    if-nez v9, :cond_2

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    invoke-virtual {v9}, Landroid/net/NetworkInfo;->getType()I

    .line 39
    .line 40
    .line 41
    move-result v9

    .line 42
    if-eqz v9, :cond_6

    .line 43
    .line 44
    if-eq v9, v8, :cond_5

    .line 45
    .line 46
    if-eq v9, v7, :cond_6

    .line 47
    .line 48
    if-eq v9, v3, :cond_4

    .line 49
    .line 50
    if-eq v9, v6, :cond_3

    .line 51
    .line 52
    move v9, v2

    .line 53
    goto :goto_1

    .line 54
    :cond_3
    move v9, v5

    .line 55
    goto :goto_1

    .line 56
    :cond_4
    move v9, v4

    .line 57
    goto :goto_1

    .line 58
    :cond_5
    move v9, v1

    .line 59
    goto :goto_1

    .line 60
    :cond_6
    move v9, v8

    .line 61
    :goto_1
    iput v9, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->d:I

    .line 62
    .line 63
    if-nez p1, :cond_7

    .line 64
    .line 65
    move v9, v5

    .line 66
    goto :goto_2

    .line 67
    :cond_7
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 68
    .line 69
    .line 70
    move-result-object v9

    .line 71
    if-eqz v9, :cond_8

    .line 72
    .line 73
    invoke-virtual {v9}, Landroid/net/NetworkInfo;->isConnected()Z

    .line 74
    .line 75
    .line 76
    move-result v9

    .line 77
    if-eqz v9, :cond_8

    .line 78
    .line 79
    move v9, v8

    .line 80
    goto :goto_2

    .line 81
    :cond_8
    move v9, v4

    .line 82
    :goto_2
    iput v9, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->h:I

    .line 83
    .line 84
    if-nez p1, :cond_9

    .line 85
    .line 86
    :goto_3
    move v1, v3

    .line 87
    goto :goto_4

    .line 88
    :cond_9
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    if-nez p1, :cond_a

    .line 93
    .line 94
    goto :goto_3

    .line 95
    :cond_a
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    .line 96
    .line 97
    .line 98
    move-result v9

    .line 99
    if-eqz v9, :cond_d

    .line 100
    .line 101
    if-eq v9, v8, :cond_c

    .line 102
    .line 103
    if-eq v9, v7, :cond_b

    .line 104
    .line 105
    if-eq v9, v6, :cond_e

    .line 106
    .line 107
    goto :goto_3

    .line 108
    :cond_b
    move v1, v7

    .line 109
    goto :goto_4

    .line 110
    :cond_c
    move v1, v2

    .line 111
    goto :goto_4

    .line 112
    :cond_d
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getSubtype()I

    .line 113
    .line 114
    .line 115
    move-result p1

    .line 116
    packed-switch p1, :pswitch_data_0

    .line 117
    .line 118
    .line 119
    goto :goto_3

    .line 120
    :pswitch_0
    move v1, v5

    .line 121
    goto :goto_4

    .line 122
    :pswitch_1
    move v1, v4

    .line 123
    goto :goto_4

    .line 124
    :pswitch_2
    move v1, v8

    .line 125
    :cond_e
    :goto_4
    iput v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 126
    .line 127
    new-instance p1, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    const-string v1, "New network state: "

    .line 130
    .line 131
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    iget v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->h:I

    .line 135
    .line 136
    const-string v2, "UNKNOWN"

    .line 137
    .line 138
    const-string v3, "null"

    .line 139
    .line 140
    if-eq v1, v8, :cond_11

    .line 141
    .line 142
    if-eq v1, v4, :cond_10

    .line 143
    .line 144
    if-eq v1, v5, :cond_f

    .line 145
    .line 146
    move-object v1, v3

    .line 147
    goto :goto_5

    .line 148
    :cond_f
    move-object v1, v2

    .line 149
    goto :goto_5

    .line 150
    :cond_10
    const-string v1, "DOWN"

    .line 151
    .line 152
    goto :goto_5

    .line 153
    :cond_11
    const-string v1, "UP"

    .line 154
    .line 155
    :goto_5
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    const-string v1, ", "

    .line 159
    .line 160
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    iget v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->d:I

    .line 164
    .line 165
    const-string v5, "ETHERNET"

    .line 166
    .line 167
    const-string v6, "WIFI"

    .line 168
    .line 169
    packed-switch v4, :pswitch_data_1

    .line 170
    .line 171
    .line 172
    move-object v4, v3

    .line 173
    goto :goto_6

    .line 174
    :pswitch_3
    const-string v4, "NONE"

    .line 175
    .line 176
    goto :goto_6

    .line 177
    :pswitch_4
    const-string v4, "OTHER"

    .line 178
    .line 179
    goto :goto_6

    .line 180
    :pswitch_5
    move-object v4, v6

    .line 181
    goto :goto_6

    .line 182
    :pswitch_6
    move-object v4, v5

    .line 183
    goto :goto_6

    .line 184
    :pswitch_7
    const-string v4, "BLUETOOTH"

    .line 185
    .line 186
    goto :goto_6

    .line 187
    :pswitch_8
    const-string v4, "CELLULAR"

    .line 188
    .line 189
    :goto_6
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    iget p0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->f:I

    .line 196
    .line 197
    packed-switch p0, :pswitch_data_2

    .line 198
    .line 199
    .line 200
    move-object v2, v3

    .line 201
    goto :goto_7

    .line 202
    :pswitch_9
    const-string v2, "WIMAX"

    .line 203
    .line 204
    goto :goto_7

    .line 205
    :pswitch_a
    move-object v2, v6

    .line 206
    goto :goto_7

    .line 207
    :pswitch_b
    move-object v2, v5

    .line 208
    goto :goto_7

    .line 209
    :pswitch_c
    const-string v2, "CELL_4G"

    .line 210
    .line 211
    goto :goto_7

    .line 212
    :pswitch_d
    const-string v2, "CELL_3G"

    .line 213
    .line 214
    goto :goto_7

    .line 215
    :pswitch_e
    const-string v2, "CELL_2G"

    .line 216
    .line 217
    :goto_7
    :pswitch_f
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    .line 226
    .line 227
    return-void

    .line 228
    nop

    .line 229
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_f
    .end packed-switch
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    const-string v0, "android.intent.action.PROXY_CHANGE"

    .line 6
    .line 7
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    if-eqz p2, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->c(Landroid/content/Context;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    const/4 p1, 0x5

    .line 18
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->d(I)V

    .line 19
    .line 20
    .line 21
    return-void
.end method
