.class public Lorg/mozilla/geckoview/ContentBlocking$Settings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# instance fields
.field final mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mSafeBrowsingProviders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field final mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 4
    .line 5
    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 6
    .line 7
    filled-new-array {v0, v1, v2}, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;

    .line 14
    .line 15
    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;-><init>()V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 458
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 1

    const/4 v0, 0x0

    .line 457
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 6

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 10
    .line 11
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 12
    .line 13
    const/16 v0, 0x2e

    .line 14
    .line 15
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "urlclassifier.trackingTable"

    .line 20
    .line 21
    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 25
    .line 26
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 27
    .line 28
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 29
    .line 30
    const-string v1, "privacy.trackingprotection.cryptomining.enabled"

    .line 31
    .line 32
    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 36
    .line 37
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    const-string v3, "urlclassifier.features.cryptomining.blacklistTables"

    .line 45
    .line 46
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 50
    .line 51
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 52
    .line 53
    const-string v2, "privacy.trackingprotection.fingerprinting.enabled"

    .line 54
    .line 55
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 59
    .line 60
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 61
    .line 62
    const-string v2, "urlclassifier.features.fingerprinting.blacklistTables"

    .line 63
    .line 64
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 72
    .line 73
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 74
    .line 75
    const-string v2, "privacy.socialtracking.block_cookies.enabled"

    .line 76
    .line 77
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 81
    .line 82
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 83
    .line 84
    const-string v2, "privacy.trackingprotection.socialtracking.enabled"

    .line 85
    .line 86
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 90
    .line 91
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 92
    .line 93
    const/16 v2, 0x100

    .line 94
    .line 95
    const-string v3, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    .line 96
    .line 97
    invoke-static {v1, v2, v3}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    const-string v3, "urlclassifier.features.socialtracking.annotate.blacklistTables"

    .line 102
    .line 103
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 107
    .line 108
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 109
    .line 110
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 111
    .line 112
    const-string v3, "browser.safebrowsing.malware.enabled"

    .line 113
    .line 114
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 118
    .line 119
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 120
    .line 121
    const-string v3, "browser.safebrowsing.phishing.enabled"

    .line 122
    .line 123
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 127
    .line 128
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 129
    .line 130
    const-string v3, "privacy.trackingprotection.harmfuladdon.enabled"

    .line 131
    .line 132
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 136
    .line 137
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 138
    .line 139
    const-string v3, "browser.safebrowsing.globalCache.enabled"

    .line 140
    .line 141
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 145
    .line 146
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 147
    .line 148
    const-string v3, "browser.safebrowsing.realTime.enabled"

    .line 149
    .line 150
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 154
    .line 155
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 156
    .line 157
    const-string v3, "browser.safebrowsing.realTime.simulation.enabled"

    .line 158
    .line 159
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 160
    .line 161
    .line 162
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 163
    .line 164
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 165
    .line 166
    const/4 v3, 0x5

    .line 167
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v3

    .line 171
    const-string v4, "browser.safebrowsing.realTime.simulation.hitProbability"

    .line 172
    .line 173
    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 177
    .line 178
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 179
    .line 180
    const/16 v4, 0x12c

    .line 181
    .line 182
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 183
    .line 184
    .line 185
    move-result-object v4

    .line 186
    const-string v5, "browser.safebrowsing.realTime.simulation.cacheTTLSec"

    .line 187
    .line 188
    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 192
    .line 193
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 194
    .line 195
    const-string v5, "browser.safebrowsing.realTime.simulation.negativeCacheEnabled"

    .line 196
    .line 197
    invoke-direct {p1, p0, v5, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 201
    .line 202
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 203
    .line 204
    const-string v5, "browser.safebrowsing.realTime.simulation.negativeCacheTTLSec"

    .line 205
    .line 206
    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 207
    .line 208
    .line 209
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 210
    .line 211
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 212
    .line 213
    const-string v4, "network.cookie.cookieBehavior"

    .line 214
    .line 215
    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 216
    .line 217
    .line 218
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 219
    .line 220
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 221
    .line 222
    const-string v4, "network.cookie.cookieBehavior.pbmode"

    .line 223
    .line 224
    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 225
    .line 226
    .line 227
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 228
    .line 229
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 230
    .line 231
    const-string v3, "privacy.purge_trackers.enabled"

    .line 232
    .line 233
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 234
    .line 235
    .line 236
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 237
    .line 238
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 239
    .line 240
    const-string v3, "privacy.trackingprotection.annotate_channels"

    .line 241
    .line 242
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 243
    .line 244
    .line 245
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 246
    .line 247
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 248
    .line 249
    const-string v3, "privacy.annotate_channels.strict_list.enabled"

    .line 250
    .line 251
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 252
    .line 253
    .line 254
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 255
    .line 256
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 257
    .line 258
    const-string v3, "browser.contentblocking.category"

    .line 259
    .line 260
    const-string v4, "standard"

    .line 261
    .line 262
    invoke-direct {p1, p0, v3, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 263
    .line 264
    .line 265
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 266
    .line 267
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 268
    .line 269
    const-string v3, "browser.contentblocking.database.enabled"

    .line 270
    .line 271
    invoke-direct {p1, p0, v3, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 275
    .line 276
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 277
    .line 278
    const-string v3, "privacy.trackingprotection.allow_list.baseline.enabled"

    .line 279
    .line 280
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 284
    .line 285
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 286
    .line 287
    const-string v3, "privacy.trackingprotection.allow_list.convenience.enabled"

    .line 288
    .line 289
    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 293
    .line 294
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 295
    .line 296
    const-string v2, "privacy.query_stripping.enabled"

    .line 297
    .line 298
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 299
    .line 300
    .line 301
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 302
    .line 303
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 304
    .line 305
    const-string v2, "privacy.query_stripping.enabled.pbmode"

    .line 306
    .line 307
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 308
    .line 309
    .line 310
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 311
    .line 312
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 313
    .line 314
    const-string v2, "privacy.query_stripping.allow_list"

    .line 315
    .line 316
    const-string v3, ""

    .line 317
    .line 318
    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 319
    .line 320
    .line 321
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 322
    .line 323
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 324
    .line 325
    const-string v2, "privacy.query_stripping.strip_list"

    .line 326
    .line 327
    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 331
    .line 332
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 333
    .line 334
    const-string v2, "privacy.bounceTrackingProtection.mode"

    .line 335
    .line 336
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 337
    .line 338
    .line 339
    move-result-object v3

    .line 340
    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 341
    .line 342
    .line 343
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 344
    .line 345
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 346
    .line 347
    const-string v2, "privacy.trackingprotection.emailtracking.enabled"

    .line 348
    .line 349
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 350
    .line 351
    .line 352
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 353
    .line 354
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 355
    .line 356
    const-string v2, "privacy.trackingprotection.emailtracking.pbmode.enabled"

    .line 357
    .line 358
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 359
    .line 360
    .line 361
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 362
    .line 363
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 364
    .line 365
    const/16 v0, 0x200

    .line 366
    .line 367
    const-string v2, "base-email-track-digest256"

    .line 368
    .line 369
    invoke-static {v1, v0, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    const-string v2, "urlclassifier.features.emailtracking.blocklistTables"

    .line 374
    .line 375
    invoke-direct {p1, p0, v2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 376
    .line 377
    .line 378
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 379
    .line 380
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 381
    .line 382
    const/16 v0, 0x4000

    .line 383
    .line 384
    const-string v2, "harmful-addon-block-digest256"

    .line 385
    .line 386
    invoke-static {v1, v0, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    move-result-object v0

    .line 390
    const-string v1, "urlclassifier.features.harmfuladdon.blocklistTables"

    .line 391
    .line 392
    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 393
    .line 394
    .line 395
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 396
    .line 397
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 398
    .line 399
    const-string v0, "moztest-malware-simple"

    .line 400
    .line 401
    const-string v1, "moztest-unwanted-simple"

    .line 402
    .line 403
    const-string v2, "goog-malware-proto"

    .line 404
    .line 405
    const-string v3, "goog-unwanted-proto"

    .line 406
    .line 407
    const-string v4, "moztest-harmful-simple"

    .line 408
    .line 409
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    const-string v1, "urlclassifier.malwareTable"

    .line 418
    .line 419
    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 420
    .line 421
    .line 422
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 423
    .line 424
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 425
    .line 426
    const-string v0, "goog-phish-proto"

    .line 427
    .line 428
    const-string v1, "moztest-phish-simple"

    .line 429
    .line 430
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v0

    .line 434
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object v0

    .line 438
    const-string v1, "urlclassifier.phishTable"

    .line 439
    .line 440
    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 441
    .line 442
    .line 443
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 444
    .line 445
    if-eqz p2, :cond_0

    .line 446
    .line 447
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 448
    .line 449
    .line 450
    return-void

    .line 451
    :cond_0
    sget-object p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 452
    .line 453
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 454
    .line 455
    .line 456
    return-void
.end method


# virtual methods
.method public getAllowListBaselineTrackingProtection()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getAllowListConvenienceTrackingProtection()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getAntiTrackingCategories()I
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 14
    .line 15
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Ljava/lang/String;

    .line 20
    .line 21
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    or-int/2addr v0, v1

    .line 26
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 27
    .line 28
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    check-cast v1, Ljava/lang/String;

    .line 33
    .line 34
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    or-int/2addr v0, v1

    .line 39
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 40
    .line 41
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    check-cast v1, Ljava/lang/String;

    .line 46
    .line 47
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    or-int/2addr v0, v1

    .line 52
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 53
    .line 54
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Ljava/lang/String;

    .line 59
    .line 60
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    or-int/2addr p0, v0

    .line 65
    return p0
.end method

.method public getBounceTrackingProtectionMode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->b(I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public getContentBlockingDatabaseStatus()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getCookieBehavior()I
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getCookieBehaviorPrivateMode()I
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getCookiePurging()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getEmailTrackerBlockingPrivateBrowsingEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getEnhancedTrackingProtectionCategory()I
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    const-string v0, "strict"

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_0
    const-string v0, "standard"

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_1

    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    return p0

    .line 29
    :cond_1
    const/4 p0, 0x2

    .line 30
    return p0
.end method

.method public getEnhancedTrackingProtectionLevel()I
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x2

    .line 16
    return p0

    .line 17
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 18
    .line 19
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    check-cast p0, Ljava/lang/Boolean;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_1

    .line 30
    .line 31
    const/4 p0, 0x1

    .line 32
    return p0

    .line 33
    :cond_1
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public getQueryParameterStrippingAllowList()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getQueryParameterStrippingEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getQueryParameterStrippingPrivateBrowsingEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getQueryParameterStrippingStripList()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getSafeBrowsingCategories()I
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->sbMalwareToSbCat(Z)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 18
    .line 19
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, Ljava/lang/Boolean;

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbPhishingToSbCat(Z)I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    or-int/2addr v0, v1

    .line 34
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 35
    .line 36
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Ljava/lang/Boolean;

    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->sbHarmfulAddonToSbCat(Z)I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    or-int/2addr p0, v0

    .line 51
    return p0
.end method

.method public getSafeBrowsingGlobalCacheEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingMalwareTable()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getSafeBrowsingPhishingTable()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getSafeBrowsingProviders()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public getSafeBrowsingRealTimeEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingRealTimeSimulationCacheTTLSec()I
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingRealTimeSimulationEnabled()Z
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingRealTimeSimulationHitProbability()I
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingRealTimeSimulationNegativeCacheEnabled()Z
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingRealTimeSimulationNegativeCacheTTLSec()I
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public getSafeBrowsingV5Enabled()Ljava/lang/Boolean;
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 2
    .line 3
    const-string v0, "google5"

    .line 4
    .line 5
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 10
    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getEnabled()Ljava/lang/Boolean;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    if-nez p0, :cond_1

    .line 21
    .line 22
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    :cond_1
    return-object p0
.end method

.method public getStrictSocialTrackingProtection()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 11
    .line 12
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmPref(I)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 24
    .line 25
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 33
    .line 34
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpPref(I)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 46
    .line 47
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 55
    .line 56
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToStPref(I)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 68
    .line 69
    const/16 v1, 0x100

    .line 70
    .line 71
    const-string v2, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    .line 72
    .line 73
    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 81
    .line 82
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToEtbPref(I)Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 94
    .line 95
    const/16 v1, 0x200

    .line 96
    .line 97
    const-string v2, "base-email-track-digest256"

    .line 98
    .line 99
    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    return-object p0
.end method

.method public setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setContentBlockingDatabaseStatus(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    const-string v0, "standard"

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_0
    const/4 v0, 0x1

    .line 12
    if-ne p1, v0, :cond_1

    .line 13
    .line 14
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 15
    .line 16
    const-string v0, "strict"

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    const/4 v0, 0x2

    .line 23
    if-ne p1, v0, :cond_2

    .line 24
    .line 25
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 26
    .line 27
    const-string v0, "custom"

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    :cond_2
    return-object p0
.end method

.method public setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    const/4 v3, 0x1

    .line 6
    if-eq p1, v3, :cond_1

    .line 7
    .line 8
    if-ne p1, v2, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    move v4, v1

    .line 12
    goto :goto_1

    .line 13
    :cond_1
    :goto_0
    move v4, v3

    .line 14
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 22
    .line 23
    if-ne p1, v2, :cond_2

    .line 24
    .line 25
    move v1, v3

    .line 26
    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    return-object p0
.end method

.method public varargs setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbMalware(I)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 15
    .line 16
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbPhishing(I)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 28
    .line 29
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbHarmfulAddon(I)Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-object p0
.end method

.method public setSafeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 4
    .line 5
    .line 6
    array-length v0, p1

    .line 7
    const/4 v1, 0x0

    .line 8
    :goto_0
    if-ge v1, v0, :cond_0

    .line 9
    .line 10
    aget-object v2, p1, v1

    .line 11
    .line 12
    iget-object v3, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 13
    .line 14
    invoke-virtual {v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    new-instance v5, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 19
    .line 20
    invoke-direct {v5, p0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 21
    .line 22
    .line 23
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    add-int/lit8 v1, v1, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    return-object p0
.end method

.method public setSafeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSafeBrowsingV5Enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 2
    .line 3
    const-string v1, "google5"

    .line 4
    .line 5
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 15
    .line 16
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-object p0
.end method

.method public setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 1
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 2
    .line 3
    .line 4
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 7
    .line 8
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 29
    .line 30
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    new-instance v3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 35
    .line 36
    invoke-direct {v3, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 37
    .line 38
    .line 39
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    return-void
.end method
