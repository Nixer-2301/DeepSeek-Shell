.class final Lcom/local/deepseekshell/h;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field private final a:Lcom/local/deepseekshell/n1;

.field private final b:Z


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/n1;)V
    .locals 1

    const/4 v0, 0x0

    .line 9
    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/h;-><init>(Lcom/local/deepseekshell/n1;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/local/deepseekshell/n1;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/h;->a:Lcom/local/deepseekshell/n1;

    .line 5
    .line 6
    iput-boolean p2, p0, Lcom/local/deepseekshell/h;->b:Z

    .line 7
    .line 8
    return-void
.end method

.method private c(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "[a-f0-9]{40}"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-boolean p0, p0, Lcom/local/deepseekshell/h;->b:Z

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    const-string p0, "ball-image-"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-string p0, "background-"

    .line 17
    .line 18
    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :cond_1
    const-string p0, "scope"

    .line 24
    .line 25
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    const/4 p0, 0x0

    .line 29
    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/h;->a:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/h;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {v0, p0}, Lcom/local/deepseekshell/n1;->a(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 10

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    if-eqz p1, :cond_8

    .line 10
    .line 11
    const/high16 p3, 0x1400000

    .line 12
    .line 13
    :try_start_0
    invoke-static {p1, p3}, Lcom/local/deepseekshell/g1;->i(Ljava/io/InputStream;I)[B

    .line 14
    .line 15
    .line 16
    move-result-object p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 17
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 18
    .line 19
    .line 20
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    .line 21
    .line 22
    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 23
    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 27
    .line 28
    array-length v1, p3

    .line 29
    const/4 v2, 0x0

    .line 30
    invoke-static {p3, v2, v1, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 31
    .line 32
    .line 33
    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 34
    .line 35
    if-lez v1, :cond_7

    .line 36
    .line 37
    iget v3, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 38
    .line 39
    if-lez v3, :cond_7

    .line 40
    .line 41
    int-to-long v4, v1

    .line 42
    int-to-long v6, v3

    .line 43
    mul-long/2addr v4, v6

    .line 44
    const-wide/32 v6, 0x4c4b400

    .line 45
    .line 46
    .line 47
    cmp-long v1, v4, v6

    .line 48
    .line 49
    if-gtz v1, :cond_7

    .line 50
    .line 51
    iput v0, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 52
    .line 53
    :goto_0
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 54
    .line 55
    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 56
    .line 57
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 62
    .line 63
    div-int/2addr v0, v1

    .line 64
    iget-boolean v3, p0, Lcom/local/deepseekshell/h;->b:Z

    .line 65
    .line 66
    if-eqz v3, :cond_0

    .line 67
    .line 68
    const/16 v3, 0x200

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_0
    const/16 v3, 0x800

    .line 72
    .line 73
    :goto_1
    if-le v0, v3, :cond_1

    .line 74
    .line 75
    mul-int/lit8 v1, v1, 0x2

    .line 76
    .line 77
    iput v1, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_1
    iput-boolean v2, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 81
    .line 82
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 83
    .line 84
    iput-object v0, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 85
    .line 86
    array-length v0, p3

    .line 87
    invoke-static {p3, v2, v0, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    if-eqz v3, :cond_6

    .line 92
    .line 93
    :try_start_1
    new-instance p1, Lwt;

    .line 94
    .line 95
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 96
    .line 97
    invoke-direct {v0, p3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 98
    .line 99
    .line 100
    invoke-direct {p1, v0}, Lwt;-><init>(Ljava/io/ByteArrayInputStream;)V

    .line 101
    .line 102
    .line 103
    new-instance v8, Landroid/graphics/Matrix;

    .line 104
    .line 105
    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Lwt;->c()I

    .line 109
    .line 110
    .line 111
    move-result p3

    .line 112
    const/4 v0, 0x2

    .line 113
    if-eq p3, v0, :cond_2

    .line 114
    .line 115
    const/4 v0, 0x7

    .line 116
    if-eq p3, v0, :cond_2

    .line 117
    .line 118
    const/4 v0, 0x4

    .line 119
    if-eq p3, v0, :cond_2

    .line 120
    .line 121
    const/4 v0, 0x5

    .line 122
    if-eq p3, v0, :cond_2

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_2
    const/high16 p3, -0x40800000    # -1.0f

    .line 126
    .line 127
    const/high16 v0, 0x3f800000    # 1.0f

    .line 128
    .line 129
    invoke-virtual {v8, p3, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 130
    .line 131
    .line 132
    :goto_2
    invoke-virtual {p1}, Lwt;->c()I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    packed-switch p1, :pswitch_data_0

    .line 137
    .line 138
    .line 139
    goto :goto_3

    .line 140
    :pswitch_0
    const/16 v2, 0x5a

    .line 141
    .line 142
    goto :goto_3

    .line 143
    :pswitch_1
    const/16 v2, 0x10e

    .line 144
    .line 145
    goto :goto_3

    .line 146
    :pswitch_2
    const/16 v2, 0xb4

    .line 147
    .line 148
    :goto_3
    int-to-float p1, v2

    .line 149
    invoke-virtual {v8, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 150
    .line 151
    .line 152
    invoke-virtual {v8}, Landroid/graphics/Matrix;->isIdentity()Z

    .line 153
    .line 154
    .line 155
    move-result p1

    .line 156
    if-nez p1, :cond_3

    .line 157
    .line 158
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 159
    .line 160
    .line 161
    move-result v6

    .line 162
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 163
    .line 164
    .line 165
    move-result v7

    .line 166
    const/4 v9, 0x1

    .line 167
    const/4 v4, 0x0

    .line 168
    const/4 v5, 0x0

    .line 169
    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    .line 170
    .line 171
    .line 172
    move-result-object p1

    .line 173
    if-eq p1, v3, :cond_3

    .line 174
    .line 175
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 176
    .line 177
    .line 178
    move-object v3, p1

    .line 179
    goto :goto_4

    .line 180
    :catchall_0
    move-exception v0

    .line 181
    move-object p0, v0

    .line 182
    goto :goto_6

    .line 183
    :cond_3
    :goto_4
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    .line 184
    .line 185
    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 186
    .line 187
    .line 188
    iget-boolean p3, p0, Lcom/local/deepseekshell/h;->b:Z

    .line 189
    .line 190
    if-eqz p3, :cond_4

    .line 191
    .line 192
    sget-object p3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 193
    .line 194
    goto :goto_5

    .line 195
    :cond_4
    sget-object p3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 196
    .line 197
    :goto_5
    const/16 v0, 0x58

    .line 198
    .line 199
    invoke-virtual {v3, p3, v0, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 200
    .line 201
    .line 202
    move-result p3

    .line 203
    if-eqz p3, :cond_5

    .line 204
    .line 205
    iget-object p3, p0, Lcom/local/deepseekshell/h;->a:Lcom/local/deepseekshell/n1;

    .line 206
    .line 207
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/h;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object p0

    .line 211
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    invoke-virtual {p3, p0, p1}, Lcom/local/deepseekshell/n1;->g(Ljava/lang/String;[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    .line 217
    .line 218
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :cond_5
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    .line 223
    .line 224
    const-string p1, "\u56fe\u7247\u8f6c\u6362\u5931\u8d25"

    .line 225
    .line 226
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 230
    :goto_6
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 231
    .line 232
    .line 233
    throw p0

    .line 234
    :cond_6
    const-string p0, "\u4e0d\u652f\u6301\u6b64\u56fe\u7247\u683c\u5f0f"

    .line 235
    .line 236
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    return-void

    .line 240
    :cond_7
    const-string p0, "\u56fe\u7247\u65e0\u6548\u6216\u5c3a\u5bf8\u8fc7\u5927"

    .line 241
    .line 242
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    return-void

    .line 246
    :catchall_1
    move-exception v0

    .line 247
    move-object p0, v0

    .line 248
    goto :goto_7

    .line 249
    :cond_8
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    .line 250
    .line 251
    const-string p2, "\u65e0\u6cd5\u8bfb\u53d6\u56fe\u7247"

    .line 252
    .line 253
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 257
    :goto_7
    if-eqz p1, :cond_9

    .line 258
    .line 259
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 260
    .line 261
    .line 262
    goto :goto_8

    .line 263
    :catchall_2
    move-exception v0

    .line 264
    move-object p1, v0

    .line 265
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 266
    .line 267
    .line 268
    :cond_9
    :goto_8
    throw p0

    .line 269
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public d(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/h;->a:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/h;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {v0, p0}, Lcom/local/deepseekshell/n1;->e(Ljava/lang/String;)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return-object p0

    .line 15
    :cond_0
    const/4 p1, 0x0

    .line 16
    array-length v0, p0

    .line 17
    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method
