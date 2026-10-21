.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$TrustedRecursiveResolverMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$HttpsOnlyMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$IpProtectionAuthProvider;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$FirefoxRelayMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$WebContentIsolationStrategy;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$ColorScheme;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    }
.end annotation


# static fields
.field public static final ALLOW_ALL:I = 0x0

.field public static final COLOR_SCHEME_DARK:I = 0x1

.field public static final COLOR_SCHEME_LIGHT:I = 0x0

.field public static final COLOR_SCHEME_SYSTEM:I = -0x1

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_FONT_SIZE_FACTOR:F = 1.0f

.field private static final DEFAULT_LARGE_KEEPALIVE_FACTOR:I = 0x1

.field public static final FIREFOX_RELAY_AVAILABLE:Ljava/lang/String; = "available"

.field public static final FIREFOX_RELAY_DISABLED:Ljava/lang/String; = "disabled"

.field public static final FIREFOX_RELAY_ENABLED:Ljava/lang/String; = "enabled"

.field public static final FIREFOX_RELAY_OFFERED:Ljava/lang/String; = "offered"

.field private static final FONT_INFLATION_BASE_VALUE:I = 0x78

.field public static final HTTPS_ONLY:I = 0x2

.field public static final HTTPS_ONLY_PRIVATE:I = 0x1

.field public static final IP_PROTECTION_AUTH_PROVIDER_FXA:Ljava/lang/String; = "fxa"

.field public static final IP_PROTECTION_AUTH_PROVIDER_GPI:Ljava/lang/String; = "gpi"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntimeSettings"

.field public static final STRATEGY_ISOLATE_EVERYTHING:I = 0x1

.field public static final STRATEGY_ISOLATE_HIGH_VALUE:I = 0x2

.field public static final STRATEGY_ISOLATE_NOTHING:I = 0x0

.field public static final TRR_MODE_DISABLED:I = 0x5

.field public static final TRR_MODE_FIRST:I = 0x2

.field public static final TRR_MODE_OFF:I = 0x0

.field public static final TRR_MODE_ONLY:I = 0x3


# instance fields
.field final mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mAppZygoteProcess:Z

