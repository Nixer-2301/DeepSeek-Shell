.class public final Li61;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyr0;


# instance fields
.field public final a:J

.field public final b:I

.field public final c:J

.field public final d:I

.field public final e:J

.field public final f:J

.field public final g:[J


# direct methods
.method public constructor <init>(JIJJ[J)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Li61;->a:J

    .line 5
    .line 6
    iput p3, p0, Li61;->b:I

    .line 7
    .line 8
    iput-wide p4, p0, Li61;->c:J

    .line 9
    .line 10
    int-to-long v0, p3

    .line 11
    sub-long v0, p6, v0

    .line 12
    .line 13
    invoke-static {v0, v1, p4, p5}, Lz92;->a(JJ)I

    .line 14
    .line 15
    .line 16
    move-result p3

    .line 17
    iput p3, p0, Li61;->d:I

    .line 18
    .line 19
    iput-wide p6, p0, Li61;->e:J

    .line 20
    .line 21
    iput-object p8, p0, Li61;->g:[J

    .line 22
    .line 23
    const-wide/16 p3, -0x1

    .line 24
    .line 25
    cmp-long p5, p6, p3

    .line 26
    .line 27
    if-nez p5, :cond_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    add-long p3, p1, p6

    .line 31
    .line 32
    :goto_0
    iput-wide p3, p0, Li61;->f:J

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Li61;->f:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final b()Z
    .locals 0

    .line 1
    iget-object p0, p0, Li61;->g:[J

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final c(J)J
    .locals 12

    .line 1
    iget-wide v0, p0, Li61;->a:J

    .line 2
    .line 3
    sub-long/2addr p1, v0

    .line 4
    invoke-virtual {p0}, Li61;->b()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_3

    .line 9
    .line 10
    iget v0, p0, Li61;->b:I

    .line 11
    .line 12
    int-to-long v0, v0

    .line 13
    cmp-long v0, p1, v0

    .line 14
    .line 15
    if-gtz v0, :cond_0

    .line 16
    .line 17
    goto :goto_2

    .line 18
    :cond_0
    iget-object v0, p0, Li61;->g:[J

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    long-to-double p1, p1

    .line 24
    const-wide/high16 v1, 0x4070000000000000L    # 256.0

    .line 25
    .line 26
    mul-double/2addr p1, v1

    .line 27
    iget-wide v1, p0, Li61;->e:J

    .line 28
    .line 29
    long-to-double v1, v1

    .line 30
    div-double/2addr p1, v1

    .line 31
    double-to-long v1, p1

    .line 32
    const/4 v3, 0x1

    .line 33
    invoke-static {v0, v1, v2, v3}, Lb11;->e([JJZ)I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    int-to-long v2, v1

    .line 38
    iget-wide v4, p0, Li61;->c:J

    .line 39
    .line 40
    mul-long/2addr v2, v4

    .line 41
    const-wide/16 v6, 0x64

    .line 42
    .line 43
    div-long/2addr v2, v6

    .line 44
    aget-wide v8, v0, v1

    .line 45
    .line 46
    add-int/lit8 p0, v1, 0x1

    .line 47
    .line 48
    int-to-long v10, p0

    .line 49
    mul-long/2addr v4, v10

    .line 50
    div-long/2addr v4, v6

    .line 51
    const/16 v6, 0x63

    .line 52
    .line 53
    if-ne v1, v6, :cond_1

    .line 54
    .line 55
    const-wide/16 v0, 0x100

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    aget-wide v6, v0, p0

    .line 59
    .line 60
    move-wide v0, v6

    .line 61
    :goto_0
    cmp-long p0, v8, v0

    .line 62
    .line 63
    if-nez p0, :cond_2

    .line 64
    .line 65
    const-wide/16 p0, 0x0

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    long-to-double v6, v8

    .line 69
    sub-double/2addr p1, v6

    .line 70
    sub-long/2addr v0, v8

    .line 71
    long-to-double v0, v0

    .line 72
    div-double p0, p1, v0

    .line 73
    .line 74
    :goto_1
    sub-long/2addr v4, v2

    .line 75
    long-to-double v0, v4

    .line 76
    mul-double/2addr p0, v0

    .line 77
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    .line 78
    .line 79
    .line 80
    move-result-wide p0

    .line 81
    add-long/2addr p0, v2

    .line 82
    return-wide p0

    .line 83
    :cond_3
    :goto_2
    const-wide/16 p0, 0x0

    .line 84
    .line 85
    return-wide p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Li61;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()J
    .locals 2

    .line 1
    iget-wide v0, p0, Li61;->c:J

    .line 2
    .line 3
    return-wide v0
.end method
