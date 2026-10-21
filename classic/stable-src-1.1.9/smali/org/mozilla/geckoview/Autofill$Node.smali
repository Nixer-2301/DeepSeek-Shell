.class public final Lorg/mozilla/geckoview/Autofill$Node;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field private final mAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChildren:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private final mDatalist:[Ljava/lang/String;

.field private final mDimens:Landroid/graphics/Rect;

.field private final mDomain:Ljava/lang/String;

.field private final mEnabled:Z

.field private final mFocusable:Z

.field private final mHint:I

.field private final mInputType:I

.field private final mParent:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mScreenRect:Landroid/graphics/Rect;

.field private final mSessionId:Ljava/lang/String;

.field private final mTag:Ljava/lang/String;

.field private final mUuid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 2

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 271
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 272
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 273
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 274
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 275
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 276
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 277
    new-instance p1, Ld7;

    const/4 p2, 0x0

    .line 278
    invoke-direct {p1, p2}, Lvs0;-><init>(I)V

    .line 279
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 280
    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 281
    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    const/4 p1, -0x1

    .line 282
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 283
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 284
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 285
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 286
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 287
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    .line 269
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 12

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "bounds"

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    move-object/from16 v6, p5

    .line 11
    .line 12
    iput-object v6, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 13
    .line 14
    const-string v1, "uuid"

    .line 15
    .line 16
    const/4 v7, 0x0

    .line 17
    invoke-virtual {p1, v1, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 22
    .line 23
    const-string v1, "origin"

    .line 24
    .line 25
    const-string v8, ""

    .line 26
    .line 27
    invoke-virtual {p1, v1, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 32
    .line 33
    new-instance v1, Landroid/graphics/Rect;

    .line 34
    .line 35
    const/4 v9, 0x0

    .line 36
    const-string v2, "left"

    .line 37
    .line 38
    invoke-virtual {v0, v9, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    const-string v3, "top"

    .line 43
    .line 44
    invoke-virtual {v0, v9, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    const-string v4, "right"

    .line 49
    .line 50
    invoke-virtual {v0, v9, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    const-string v5, "bottom"

    .line 55
    .line 56
    invoke-virtual {v0, v9, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_0

    .line 68
    .line 69
    move-object/from16 v5, p4

    .line 70
    .line 71
    iput-object v5, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_0
    move-object/from16 v5, p4

    .line 75
    .line 76
    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 77
    .line 78
    :goto_0
    new-instance v0, Landroid/graphics/Rect;

    .line 79
    .line 80
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 81
    .line 82
    .line 83
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 84
    .line 85
    iput-object p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 86
    .line 87
    if-eqz p2, :cond_1

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_1
    move-object p2, p0

    .line 91
    :goto_1
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 92
    .line 93
    const-string p2, "children"

    .line 94
    .line 95
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    new-instance v0, Ljava/util/HashMap;

    .line 100
    .line 101
    if-eqz p2, :cond_2

    .line 102
    .line 103
    array-length v1, p2

    .line 104
    goto :goto_2

    .line 105
    :cond_2
    move v1, v9

    .line 106
    :goto_2
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 107
    .line 108
    .line 109
    if-eqz p2, :cond_3

    .line 110
    .line 111
    array-length v10, p2

    .line 112
    move v11, v9

    .line 113
    :goto_3
    if-ge v11, v10, :cond_3

    .line 114
    .line 115
    aget-object v2, p2, v11

    .line 116
    .line 117
    new-instance v1, Lorg/mozilla/geckoview/Autofill$Node;

    .line 118
    .line 119
    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 120
    .line 121
    move-object v4, p0

    .line 122
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    add-int/lit8 v11, v11, 0x1

    .line 133
    .line 134
    move-object/from16 v5, p4

    .line 135
    .line 136
    move-object/from16 v6, p5

    .line 137
    .line 138
    goto :goto_3

    .line 139
    :cond_3
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 140
    .line 141
    const-string p2, "tag"

    .line 142
    .line 143
    invoke-virtual {p1, p2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 148
    .line 149
    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p2

    .line 153
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 154
    .line 155
    const-string p2, "attributes"

    .line 156
    .line 157
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 158
    .line 159
    .line 160
    move-result-object p2

    .line 161
    new-instance v0, Ljava/util/HashMap;

    .line 162
    .line 163
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-virtual {p2}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    array-length v2, v1

    .line 171
    move v3, v9

    .line 172
    :goto_4
    if-ge v3, v2, :cond_4

    .line 173
    .line 174
    aget-object v5, v1, v3

    .line 175
    .line 176
    iget-object v6, p2, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 177
    .line 178
    invoke-virtual {v6, v5}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v6

    .line 182
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v6

    .line 186
    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    add-int/lit8 v3, v3, 0x1

    .line 190
    .line 191
    goto :goto_4

    .line 192
    :cond_4
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 193
    .line 194
    iget-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 195
    .line 196
    const-string v0, "editable"

    .line 197
    .line 198
    invoke-virtual {p1, v0, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 199
    .line 200
    .line 201
    move-result v0

    .line 202
    const-string v1, "disabled"

    .line 203
    .line 204
    invoke-virtual {p1, v1, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 205
    .line 206
    .line 207
    move-result v1

    .line 208
    invoke-direct {p0, p2, v0, v1}, Lorg/mozilla/geckoview/Autofill$Node;->enabledFromBundle(Ljava/lang/String;ZZ)Z

    .line 209
    .line 210
    .line 211
    move-result p2

    .line 212
    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 213
    .line 214
    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 215
    .line 216
    const-string v0, "type"

    .line 217
    .line 218
    const-string v1, "text"

    .line 219
    .line 220
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 225
    .line 226
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    const-string v2, "autofillhint"

    .line 231
    .line 232
    invoke-virtual {p1, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v2

    .line 236
    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/Autofill$Node;->typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .line 242
    .line 243
    move-result v2

    .line 244
    iput v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 245
    .line 246
    invoke-direct {p0, v0, v1, p2}, Lorg/mozilla/geckoview/Autofill$Node;->hintFromBundle(Ljava/lang/String;Ljava/lang/String;Z)I

    .line 247
    .line 248
    .line 249
    move-result p2

    .line 250
    iput p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 251
    .line 252
    const-string p2, "datalist"

    .line 253
    .line 254
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object p1

    .line 258
    if-eqz p1, :cond_5

    .line 259
    .line 260
    array-length p2, p1

    .line 261
    if-lez p2, :cond_5

    .line 262
    .line 263
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 264
    .line 265
    return-void

    .line 266
    :cond_5
    iput-object v7, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 267
    .line 268
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method private enabledFromBundle(Ljava/lang/String;ZZ)Z
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string p0, "textarea"

    .line 5
    .line 6
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    if-nez p0, :cond_2

    .line 11
    .line 12
    const-string p0, "input"

    .line 13
    .line 14
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    const/4 p1, 0x0

    .line 19
    if-nez p0, :cond_0

    .line 20
    .line 21
    return p1

    .line 22
    :cond_0
    if-nez p2, :cond_1

    .line 23
    .line 24
    return p1

    .line 25
    :cond_1
    xor-int/lit8 p0, p3, 0x1

    .line 26
    .line 27
    return p0

    .line 28
    :cond_2
    xor-int/lit8 p0, p3, 0x1

    .line 29
    .line 30
    return p0
.end method

.method private hintFromBundle(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 2

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    const-string p0, "username"

    .line 4
    .line 5
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x3

    .line 12
    return p0

    .line 13
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    const/4 p2, 0x2

    .line 21
    const/4 p3, 0x1

    .line 22
    const/4 v0, 0x0

    .line 23
    const/4 v1, -0x1

    .line 24
    sparse-switch p0, :sswitch_data_0

    .line 25
    .line 26
    .line 27
    :goto_0
    move p0, v1

    .line 28
    goto :goto_1

    .line 29
    :sswitch_0
    const-string p0, "password"

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-nez p0, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    move p0, p2

    .line 39
    goto :goto_1

    .line 40
    :sswitch_1
    const-string p0, "email"

    .line 41
    .line 42
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-nez p0, :cond_2

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    move p0, p3

    .line 50
    goto :goto_1

    .line 51
    :sswitch_2
    const-string p0, "url"

    .line 52
    .line 53
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    if-nez p0, :cond_3

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_3
    move p0, v0

    .line 61
    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 62
    .line 63
    .line 64
    return v1

    .line 65
    :pswitch_0
    return p3

    .line 66
    :pswitch_1
    return v0

    .line 67
    :pswitch_2
    return p2

    .line 68
    nop

    .line 69
    :sswitch_data_0
    .sparse-switch
        0x1c56f -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method private typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    const/4 v0, 0x2

    .line 9
    const/4 v1, 0x1

    .line 10
    const/4 v2, 0x0

    .line 11
    const/4 v3, -0x1

    .line 12
    sparse-switch p0, :sswitch_data_0

    .line 13
    .line 14
    .line 15
    :goto_0
    move p0, v3

    .line 16
    goto :goto_1

    .line 17
    :sswitch_0
    const-string p0, "password"

    .line 18
    .line 19
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-nez p0, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 p0, 0x5

    .line 27
    goto :goto_1

    .line 28
    :sswitch_1
    const-string p0, "email"

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-nez p0, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const/4 p0, 0x4

    .line 38
    goto :goto_1

    .line 39
    :sswitch_2
    const-string p0, "text"

    .line 40
    .line 41
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    if-nez p0, :cond_2

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    const/4 p0, 0x3

    .line 49
    goto :goto_1

    .line 50
    :sswitch_3
    const-string p0, "url"

    .line 51
    .line 52
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    if-nez p0, :cond_3

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_3
    move p0, v0

    .line 60
    goto :goto_1

    .line 61
    :sswitch_4
    const-string p0, "tel"

    .line 62
    .line 63
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p0

    .line 67
    if-nez p0, :cond_4

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_4
    move p0, v1

    .line 71
    goto :goto_1

    .line 72
    :sswitch_5
    const-string p0, "number"

    .line 73
    .line 74
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    if-nez p0, :cond_5

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_5
    move p0, v2

    .line 82
    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 83
    .line 84
    .line 85
    goto :goto_2

    .line 86
    :pswitch_0
    const-string p0, "username"

    .line 87
    .line 88
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result p0

    .line 92
    if-eqz p0, :cond_6

    .line 93
    .line 94
    return v2

    .line 95
    :cond_6
    :goto_2
    return v3

    .line 96
    :pswitch_1
    return v2

    .line 97
    :pswitch_2
    return v0

    .line 98
    :pswitch_3
    return v1

    .line 99
    :sswitch_data_0
    .sparse-switch
        -0x3da724b7 -> :sswitch_5
        0x1c01b -> :sswitch_4
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method public getChildren()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getDatalist()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getDimensions()Landroid/graphics/Rect;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 2
    .line 3
    return-object p0
.end method

.method public getDomain()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 2
    .line 3
    return p0
.end method

.method public getFocusable()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 2
    .line 3
    return p0
.end method

.method public getHint()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 2
    .line 3
    return p0
.end method

.method public getInputType()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 2
    .line 3
    return p0
.end method

.method public getParent()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    return-object p0
.end method

.method public getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    return-object p0
.end method

.method public getScreenRect()Landroid/graphics/Rect;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public setScreenRect(Landroid/graphics/RectF;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Node {uuid="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", sessionId="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", parent="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    if-eqz v1, :cond_0

    .line 32
    .line 33
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    goto :goto_0

    .line 38
    :cond_0
    move-object v1, v2

    .line 39
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string v1, ", root="

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 48
    .line 49
    if-eqz v1, :cond_1

    .line 50
    .line 51
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    const-string v1, ", dims="

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    const-string v1, ", screenRect="

    .line 75
    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string v1, ", children=["

    .line 91
    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 96
    .line 97
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    if-eqz v2, :cond_2

    .line 110
    .line 111
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    check-cast v2, Lorg/mozilla/geckoview/Autofill$Node;

    .line 116
    .line 117
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const-string v2, ", "

    .line 125
    .line 126
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_2
    const-string v1, "], attrs="

    .line 131
    .line 132
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 136
    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    const-string v1, ", enabled="

    .line 141
    .line 142
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    iget-boolean v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 146
    .line 147
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    const-string v1, ", focusable="

    .line 151
    .line 152
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    iget-boolean v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 156
    .line 157
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    const-string v1, ", hint="

    .line 161
    .line 162
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    iget v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 166
    .line 167
    invoke-static {v1}, Lorg/mozilla/geckoview/Autofill$Hint;->toString(I)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    .line 173
    .line 174
    const-string v1, ", type="

    .line 175
    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    iget v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 180
    .line 181
    invoke-static {v1}, Lorg/mozilla/geckoview/Autofill$InputType;->toString(I)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    const-string v1, ", tag="

    .line 189
    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 194
    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    const-string v1, ", domain="

    .line 199
    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 204
    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 209
    .line 210
    if-eqz v1, :cond_4

    .line 211
    .line 212
    const-string v1, ", datalist=["

    .line 213
    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 218
    .line 219
    array-length v1, p0

    .line 220
    const/4 v2, 0x0

    .line 221
    :goto_2
    if-ge v2, v1, :cond_3

    .line 222
    .line 223
    aget-object v3, p0, v2

    .line 224
    .line 225
    const-string v4, "\""

    .line 226
    .line 227
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    const-string v3, "\", "

    .line 234
    .line 235
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    add-int/lit8 v2, v2, 0x1

    .line 239
    .line 240
    goto :goto_2

    .line 241
    :cond_3
    const-string p0, "]"

    .line 242
    .line 243
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    :cond_4
    const-string p0, "}"

    .line 247
    .line 248
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    .line 250
    .line 251
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object p0

    .line 255
    return-object p0
.end method
