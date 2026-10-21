.class public Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlockingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TrackingDbEvent"
.end annotation


# static fields
.field public static final BOUNCETRACKERS_ID:I = 0x7

.field public static final CRYPTOMINERS_ID:I = 0x3

.field public static final FINGERPRINTERS_ID:I = 0x4

.field public static final OTHER_COOKIES_BLOCKED_ID:I = 0x0

.field public static final SOCIAL_ID:I = 0x5

.field public static final SUSPICIOUS_FINGERPRINTERS_ID:I = 0x6

.field public static final TRACKERS_ID:I = 0x1

.field public static final TRACKING_COOKIES_ID:I = 0x2


# instance fields
.field public final count:I

.field public final date:Ljava/lang/String;

.field public final type:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->type:I

    .line 33
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->count:I

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->date:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    const-string v1, "type"

    .line 6
    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    iput v1, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->type:I

    .line 12
    .line 13
    const-string v1, "count"

    .line 14
    .line 15
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->count:I

    .line 20
    .line 21
    const-string v0, "date"

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->date:Ljava/lang/String;

    .line 29
    .line 30
    return-void
.end method
