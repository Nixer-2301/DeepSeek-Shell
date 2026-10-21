.class final Lorg/mozilla/geckoview/GeckoFontScaleListener;
.super Landroid/database/ContentObserver;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final DEFAULT_FONT_SCALE:F = 1.0f

.field private static final LOGTAG:Ljava/lang/String; = "GeckoFontScaleListener"

.field private static final sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;


# instance fields
.field private mApplicationContext:Landroid/content/Context;

.field private mAttached:Z

.field private mEnabled:Z

.field private mPrevGeckoFontScale:F

.field private mRunning:Z

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    sget-object v0, Lux0;->b:Landroid/os/Handler;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 2
    .line 3
    return-object v0
.end method

.method private onEnabledChange()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->start()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method private onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V
    .locals 1

    .line 1
    if-nez p2, :cond_1

    .line 2
    .line 3
    const-string p2, "font_scale"

    .line 4
    .line 5
    const/high16 v0, 0x3f800000    # 1.0f

    .line 6
    .line 7
    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    const/4 p2, 0x0

    .line 12
    cmpg-float p2, p1, p2

    .line 13
    .line 14
    if-gez p2, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move v0, p1

    .line 18
    goto :goto_0

    .line 19
    :cond_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 20
    .line 21
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method private start()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 7
    .line 8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    iput v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 13
    .line 14
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const-string v1, "font_scale"

    .line 21
    .line 22
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    const/4 v2, 0x0

    .line 27
    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 28
    .line 29
    .line 30
    invoke-direct {p0, v0, v2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 31
    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 35
    .line 36
    return-void
.end method

.method private stop()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    const-string p0, "GeckoFontScaleListener"

    .line 9
    .line 10
    const-string p1, "Already attached!"

    .line 11
    .line 12
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 18
    .line 19
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 26
    .line 27
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public detachFromContext()V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    const-string p0, "GeckoFontScaleListener"

    .line 9
    .line 10
    const-string v0, "Already detached!"

    .line 11
    .line 12
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 21
    .line 22
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 26
    .line 27
    return-void
.end method

.method public getEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    .line 2
    .line 3
    return p0
.end method

.method public onChange(Z)V
    .locals 1

    .line 1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 7
    .line 8
    .line 9
    return-void
.end method
