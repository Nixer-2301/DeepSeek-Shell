.class public final Lcz0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lvy0;

.field public final b:I

.field public final c:[J

.field public final d:[I

.field public final e:[J

.field public final f:[I

.field public final g:J


# direct methods
.method public constructor <init>(Lvy0;[J[I[J[IJI)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    array-length v0, p3

    .line 5
    array-length v1, p4

    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x1

    .line 8
    if-ne v0, v1, :cond_0

    .line 9
    .line 10
    move v0, v3

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move v0, v2

    .line 13
    :goto_0
    invoke-static {v0}, Lza2;->f(Z)V

    .line 14
    .line 15
    .line 16
    array-length v0, p2

    .line 17
    array-length v1, p4

    .line 18
    if-ne v0, v1, :cond_1

    .line 19
    .line 20
    move v0, v3

    .line 21
    goto :goto_1

    .line 22
    :cond_1
    move v0, v2

    .line 23
    :goto_1
    invoke-static {v0}, Lza2;->f(Z)V

    .line 24
    .line 25
    .line 26
    array-length v0, p5

    .line 27
    array-length v1, p4

    .line 28
    if-ne v0, v1, :cond_2

    .line 29
    .line 30
    move v2, v3

    .line 31
    :cond_2
    invoke-static {v2}, Lza2;->f(Z)V

    .line 32
    .line 33
    .line 34
    iput-object p1, p0, Lcz0;->a:Lvy0;

    .line 35
    .line 36
    iput-object p2, p0, Lcz0;->c:[J

    .line 37
    .line 38
    iput-object p3, p0, Lcz0;->d:[I

    .line 39
    .line 40
    iput-object p4, p0, Lcz0;->e:[J

    .line 41
    .line 42
    iput-object p5, p0, Lcz0;->f:[I

    .line 43
    .line 44
    iput-wide p6, p0, Lcz0;->g:J

    .line 45
    .line 46
    iput p8, p0, Lcz0;->b:I

    .line 47
    .line 48
    array-length p0, p5

    .line 49
    if-lez p0, :cond_3

    .line 50
    .line 51
    array-length p0, p5

    .line 52
    sub-int/2addr p0, v3

    .line 53
    aget p1, p5, p0

    .line 54
    .line 55
    const/high16 p2, 0x20000000

    .line 56
    .line 57
    or-int/2addr p1, p2

    .line 58
    aput p1, p5, p0

    .line 59
    .line 60
    :cond_3
    return-void
.end method
