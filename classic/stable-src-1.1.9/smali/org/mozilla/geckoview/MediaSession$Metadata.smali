.class public Lorg/mozilla/geckoview/MediaSession$Metadata;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Metadata"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    }
.end annotation


# instance fields
.field public final album:Ljava/lang/String;

.field public final artist:Ljava/lang/String;

.field public final artwork:Lorg/mozilla/geckoview/Image;

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/Image;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artwork:Lorg/mozilla/geckoview/Image;

    .line 11
    .line 12
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$Metadata;
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const-string v0, "artwork"

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    new-instance v3, Lk40;

    .line 10
    .line 11
    invoke-direct {v3}, Lk40;-><init>()V

    .line 12
    .line 13
    .line 14
    array-length v4, v2

    .line 15
    const/4 v6, 0x0

    .line 16
    :goto_0
    const/4 v7, 0x0

    .line 17
    iget-object v8, v3, Lk40;->b:Ljava/util/ArrayList;

    .line 18
    .line 19
    if-ge v6, v4, :cond_8

    .line 20
    .line 21
    aget-object v0, v2, v6

    .line 22
    .line 23
    new-instance v9, Lm40;

    .line 24
    .line 25
    const-string v10, "src"

    .line 26
    .line 27
    invoke-virtual {v0, v10, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v10

    .line 31
    const-string v11, "type"

    .line 32
    .line 33
    invoke-virtual {v0, v11, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v11

    .line 37
    const-string v12, "sizes"

    .line 38
    .line 39
    invoke-virtual {v0, v12, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v12

    .line 43
    if-eqz v12, :cond_0

    .line 44
    .line 45
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    if-eqz v0, :cond_1

    .line 50
    .line 51
    :cond_0
    move-object/from16 v17, v2

    .line 52
    .line 53
    goto/16 :goto_4

    .line 54
    .line 55
    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 56
    .line 57
    invoke-virtual {v12, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    const-string v13, " "

    .line 62
    .line 63
    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v13

    .line 67
    new-instance v14, Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .line 71
    .line 72
    array-length v15, v13

    .line 73
    const/4 v7, 0x0

    .line 74
    :goto_1
    if-ge v7, v15, :cond_4

    .line 75
    .line 76
    aget-object v0, v13, v7

    .line 77
    .line 78
    const-string v5, "any"

    .line 79
    .line 80
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v5

    .line 84
    if-eqz v5, :cond_2

    .line 85
    .line 86
    new-instance v0, Ll40;

    .line 87
    .line 88
    const/4 v5, 0x0

    .line 89
    invoke-direct {v0, v5}, Ll40;-><init>(I)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    :goto_2
    move-object/from16 v17, v2

    .line 96
    .line 97
    goto :goto_3

    .line 98
    :cond_2
    const/16 v16, 0x0

    .line 99
    .line 100
    const-string v5, "x"

    .line 101
    .line 102
    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    array-length v5, v0

    .line 107
    move-object/from16 v17, v0

    .line 108
    .line 109
    const/4 v0, 0x2

    .line 110
    if-eq v5, v0, :cond_3

    .line 111
    .line 112
    goto :goto_2

    .line 113
    :cond_3
    :try_start_0
    new-instance v0, Ll40;

    .line 114
    .line 115
    aget-object v5, v17, v16

    .line 116
    .line 117
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 118
    .line 119
    .line 120
    move-result-object v5

    .line 121
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    const/16 v18, 0x1

    .line 126
    .line 127
    aget-object v17, v17, v18

    .line 128
    .line 129
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 130
    .line 131
    .line 132
    move-result-object v17

    .line 133
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    invoke-direct {v0, v5}, Ll40;-><init>(I)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    .line 141
    .line 142
    goto :goto_2

    .line 143
    :catch_0
    move-exception v0

    .line 144
    const-string v5, "ImageResource"

    .line 145
    .line 146
    move-object/from16 v17, v2

    .line 147
    .line 148
    const-string v2, "Invalid image resource size"

    .line 149
    .line 150
    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    .line 152
    .line 153
    :goto_3
    add-int/lit8 v7, v7, 0x1

    .line 154
    .line 155
    move-object/from16 v2, v17

    .line 156
    .line 157
    goto :goto_1

    .line 158
    :cond_4
    move-object/from16 v17, v2

    .line 159
    .line 160
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    .line 161
    .line 162
    .line 163
    move-result v0

    .line 164
    if-eqz v0, :cond_5

    .line 165
    .line 166
    :goto_4
    const/4 v7, 0x0

    .line 167
    goto :goto_5

    .line 168
    :cond_5
    const/4 v5, 0x0

    .line 169
    new-array v0, v5, [Ll40;

    .line 170
    .line 171
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    move-object v7, v0

    .line 176
    check-cast v7, [Ll40;

    .line 177
    .line 178
    :goto_5
    invoke-direct {v9, v10, v11, v7}, Lm40;-><init>(Ljava/lang/String;Ljava/lang/String;[Ll40;)V

    .line 179
    .line 180
    .line 181
    iget-object v0, v3, Lk40;->a:Ljava/util/ArrayList;

    .line 182
    .line 183
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 184
    .line 185
    .line 186
    move-result v2

    .line 187
    iget-object v5, v9, Lm40;->c:[Ll40;

    .line 188
    .line 189
    if-nez v5, :cond_6

    .line 190
    .line 191
    new-instance v5, Lj40;

    .line 192
    .line 193
    const/4 v7, 0x0

    .line 194
    invoke-direct {v5, v7, v2}, Lj40;-><init>(II)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    goto :goto_7

    .line 201
    :cond_6
    const/4 v7, 0x0

    .line 202
    array-length v10, v5

    .line 203
    move v11, v7

    .line 204
    :goto_6
    if-ge v11, v10, :cond_7

    .line 205
    .line 206
    aget-object v12, v5, v11

    .line 207
    .line 208
    new-instance v13, Lj40;

    .line 209
    .line 210
    iget v12, v12, Ll40;->a:I

    .line 211
    .line 212
    invoke-direct {v13, v12, v2}, Lj40;-><init>(II)V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    add-int/lit8 v11, v11, 0x1

    .line 219
    .line 220
    goto :goto_6

    .line 221
    :cond_7
    :goto_7
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    add-int/lit8 v6, v6, 0x1

    .line 225
    .line 226
    move-object/from16 v2, v17

    .line 227
    .line 228
    goto/16 :goto_0

    .line 229
    .line 230
    :cond_8
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$Metadata;

    .line 231
    .line 232
    const-string v2, "title"

    .line 233
    .line 234
    const/4 v4, 0x0

    .line 235
    invoke-virtual {v1, v2, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    const-string v5, "artist"

    .line 240
    .line 241
    invoke-virtual {v1, v5, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v5

    .line 245
    const-string v6, "album"

    .line 246
    .line 247
    invoke-virtual {v1, v6, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    new-instance v4, Lorg/mozilla/geckoview/Image;

    .line 252
    .line 253
    new-instance v6, Lh8;

    .line 254
    .line 255
    const/16 v7, 0xc

    .line 256
    .line 257
    invoke-direct {v6, v7}, Lh8;-><init>(I)V

    .line 258
    .line 259
    .line 260
    invoke-static {v8, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 261
    .line 262
    .line 263
    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/Image;-><init>(Lk40;)V

    .line 264
    .line 265
    .line 266
    invoke-direct {v0, v2, v5, v1, v4}, Lorg/mozilla/geckoview/MediaSession$Metadata;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/Image;)V

    .line 267
    .line 268
    .line 269
    return-object v0
.end method


# virtual methods
.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "title"

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "artist"

    .line 15
    .line 16
    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v1, "album"

    .line 22
    .line 23
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    .line 24
    .line 25
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Metadata {title="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", artist="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", album="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", artwork="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artwork:Lorg/mozilla/geckoview/Image;

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string p0, "}"

    .line 44
    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method
