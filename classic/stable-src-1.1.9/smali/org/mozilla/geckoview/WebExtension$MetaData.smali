.class public Lorg/mozilla/geckoview/WebExtension$MetaData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MetaData"
.end annotation


# instance fields
.field public final allowedInPrivateBrowsing:Z

.field public final amoListingUrl:Ljava/lang/String;

.field public final averageRating:D

.field public final baseUrl:Ljava/lang/String;

.field public final blocklistState:I

.field public final creatorName:Ljava/lang/String;

.field public final creatorUrl:Ljava/lang/String;

.field public final description:Ljava/lang/String;

.field public final disabledFlags:I

.field public final downloadUrl:Ljava/lang/String;

.field public final enabled:Z

.field public final fullDescription:Ljava/lang/String;

.field public final grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

.field public final grantedOptionalOrigins:[Ljava/lang/String;

.field public final grantedOptionalPermissions:[Ljava/lang/String;

.field public final homepageUrl:Ljava/lang/String;

.field public final icon:Lorg/mozilla/geckoview/Image;

.field public final incognito:Ljava/lang/String;

.field public final isRecommended:Z

.field public final name:Ljava/lang/String;

.field public final openOptionsPageInTab:Z

.field public final optionalDataCollectionPermissions:[Ljava/lang/String;

.field public final optionalOrigins:[Ljava/lang/String;

.field public final optionalPermissions:[Ljava/lang/String;

.field public final optionsPageUrl:Ljava/lang/String;

.field public final requiredDataCollectionPermissions:[Ljava/lang/String;

.field public final requiredOrigins:[Ljava/lang/String;

.field public final requiredPermissions:[Ljava/lang/String;

.field public final reviewCount:I

.field public final reviewUrl:Ljava/lang/String;

.field public final signedState:I

.field public final temporary:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtension;

.field public final updateDate:Ljava/lang/String;

.field public final version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 404
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 405
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 406
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 407
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 408
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredDataCollectionPermissions:[Ljava/lang/String;

    .line 409
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 410
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 411
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalDataCollectionPermissions:[Ljava/lang/String;

    .line 412
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 413
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 414
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

    .line 415
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 416
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 417
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 418
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 419
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 420
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 421
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    const/4 v0, 0x0

    .line 422
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 423
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 424
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    const/4 v1, -0x1

    .line 425
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 426
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    const/4 v1, 0x1

    .line 427
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 428
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 429
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 430
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 431
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 432
    iput-wide v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 433
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 434
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 435
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 436
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 437
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 438
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string p1, "requiredPermissions"

    .line 7
    .line 8
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 13
    .line 14
    const-string p1, "requiredOrigins"

    .line 15
    .line 16
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 21
    .line 22
    const-string p1, "requiredDataCollectionPermissions"

    .line 23
    .line 24
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredDataCollectionPermissions:[Ljava/lang/String;

    .line 29
    .line 30
    const-string p1, "optionalPermissions"

    .line 31
    .line 32
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 37
    .line 38
    const-string p1, "optionalOrigins"

    .line 39
    .line 40
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 45
    .line 46
    const-string p1, "optionalDataCollectionPermissions"

    .line 47
    .line 48
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalDataCollectionPermissions:[Ljava/lang/String;

    .line 53
    .line 54
    const-string p1, "grantedOptionalPermissions"

    .line 55
    .line 56
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 61
    .line 62
    const-string p1, "grantedOptionalOrigins"

    .line 63
    .line 64
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 69
    .line 70
    const-string p1, "grantedOptionalDataCollectionPermissions"

    .line 71
    .line 72
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

    .line 77
    .line 78
    const-string p1, "description"

    .line 79
    .line 80
    const/4 v0, 0x0

    .line 81
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 86
    .line 87
    const-string p1, "version"

    .line 88
    .line 89
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 94
    .line 95
    const-string p1, "creatorName"

    .line 96
    .line 97
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 102
    .line 103
    const-string p1, "creatorURL"

    .line 104
    .line 105
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 110
    .line 111
    const-string p1, "homepageURL"

    .line 112
    .line 113
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 118
    .line 119
    const-string p1, "name"

    .line 120
    .line 121
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 126
    .line 127
    const-string p1, "optionsPageURL"

    .line 128
    .line 129
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    .line 134
    .line 135
    const-string p1, "openOptionsPageInTab"

    .line 136
    .line 137
    const/4 v1, 0x0

    .line 138
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 139
    .line 140
    .line 141
    move-result p1

    .line 142
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 143
    .line 144
    const-string p1, "isRecommended"

    .line 145
    .line 146
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 151
    .line 152
    const-string p1, "blocklistState"

    .line 153
    .line 154
    invoke-virtual {p2, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 155
    .line 156
    .line 157
    move-result p1

    .line 158
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    .line 159
    .line 160
    const-string p1, "enabled"

    .line 161
    .line 162
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 163
    .line 164
    .line 165
    move-result p1

    .line 166
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 167
    .line 168
    const-string p1, "temporary"

    .line 169
    .line 170
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 171
    .line 172
    .line 173
    move-result p1

    .line 174
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 175
    .line 176
    const-string p1, "baseURL"

    .line 177
    .line 178
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 183
    .line 184
    const-string p1, "privateBrowsingAllowed"

    .line 185
    .line 186
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 187
    .line 188
    .line 189
    move-result p1

    .line 190
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 191
    .line 192
    const-string p1, "fullDescription"

    .line 193
    .line 194
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object p1

    .line 198
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    .line 199
    .line 200
    const-string p1, "averageRating"

    .line 201
    .line 202
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 203
    .line 204
    .line 205
    move-result-wide v2

    .line 206
    iput-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 207
    .line 208
    const-string p1, "reviewCount"

    .line 209
    .line 210
    invoke-virtual {p2, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 211
    .line 212
    .line 213
    move-result p1

    .line 214
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 215
    .line 216
    const-string p1, "reviewURL"

    .line 217
    .line 218
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 223
    .line 224
    const-string p1, "updateDate"

    .line 225
    .line 226
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 231
    .line 232
    const-string p1, "downloadUrl"

    .line 233
    .line 234
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object p1

    .line 238
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 239
    .line 240
    const-string p1, "amoListingURL"

    .line 241
    .line 242
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object p1

    .line 246
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 247
    .line 248
    const-string p1, "incognito"

    .line 249
    .line 250
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    .line 255
    .line 256
    const/4 p1, -0x1

    .line 257
    const-string v2, "signedState"

    .line 258
    .line 259
    invoke-virtual {p2, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 260
    .line 261
    .line 262
    move-result v2

    .line 263
    const/4 v3, 0x4

    .line 264
    const-string v4, "WebExtension"

    .line 265
    .line 266
    if-gt v2, v3, :cond_0

    .line 267
    .line 268
    iput v2, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 269
    .line 270
    goto :goto_0

    .line 271
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string v5, "Unrecognized signed state: "

    .line 274
    .line 275
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 289
    .line 290
    :goto_0
    const-string p1, "disabledFlags"

    .line 291
    .line 292
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 293
    .line 294
    .line 295
    move-result-object p1

    .line 296
    array-length v2, p1

    .line 297
    move v3, v1

    .line 298
    :goto_1
    if-ge v1, v2, :cond_7

    .line 299
    .line 300
    aget-object v5, p1, v1

    .line 301
    .line 302
    const-string v6, "userDisabled"

    .line 303
    .line 304
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 305
    .line 306
    .line 307
    move-result v6

    .line 308
    if-eqz v6, :cond_1

    .line 309
    .line 310
    or-int/lit8 v3, v3, 0x2

    .line 311
    .line 312
    goto :goto_2

    .line 313
    :cond_1
    const-string v6, "blocklistDisabled"

    .line 314
    .line 315
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    move-result v6

    .line 319
    if-eqz v6, :cond_2

    .line 320
    .line 321
    or-int/lit8 v3, v3, 0x4

    .line 322
    .line 323
    goto :goto_2

    .line 324
    :cond_2
    const-string v6, "softBlocklistDisabled"

    .line 325
    .line 326
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 327
    .line 328
    .line 329
    move-result v6

    .line 330
    if-eqz v6, :cond_3

    .line 331
    .line 332
    or-int/lit8 v3, v3, 0x40

    .line 333
    .line 334
    goto :goto_2

    .line 335
    :cond_3
    const-string v6, "appDisabled"

    .line 336
    .line 337
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 338
    .line 339
    .line 340
    move-result v6

    .line 341
    if-eqz v6, :cond_4

    .line 342
    .line 343
    or-int/lit8 v3, v3, 0x8

    .line 344
    .line 345
    goto :goto_2

    .line 346
    :cond_4
    const-string v6, "signatureDisabled"

    .line 347
    .line 348
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 349
    .line 350
    .line 351
    move-result v6

    .line 352
    if-eqz v6, :cond_5

    .line 353
    .line 354
    or-int/lit8 v3, v3, 0x10

    .line 355
    .line 356
    goto :goto_2

    .line 357
    :cond_5
    const-string v6, "appVersionDisabled"

    .line 358
    .line 359
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 360
    .line 361
    .line 362
    move-result v6

    .line 363
    if-eqz v6, :cond_6

    .line 364
    .line 365
    or-int/lit8 v3, v3, 0x20

    .line 366
    .line 367
    goto :goto_2

    .line 368
    :cond_6
    const-string v6, "Unrecognized disabledFlag state: "

    .line 369
    .line 370
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v5

    .line 374
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    .line 376
    .line 377
    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 378
    .line 379
    goto :goto_1

    .line 380
    :cond_7
    iput v3, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    .line 381
    .line 382
    const-string p1, "icons"

    .line 383
    .line 384
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 385
    .line 386
    .line 387
    move-result v1

    .line 388
    if-eqz v1, :cond_8

    .line 389
    .line 390
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 391
    .line 392
    .line 393
    move-result-object p1

    .line 394
    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 399
    .line 400
    return-void

    .line 401
    :cond_8
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 402
    .line 403
    return-void
.end method
