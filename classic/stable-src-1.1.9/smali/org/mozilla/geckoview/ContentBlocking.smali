.class public Lorg/mozilla/geckoview/ContentBlocking;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$AntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$CookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$BounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCBounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$Delegate;,
        Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$CBSafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$CBAntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$Settings;
    }
.end annotation


# static fields
.field private static final AD:Ljava/lang/String; = "ads-track-digest256"

.field private static final ANALYTIC:Ljava/lang/String; = "analytics-track-digest256"

.field private static final CONTENT:Ljava/lang/String; = "content-track-digest256"

.field private static final CRYPTOMINING:Ljava/lang/String; = "base-cryptomining-track-digest256"

.field private static final EMAIL:Ljava/lang/String; = "base-email-track-digest256"

.field private static final FINGERPRINTING:Ljava/lang/String; = "base-fingerprinting-track-digest256"

.field public static final GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field private static final HARMFULADDON:Ljava/lang/String; = "harmful-addon-block-digest256"

.field private static final SOCIAL:Ljava/lang/String; = "social-track-digest256"

.field private static final STATE_COOKIES_BLOCKED_ALL:J = 0x40000000L

.field private static final STATE_COOKIES_BLOCKED_FOREIGN:J = 0x80L

.field private static final STATE_COOKIES_BLOCKED_SOCIALTRACKER:J = 0x1000000L

.field private static final STATE_COOKIES_BLOCKED_TRACKER:J = 0x20000000L

.field private static final STATE_COOKIES_LOADED:J = 0x8000L

.field private static final STATE_COOKIES_LOADED_SOCIALTRACKER:J = 0x80000L

.field private static final STATE_COOKIES_LOADED_TRACKER:J = 0x40000L

.field private static final STP:Ljava/lang/String; = "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

.field private static final TEST:Ljava/lang/String; = "moztest-track-simple"


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 1
    const-string v0, "google"

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "2.2"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v5, "goog-malware-shavar"

    .line 14
    .line 15
    const-string v6, "goog-unwanted-shavar"

    .line 16
    .line 17
    const-string v1, "goog-badbinurl-shavar"

    .line 18
    .line 19
    const-string v2, "goog-downloadwhite-digest256"

    .line 20
    .line 21
    const-string v3, "goog-phish-shavar"

    .line 22
    .line 23
    const-string v4, "googpub-phish-shavar"

    .line 24
    .line 25
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-string v1, "https://safebrowsing.google.com/safebrowsing/downloads?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2&key=%GOOGLE_SAFEBROWSING_API_KEY%"

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    const-string v1, "https://safebrowsing.google.com/safebrowsing/gethash?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2"

    .line 40
    .line 41
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    const-string v1, "https://safebrowsing.google.com/safebrowsing/diagnostic?site="

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const-string v2, "https://%LOCALE%.phish-error.mozilla.com/?url="

    .line 52
    .line 53
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    const-string v3, "https://%LOCALE%.malware-error.mozilla.com/?url="

    .line 58
    .line 59
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    const-string v4, "https://developers.google.com/safe-browsing/v4/advisory"

    .line 64
    .line 65
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    const-string v5, "Google Safe Browsing"

    .line 70
    .line 71
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 80
    .line 81
    const-string v0, "google4"

    .line 82
    .line 83
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    const-string v6, "4"

    .line 88
    .line 89
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    const-string v11, "goog-unwanted-proto"

    .line 94
    .line 95
    const-string v12, "goog-harmful-proto"

    .line 96
    .line 97
    const-string v6, "goog-badbinurl-proto"

    .line 98
    .line 99
    const-string v7, "goog-downloadwhite-proto"

    .line 100
    .line 101
    const-string v8, "goog-phish-proto"

    .line 102
    .line 103
    const-string v9, "googpub-phish-proto"

    .line 104
    .line 105
    const-string v10, "goog-malware-proto"

    .line 106
    .line 107
    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v6

    .line 111
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    const-string v6, "https://safebrowsing.googleapis.com/v4/threatListUpdates:fetch?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    .line 116
    .line 117
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    const-string v6, "https://safebrowsing.googleapis.com/v4/fullHashes:find?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    .line 122
    .line 123
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    const-string v6, "https://safebrowsing.googleapis.com/v4/threatHits?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    .line 148
    .line 149
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    const/4 v6, 0x0

    .line 154
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 163
    .line 164
    const-string v0, "google5"

    .line 165
    .line 166
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    const-string v12, "goog-harmful-proto"

    .line 171
    .line 172
    const-string v13, "goog-globalcache-proto"

    .line 173
    .line 174
    const-string v6, "goog-badbinurl-proto"

    .line 175
    .line 176
    const-string v7, "goog-downloadwhite-proto"

    .line 177
    .line 178
    const-string v8, "goog-phish-proto"

    .line 179
    .line 180
    const-string v9, "googpub-phish-proto"

    .line 181
    .line 182
    const-string v10, "goog-malware-proto"

    .line 183
    .line 184
    const-string v11, "goog-unwanted-proto"

    .line 185
    .line 186
    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    const-string v6, "https://safebrowsing.googleapis.com/v5/hashLists:batchGet?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    .line 195
    .line 196
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    const-string v6, "https://safebrowsing.googleapis.com/v5/hashes:search?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    .line 201
    .line 202
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    const/4 v1, 0x1

    .line 227
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 236
    .line 237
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

