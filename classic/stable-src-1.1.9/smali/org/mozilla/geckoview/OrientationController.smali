.class public Lorg/mozilla/geckoview/OrientationController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;
    }
.end annotation


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/OrientationController;->mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    .line 5
    .line 6
    return-object p0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/OrientationController;->mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    .line 5
    .line 6
    return-void
.end method