.field mArgs:[Ljava/lang/String;

.field final mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mConfigFilePath:Ljava/lang/String;

.field final mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

.field final mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mCrashHandler:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field final mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mDebugPause:Z

.field final mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mDisplayDensityOverride:F

.field mDisplayDpiOverride:I

.field final mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

.field final mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExtras:Landroid/os/Bundle;

.field final mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mFontSizeFactor:F

.field mForceEnableAccessibility:Z

.field final mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mIsolatedProcess:Z

.field final mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mLowMemoryDetection:Z

.field final mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mPreferredColorScheme:I

.field final mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mRequestedLocales:[Ljava/lang/String;

.field private mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

.field final mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mScreenHeightOverride:I

.field mScreenWidthOverride:I

.field final mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mUseMaxScreenDepth:Z

.field final mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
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
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 606
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 3
    .line 4
    .line 5
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 6
    .line 7
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 8
    .line 9
    const-string v3, "dom.manifest.enabled"

    .line 10
    .line 11
    invoke-direct {v1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 15
    .line 16
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    const-string v3, "javascript.enabled"

    .line 19
    .line 20
    invoke-direct {v1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 24
    .line 25
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 26
    .line 27
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 28
    .line 29
    const-string v4, "devtools.debugger.remote-enabled"

    .line 30
    .line 31
    invoke-direct {v1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 35
    .line 36
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 37
    .line 38
    const/4 v4, 0x1

    .line 39
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    const-string v6, "browser.display.use_document_fonts"

    .line 44
    .line 45
    invoke-direct {v1, p0, v6, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 49
    .line 50
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 51
    .line 52
    const-string v5, "geckoview.console.enabled"

    .line 53
    .line 54
    invoke-direct {v1, p0, v5, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 58
    .line 59
    const/high16 v1, 0x3f800000    # 1.0f

    .line 60
    .line 61
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 62
    .line 63
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 64
    .line 65
    const-string v5, "security.enterprise_roots.enabled"

    .line 66
    .line 67
    invoke-direct {v1, p0, v5, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 71
    .line 72
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 73
    .line 74
    const/4 v5, 0x0

    .line 75
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    const-string v7, "font.size.inflation.minTwips"

    .line 80
    .line 81
    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 85
    .line 86
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 87
    .line 88
    const-string v7, "formhelper.autozoom"

    .line 89
    .line 90
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 94
    .line 95
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 96
    .line 97
    const-string v7, "apz.allow_double_tap_zooming"

    .line 98
    .line 99
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 103
    .line 104
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 105
    .line 106
    const/4 v7, 0x4

    .line 107
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    const-string v8, "webgl.msaa-samples"

    .line 112
    .line 113
    invoke-direct {v1, p0, v8, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 117
    .line 118
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 119
    .line 120
    const-string v7, "geckoview.logging"

    .line 121
    .line 122
    const-string v8, "Warn"

    .line 123
    .line 124
    invoke-direct {v1, p0, v7, v8}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 128
    .line 129
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 130
    .line 131
    const-string v7, "consoleservice.logcat"

    .line 132
    .line 133
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 137
    .line 138
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 139
    .line 140
    const-string v7, "devtools.console.stdout.chrome"

    .line 141
    .line 142
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 146
    .line 147
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 148
    .line 149
    const-string v7, "general.aboutConfig.enable"

    .line 150
    .line 151
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 155
    .line 156
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 157
    .line 158
    const-string v7, "fission.autostart"

    .line 159
    .line 160
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 164
    .line 165
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 166
    .line 167
    const-string v7, "browser.ui.zoom.force-user-scalable"

    .line 168
    .line 169
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 173
    .line 174
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 175
    .line 176
    const-string v7, "fission.webContentIsolationStrategy"

    .line 177
    .line 178
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 182
    .line 183
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 184
    .line 185
    const-string v7, "signon.autofillForms"

    .line 186
    .line 187
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 188
    .line 189
    .line 190
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 191
    .line 192
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 193
    .line 194
    const-string v7, "signon.firefoxRelay.feature"

    .line 195
    .line 196
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 200
    .line 201
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 202
    .line 203
    const-string v7, "toolkit.ipProtection.android.authProvider"

    .line 204
    .line 205
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 209
    .line 210
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 211
    .line 212
    const-string v7, "browser.translations.automaticallyPopup"

    .line 213
    .line 214
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 215
    .line 216
    .line 217
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 218
    .line 219
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 220
    .line 221
    const-string v7, "dom.security.https_only_mode"

    .line 222
    .line 223
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 227
    .line 228
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 229
    .line 230
    const-string v7, "dom.security.https_only_mode_pbm"

    .line 231
    .line 232
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 233
    .line 234
    .line 235
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 236
    .line 237
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 238
    .line 239
    const-string v7, "network.lna.blocking"

    .line 240
    .line 241
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 245
    .line 246
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 247
    .line 248
    const-string v7, "network.lna.block_trackers"

    .line 249
    .line 250
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 254
    .line 255
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 256
    .line 257
    const-string v7, "network.lna.enabled"

    .line 258
    .line 259
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 263
    .line 264
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 265
    .line 266
    const-string v7, "network.trr.mode"

    .line 267
    .line 268
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 272
    .line 273
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 274
    .line 275
    const-string v7, "network.trr.uri"

    .line 276
    .line 277
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 281
    .line 282
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 283
    .line 284
    const-string v7, "network.trr.default_provider_uri"

    .line 285
    .line 286
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 287
    .line 288
    .line 289
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 290
    .line 291
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 292
    .line 293
    const-string v7, "network.trr.excluded-domains"

    .line 294
    .line 295
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 299
    .line 300
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 301
    .line 302
    const-string v7, "network.http.largeKeepaliveFactor"

    .line 303
    .line 304
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 308
    .line 309
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 310
    .line 311
    const/4 v7, 0x2

    .line 312
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 313
    .line 314
    .line 315
    move-result-object v7

    .line 316
    const-string v8, "dom.ipc.processCount"

    .line 317
    .line 318
    invoke-direct {v1, p0, v8, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 319
    .line 320
    .line 321
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 322
    .line 323
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 324
    .line 325
    const-string v7, "extensions.webapi.enabled"

    .line 326
    .line 327
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 331
    .line 332
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 333
    .line 334
    const-string v7, "extensions.webextensions.remote"

    .line 335
    .line 336
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 337
    .line 338
    .line 339
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 340
    .line 341
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 342
    .line 343
    const-string v7, "extensions.webextensions.crash.timeframe"

    .line 344
    .line 345
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 346
    .line 347
    .line 348
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 349
    .line 350
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 351
    .line 352
    const-string v7, "extensions.webextensions.crash.threshold"

    .line 353
    .line 354
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 358
    .line 359
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 360
    .line 361
    const-string v7, "privacy.globalprivacycontrol.enabled"

    .line 362
    .line 363
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 364
    .line 365
    .line 366
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 367
    .line 368
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 369
    .line 370
    const-string v7, "privacy.globalprivacycontrol.pbmode.enabled"

    .line 371
    .line 372
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 373
    .line 374
    .line 375
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 376
    .line 377
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 378
    .line 379
    const-string v7, "privacy.globalprivacycontrol.functionality.enabled"

    .line 380
    .line 381
    invoke-direct {v1, p0, v7, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 382
    .line 383
    .line 384
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 385
    .line 386
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 387
    .line 388
    const-string v7, "privacy.fingerprintingProtection"

    .line 389
    .line 390
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 391
    .line 392
    .line 393
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 394
    .line 395
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 396
    .line 397
    const-string v7, "privacy.fingerprintingProtection.pbmode"

    .line 398
    .line 399
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 400
    .line 401
    .line 402
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 403
    .line 404
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 405
    .line 406
    const-string v7, "privacy.fingerprintingProtection.overrides"

    .line 407
    .line 408
    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 412
    .line 413
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 414
    .line 415
    const-string v7, "javascript.options.use_fdlibm_for_sin_cos_tan"

    .line 416
    .line 417
    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 418
    .line 419
    .line 420
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 421
    .line 422
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 423
    .line 424
    const-string v7, "toolkit.telemetry.user_characteristics_ping.current_version"

    .line 425
    .line 426
    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 427
    .line 428
    .line 429
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 430
    .line 431
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 432
    .line 433
    const-string v6, "privacy.baselineFingerprintingProtection"

    .line 434
    .line 435
    invoke-direct {v1, p0, v6}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 439
    .line 440
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 441
    .line 442
    const-string v6, "privacy.baselineFingerprintingProtection.overrides"

    .line 443
    .line 444
    invoke-direct {v1, p0, v6}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 445
    .line 446
    .line 447
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 448
    .line 449
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 450
    .line 451
    const-string v6, "network.fetchpriority.enabled"

    .line 452
    .line 453
    invoke-direct {v1, p0, v6, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 454
    .line 455
    .line 456
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 457
    .line 458
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 459
    .line 460
    const-string v6, "javascript.options.mem.gc_parallel_marking"

    .line 461
    .line 462
    invoke-direct {v1, p0, v6, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 463
    .line 464
    .line 465
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 466
    .line 467
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 468
    .line 469
    const-string v6, "network.cookie.cookieBehavior.optInPartitioning"

    .line 470
    .line 471
    invoke-direct {v1, p0, v6, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 472
    .line 473
    .line 474
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 475
    .line 476
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 477
    .line 478
    const-string v6, "network.cookie.cookieBehavior.optInPartitioning.pbmode"

    .line 479
    .line 480
    invoke-direct {v1, p0, v6, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 481
    .line 482
    .line 483
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 484
    .line 485
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 486
    .line 487
    const-string v6, "security.pki.certificate_transparency.mode"

    .line 488
    .line 489
    invoke-direct {v1, p0, v6}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 493
    .line 494
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 495
    .line 496
    const-string v6, "security.tls.enable_kyber"

    .line 497
    .line 498
    invoke-direct {v1, p0, v6}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 499
    .line 500
    .line 501
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 502
    .line 503
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 504
    .line 505
    const-string v6, "network.http.http3.enable_kyber"

    .line 506
    .line 507
    invoke-direct {v1, p0, v6}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 508
    .line 509
    .line 510
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 511
    .line 512
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 513
    .line 514
    const-string v6, "network.android_doh.autoselect_enabled"

    .line 515
    .line 516
    invoke-direct {v1, p0, v6, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 517
    .line 518
    .line 519
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 520
    .line 521
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 522
    .line 523
    const-string v3, "docshell.shistory.sameDocumentNavigationOverridesLoadType"

    .line 524
    .line 525
    invoke-direct {v1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 526
    .line 527
    .line 528
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 529
    .line 530
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 531
    .line 532
    const-string v2, "docshell.shistory.sameDocumentNavigationOverridesLoadType.forceDisable"

    .line 533
    .line 534
    const-string v3, ""

    .line 535
    .line 536
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 537
    .line 538
    .line 539
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 540
    .line 541
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 542
    .line 543
    const-string v2, "network.security.ports.banned"

    .line 544
    .line 545
    invoke-direct {v1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 546
    .line 547
    .line 548
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 549
    .line 550
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 551
    .line 552
    const-string v2, "browser.crashReports.requestedNeverShowAgain"

    .line 553
    .line 554
    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 558
    .line 559
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 560
    .line 561
    const-string v2, "security.pki.crlite_channel"

    .line 562
    .line 563
    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    .line 564
    .line 565
    .line 566
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 567
    .line 568
    const/4 v1, -0x1

    .line 569
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 570
    .line 571
    iput-boolean v4, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 572
    .line 573
    iput-boolean v5, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 574
    .line 575
    iput-boolean v5, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 576
    .line 577
    const/high16 v1, -0x40800000    # -1.0f

    .line 578
    .line 579
    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 580
    .line 581
    if-nez p1, :cond_0

    .line 582
    .line 583
    new-array p1, v5, [Ljava/lang/String;

    .line 584
    .line 585
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 586
    .line 587
    new-instance p1, Landroid/os/Bundle;

    .line 588
    .line 589
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 590
    .line 591
    .line 592
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 593
    .line 594
    new-instance p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 595
    .line 596
    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 597
    .line 598
    .line 599
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 600
    .line 601
    return-void

    .line 602
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 603
    .line 604
    .line 605
    return-void
.end method

.method public static synthetic c(I)[Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->lambda$commitLocales$0(I)[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private commitLocales()V
    .locals 5

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 8
    .line 9
    const-string v3, "requestedLocales"

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    invoke-static {v2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    new-instance v4, Li8;

    .line 18
    .line 19
    invoke-direct {v4, v1}, Li8;-><init>(I)V

    .line 20
    .line 21
    .line 22
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    new-instance v2, Li8;

    .line 27
    .line 28
    const/4 v4, 0x2

    .line 29
    invoke-direct {v2, v4}, Li8;-><init>(I)V

    .line 30
    .line 31
    .line 32
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    new-instance v2, Lbz;

    .line 37
    .line 38
    const/4 v4, 0x0

    .line 39
    invoke-direct {v2, v4}, Lbz;-><init>(I)V

    .line 40
    .line 41
    .line 42
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    check-cast v1, [Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    const-string v1, "acceptLanguages"

    .line 57
    .line 58
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->computeAcceptLanguages()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    const-string v1, "GeckoView:SetLocale"

    .line 70
    .line 71
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method private computeAcceptLanguages()Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    array-length v2, p0

    .line 12
    move v3, v1

    .line 13
    :goto_0
    if-ge v3, v2, :cond_0

    .line 14
    .line 15
    aget-object v4, p0, v3

    .line 16
    .line 17
    invoke-static {v4}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-static {v4}, Ln22;->a(Ljava/util/Locale;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 26
    .line 27
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-virtual {v0, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    add-int/lit8 v3, v3, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getSystemLocalesForAcceptLanguage()[Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    array-length v2, p0

    .line 42
    :goto_1
    if-ge v1, v2, :cond_2

    .line 43
    .line 44
    aget-object v3, p0, v1

    .line 45
    .line 46
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 47
    .line 48
    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v0, v4}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-nez v5, :cond_1

    .line 57
    .line 58
    invoke-virtual {v0, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_2
    const-string p0, ","

    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0
.end method

.method private static getSystemLocalesForAcceptLanguage()[Ljava/lang/String;
    .locals 4

    .line 1
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    new-array v1, v1, [Ljava/lang/String;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    :goto_0
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-ge v2, v3, :cond_0

    .line 17
    .line 18
    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-static {v3}, Ln22;->a(Ljava/util/Locale;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    aput-object v3, v1, v2

    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-object v1
.end method

.method private static synthetic lambda$commitLocales$0(I)[Ljava/lang/String;
    .locals 0

    .line 1
    new-array p0, p0, [Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method private sanitizeFontSizeFactor(F)F
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    cmpg-float p0, p1, p0

    .line 3
    .line 4
    if-gez p0, :cond_0

    .line 5
    .line 6
    const-string p0, "GeckoRuntimeSettings"

    .line 7
    .line 8
    const-string p1, "fontSizeFactor cannot be < 0"

    .line 9
    .line 10
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    const/high16 p0, 0x3f800000    # 1.0f

    .line 14
    .line 15
    return p0

    .line 16
    :cond_0
    return p1
.end method

.method private sanitizeLargeKeepaliveFactor(I)I
    .locals 1

    .line 1
    const/4 p0, 0x1

    .line 2
    if-lt p1, p0, :cond_1

    .line 3
    .line 4
    const/16 v0, 0xa

    .line 5
    .line 6
    if-le p1, v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    return p1

    .line 10
    :cond_1
    :goto_0
    const-string p1, "GeckoRuntimeSettings"

    .line 11
    .line 12
    const-string v0, "largeKeepaliveFactor must be between 1 to 10 inclusive"

    .line 13
    .line 14
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return p0
.end method

.method private updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, [Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 15
    .line 16
    new-instance v0, Landroid/os/Bundle;

    .line 17
    .line 18
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 26
    .line 27
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 28
    .line 29
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 30
    .line 31
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 35
    .line 36
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 37
    .line 38
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 39
    .line 40
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 41
    .line 42
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 43
    .line 44
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 45
    .line 46
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 47
    .line 48
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 49
    .line 50
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 51
    .line 52
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 53
    .line 54
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 55
    .line 56
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 57
    .line 58
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 59
    .line 60
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 61
    .line 62
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 63
    .line 64
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 65
    .line 66
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 67
    .line 68
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 69
    .line 70
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 71
    .line 72
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 73
    .line 74
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 75
    .line 76
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 77
    .line 78
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 79
    .line 80
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 81
    .line 82
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 83
    .line 84
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 85
    .line 86
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 87
    .line 88
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 89
    .line 90
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 91
    .line 92
    return-void
.end method


# virtual methods
.method public attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commit()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public commit()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings;->commitResetPrefs()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public getAboutConfigEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getAllowInsecureConnections()I
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 14
    .line 15
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Ljava/lang/Boolean;

    .line 20
    .line 21
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    const/4 p0, 0x2

    .line 28
    return p0

    .line 29
    :cond_0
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

.method public getAppZygoteProcessEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 2
    .line 3
    return p0
.end method

.method public getArguments()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getAutomaticFontSizeAdjustment()Z
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getEnabled()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getBannedPorts()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getBaselineFingerprintingProtection()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getBaselineFingerprintingProtectionOverrides()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getCertificateTransparencyMode()I
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Ljava/lang/Integer;

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    move-object v0, p0

    .line 17
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public getConfigFilePath()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getConsoleOutputEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getContentBlocking()Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCookieBehaviorOptInPartitioning()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getCookieBehaviorOptInPartitioningPBM()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getCrashHandler()Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCrliteChannel()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getDefaultRecursiveResolverUri()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getDisplayDensityOverride()Ljava/lang/Float;
    .locals 1

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    cmpl-float v0, p0, v0

    .line 5
    .line 6
    if-lez v0, :cond_0

    .line 7
    .line 8
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method

.method public getDisplayDpiOverride()Ljava/lang/Integer;
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 2
    .line 3
    if-lez p0, :cond_0

    .line 4
    .line 5
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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
    return-object p0
.end method

.method public getDohAutoselectEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getDoubleTapZoomingEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getEnterpriseRootsEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getExtensionsProcessCrashThreshold()Ljava/lang/Integer;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    return-object p0
.end method

.method public getExtensionsProcessCrashTimeframe()Ljava/lang/Long;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Long;

    .line 8
    .line 9
    return-object p0
.end method

.method public getExtensionsProcessEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getExtensionsWebAPIEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getExtras()Landroid/os/Bundle;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 2
    .line 3
    return-object p0
.end method

.method public getFdlibmMathEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getFetchPriorityEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getFingerprintingProtection()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getFingerprintingProtectionOverrides()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getFingerprintingProtectionPrivateBrowsing()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getFirefoxRelay()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getFissionEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getFontInflationEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    if-lez p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public getFontSizeFactor()F
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 2
    .line 3
    return p0
.end method

.method public getForceEnableAccessibility()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 2
    .line 3
    return p0
.end method

.method public getForceUserScalableEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getGlMsaaLevel()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getGlobalPrivacyControl()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getGlobalPrivacyControlPrivateMode()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getInputAutoZoomEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getIpProtectionAuthProvider()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getIsolatedProcessEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 2
    .line 3
    return p0
.end method

.method public getJavaScriptEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getLargeKeepaliveFactor()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getLnaBlockTrackers()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getLnaBlocking()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getLnaEnabled()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getLocales()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getLoginAutofillEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getLowMemoryDetection()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 2
    .line 3
    return p0
.end method

.method public getParallelMarkingEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getPauseForDebuggerEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 2
    .line 3
    return p0
.end method

.method public getPostQuantumKeyExchangeEnabled()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 10
    .line 11
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljava/lang/Boolean;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_0

    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    return p0

    .line 35
    :cond_0
    const/4 p0, 0x0

    .line 36
    return p0
.end method

.method public getPreferredColorScheme()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 2
    .line 3
    return p0
.end method

.method public getRemoteDebuggingEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSameDocumentNavigationOverridesLoadType()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getSameDocumentNavigationOverridesLoadTypeForceDisable()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getScreenSizeOverride()Landroid/graphics/Rect;
    .locals 3

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 2
    .line 3
    if-lez v0, :cond_0

    .line 4
    .line 5
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 6
    .line 7
    if-lez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Landroid/graphics/Rect;

    .line 10
    .line 11
    iget v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 12
    .line 13
    iget p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-direct {v0, v2, v2, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 17
    .line 18
    .line 19
    return-object v0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return-object p0
.end method

.method public getTranslationsOfferPopup()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getTrustedRecursiveResolverExcludedDomains()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const-string v0, "[\\s,]+"

    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public getTrustedRecursiveResolverUri()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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

.method public getTrustedRecusiveResolverMode()I
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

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
    const/4 v0, 0x2

    .line 14
    if-eq p0, v0, :cond_0

    .line 15
    .line 16
    const/4 v0, 0x3

    .line 17
    if-eq p0, v0, :cond_0

    .line 18
    .line 19
    const/4 v0, 0x5

    .line 20
    if-eq p0, v0, :cond_0

    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    return p0

    .line 24
    :cond_0
    return v0
.end method

.method public getUseMaxScreenDepth()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 2
    .line 3
    return p0
.end method

.method public getUserCharacteristicPingCurrentVersion()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public getWebContentIsolationStrategy()Ljava/lang/Integer;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    return-object p0
.end method

.method public getWebFontsEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public getWebManifestEnabled()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->readFromParcel(Landroid/os/Parcel;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->readFromParcel(Landroid/os/Parcel;)V

    .line 13
    .line 14
    .line 15
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 20
    .line 21
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 26
    .line 27
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 32
    .line 33
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 38
    .line 39
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 44
    .line 45
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 50
    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 56
    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 62
    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 74
    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    if-eqz v0, :cond_0

    .line 80
    .line 81
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    .line 87
    :catch_0
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 98
    .line 99
    return-void
.end method

.method public setAboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_1

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-ne p1, v0, :cond_0

    .line 8
    .line 9
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 10
    .line 11
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_0
    const-string p0, "Invalid setting for setAllowInsecureConnections"

    .line 25
    .line 26
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    return-object p0

    .line 31
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 32
    .line 33
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 39
    .line 40
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 41
    .line 42
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 47
    .line 48
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 49
    .line 50
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 54
    .line 55
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-object p0
.end method

.method public setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->setEnabled(Z)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public setBannedPorts(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setBaselineFingerprintingProtection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setBaselineFingerprintingProtectionOverrides(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setCertificateTransparencyMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setConsoleOutputEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setCookieBehaviorOptInPartitioning(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setCookieBehaviorOptInPartitioningPBM(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setCrliteChannel(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setDefaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setDohAutoselectEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setDoubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setExtensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setExtensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setExtensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setExtensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setFdlibmMathEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setFetchPriorityEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setFingerprintingProtection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setFingerprintingProtectionOverrides(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setFingerprintingProtectionPrivateBrowsing(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setFirefoxRelay(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    const/high16 p1, 0x42f00000    # 120.0f

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    mul-float/2addr v0, p1

    .line 10
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 p1, 0x0

    .line 16
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-object p0
.end method

.method public setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getAutomaticFontSizeAdjustment()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string p0, "Not allowed when automatic font size adjustment is enabled"

    .line 13
    .line 14
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeFontSizeFactor(F)F

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 6
    .line 7
    cmpl-float v0, v0, p1

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontInflationEnabled()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    const/high16 v0, 0x42f00000    # 120.0f

    .line 21
    .line 22
    mul-float/2addr p1, v0

    .line 23
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 28
    .line 29
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 37
    .line 38
    .line 39
    return-object p0
.end method

.method public setForceEnableAccessibility(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->setForceEnabled(Z)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setForceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setGlMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 11
    .line 12
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlFunctionalityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    return-object p0
.end method

.method public setInputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setIpProtectionAuthProvider(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setJavaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeLargeKeepaliveFactor(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public setLnaBlockTrackers(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setLnaBlocking(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setLnaEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setLocales([Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setParallelMarkingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setPostQuantumKeyExchangeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 11
    .line 12
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    return-object p0
.end method

.method public setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 6
    .line 7
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-object p0
.end method

.method public setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setRemoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setRemoteSettingCrashPullNeverShowAgain(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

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

.method public setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setTrustedRecursiveResolverExcludedDomains(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    const-string v1, ","

    .line 4
    .line 5
    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    const/4 v0, 0x5

    .line 4
    if-eq p1, v0, :cond_1

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p1, v0, :cond_1

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-ne p1, v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const-string p0, "Invalid setting for setTrustedRecursiveResolverMode"

    .line 14
    .line 15
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return-object p0

    .line 20
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 21
    .line 22
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    return-object p0
.end method

.method public setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setUserCharacteristicPingCurrentVersion(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setWebContentIsolationStrategy(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public setWebFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public setWebManifestEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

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

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/RuntimeSettings;->writeToParcel(Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 12
    .line 13
    .line 14
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 15
    .line 16
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 17
    .line 18
    .line 19
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 20
    .line 21
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 22
    .line 23
    .line 24
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 25
    .line 26
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 27
    .line 28
    .line 29
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 30
    .line 31
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 32
    .line 33
    .line 34
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 35
    .line 36
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 37
    .line 38
    .line 39
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 40
    .line 41
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 42
    .line 43
    .line 44
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 45
    .line 46
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 47
    .line 48
    .line 49
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 50
    .line 51
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    .line 53
    .line 54
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 55
    .line 56
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    .line 58
    .line 59
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 60
    .line 61
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    .line 63
    .line 64
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 65
    .line 66
    if-eqz p2, :cond_0

    .line 67
    .line 68
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    goto :goto_0

    .line 73
    :cond_0
    const/4 p2, 0x0

    .line 74
    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 78
    .line 79
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 83
    .line 84
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    return-void
.end method
