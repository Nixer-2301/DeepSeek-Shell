.class public final Lcj;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyr0;
.implements Lwr0;


# instance fields
.field public final a:J

.field public final b:I

.field public final c:J

.field public final d:I

.field public final e:J

.field public final f:Z

.field public final g:J

.field public final h:J


# direct methods
.method public constructor <init>(JJIIZJI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p3, p0, Lcj;->a:J

    .line 5
    .line 6
    const/4 p10, -0x1

    .line 7
    if-ne p6, p10, :cond_0

    .line 8
    .line 9
    const/4 p6, 0x1

    .line 10
    :cond_0
    iput p6, p0, Lcj;->b:I

    .line 11
    .line 12
    iput p5, p0, Lcj;->d:I

    .line 13
    .line 14
    iput-boolean p7, p0, Lcj;->f:Z

    .line 15
    .line 16
    const-wide/16 p6, -0x1

    .line 17
    .line 18
    cmp-long p10, p1, p6

    .line 19
    .line 20
    if-nez p10, :cond_1

    .line 21
    .line 22
    iput-wide p6, p0, Lcj;->c:J

    .line 23
    .line 24
    const-wide p3, -0x7fffffffffffffffL    # -4.9E-324

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    iput-wide p3, p0, Lcj;->e:J

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    sub-long p3, p1, p3

    .line 33
    .line 34
    iput-wide p3, p0, Lcj;->c:J

    .line 35
    .line 36
    const-wide/16 p6, 0x0

    .line 37
    .line 38
    invoke-static {p6, p7, p3, p4}, Ljava/lang/Math;->max(JJ)J

    .line 39
    .line 40
    .line 41
    move-result-wide p3

    .line 42
    const-wide/32 p6, 0x7a1200

    .line 43
    .line 44
    .line 45
    mul-long/2addr p3, p6

    .line 46
    int-to-long p5, p5

    .line 47
    div-long/2addr p3, p5

    .line 48
    iput-wide p3, p0, Lcj;->e:J

    .line 49
    .line 50
    :goto_0
    iput-wide p8, p0, Lcj;->g:J

    .line 51
    .line 52
    const-wide/16 p3, -0x1

    .line 53
    .line 54
    cmp-long p5, p1, p3

    .line 55
    .line 56
    if-eqz p5, :cond_2

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    move-wide p1, p3

    .line 60
    :goto_1
    iput-wide p1, p0, Lcj;->h:J

    .line 61
    .line 62
    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcj;->h:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final b()Z
    .locals 4

    .line 1
    iget-wide v0, p0, Lcj;->c:J

    .line 2
    .line 3
    const-wide/16 v2, -0x1

    .line 4
    .line 5
    cmp-long v0, v0, v2

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    iget-boolean p0, p0, Lcj;->f:Z

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public final c(J)J
    .locals 4

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iget-wide v2, p0, Lcj;->a:J

    .line 4
    .line 5
    sub-long/2addr p1, v2

    .line 6
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    .line 7
    .line 8
    .line 9
    move-result-wide p1

    .line 10
    const-wide/32 v0, 0x7a1200

    .line 11
    .line 12
    .line 13
    mul-long/2addr p1, v0

    .line 14
    iget p0, p0, Lcj;->d:I

    .line 15
    .line 16
    int-to-long v0, p0

    .line 17
    div-long/2addr p1, v0

    .line 18
    return-wide p1
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lcj;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()J
    .locals 4

    .line 1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    iget-wide v2, p0, Lcj;->g:J

    .line 7
    .line 8
    cmp-long v0, v2, v0

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return-wide v2

    .line 13
    :cond_0
    iget-wide v0, p0, Lcj;->e:J

    .line 14
    .line 15
    return-wide v0
.end method
