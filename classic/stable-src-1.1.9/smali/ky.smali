.class public final Lky;
.super Landroid/os/AsyncTask;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:[B

.field public d:[B

.field public final synthetic e:Lly;


# direct methods
.method public constructor <init>(Lly;ILjava/lang/String;[B)V
    .locals 0

    .line 1
    iput-object p1, p0, Lky;->e:Lly;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 4
    .line 5
    .line 6
    iput p2, p0, Lky;->a:I

    .line 7
    .line 8
    iput-object p3, p0, Lky;->b:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lky;->c:[B

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    check-cast p1, [Ljava/lang/Void;

    .line 2
    .line 3
    const-string p1, "Exception during closing in ..."

    .line 4
    .line 5
    const-string v0, "PostRequestTask"

    .line 6
    .line 7
    const-string v1, "Provisioning, server returned HTTP error code :"

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    :try_start_0
    new-instance v3, Ljava/net/URI;

    .line 11
    .line 12
    new-instance v4, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    .line 16
    .line 17
    iget-object v5, p0, Lky;->b:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v5, "&signedRequest="

    .line 23
    .line 24
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    new-instance v5, Ljava/lang/String;

    .line 28
    .line 29
    iget-object v6, p0, Lky;->c:[B

    .line 30
    .line 31
    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    .line 32
    .line 33
    .line 34
    const-string v6, "UTF-8"

    .line 35
    .line 36
    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-direct {v3, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-static {v3}, Lfb2;->b(Ljava/net/URI;)Ljava/net/URLConnection;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 55
    .line 56
    :try_start_1
    const-string v4, "POST"

    .line 57
    .line 58
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    const-string v4, "Accept"

    .line 62
    .line 63
    const-string v5, "*/*"

    .line 64
    .line 65
    invoke-virtual {v3, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    const-string v4, "User-Agent"

    .line 69
    .line 70
    const-string v5, "Widevine CDM v1.0"

    .line 71
    .line 72
    invoke-virtual {v3, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    const-string v4, "Content-Type"

    .line 76
    .line 77
    const-string v5, "application/json"

    .line 78
    .line 79
    invoke-virtual {v3, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3}, Ljava/net/URLConnection;->connect()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    const/16 v5, 0xc8

    .line 90
    .line 91
    if-ne v4, v5, :cond_1

    .line 92
    .line 93
    new-instance v1, Ljava/io/BufferedReader;

    .line 94
    .line 95
    new-instance v4, Ljava/io/InputStreamReader;

    .line 96
    .line 97
    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    sget-object v6, Lly;->p:Ljava/nio/charset/Charset;

    .line 102
    .line 103
    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 104
    .line 105
    .line 106
    invoke-direct {v1, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 107
    .line 108
    .line 109
    :try_start_2
    new-instance v4, Ljava/lang/StringBuffer;

    .line 110
    .line 111
    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 112
    .line 113
    .line 114
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    if-eqz v5, :cond_0

    .line 119
    .line 120
    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :catchall_0
    move-exception p0

    .line 125
    :goto_1
    move-object v2, v3

    .line 126
    goto/16 :goto_7

    .line 127
    .line 128
    :catch_0
    move-exception p0

    .line 129
    goto/16 :goto_3

    .line 130
    .line 131
    :catch_1
    move-exception p0

    .line 132
    goto/16 :goto_5

    .line 133
    .line 134
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 135
    .line 136
    .line 137
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v4

    .line 141
    sget-object v5, Lly;->p:Ljava/nio/charset/Charset;

    .line 142
    .line 143
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    iput-object v4, p0, Lky;->d:[B

    .line 148
    .line 149
    if-eqz v4, :cond_2

    .line 150
    .line 151
    new-instance v4, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 154
    .line 155
    .line 156
    const-string v5, "response length="

    .line 157
    .line 158
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    iget-object p0, p0, Lky;->d:[B

    .line 162
    .line 163
    array-length p0, p0

    .line 164
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 172
    .line 173
    .line 174
    goto :goto_2

    .line 175
    :catchall_1
    move-exception p0

    .line 176
    move-object v1, v2

    .line 177
    goto :goto_1

    .line 178
    :catch_2
    move-exception p0

    .line 179
    move-object v1, v2

    .line 180
    goto :goto_3

    .line 181
    :catch_3
    move-exception p0

    .line 182
    move-object v1, v2

    .line 183
    goto :goto_5

    .line 184
    :cond_1
    :try_start_3
    new-instance p0, Ljava/lang/StringBuilder;

    .line 185
    .line 186
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 197
    .line 198
    .line 199
    move-object v1, v2

    .line 200
    :cond_2
    :goto_2
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 201
    .line 202
    .line 203
    if-eqz v1, :cond_5

    .line 204
    .line 205
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    .line 206
    .line 207
    .line 208
    return-object v2

    .line 209
    :catch_4
    move-exception p0

    .line 210
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    .line 212
    .line 213
    goto :goto_6

    .line 214
    :catchall_2
    move-exception p0

    .line 215
    move-object v1, v2

    .line 216
    goto :goto_7

    .line 217
    :catch_5
    move-exception p0

    .line 218
    move-object v1, v2

    .line 219
    move-object v3, v1

    .line 220
    goto :goto_3

    .line 221
    :catch_6
    move-exception p0

    .line 222
    move-object v1, v2

    .line 223
    move-object v3, v1

    .line 224
    goto :goto_5

    .line 225
    :goto_3
    :try_start_5
    const-string v4, "Got exception during creating uri ..."

    .line 226
    .line 227
    invoke-static {v0, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 228
    .line 229
    .line 230
    if-eqz v3, :cond_3

    .line 231
    .line 232
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 233
    .line 234
    .line 235
    :cond_3
    if-eqz v1, :cond_5

    .line 236
    .line 237
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    .line 238
    .line 239
    .line 240
    goto :goto_6

    .line 241
    :goto_5
    :try_start_7
    const-string v4, "Got exception during posting provisioning request ..."

    .line 242
    .line 243
    invoke-static {v0, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 244
    .line 245
    .line 246
    if-eqz v3, :cond_4

    .line 247
    .line 248
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 249
    .line 250
    .line 251
    :cond_4
    if-eqz v1, :cond_5

    .line 252
    .line 253
    goto :goto_4

    .line 254
    :cond_5
    :goto_6
    return-object v2

    .line 255
    :goto_7
    if-eqz v2, :cond_6

    .line 256
    .line 257
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 258
    .line 259
    .line 260
    :cond_6
    if-eqz v1, :cond_7

    .line 261
    .line 262
    :try_start_8
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    .line 263
    .line 264
    .line 265
    goto :goto_8

    .line 266
    :catch_7
    move-exception v1

    .line 267
    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    .line 269
    .line 270
    :cond_7
    :goto_8
    throw p0
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    iget-object p1, p0, Lky;->d:[B

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iget-object v1, p0, Lky;->e:Lly;

    .line 7
    .line 8
    iput-object v0, v1, Lly;->d:Lky;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput v0, v1, Lly;->g:I

    .line 12
    .line 13
    if-eqz p1, :cond_3

    .line 14
    .line 15
    array-length v0, p1

    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    :try_start_0
    iget-object v0, v1, Lly;->n:Landroid/media/MediaDrm;

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Landroid/media/MediaDrm;->provideProvisionResponse([B)V
    :try_end_0
    .catch Landroid/media/DeniedByServerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    iget-object p0, v1, Lly;->e:Landroid/os/HandlerThread;

    .line 25
    .line 26
    if-nez p0, :cond_1

    .line 27
    .line 28
    new-instance p0, Landroid/os/HandlerThread;

    .line 29
    .line 30
    const-string p1, "PendingSessionOpsThread"

    .line 31
    .line 32
    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iput-object p0, v1, Lly;->e:Landroid/os/HandlerThread;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 38
    .line 39
    .line 40
    :cond_1
    iget-object p0, v1, Lly;->c:Landroid/os/Handler;

    .line 41
    .line 42
    if-nez p0, :cond_2

    .line 43
    .line 44
    new-instance p0, Landroid/os/Handler;

    .line 45
    .line 46
    iget-object p1, v1, Lly;->e:Landroid/os/HandlerThread;

    .line 47
    .line 48
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 53
    .line 54
    .line 55
    iput-object p0, v1, Lly;->c:Landroid/os/Handler;

    .line 56
    .line 57
    :cond_2
    iget-object p0, v1, Lly;->c:Landroid/os/Handler;

    .line 58
    .line 59
    new-instance p1, Lua;

    .line 60
    .line 61
    const/16 v0, 0x8

    .line 62
    .line 63
    invoke-direct {p1, v1, v0}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :catch_0
    :cond_3
    :goto_0
    const-string p1, "Failed to provide provision response."

    .line 71
    .line 72
    iget p0, p0, Lky;->a:I

    .line 73
    .line 74
    invoke-virtual {v1, p0, p1}, Lly;->e(ILjava/lang/String;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method
