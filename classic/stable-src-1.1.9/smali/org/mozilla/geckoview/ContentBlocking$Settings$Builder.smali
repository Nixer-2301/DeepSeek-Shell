.class public Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public allowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public allowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public antiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public bounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public contentBlockingDatabase(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setContentBlockingDatabaseStatus(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public cookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public cookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public cookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public emailTrackerBlockingPrivateMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public enhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public enhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 0

    .line 8
    new-instance p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-object p0
.end method

.method public bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public varargs queryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public queryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public queryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs queryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public varargs safeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public strictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method