.method public static bridge synthetic a([Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->listsToPref([Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static atListToAtCat(Ljava/lang/String;)I
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    const-string v1, "moztest-track-simple"

    .line 6
    .line 7
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, -0x1

    .line 12
    if-eq v1, v2, :cond_1

    .line 13
    .line 14
    const/16 v0, 0x20

    .line 15
    .line 16
    :cond_1
    const-string v1, "ads-track-digest256"

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eq v1, v2, :cond_2

    .line 23
    .line 24
    or-int/lit8 v0, v0, 0x2

    .line 25
    .line 26
    :cond_2
    const-string v1, "analytics-track-digest256"

    .line 27
    .line 28
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eq v1, v2, :cond_3

    .line 33
    .line 34
    or-int/lit8 v0, v0, 0x4

    .line 35
    .line 36
    :cond_3
    const-string v1, "social-track-digest256"

    .line 37
    .line 38
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-eq v1, v2, :cond_4

    .line 43
    .line 44
    or-int/lit8 v0, v0, 0x8

    .line 45
    .line 46
    :cond_4
    const-string v1, "content-track-digest256"

    .line 47
    .line 48
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    if-eq p0, v2, :cond_5

    .line 53
    .line 54
    or-int/lit8 p0, v0, 0x10

    .line 55
    .line 56
    return p0

    .line 57
    :cond_5
    return v0
.end method

.method public static bridge synthetic b(I)I
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->mapToBounceTrackingProtectionMode(I)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static bridge synthetic c(Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->prefToLists(Ljava/lang/String;)[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static catToAtPref(I)Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    and-int/lit8 v1, p0, 0x20

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    const-string v1, "moztest-track-simple,"

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    :cond_0
    and-int/lit8 v1, p0, 0x2

    .line 16
    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    const-string v1, "ads-track-digest256,"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    :cond_1
    and-int/lit8 v1, p0, 0x4

    .line 25
    .line 26
    if-eqz v1, :cond_2

    .line 27
    .line 28
    const-string v1, "analytics-track-digest256,"

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    :cond_2
    and-int/lit8 v1, p0, 0x8

    .line 34
    .line 35
    if-eqz v1, :cond_3

    .line 36
    .line 37
    const-string v1, "social-track-digest256,"

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    :cond_3
    and-int/lit8 p0, p0, 0x10

    .line 43
    .line 44
    if-eqz p0, :cond_4

    .line 45
    .line 46
    const-string p0, "content-track-digest256,"

    .line 47
    .line 48
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    if-nez p0, :cond_5

    .line 56
    .line 57
    const-string p0, ""

    .line 58
    .line 59
    return-object p0

    .line 60
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    add-int/lit8 p0, p0, -0x1

    .line 65
    .line 66
    const/4 v1, 0x0

    .line 67
    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    return-object p0
.end method

.method public static catToCmListPref(I)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    and-int/lit8 p0, p0, 0x40

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    const-string p0, "base-cryptomining-track-digest256"

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method

.method public static catToCmPref(I)Z
    .locals 0

    .line 1
    and-int/lit8 p0, p0, 0x40

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToEtbPref(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x200

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToFpListPref(I)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    and-int/lit16 p0, p0, 0x80

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    const-string p0, "base-fingerprinting-track-digest256"

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method

.method public static catToFpPref(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x80

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToPref(IILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    and-int/2addr p0, p1

    .line 2
    if-eqz p0, :cond_0

    .line 3
    .line 4
    return-object p2

    .line 5
    :cond_0
    const-string p0, ""

    .line 6
    .line 7
    return-object p0
.end method

.method public static catToSbHarmfulAddon(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x4000

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToSbMalware(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x1c00

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToSbPhishing(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x2000

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static catToStPref(I)Z
    .locals 0

    .line 1
    and-int/lit16 p0, p0, 0x100

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static cmListToAtCat(Ljava/lang/String;)I
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string v0, "base-cryptomining-track-digest256"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v0, -0x1

    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 p0, 0x40

    .line 14
    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public static errorToSbCat(J)I
    .locals 2

    .line 1
    const-wide v0, 0x805d001fL

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    cmp-long v0, p0, v0

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/16 p0, 0x2000

    .line 11
    .line 12
    return p0

    .line 13
    :cond_0
    const-wide v0, 0x805d001eL

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v0, p0, v0

    .line 19
    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    const/16 p0, 0x400

    .line 23
    .line 24
    return p0

    .line 25
    :cond_1
    const-wide/32 v0, -0x7fa2ffd2

    .line 26
    .line 27
    .line 28
    cmp-long v0, p0, v0

    .line 29
    .line 30
    if-nez v0, :cond_2

    .line 31
    .line 32
    const/16 p0, 0x4000

    .line 33
    .line 34
    return p0

    .line 35
    :cond_2
    const-wide v0, 0x805d0023L

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    cmp-long v0, p0, v0

    .line 41
    .line 42
    if-nez v0, :cond_3

    .line 43
    .line 44
    const/16 p0, 0x800

    .line 45
    .line 46
    return p0

    .line 47
    :cond_3
    const-wide v0, 0x805d0026L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    cmp-long p0, p0, v0

    .line 53
    .line 54
    if-nez p0, :cond_4

    .line 55
    .line 56
    const/16 p0, 0x1000

    .line 57
    .line 58
    return p0

    .line 59
    :cond_4
    const/4 p0, 0x0

    .line 60
    return p0
.end method

.method public static etbListToAtCat(Ljava/lang/String;)I
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string v0, "base-email-track-digest256"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v0, -0x1

    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 p0, 0x200

    .line 14
    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public static fpListToAtCat(Ljava/lang/String;)I
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string v0, "base-fingerprinting-track-digest256"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v0, -0x1

    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 p0, 0x80

    .line 14
    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public static geckoCatToCbCat(J)I
    .locals 6

    .line 1
    const-wide/32 v0, 0x8000

    .line 2
    .line 3
    .line 4
    and-long/2addr v0, p0

    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long v0, v0, v2

    .line 8
    .line 9
    const/4 v1, 0x2

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return v1

    .line 13
    :cond_0
    const-wide/16 v4, 0x80

    .line 14
    .line 15
    and-long/2addr v4, p0

    .line 16
    cmp-long v0, v4, v2

    .line 17
    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    const/4 p0, 0x1

    .line 21
    return p0

    .line 22
    :cond_1
    const-wide/32 v4, 0x210c0000

    .line 23
    .line 24
    .line 25
    and-long/2addr v4, p0

    .line 26
    cmp-long v0, v4, v2

    .line 27
    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    const/4 p0, 0x4

    .line 31
    return p0

    .line 32
    :cond_2
    const-wide/32 v4, 0x40000000

    .line 33
    .line 34
    .line 35
    and-long/2addr p0, v4

    .line 36
    cmp-long p0, p0, v2

    .line 37
    .line 38
    if-eqz p0, :cond_3

    .line 39
    .line 40
    return v1

    .line 41
    :cond_3
    const/4 p0, 0x0

    .line 42
    return p0
.end method

.method public static isBlockingGeckoCbCat(J)Z
    .locals 2

    .line 1
    const-wide/32 v0, 0x61000080

    .line 2
    .line 3
    .line 4
    and-long/2addr p0, v0

    .line 5
    const-wide/16 v0, 0x0

    .line 6
    .line 7
    cmp-long p0, p0, v0

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method private static varargs listsToPref([Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    array-length v1, p0

    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    if-ge v2, v1, :cond_1

    .line 9
    .line 10
    aget-object v3, p0, v2

    .line 11
    .line 12
    const-string v4, ","

    .line 13
    .line 14
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    if-nez v5, :cond_0

    .line 19
    .line 20
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    add-int/lit8 v2, v2, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const-string p0, "List name cannot contain \',\' character."

    .line 30
    .line 31
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const/4 p0, 0x0

    .line 35
    return-object p0

    .line 36
    :cond_1
    array-length p0, p0

    .line 37
    if-lez p0, :cond_2

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    add-int/lit8 p0, p0, -0x1

    .line 44
    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 46
    .line 47
    .line 48
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method private static final mapToBounceTrackingProtectionMode(I)I
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p0, v0, :cond_0

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p0, v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-eq p0, v0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    :cond_0
    return p0
.end method

.method private static prefToLists(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string v0, ","

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    new-array p0, p0, [Ljava/lang/String;

    .line 12
    .line 13
    return-object p0
.end method

.method public static sbHarmfulAddonToSbCat(Z)I
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const/16 p0, 0x4000

    .line 4
    .line 5
    return p0

    .line 6
    :cond_0
    const/4 p0, 0x0

    .line 7
    return p0
.end method

.method public static sbMalwareToSbCat(Z)I
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const/16 p0, 0x1c00

    .line 4
    .line 5
    return p0

    .line 6
    :cond_0
    const/4 p0, 0x0

    .line 7
    return p0
.end method

.method public static sbPhishingToSbCat(Z)I
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const/16 p0, 0x2000

    .line 4
    .line 5
    return p0

    .line 6
    :cond_0
    const/4 p0, 0x0

    .line 7
    return p0
.end method

.method public static stListToAtCat(Ljava/lang/String;)I
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string v0, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v0, -0x1

    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 p0, 0x100

    .line 14
    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method
