.class public abstract Lfd;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:J

.field public b:J

.field public c:J

.field public d:J

.field public e:J


# direct methods
.method public static a(JJJJ)J
    .locals 6

    .line 1
    const-wide/16 v0, 0x1

    .line 2
    .line 3
    add-long v2, p4, v0

    .line 4
    .line 5
    cmp-long v2, v2, p6

    .line 6
    .line 7
    if-gez v2, :cond_1

    .line 8
    .line 9
    add-long v2, p0, v0

    .line 10
    .line 11
    cmp-long v2, v2, p2

    .line 12
    .line 13
    if-ltz v2, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-wide/16 v2, 0x0

    .line 17
    .line 18
    sub-long/2addr v2, p0

    .line 19
    sub-long v4, p6, p4

    .line 20
    .line 21
    long-to-float v4, v4

    .line 22
    sub-long/2addr p2, p0

    .line 23
    long-to-float p0, p2

    .line 24
    div-float/2addr v4, p0

    .line 25
    long-to-float p0, v2

    .line 26
    mul-float/2addr p0, v4

    .line 27
    float-to-long p0, p0

    .line 28
    const-wide/16 p2, 0x14

    .line 29
    .line 30
    div-long p2, p0, p2

    .line 31
    .line 32
    add-long/2addr p0, p4

    .line 33
    const-wide/16 v2, 0xbc

    .line 34
    .line 35
    sub-long/2addr p0, v2

    .line 36
    sub-long/2addr p0, p2

    .line 37
    sub-long/2addr p6, v0

    .line 38
    sget-object p2, Lb11;->a:Ljava/lang/String;

    .line 39
    .line 40
    invoke-static {p0, p1, p6, p7}, Ljava/lang/Math;->min(JJ)J

    .line 41
    .line 42
    .line 43
    move-result-wide p0

    .line 44
    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    .line 45
    .line 46
    .line 47
    move-result-wide p0

    .line 48
    return-wide p0

    .line 49
    :cond_1
    :goto_0
    return-wide p4
.end method
