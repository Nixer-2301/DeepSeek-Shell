.class public Lorg/mozilla/gecko/util/DebugConfig;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation build Lorg/mozilla/gecko/annotation/ReflectionTarget;
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoDebugConfig"


# instance fields
.field protected args:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected env:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected prefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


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

.method public static fromFile(Ljava/io/File;)Lorg/mozilla/gecko/util/DebugConfig;
    .locals 12

    .line 1
    new-instance v0, Ly71;

    .line 2
    .line 3
    const/16 v1, 0xd

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ly71;-><init>(IZ)V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lbh;

    .line 10
    .line 11
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v1, v0, Ly71;->j:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance v1, Lij;

    .line 17
    .line 18
    new-instance v3, Lc01;

    .line 19
    .line 20
    invoke-direct {v3}, Lc01;-><init>()V

    .line 21
    .line 22
    .line 23
    invoke-direct {v1, v0}, Lmc;-><init>(Ly71;)V

    .line 24
    .line 25
    .line 26
    sget-object v0, Lww0;->m:Lww0;

    .line 27
    .line 28
    new-instance v4, Lgq0;

    .line 29
    .line 30
    const/4 v5, 0x4

    .line 31
    invoke-direct {v4, v1, v5}, Lgq0;-><init>(Lij;I)V

    .line 32
    .line 33
    .line 34
    iget-object v6, v1, Lmc;->b:Ljava/util/HashMap;

    .line 35
    .line 36
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    sget-object v0, Lww0;->l:Lww0;

    .line 40
    .line 41
    new-instance v4, Lgq0;

    .line 42
    .line 43
    const/4 v7, 0x2

    .line 44
    invoke-direct {v4, v1, v7}, Lgq0;-><init>(Lij;I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    sget-object v0, Lww0;->i:Lww0;

    .line 51
    .line 52
    new-instance v4, Lhj;

    .line 53
    .line 54
    const/4 v8, 0x1

    .line 55
    invoke-direct {v4, v1, v8}, Lhj;-><init>(Lij;I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    sget-object v0, Lww0;->j:Lww0;

    .line 62
    .line 63
    new-instance v4, Lgq0;

    .line 64
    .line 65
    const/4 v9, 0x3

    .line 66
    invoke-direct {v4, v1, v9}, Lgq0;-><init>(Lij;I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    sget-object v0, Lww0;->h:Lww0;

    .line 73
    .line 74
    new-instance v4, Lgq0;

    .line 75
    .line 76
    invoke-direct {v4, v1, v8}, Lgq0;-><init>(Lij;I)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    sget-object v0, Lww0;->k:Lww0;

    .line 83
    .line 84
    new-instance v4, Lhj;

    .line 85
    .line 86
    invoke-direct {v4}, Lhj;-><init>()V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    sget-object v0, Lww0;->g:Lww0;

    .line 93
    .line 94
    new-instance v4, Lhj;

    .line 95
    .line 96
    invoke-direct {v4, v1, v7}, Lhj;-><init>(Lij;I)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    sget-object v0, Lww0;->f:Lww0;

    .line 103
    .line 104
    new-instance v4, Lhj;

    .line 105
    .line 106
    invoke-direct {v4, v1, v9}, Lhj;-><init>(Lij;I)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    sget-object v0, Lww0;->e:Lww0;

    .line 113
    .line 114
    new-instance v4, Lgj;

    .line 115
    .line 116
    const/4 v10, 0x5

    .line 117
    invoke-direct {v4, v1, v10}, Lgj;-><init>(Lij;I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    sget-object v0, Lww0;->n:Lww0;

    .line 124
    .line 125
    new-instance v4, Lgq0;

    .line 126
    .line 127
    invoke-direct {v4, v1, v10}, Lgq0;-><init>(Lij;I)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    sget-object v0, Lww0;->o:Lww0;

    .line 134
    .line 135
    new-instance v4, Lgj;

    .line 136
    .line 137
    invoke-direct {v4, v1, v5}, Lgj;-><init>(Lij;I)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    sget-object v0, Lww0;->p:Lww0;

    .line 144
    .line 145
    new-instance v4, Lgj;

    .line 146
    .line 147
    invoke-direct {v4, v1, v9}, Lgj;-><init>(Lij;I)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    sget-object v0, Lij;->p:Lgq0;

    .line 154
    .line 155
    const/4 v4, 0x0

    .line 156
    invoke-virtual {v6, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    iget-object v5, v1, Lmc;->a:Ljava/util/EnumMap;

    .line 160
    .line 161
    sget-object v9, Lrh0;->c:Lrh0;

    .line 162
    .line 163
    invoke-virtual {v5, v9, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    sget-object v10, Lrh0;->j:Lrh0;

    .line 167
    .line 168
    invoke-virtual {v5, v10, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    sget-object v11, Lrh0;->k:Lrh0;

    .line 172
    .line 173
    invoke-virtual {v5, v11, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    new-instance v0, Lgj;

    .line 177
    .line 178
    invoke-direct {v0, v1, v7}, Lgj;-><init>(Lij;I)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v6, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    const-class v0, Ljava/lang/Object;

    .line 185
    .line 186
    iget-object v4, v3, Lc01;->a:Ljava/lang/Class;

    .line 187
    .line 188
    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result v6

    .line 192
    if-nez v6, :cond_0

    .line 193
    .line 194
    new-instance v6, Lww0;

    .line 195
    .line 196
    invoke-direct {v6, v4}, Lww0;-><init>(Ljava/lang/Class;)V

    .line 197
    .line 198
    .line 199
    iput-object v6, v1, Lmc;->h:Lww0;

    .line 200
    .line 201
    :cond_0
    new-instance v4, Lhj;

    .line 202
    .line 203
    invoke-direct {v4, v1, v2}, Lhj;-><init>(Lij;I)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v5, v9, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    new-instance v4, Lgj;

    .line 210
    .line 211
    invoke-direct {v4, v1, v2}, Lgj;-><init>(Lij;I)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v5, v11, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    new-instance v2, Lgj;

    .line 218
    .line 219
    invoke-direct {v2, v1, v8}, Lgj;-><init>(Lij;I)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {v5, v10, v2}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    invoke-virtual {v1, v3}, Lmc;->a(Lc01;)V

    .line 226
    .line 227
    .line 228
    new-instance v2, Lc01;

    .line 229
    .line 230
    invoke-direct {v2}, Lc01;-><init>()V

    .line 231
    .line 232
    .line 233
    const-string v3, "prefs"

    .line 234
    .line 235
    const-class v4, Ljava/lang/String;

    .line 236
    .line 237
    filled-new-array {v4, v0}, [Ljava/lang/Class;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    invoke-virtual {v2, v3, v0}, Lc01;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    .line 242
    .line 243
    .line 244
    const-string v0, "env"

    .line 245
    .line 246
    filled-new-array {v4, v4}, [Ljava/lang/Class;

    .line 247
    .line 248
    .line 249
    move-result-object v3

    .line 250
    invoke-virtual {v2, v0, v3}, Lc01;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    .line 251
    .line 252
    .line 253
    const-string v0, "args"

    .line 254
    .line 255
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    invoke-virtual {v2, v0, v3}, Lc01;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    .line 260
    .line 261
    .line 262
    new-instance v0, Lbo;

    .line 263
    .line 264
    invoke-direct {v0, v1}, Lbo;-><init>(Lij;)V

    .line 265
    .line 266
    .line 267
    iget-object v1, v0, Lbo;->l:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v1, Lij;

    .line 270
    .line 271
    invoke-virtual {v1, v2}, Lmc;->a(Lc01;)V

    .line 272
    .line 273
    .line 274
    iget-object v1, v0, Lbo;->m:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v1, Lap0;

    .line 277
    .line 278
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 279
    .line 280
    .line 281
    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 282
    .line 283
    iget-object v4, v1, Lap0;->h:Ljava/util/Map;

    .line 284
    .line 285
    if-ne v3, v4, :cond_1

    .line 286
    .line 287
    new-instance v3, Ljava/util/HashMap;

    .line 288
    .line 289
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 290
    .line 291
    .line 292
    iput-object v3, v1, Lap0;->h:Ljava/util/Map;

    .line 293
    .line 294
    :cond_1
    iget-object v3, v2, Lc01;->c:Lww0;

    .line 295
    .line 296
    iget-object v4, v2, Lc01;->a:Ljava/lang/Class;

    .line 297
    .line 298
    if-eqz v3, :cond_2

    .line 299
    .line 300
    iget-object v5, v1, Lap0;->g:Ljava/util/HashMap;

    .line 301
    .line 302
    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object v3

    .line 306
    check-cast v3, Lww0;

    .line 307
    .line 308
    :cond_2
    invoke-virtual {v1}, Lap0;->a()Lzl0;

    .line 309
    .line 310
    .line 311
    move-result-object v3

    .line 312
    iput-object v3, v2, Lc01;->d:Lzl0;

    .line 313
    .line 314
    iget-object v1, v1, Lap0;->h:Ljava/util/Map;

    .line 315
    .line 316
    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    .line 318
    .line 319
    move-result-object v1

    .line 320
    check-cast v1, Lc01;

    .line 321
    .line 322
    new-instance v1, Ljava/io/FileInputStream;

    .line 323
    .line 324
    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 325
    .line 326
    .line 327
    :try_start_0
    invoke-virtual {v0, v1}, Lbo;->b(Ljava/io/FileInputStream;)Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    move-result-object p0

    .line 331
    check-cast p0, Lorg/mozilla/gecko/util/DebugConfig;
    :try_end_0
    .catch Lj61; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    .line 333
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 334
    .line 335
    .line 336
    :catch_0
    return-object p0

    .line 337
    :catchall_0
    move-exception p0

    .line 338
    goto :goto_0

    .line 339
    :catch_1
    move-exception p0

    .line 340
    :try_start_2
    new-instance v0, Lbm;

    .line 341
    .line 342
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object p0

    .line 346
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 350
    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 351
    .line 352
    .line 353
    :catch_2
    throw p0
.end method


# virtual methods
.method public mergeIntoArgs([Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/util/DebugConfig;->args:Ljava/util/List;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-object p1

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v1, "Adding arguments from debug config: "

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lorg/mozilla/gecko/util/DebugConfig;->args:Ljava/util/List;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "GeckoDebugConfig"

    .line 23
    .line 24
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    new-instance v0, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 39
    .line 40
    .line 41
    :cond_1
    iget-object p0, p0, Lorg/mozilla/gecko/util/DebugConfig;->args:Ljava/util/List;

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    new-array p0, p0, [Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    check-cast p0, [Ljava/lang/String;

    .line 57
    .line 58
    return-object p0
.end method

.method public mergeIntoExtras(Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/util/DebugConfig;->env:Ljava/util/Map;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-object p1

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v1, "Adding environment variables from debug config: "

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lorg/mozilla/gecko/util/DebugConfig;->env:Ljava/util/Map;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "GeckoDebugConfig"

    .line 23
    .line 24
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    new-instance p1, Landroid/os/Bundle;

    .line 31
    .line 32
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 33
    .line 34
    .line 35
    :goto_0
    const/4 v0, 0x0

    .line 36
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v2, "env"

    .line 39
    .line 40
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    if-eqz v1, :cond_2

    .line 55
    .line 56
    add-int/lit8 v0, v0, 0x1

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    iget-object p0, p0, Lorg/mozilla/gecko/util/DebugConfig;->env:Ljava/util/Map;

    .line 60
    .line 61
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    if-eqz v1, :cond_3

    .line 74
    .line 75
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    check-cast v1, Ljava/util/Map$Entry;

    .line 80
    .line 81
    invoke-static {v0, v2}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    new-instance v4, Ljava/lang/StringBuilder;

    .line 86
    .line 87
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 88
    .line 89
    .line 90
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    check-cast v5, Ljava/lang/String;

    .line 95
    .line 96
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string v5, "="

    .line 100
    .line 101
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    check-cast v1, Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    invoke-virtual {p1, v3, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    add-int/lit8 v0, v0, 0x1

    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_3
    return-object p1
.end method

.method public mergeIntoPrefs(Ljava/util/Map;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/util/DebugConfig;->prefs:Ljava/util/Map;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-object p1

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v1, "Adding prefs from debug config: "

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lorg/mozilla/gecko/util/DebugConfig;->prefs:Ljava/util/Map;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "GeckoDebugConfig"

    .line 23
    .line 24
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    new-instance v0, Ljava/util/HashMap;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 30
    .line 31
    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    iget-object p0, p0, Lorg/mozilla/gecko/util/DebugConfig;->prefs:Ljava/util/Map;

    .line 38
    .line 39
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 40
    .line 41
    .line 42
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method
