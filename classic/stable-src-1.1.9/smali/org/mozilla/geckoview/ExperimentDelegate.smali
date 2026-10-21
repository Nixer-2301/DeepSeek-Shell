.class public interface abstract Lorg/mozilla/geckoview/ExperimentDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;
    }
.end annotation


# virtual methods
.method public onGetExperimentFeature(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    .line 10
    .line 11
    const/4 v0, -0x4

    .line 12
    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-object p0
.end method

.method public onRecordExperimentExposureEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    .line 10
    .line 11
    const/4 p2, -0x4

    .line 12
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-object p0
.end method

.method public onRecordExposureEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    .line 10
    .line 11
    const/4 v0, -0x4

    .line 12
    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-object p0
.end method

.method public onRecordMalformedConfigurationEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    .line 10
    .line 11
    const/4 p2, -0x4

    .line 12
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    return-object p0
.end method
