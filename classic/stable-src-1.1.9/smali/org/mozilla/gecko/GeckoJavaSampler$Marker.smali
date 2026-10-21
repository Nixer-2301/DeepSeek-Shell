.class Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Marker"
.end annotation


# instance fields
.field private final mEndJavaTime:J

.field private final mEndTime:D

.field private final mJavaTime:J

.field private final mMarkerName:Ljava/lang/String;

.field private final mText:Ljava/lang/String;

.field private final mThreadId:J

.field private final mTime:D


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1, p2}, Lorg/mozilla/gecko/GeckoJavaSampler;->c(J)J

    .line 5
    .line 6
    .line 7
    move-result-wide p1

    .line 8
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mThreadId:J

    .line 9
    .line 10
    iput-object p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mMarkerName:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p6, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mText:Ljava/lang/String;

    .line 13
    .line 14
    const-wide/16 p1, 0x0

    .line 15
    .line 16
    const-wide/16 v0, 0x0

    .line 17
    .line 18
    if-eqz p4, :cond_3

    .line 19
    .line 20
    invoke-virtual {p4}, Ljava/lang/Double;->doubleValue()D

    .line 21
    .line 22
    .line 23
    move-result-wide p3

    .line 24
    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 25
    .line 26
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 27
    .line 28
    if-eqz p5, :cond_0

    .line 29
    .line 30
    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    .line 31
    .line 32
    .line 33
    move-result-wide p1

    .line 34
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 35
    .line 36
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    sget-object p3, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 40
    .line 41
    invoke-static {p3}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 42
    .line 43
    .line 44
    move-result p3

    .line 45
    if-eqz p3, :cond_1

    .line 46
    .line 47
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->a()D

    .line 48
    .line 49
    .line 50
    move-result-wide p3

    .line 51
    goto :goto_0

    .line 52
    :cond_1
    move-wide p3, p1

    .line 53
    :goto_0
    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 54
    .line 55
    cmpl-double p1, p3, p1

    .line 56
    .line 57
    if-nez p1, :cond_2

    .line 58
    .line 59
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 60
    .line 61
    .line 62
    move-result-wide v0

    .line 63
    :cond_2
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    .line 64
    .line 65
    return-void

    .line 66
    :cond_3
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 67
    .line 68
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    .line 69
    .line 70
    if-eqz p5, :cond_4

    .line 71
    .line 72
    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    .line 73
    .line 74
    .line 75
    move-result-wide p1

    .line 76
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 77
    .line 78
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 79
    .line 80
    return-void

    .line 81
    :cond_4
    sget-object p3, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 82
    .line 83
    invoke-static {p3}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 84
    .line 85
    .line 86
    move-result p3

    .line 87
    if-eqz p3, :cond_5

    .line 88
    .line 89
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->a()D

    .line 90
    .line 91
    .line 92
    move-result-wide p3

    .line 93
    goto :goto_1

    .line 94
    :cond_5
    move-wide p3, p1

    .line 95
    :goto_1
    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 96
    .line 97
    cmpl-double p1, p3, p1

    .line 98
    .line 99
    if-nez p1, :cond_6

    .line 100
    .line 101
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 102
    .line 103
    .line 104
    move-result-wide v0

    .line 105
    :cond_6
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 106
    .line 107
    return-void
.end method


# virtual methods
.method public native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public getEndTime()D
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    .line 2
    .line 3
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    cmp-long v2, v0, v2

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    sub-long/2addr v0, v2

    .line 14
    long-to-double v0, v0

    .line 15
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->a()D

    .line 16
    .line 17
    .line 18
    move-result-wide v2

    .line 19
    add-double/2addr v2, v0

    .line 20
    return-wide v2

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 22
    .line 23
    return-wide v0
.end method

.method public getMarkerName()Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mMarkerName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getMarkerText()Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mText:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getStartTime()D
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 2
    .line 3
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    cmp-long v2, v0, v2

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    sub-long/2addr v0, v2

    .line 14
    long-to-double v0, v0

    .line 15
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->a()D

    .line 16
    .line 17
    .line 18
    move-result-wide v2

    .line 19
    add-double/2addr v2, v0

    .line 20
    return-wide v2

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 22
    .line 23
    return-wide v0
.end method

.method public getThreadId()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mThreadId:J

    .line 2
    .line 3
    return-wide v0
.end method
