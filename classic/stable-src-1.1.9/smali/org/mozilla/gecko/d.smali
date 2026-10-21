.class public final Lorg/mozilla/gecko/d;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:J

.field public final b:[Ley;

.field public final c:D

.field public final d:J


# direct methods
.method public constructor <init>(J[Ljava/lang/StackTraceElement;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lorg/mozilla/gecko/d;->a:J

    .line 5
    .line 6
    array-length p1, p3

    .line 7
    new-array p1, p1, [Ley;

    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/gecko/d;->b:[Ley;

    .line 10
    .line 11
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 12
    .line 13
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    const-wide/16 v0, 0x0

    .line 18
    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->a()D

    .line 22
    .line 23
    .line 24
    move-result-wide p1

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    move-wide p1, v0

    .line 27
    :goto_0
    iput-wide p1, p0, Lorg/mozilla/gecko/d;->c:D

    .line 28
    .line 29
    cmpl-double p1, p1, v0

    .line 30
    .line 31
    if-nez p1, :cond_1

    .line 32
    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 34
    .line 35
    .line 36
    move-result-wide p1

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    const-wide/16 p1, 0x0

    .line 39
    .line 40
    :goto_1
    iput-wide p1, p0, Lorg/mozilla/gecko/d;->d:J

    .line 41
    .line 42
    const/4 p1, 0x0

    .line 43
    :goto_2
    array-length p2, p3

    .line 44
    if-ge p1, p2, :cond_2

    .line 45
    .line 46
    iget-object p2, p0, Lorg/mozilla/gecko/d;->b:[Ley;

    .line 47
    .line 48
    array-length v0, p3

    .line 49
    add-int/lit8 v0, v0, -0x1

    .line 50
    .line 51
    sub-int/2addr v0, p1

    .line 52
    new-instance v1, Ley;

    .line 53
    .line 54
    aget-object v2, p3, p1

    .line 55
    .line 56
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    aget-object v3, p3, p1

    .line 61
    .line 62
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-direct {v1, v2, v3}, Ley;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    aput-object v1, p2, v0

    .line 70
    .line 71
    add-int/lit8 p1, p1, 0x1

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_2
    return-void
.end method
