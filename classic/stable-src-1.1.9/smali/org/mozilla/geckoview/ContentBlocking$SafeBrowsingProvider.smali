.class public Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SafeBrowsingProvider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROOT:Ljava/lang/String; = "browser.safebrowsing.provider."


# instance fields
.field final mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field final mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 273
    invoke-direct {p0, p1, v0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 4

    .line 1
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 2
    .line 3
    .line 4
    const/4 p2, 0x0

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    if-eqz p3, :cond_2

    .line 11
    .line 12
    iget-object p1, p3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 15
    .line 16
    :goto_0
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string v1, "browser.safebrowsing.provider."

    .line 21
    .line 22
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 26
    .line 27
    const-string v3, ".pver"

    .line 28
    .line 29
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 37
    .line 38
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 39
    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 46
    .line 47
    const-string v3, ".lists"

    .line 48
    .line 49
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 57
    .line 58
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 59
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 66
    .line 67
    const-string v3, ".updateURL"

    .line 68
    .line 69
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 77
    .line 78
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 79
    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    .line 81
    .line 82
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 86
    .line 87
    const-string v3, ".gethashURL"

    .line 88
    .line 89
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 97
    .line 98
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 99
    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    .line 101
    .line 102
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 106
    .line 107
    const-string v3, ".reportURL"

    .line 108
    .line 109
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 117
    .line 118
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 119
    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 126
    .line 127
    const-string v3, ".reportPhishMistakeURL"

    .line 128
    .line 129
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 137
    .line 138
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 139
    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 146
    .line 147
    const-string v3, ".reportMalwareMistakeURL"

    .line 148
    .line 149
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 157
    .line 158
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 159
    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    .line 161
    .line 162
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 166
    .line 167
    const-string v3, ".advisoryURL"

    .line 168
    .line 169
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 177
    .line 178
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 179
    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    .line 181
    .line 182
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 186
    .line 187
    const-string v3, ".advisoryName"

    .line 188
    .line 189
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 194
    .line 195
    .line 196
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 197
    .line 198
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 199
    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    .line 201
    .line 202
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 206
    .line 207
    const-string v3, ".dataSharingURL"

    .line 208
    .line 209
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 217
    .line 218
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 219
    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    .line 221
    .line 222
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 226
    .line 227
    const-string v3, ".dataSharing.enabled"

    .line 228
    .line 229
    invoke-static {v0, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 234
    .line 235
    invoke-direct {p1, p0, v0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 236
    .line 237
    .line 238
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 239
    .line 240
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 241
    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    .line 243
    .line 244
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 248
    .line 249
    const-string v2, ".enabled"

    .line 250
    .line 251
    invoke-static {v0, v1, v2}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-direct {p1, p0, v0, p2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 256
    .line 257
    .line 258
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 259
    .line 260
    if-eqz p3, :cond_1

    .line 261
    .line 262
    invoke-virtual {p0, p3}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 263
    .line 264
    .line 265
    :cond_1
    return-void

    .line 266
    :cond_2
    const-string p0, "Either name or source must be non-null"

    .line 267
    .line 268
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    throw p2
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    const/4 v0, 0x0

    .line 274
    invoke-direct {p0, v0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    const/4 v0, 0x0

    .line 272
    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method

.method public static from(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;I)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public static withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 2

    .line 1
    const-string v0, "mozilla"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Ljava/lang/String;I)V

    .line 13
    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    const-string p0, "The \'mozilla\' name is reserved for internal use."

    .line 17
    .line 18
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method


# virtual methods
.method public getAdvisoryName()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getAdvisoryUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getDataSharingEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Boolean;

    .line 8
    .line 9
    return-object p0
.end method

.method public getDataSharingUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Boolean;

    .line 8
    .line 9
    return-object p0
.end method

.method public getGetHashUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getLists()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->c(Ljava/lang/String;)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getReportMalwareMistakeUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getReportPhishingMistakeUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getReportUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getUpdateUrl()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public getVersion()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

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

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/RuntimeSettings;->writeToParcel(Landroid/os/Parcel;I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
