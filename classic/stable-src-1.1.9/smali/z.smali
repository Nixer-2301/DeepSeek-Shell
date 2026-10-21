.class public abstract Lz;
.super Lv;

# interfaces
.implements Ljava/lang/Iterable;


# static fields
.field public static final k:Lc;


# instance fields
.field public final c:[Lh;

.field public final j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lc;

    .line 2
    .line 3
    const-class v1, Lz;

    .line 4
    .line 5
    const/16 v2, 0x8

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Lc;-><init>(Ljava/lang/Class;I)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lz;->k:Lc;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    sget-object v0, Li;->d:[Lh;

    iput-object v0, p0, Lz;->c:[Lh;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lz;->j:Z

    return-void
.end method

.method public constructor <init>(Li;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_1

    .line 5
    .line 6
    invoke-virtual {p1}, Li;->h()[Lh;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Lz;->c:[Lh;

    .line 11
    .line 12
    array-length p1, p1

    .line 13
    const/4 v0, 0x2

    .line 14
    if-ge p1, v0, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 p1, 0x0

    .line 19
    :goto_0
    iput-boolean p1, p0, Lz;->j:Z

    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    const-string p0, "\'elementVector\' cannot be null"

    .line 23
    .line 24
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    throw p0
.end method

.method public constructor <init>(Z[Lh;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p2, p0, Lz;->c:[Lh;

    if-nez p1, :cond_1

    array-length p1, p2

    const/4 p2, 0x2

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lz;->j:Z

    return-void
.end method

.method public static r(Lh;)[B
    .locals 0

    .line 1
    :try_start_0
    invoke-interface {p0}, Lh;->b()Lv;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lo;->h()[B

    .line 6
    .line 7
    .line 8
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    return-object p0

    .line 10
    :catch_0
    const-string p0, "cannot encode object added to SET"

    .line 11
    .line 12
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0
.end method

.method public static s(Ljava/lang/Object;)Lz;
    .locals 3

    .line 1
    if-eqz p0, :cond_3

    .line 2
    .line 3
    instance-of v0, p0, Lz;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    instance-of v0, p0, Lh;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    move-object v0, p0

    .line 14
    check-cast v0, Lh;

    .line 15
    .line 16
    invoke-interface {v0}, Lh;->b()Lv;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    instance-of v2, v0, Lz;

    .line 21
    .line 22
    if-eqz v2, :cond_2

    .line 23
    .line 24
    check-cast v0, Lz;

    .line 25
    .line 26
    return-object v0

    .line 27
    :cond_1
    instance-of v0, p0, [B

    .line 28
    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    :try_start_0
    sget-object v0, Lz;->k:Lc;

    .line 32
    .line 33
    check-cast p0, [B

    .line 34
    .line 35
    invoke-virtual {v0, p0}, Le0;->c([B)Lv;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    check-cast p0, Lz;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    return-object p0

    .line 42
    :catch_0
    move-exception p0

    .line 43
    const-string v0, "failed to construct set from byte[]: "

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-static {p0, v0}, Loy;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v1

    .line 53
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const-string v0, "unknown object in getInstance: "

    .line 62
    .line 63
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    return-object v1

    .line 71
    :cond_3
    :goto_0
    check-cast p0, Lz;

    .line 72
    .line 73
    return-object p0
.end method

.method public static u([B[B)Z
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    aget-byte v1, p0, v0

    .line 3
    .line 4
    and-int/lit8 v1, v1, -0x21

    .line 5
    .line 6
    aget-byte v2, p1, v0

    .line 7
    .line 8
    and-int/lit8 v2, v2, -0x21

    .line 9
    .line 10
    const/4 v3, 0x1

    .line 11
    if-eq v1, v2, :cond_1

    .line 12
    .line 13
    if-ge v1, v2, :cond_0

    .line 14
    .line 15
    return v3

    .line 16
    :cond_0
    return v0

    .line 17
    :cond_1
    array-length v1, p0

    .line 18
    array-length v2, p1

    .line 19
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    sub-int/2addr v1, v3

    .line 24
    move v2, v3

    .line 25
    :goto_0
    if-ge v2, v1, :cond_4

    .line 26
    .line 27
    aget-byte v4, p0, v2

    .line 28
    .line 29
    aget-byte v5, p1, v2

    .line 30
    .line 31
    if-eq v4, v5, :cond_3

    .line 32
    .line 33
    and-int/lit16 p0, v4, 0xff

    .line 34
    .line 35
    and-int/lit16 p1, v5, 0xff

    .line 36
    .line 37
    if-ge p0, p1, :cond_2

    .line 38
    .line 39
    return v3

    .line 40
    :cond_2
    return v0

    .line 41
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_4
    aget-byte p0, p0, v1

    .line 45
    .line 46
    and-int/lit16 p0, p0, 0xff

    .line 47
    .line 48
    aget-byte p1, p1, v1

    .line 49
    .line 50
    and-int/lit16 p1, p1, 0xff

    .line 51
    .line 52
    if-gt p0, p1, :cond_5

    .line 53
    .line 54
    return v3

    .line 55
    :cond_5
    return v0
.end method


# virtual methods
.method public final hashCode()I
    .locals 3

    .line 1
    iget-object p0, p0, Lz;->c:[Lh;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    add-int/lit8 v1, v0, 0x1

    .line 5
    .line 6
    :goto_0
    add-int/lit8 v0, v0, -0x1

    .line 7
    .line 8
    if-ltz v0, :cond_0

    .line 9
    .line 10
    aget-object v2, p0, v0

    .line 11
    .line 12
    invoke-interface {v2}, Lh;->b()Lv;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v2}, Lv;->hashCode()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    add-int/2addr v1, v2

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    return v1
.end method

.method public final i(Lv;)Z
    .locals 5

    .line 1
    instance-of v0, p1, Lz;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_1

    .line 7
    :cond_0
    check-cast p1, Lz;

    .line 8
    .line 9
    iget-object v0, p0, Lz;->c:[Lh;

    .line 10
    .line 11
    array-length v0, v0

    .line 12
    iget-object v2, p1, Lz;->c:[Lh;

    .line 13
    .line 14
    array-length v2, v2

    .line 15
    if-eq v2, v0, :cond_1

    .line 16
    .line 17
    goto :goto_1

    .line 18
    :cond_1
    invoke-virtual {p0}, Lz;->p()Lv;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Lgl;

    .line 23
    .line 24
    invoke-virtual {p1}, Lz;->p()Lv;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    check-cast p1, Lgl;

    .line 29
    .line 30
    move v2, v1

    .line 31
    :goto_0
    if-ge v2, v0, :cond_3

    .line 32
    .line 33
    iget-object v3, p0, Lz;->c:[Lh;

    .line 34
    .line 35
    aget-object v3, v3, v2

    .line 36
    .line 37
    invoke-interface {v3}, Lh;->b()Lv;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    iget-object v4, p1, Lz;->c:[Lh;

    .line 42
    .line 43
    aget-object v4, v4, v2

    .line 44
    .line 45
    invoke-interface {v4}, Lh;->b()Lv;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    if-eq v3, v4, :cond_2

    .line 50
    .line 51
    invoke-virtual {v3, v4}, Lv;->i(Lv;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-nez v3, :cond_2

    .line 56
    .line 57
    :goto_1
    return v1

    .line 58
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    const/4 p0, 0x1

    .line 62
    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 3

    .line 1
    new-instance v0, Lf7;

    .line 2
    .line 3
    iget-object p0, p0, Lz;->c:[Lh;

    .line 4
    .line 5
    array-length v1, p0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-ge v1, v2, :cond_0

    .line 8
    .line 9
    sget-object p0, Li;->d:[Lh;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, [Lh;->clone()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, [Lh;

    .line 17
    .line 18
    check-cast p0, [Lh;

    .line 19
    .line 20
    :goto_0
    const/4 v1, 0x0

    .line 21
    invoke-direct {v0, p0, v1}, Lf7;-><init>(Ljava/lang/Object;I)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public final k()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public p()Lv;
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    iget-boolean v2, p0, Lz;->j:Z

    .line 4
    .line 5
    iget-object p0, p0, Lz;->c:[Lh;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    goto/16 :goto_4

    .line 10
    .line 11
    :cond_0
    invoke-virtual {p0}, [Lh;->clone()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, [Lh;

    .line 16
    .line 17
    check-cast p0, [Lh;

    .line 18
    .line 19
    array-length v2, p0

    .line 20
    const/4 v3, 0x2

    .line 21
    if-ge v2, v3, :cond_1

    .line 22
    .line 23
    goto/16 :goto_4

    .line 24
    .line 25
    :cond_1
    aget-object v4, p0, v0

    .line 26
    .line 27
    aget-object v5, p0, v1

    .line 28
    .line 29
    invoke-static {v4}, Lz;->r(Lh;)[B

    .line 30
    .line 31
    .line 32
    move-result-object v6

    .line 33
    invoke-static {v5}, Lz;->r(Lh;)[B

    .line 34
    .line 35
    .line 36
    move-result-object v7

    .line 37
    invoke-static {v7, v6}, Lz;->u([B[B)Z

    .line 38
    .line 39
    .line 40
    move-result v8

    .line 41
    if-eqz v8, :cond_2

    .line 42
    .line 43
    move-object v13, v5

    .line 44
    move-object v5, v4

    .line 45
    move-object v4, v13

    .line 46
    move-object v13, v7

    .line 47
    move-object v7, v6

    .line 48
    move-object v6, v13

    .line 49
    :cond_2
    :goto_0
    if-ge v3, v2, :cond_7

    .line 50
    .line 51
    aget-object v8, p0, v3

    .line 52
    .line 53
    invoke-static {v8}, Lz;->r(Lh;)[B

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    invoke-static {v7, v9}, Lz;->u([B[B)Z

    .line 58
    .line 59
    .line 60
    move-result v10

    .line 61
    if-eqz v10, :cond_3

    .line 62
    .line 63
    add-int/lit8 v6, v3, -0x2

    .line 64
    .line 65
    aput-object v4, p0, v6

    .line 66
    .line 67
    move-object v4, v5

    .line 68
    move-object v6, v7

    .line 69
    move-object v5, v8

    .line 70
    move-object v7, v9

    .line 71
    goto :goto_3

    .line 72
    :cond_3
    invoke-static {v6, v9}, Lz;->u([B[B)Z

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    if-eqz v10, :cond_4

    .line 77
    .line 78
    add-int/lit8 v6, v3, -0x2

    .line 79
    .line 80
    aput-object v4, p0, v6

    .line 81
    .line 82
    move-object v4, v8

    .line 83
    move-object v6, v9

    .line 84
    goto :goto_3

    .line 85
    :cond_4
    add-int/lit8 v10, v3, -0x1

    .line 86
    .line 87
    :goto_1
    add-int/lit8 v11, v10, -0x1

    .line 88
    .line 89
    if-lez v11, :cond_6

    .line 90
    .line 91
    add-int/lit8 v10, v10, -0x2

    .line 92
    .line 93
    aget-object v10, p0, v10

    .line 94
    .line 95
    invoke-static {v10}, Lz;->r(Lh;)[B

    .line 96
    .line 97
    .line 98
    move-result-object v12

    .line 99
    invoke-static {v12, v9}, Lz;->u([B[B)Z

    .line 100
    .line 101
    .line 102
    move-result v12

    .line 103
    if-eqz v12, :cond_5

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_5
    aput-object v10, p0, v11

    .line 107
    .line 108
    move v10, v11

    .line 109
    goto :goto_1

    .line 110
    :cond_6
    :goto_2
    aput-object v8, p0, v11

    .line 111
    .line 112
    :goto_3
    add-int/lit8 v3, v3, 0x1

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_7
    add-int/lit8 v3, v2, -0x2

    .line 116
    .line 117
    aput-object v4, p0, v3

    .line 118
    .line 119
    sub-int/2addr v2, v1

    .line 120
    aput-object v5, p0, v2

    .line 121
    .line 122
    :goto_4
    new-instance v2, Lgl;

    .line 123
    .line 124
    invoke-direct {v2, v0, v1, p0}, Lgl;-><init>(IZ[Lh;)V

    .line 125
    .line 126
    .line 127
    const/4 p0, -0x1

    .line 128
    iput p0, v2, Lgl;->m:I

    .line 129
    .line 130
    return-object v2
.end method

.method public q()Lv;
    .locals 3

    .line 1
    new-instance v0, Lgl;

    .line 2
    .line 3
    iget-object v1, p0, Lz;->c:[Lh;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    iget-boolean p0, p0, Lz;->j:Z

    .line 7
    .line 8
    invoke-direct {v0, v2, p0, v1}, Lgl;-><init>(IZ[Lh;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    iget-object p0, p0, Lz;->c:[Lh;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const-string p0, "[]"

    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    .line 10
    .line 11
    const-string v2, "["

    .line 12
    .line 13
    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    :goto_0
    aget-object v3, p0, v2

    .line 18
    .line 19
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 20
    .line 21
    .line 22
    add-int/lit8 v2, v2, 0x1

    .line 23
    .line 24
    if-lt v2, v0, :cond_1

    .line 25
    .line 26
    const/16 p0, 0x5d

    .line 27
    .line 28
    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :cond_1
    const-string v3, ", "

    .line 37
    .line 38
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 39
    .line 40
    .line 41
    goto :goto_0
.end method
