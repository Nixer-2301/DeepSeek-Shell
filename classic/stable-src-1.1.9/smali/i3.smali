.class public final Li3;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x127891154ad5ff62L


# instance fields
.field public c:D

.field public j:D

.field public k:D

.field public l:D

.field public m:D

.field public n:D

.field public transient o:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Li3;->o:I

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 35
    iput-wide v0, p0, Li3;->l:D

    iput-wide v0, p0, Li3;->c:D

    const-wide/16 v0, 0x0

    .line 36
    iput-wide v0, p0, Li3;->n:D

    iput-wide v0, p0, Li3;->m:D

    iput-wide v0, p0, Li3;->k:D

    iput-wide v0, p0, Li3;->j:D

    return-void
.end method

.method public constructor <init>(Li3;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget v0, p1, Li3;->o:I

    .line 5
    .line 6
    iput v0, p0, Li3;->o:I

    .line 7
    .line 8
    iget-wide v0, p1, Li3;->c:D

    .line 9
    .line 10
    iput-wide v0, p0, Li3;->c:D

    .line 11
    .line 12
    iget-wide v0, p1, Li3;->j:D

    .line 13
    .line 14
    iput-wide v0, p0, Li3;->j:D

    .line 15
    .line 16
    iget-wide v0, p1, Li3;->k:D

    .line 17
    .line 18
    iput-wide v0, p0, Li3;->k:D

    .line 19
    .line 20
    iget-wide v0, p1, Li3;->l:D

    .line 21
    .line 22
    iput-wide v0, p0, Li3;->l:D

    .line 23
    .line 24
    iget-wide v0, p1, Li3;->m:D

    .line 25
    .line 26
    iput-wide v0, p0, Li3;->m:D

    .line 27
    .line 28
    iget-wide v0, p1, Li3;->n:D

    .line 29
    .line 30
    iput-wide v0, p0, Li3;->n:D

    .line 31
    .line 32
    return-void
.end method

.method public static d(DD)Li3;
    .locals 3

    .line 1
    new-instance v0, Li3;

    .line 2
    .line 3
    invoke-direct {v0}, Li3;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-wide p0, v0, Li3;->c:D

    .line 7
    .line 8
    iput-wide p2, v0, Li3;->l:D

    .line 9
    .line 10
    const-wide/16 v1, 0x0

    .line 11
    .line 12
    iput-wide v1, v0, Li3;->n:D

    .line 13
    .line 14
    iput-wide v1, v0, Li3;->m:D

    .line 15
    .line 16
    iput-wide v1, v0, Li3;->k:D

    .line 17
    .line 18
    iput-wide v1, v0, Li3;->j:D

    .line 19
    .line 20
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 21
    .line 22
    cmpl-double p0, p0, v1

    .line 23
    .line 24
    if-nez p0, :cond_1

    .line 25
    .line 26
    cmpl-double p0, p2, v1

    .line 27
    .line 28
    if-eqz p0, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const/4 p0, 0x0

    .line 32
    iput p0, v0, Li3;->o:I

    .line 33
    .line 34
    return-object v0

    .line 35
    :cond_1
    :goto_0
    const/4 p0, -0x1

    .line 36
    iput p0, v0, Li3;->o:I

    .line 37
    .line 38
    return-object v0
.end method

.method public static e(DD)Li3;
    .locals 3

    .line 1
    new-instance v0, Li3;

    .line 2
    .line 3
    invoke-direct {v0}, Li3;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 7
    .line 8
    iput-wide v1, v0, Li3;->l:D

    .line 9
    .line 10
    iput-wide v1, v0, Li3;->c:D

    .line 11
    .line 12
    const-wide/16 v1, 0x0

    .line 13
    .line 14
    iput-wide v1, v0, Li3;->j:D

    .line 15
    .line 16
    iput-wide v1, v0, Li3;->k:D

    .line 17
    .line 18
    iput-wide p0, v0, Li3;->m:D

    .line 19
    .line 20
    iput-wide p2, v0, Li3;->n:D

    .line 21
    .line 22
    cmpl-double p0, p0, v1

    .line 23
    .line 24
    if-nez p0, :cond_0

    .line 25
    .line 26
    cmpl-double p0, p2, v1

    .line 27
    .line 28
    if-nez p0, :cond_0

    .line 29
    .line 30
    const/4 p0, 0x0

    .line 31
    iput p0, v0, Li3;->o:I

    .line 32
    .line 33
    return-object v0

    .line 34
    :cond_0
    const/4 p0, 0x1

    .line 35
    iput p0, v0, Li3;->o:I

    .line 36
    .line 37
    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2
    .line 3
    .line 4
    const/4 p1, -0x1

    .line 5
    iput p1, p0, Li3;->o:I

    .line 6
    .line 7
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a(Li3;)V
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v2, v1, Li3;->c:D

    .line 6
    .line 7
    iget-wide v4, v0, Li3;->c:D

    .line 8
    .line 9
    mul-double v6, v2, v4

    .line 10
    .line 11
    iget-wide v8, v1, Li3;->j:D

    .line 12
    .line 13
    iget-wide v10, v0, Li3;->k:D

    .line 14
    .line 15
    mul-double v12, v8, v10

    .line 16
    .line 17
    add-double/2addr v12, v6

    .line 18
    iget-wide v6, v0, Li3;->j:D

    .line 19
    .line 20
    mul-double/2addr v2, v6

    .line 21
    iget-wide v14, v0, Li3;->l:D

    .line 22
    .line 23
    mul-double/2addr v8, v14

    .line 24
    add-double/2addr v8, v2

    .line 25
    iget-wide v2, v1, Li3;->k:D

    .line 26
    .line 27
    mul-double v16, v2, v4

    .line 28
    .line 29
    move-wide/from16 v18, v2

    .line 30
    .line 31
    iget-wide v2, v1, Li3;->l:D

    .line 32
    .line 33
    mul-double v20, v2, v10

    .line 34
    .line 35
    move-wide/from16 v22, v2

    .line 36
    .line 37
    add-double v2, v20, v16

    .line 38
    .line 39
    mul-double v16, v18, v6

    .line 40
    .line 41
    mul-double v18, v22, v14

    .line 42
    .line 43
    move-wide/from16 v20, v4

    .line 44
    .line 45
    add-double v4, v18, v16

    .line 46
    .line 47
    move-wide/from16 v16, v6

    .line 48
    .line 49
    iget-wide v6, v1, Li3;->m:D

    .line 50
    .line 51
    mul-double v18, v6, v20

    .line 52
    .line 53
    move-wide/from16 v20, v6

    .line 54
    .line 55
    iget-wide v6, v1, Li3;->n:D

    .line 56
    .line 57
    mul-double/2addr v10, v6

    .line 58
    add-double v10, v10, v18

    .line 59
    .line 60
    move-wide/from16 v18, v6

    .line 61
    .line 62
    iget-wide v6, v0, Li3;->m:D

    .line 63
    .line 64
    add-double/2addr v10, v6

    .line 65
    mul-double v6, v20, v16

    .line 66
    .line 67
    mul-double v14, v14, v18

    .line 68
    .line 69
    add-double/2addr v14, v6

    .line 70
    iget-wide v6, v0, Li3;->n:D

    .line 71
    .line 72
    add-double/2addr v14, v6

    .line 73
    const/4 v1, -0x1

    .line 74
    iput v1, v0, Li3;->o:I

    .line 75
    .line 76
    iput-wide v12, v0, Li3;->c:D

    .line 77
    .line 78
    iput-wide v8, v0, Li3;->j:D

    .line 79
    .line 80
    iput-wide v2, v0, Li3;->k:D

    .line 81
    .line 82
    iput-wide v4, v0, Li3;->l:D

    .line 83
    .line 84
    iput-wide v10, v0, Li3;->m:D

    .line 85
    .line 86
    iput-wide v14, v0, Li3;->n:D

    .line 87
    .line 88
    return-void
.end method

.method public final c([D)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-wide v1, p0, Li3;->c:D

    .line 3
    .line 4
    aput-wide v1, p1, v0

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    iget-wide v1, p0, Li3;->j:D

    .line 8
    .line 9
    aput-wide v1, p1, v0

    .line 10
    .line 11
    const/4 v0, 0x2

    .line 12
    iget-wide v1, p0, Li3;->k:D

    .line 13
    .line 14
    aput-wide v1, p1, v0

    .line 15
    .line 16
    const/4 v0, 0x3

    .line 17
    iget-wide v1, p0, Li3;->l:D

    .line 18
    .line 19
    aput-wide v1, p1, v0

    .line 20
    .line 21
    array-length v0, p1

    .line 22
    const/4 v1, 0x4

    .line 23
    if-le v0, v1, :cond_0

    .line 24
    .line 25
    iget-wide v2, p0, Li3;->m:D

    .line 26
    .line 27
    aput-wide v2, p1, v1

    .line 28
    .line 29
    const/4 v0, 0x5

    .line 30
    iget-wide v1, p0, Li3;->n:D

    .line 31
    .line 32
    aput-wide v1, p1, v0

    .line 33
    .line 34
    :cond_0
    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .locals 0

    .line 1
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    return-object p0

    .line 6
    :catch_0
    new-instance p0, Ljava/lang/InternalError;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/InternalError;-><init>()V

    .line 9
    .line 10
    .line 11
    throw p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p1, p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Li3;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    check-cast p1, Li3;

    .line 11
    .line 12
    iget-wide v3, p0, Li3;->c:D

    .line 13
    .line 14
    iget-wide v5, p1, Li3;->c:D

    .line 15
    .line 16
    cmpl-double v1, v3, v5

    .line 17
    .line 18
    if-nez v1, :cond_1

    .line 19
    .line 20
    iget-wide v3, p0, Li3;->k:D

    .line 21
    .line 22
    iget-wide v5, p1, Li3;->k:D

    .line 23
    .line 24
    cmpl-double v1, v3, v5

    .line 25
    .line 26
    if-nez v1, :cond_1

    .line 27
    .line 28
    iget-wide v3, p0, Li3;->m:D

    .line 29
    .line 30
    iget-wide v5, p1, Li3;->m:D

    .line 31
    .line 32
    cmpl-double v1, v3, v5

    .line 33
    .line 34
    if-nez v1, :cond_1

    .line 35
    .line 36
    iget-wide v3, p0, Li3;->j:D

    .line 37
    .line 38
    iget-wide v5, p1, Li3;->j:D

    .line 39
    .line 40
    cmpl-double v1, v3, v5

    .line 41
    .line 42
    if-nez v1, :cond_1

    .line 43
    .line 44
    iget-wide v3, p0, Li3;->l:D

    .line 45
    .line 46
    iget-wide v5, p1, Li3;->l:D

    .line 47
    .line 48
    cmpl-double v1, v3, v5

    .line 49
    .line 50
    if-nez v1, :cond_1

    .line 51
    .line 52
    iget-wide v3, p0, Li3;->n:D

    .line 53
    .line 54
    iget-wide p0, p1, Li3;->n:D

    .line 55
    .line 56
    cmpl-double p0, v3, p0

    .line 57
    .line 58
    if-nez p0, :cond_1

    .line 59
    .line 60
    return v0

    .line 61
    :cond_1
    return v2
.end method

.method public final f(DD)V
    .locals 0

    .line 1
    invoke-static {p1, p2, p3, p4}, Li3;->d(DD)Li3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Li3;->a(Li3;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final g()Landroid/graphics/Matrix;
    .locals 8

    .line 1
    new-instance v0, Landroid/graphics/Matrix;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-wide v1, p0, Li3;->c:D

    .line 7
    .line 8
    double-to-float v1, v1

    .line 9
    iget-wide v2, p0, Li3;->k:D

    .line 10
    .line 11
    double-to-float v2, v2

    .line 12
    iget-wide v3, p0, Li3;->m:D

    .line 13
    .line 14
    double-to-float v3, v3

    .line 15
    iget-wide v4, p0, Li3;->j:D

    .line 16
    .line 17
    double-to-float v4, v4

    .line 18
    iget-wide v5, p0, Li3;->l:D

    .line 19
    .line 20
    double-to-float v5, v5

    .line 21
    iget-wide v6, p0, Li3;->n:D

    .line 22
    .line 23
    double-to-float p0, v6

    .line 24
    const/16 v6, 0x9

    .line 25
    .line 26
    new-array v6, v6, [F

    .line 27
    .line 28
    const/4 v7, 0x0

    .line 29
    aput v1, v6, v7

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    aput v2, v6, v1

    .line 33
    .line 34
    const/4 v1, 0x2

    .line 35
    aput v3, v6, v1

    .line 36
    .line 37
    const/4 v1, 0x3

    .line 38
    aput v4, v6, v1

    .line 39
    .line 40
    const/4 v1, 0x4

    .line 41
    aput v5, v6, v1

    .line 42
    .line 43
    const/4 v1, 0x5

    .line 44
    aput p0, v6, v1

    .line 45
    .line 46
    const/4 p0, 0x6

    .line 47
    const/4 v1, 0x0

    .line 48
    aput v1, v6, p0

    .line 49
    .line 50
    const/4 p0, 0x7

    .line 51
    aput v1, v6, p0

    .line 52
    .line 53
    const/high16 p0, 0x3f800000    # 1.0f

    .line 54
    .line 55
    const/16 v1, 0x8

    .line 56
    .line 57
    aput p0, v6, v1

    .line 58
    .line 59
    invoke-virtual {v0, v6}, Landroid/graphics/Matrix;->setValues([F)V

    .line 60
    .line 61
    .line 62
    return-object v0
.end method

.method public final h(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 8

    .line 1
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    float-to-double v0, v0

    .line 4
    iget-wide v2, p0, Li3;->c:D

    .line 5
    .line 6
    mul-double/2addr v2, v0

    .line 7
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 8
    .line 9
    float-to-double v4, p1

    .line 10
    iget-wide v6, p0, Li3;->k:D

    .line 11
    .line 12
    mul-double/2addr v6, v4

    .line 13
    add-double/2addr v6, v2

    .line 14
    iget-wide v2, p0, Li3;->m:D

    .line 15
    .line 16
    add-double/2addr v6, v2

    .line 17
    double-to-float p1, v6

    .line 18
    iget-wide v2, p0, Li3;->j:D

    .line 19
    .line 20
    mul-double/2addr v0, v2

    .line 21
    iget-wide v2, p0, Li3;->l:D

    .line 22
    .line 23
    mul-double/2addr v4, v2

    .line 24
    add-double/2addr v4, v0

    .line 25
    iget-wide v0, p0, Li3;->n:D

    .line 26
    .line 27
    add-double/2addr v4, v0

    .line 28
    double-to-float p0, v4

    .line 29
    invoke-virtual {p2, p1, p0}, Landroid/graphics/PointF;->set(FF)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final i([F[F)V
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    move v2, v1

    .line 4
    move v1, v0

    .line 5
    :goto_0
    add-int/lit8 v2, v2, -0x1

    .line 6
    .line 7
    if-ltz v2, :cond_0

    .line 8
    .line 9
    aget v3, p1, v0

    .line 10
    .line 11
    add-int/lit8 v4, v0, 0x1

    .line 12
    .line 13
    aget v4, p1, v4

    .line 14
    .line 15
    float-to-double v5, v3

    .line 16
    iget-wide v7, p0, Li3;->c:D

    .line 17
    .line 18
    mul-double/2addr v7, v5

    .line 19
    float-to-double v3, v4

    .line 20
    iget-wide v9, p0, Li3;->k:D

    .line 21
    .line 22
    mul-double/2addr v9, v3

    .line 23
    add-double/2addr v9, v7

    .line 24
    iget-wide v7, p0, Li3;->m:D

    .line 25
    .line 26
    add-double/2addr v9, v7

    .line 27
    double-to-float v7, v9

    .line 28
    aput v7, p2, v1

    .line 29
    .line 30
    add-int/lit8 v7, v1, 0x1

    .line 31
    .line 32
    iget-wide v8, p0, Li3;->j:D

    .line 33
    .line 34
    mul-double/2addr v5, v8

    .line 35
    iget-wide v8, p0, Li3;->l:D

    .line 36
    .line 37
    mul-double/2addr v3, v8

    .line 38
    add-double/2addr v3, v5

    .line 39
    iget-wide v5, p0, Li3;->n:D

    .line 40
    .line 41
    add-double/2addr v3, v5

    .line 42
    double-to-float v3, v3

    .line 43
    aput v3, p2, v7

    .line 44
    .line 45
    add-int/lit8 v0, v0, 0x2

    .line 46
    .line 47
    add-int/lit8 v1, v1, 0x2

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-class v1, Li3;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "[["

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    iget-wide v1, p0, Li3;->c:D

    .line 21
    .line 22
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string v1, ", "

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-wide v2, p0, Li3;->k:D

    .line 31
    .line 32
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-wide v2, p0, Li3;->m:D

    .line 39
    .line 40
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v2, "], ["

    .line 44
    .line 45
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-wide v2, p0, Li3;->j:D

    .line 49
    .line 50
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    iget-wide v2, p0, Li3;->l:D

    .line 57
    .line 58
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    iget-wide v1, p0, Li3;->n:D

    .line 65
    .line 66
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    const-string p0, "]]"

    .line 70
    .line 71
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    return-object p0
.end method
