.class public final Lb61;
.super Lo;

# interfaces
.implements Lg;


# static fields
.field public static final n:Lnb;


# instance fields
.field public c:Z

.field public j:I

.field public final k:Ldc;

.field public final l:[Lln0;

.field public final m:Lfl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, Lnb;->e:Lnb;

    .line 2
    .line 3
    sput-object v0, Lb61;->n:Lnb;

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>(Ly;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lb61;->n:Lnb;

    .line 5
    .line 6
    iput-object v0, p0, Lb61;->k:Ldc;

    .line 7
    .line 8
    invoke-virtual {p1}, Ly;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    new-array v0, v0, [Lln0;

    .line 13
    .line 14
    iput-object v0, p0, Lb61;->l:[Lln0;

    .line 15
    .line 16
    invoke-virtual {p1}, Ly;->x()Ljava/util/Enumeration;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const/4 v1, 0x1

    .line 21
    const/4 v2, 0x0

    .line 22
    move v3, v1

    .line 23
    move v4, v2

    .line 24
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    const/4 v6, 0x0

    .line 29
    if-eqz v5, :cond_3

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    instance-of v7, v5, Lln0;

    .line 36
    .line 37
    if-eqz v7, :cond_0

    .line 38
    .line 39
    move-object v6, v5

    .line 40
    check-cast v6, Lln0;

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_0
    if-eqz v5, :cond_1

    .line 44
    .line 45
    new-instance v6, Lln0;

    .line 46
    .line 47
    invoke-static {v5}, Lz;->s(Ljava/lang/Object;)Lz;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 52
    .line 53
    .line 54
    iput-object v7, v6, Lln0;->c:Lz;

    .line 55
    .line 56
    :cond_1
    :goto_1
    if-ne v6, v5, :cond_2

    .line 57
    .line 58
    move v5, v1

    .line 59
    goto :goto_2

    .line 60
    :cond_2
    move v5, v2

    .line 61
    :goto_2
    and-int/2addr v3, v5

    .line 62
    iget-object v5, p0, Lb61;->l:[Lln0;

    .line 63
    .line 64
    add-int/lit8 v7, v4, 0x1

    .line 65
    .line 66
    aput-object v6, v5, v4

    .line 67
    .line 68
    move v4, v7

    .line 69
    goto :goto_0

    .line 70
    :cond_3
    if-eqz v3, :cond_4

    .line 71
    .line 72
    invoke-virtual {p1}, Ly;->p()Lv;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    check-cast p1, Lfl;

    .line 77
    .line 78
    :goto_3
    iput-object p1, p0, Lb61;->m:Lfl;

    .line 79
    .line 80
    return-void

    .line 81
    :cond_4
    new-instance p1, Lfl;

    .line 82
    .line 83
    iget-object v0, p0, Lb61;->l:[Lln0;

    .line 84
    .line 85
    invoke-direct {p1, v2}, Lfl;-><init>(I)V

    .line 86
    .line 87
    .line 88
    if-eqz v0, :cond_7

    .line 89
    .line 90
    array-length v3, v0

    .line 91
    :goto_4
    if-ge v2, v3, :cond_5

    .line 92
    .line 93
    aget-object v4, v0, v2

    .line 94
    .line 95
    if-eqz v4, :cond_7

    .line 96
    .line 97
    add-int/lit8 v2, v2, 0x1

    .line 98
    .line 99
    goto :goto_4

    .line 100
    :cond_5
    array-length v2, v0

    .line 101
    if-ge v2, v1, :cond_6

    .line 102
    .line 103
    sget-object v0, Li;->d:[Lh;

    .line 104
    .line 105
    goto :goto_5

    .line 106
    :cond_6
    invoke-virtual {v0}, [Lh;->clone()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v0, [Lh;

    .line 111
    .line 112
    check-cast v0, [Lh;

    .line 113
    .line 114
    :goto_5
    iput-object v0, p1, Ly;->c:[Lh;

    .line 115
    .line 116
    const/4 v0, -0x1

    .line 117
    iput v0, p1, Lfl;->l:I

    .line 118
    .line 119
    goto :goto_3

    .line 120
    :cond_7
    const-string p0, "\'elements\' cannot be null, or contain null"

    .line 121
    .line 122
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    throw v6
.end method

.method public static i(Ljava/lang/Object;)Lb61;
    .locals 1

    .line 1
    instance-of v0, p0, Lb61;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p0, Lb61;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    if-eqz p0, :cond_1

    .line 9
    .line 10
    new-instance v0, Lb61;

    .line 11
    .line 12
    invoke-static {p0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-direct {v0, p0}, Lb61;-><init>(Ly;)V

    .line 17
    .line 18
    .line 19
    return-object v0

    .line 20
    :cond_1
    const/4 p0, 0x0

    .line 21
    return-object p0
.end method


# virtual methods
.method public final b()Lv;
    .locals 0

    .line 1
    iget-object p0, p0, Lb61;->m:Lfl;

    .line 2
    .line 3
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    if-ne p1, p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    instance-of v0, p1, Lb61;

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    instance-of v0, p1, Ly;

    .line 9
    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_1
    move-object v0, p1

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
    iget-object v1, p0, Lb61;->m:Lfl;

    .line 21
    .line 22
    invoke-virtual {v1, v0}, Lv;->m(Lv;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    :goto_0
    const/4 p0, 0x1

    .line 29
    return p0

    .line 30
    :cond_2
    :try_start_0
    iget-object v0, p0, Lb61;->k:Ldc;

    .line 31
    .line 32
    new-instance v1, Lb61;

    .line 33
    .line 34
    check-cast p1, Lh;

    .line 35
    .line 36
    invoke-interface {p1}, Lh;->b()Lv;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-static {p1}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-direct {v1, p1}, Lb61;-><init>(Ly;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    invoke-static {p0, v1}, Ldc;->a(Lb61;Lb61;)Z

    .line 51
    .line 52
    .line 53
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    return p0

    .line 55
    :catch_0
    :goto_1
    const/4 p0, 0x0

    .line 56
    return p0
.end method

.method public final hashCode()I
    .locals 8

    .line 1
    iget-boolean v0, p0, Lb61;->c:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget p0, p0, Lb61;->j:I

    .line 6
    .line 7
    return p0

    .line 8
    :cond_0
    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lb61;->c:Z

    .line 10
    .line 11
    iget-object v1, p0, Lb61;->k:Ldc;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, Lb61;->l:[Lln0;

    .line 17
    .line 18
    invoke-virtual {v1}, [Lln0;->clone()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, [Lln0;

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    move v3, v2

    .line 26
    move v4, v3

    .line 27
    :goto_0
    array-length v5, v1

    .line 28
    if-eq v3, v5, :cond_3

    .line 29
    .line 30
    aget-object v5, v1, v3

    .line 31
    .line 32
    iget-object v6, v5, Lln0;->c:Lz;

    .line 33
    .line 34
    iget-object v6, v6, Lz;->c:[Lh;

    .line 35
    .line 36
    array-length v6, v6

    .line 37
    if-le v6, v0, :cond_1

    .line 38
    .line 39
    invoke-virtual {v5}, Lln0;->j()[Lx7;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    move v6, v2

    .line 44
    :goto_1
    array-length v7, v5

    .line 45
    if-eq v6, v7, :cond_2

    .line 46
    .line 47
    aget-object v7, v5, v6

    .line 48
    .line 49
    iget-object v7, v7, Lx7;->c:Lr;

    .line 50
    .line 51
    iget-object v7, v7, Lr;->c:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    xor-int/2addr v4, v7

    .line 58
    aget-object v7, v5, v6

    .line 59
    .line 60
    iget-object v7, v7, Lx7;->j:Lh;

    .line 61
    .line 62
    invoke-static {v7}, Ly12;->b(Lh;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    .line 67
    .line 68
    .line 69
    move-result v7

    .line 70
    xor-int/2addr v4, v7

    .line 71
    add-int/lit8 v6, v6, 0x1

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_1
    invoke-virtual {v5}, Lln0;->i()Lx7;

    .line 75
    .line 76
    .line 77
    move-result-object v5

    .line 78
    iget-object v5, v5, Lx7;->c:Lr;

    .line 79
    .line 80
    iget-object v5, v5, Lr;->c:Ljava/lang/String;

    .line 81
    .line 82
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    xor-int/2addr v4, v5

    .line 87
    aget-object v5, v1, v3

    .line 88
    .line 89
    invoke-virtual {v5}, Lln0;->i()Lx7;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    iget-object v5, v5, Lx7;->j:Lh;

    .line 94
    .line 95
    invoke-static {v5}, Ly12;->b(Lh;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 100
    .line 101
    .line 102
    move-result v5

    .line 103
    xor-int/2addr v4, v5

    .line 104
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_3
    iput v4, p0, Lb61;->j:I

    .line 108
    .line 109
    return v4
.end method

.method public final toString()Ljava/lang/String;
    .locals 11

    .line 1
    iget-object v0, p0, Lb61;->k:Ldc;

    .line 2
    .line 3
    check-cast v0, Lnb;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    new-instance v1, Ljava/lang/StringBuffer;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lb61;->l:[Lln0;

    .line 14
    .line 15
    invoke-virtual {p0}, [Lln0;->clone()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, [Lln0;

    .line 20
    .line 21
    const/4 v2, 0x1

    .line 22
    const/4 v3, 0x0

    .line 23
    move v5, v2

    .line 24
    move v4, v3

    .line 25
    :goto_0
    array-length v6, p0

    .line 26
    if-ge v4, v6, :cond_4

    .line 27
    .line 28
    if-eqz v5, :cond_0

    .line 29
    .line 30
    move v5, v3

    .line 31
    goto :goto_1

    .line 32
    :cond_0
    const/16 v6, 0x2c

    .line 33
    .line 34
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 35
    .line 36
    .line 37
    :goto_1
    aget-object v6, p0, v4

    .line 38
    .line 39
    iget-object v7, v0, Lnb;->b:Ljava/util/Hashtable;

    .line 40
    .line 41
    iget-object v8, v6, Lln0;->c:Lz;

    .line 42
    .line 43
    iget-object v8, v8, Lz;->c:[Lh;

    .line 44
    .line 45
    array-length v8, v8

    .line 46
    if-le v8, v2, :cond_2

    .line 47
    .line 48
    invoke-virtual {v6}, Lln0;->j()[Lx7;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    move v9, v2

    .line 53
    move v8, v3

    .line 54
    :goto_2
    array-length v10, v6

    .line 55
    if-eq v8, v10, :cond_3

    .line 56
    .line 57
    if-eqz v9, :cond_1

    .line 58
    .line 59
    move v9, v3

    .line 60
    goto :goto_3

    .line 61
    :cond_1
    const/16 v10, 0x2b

    .line 62
    .line 63
    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 64
    .line 65
    .line 66
    :goto_3
    aget-object v10, v6, v8

    .line 67
    .line 68
    invoke-static {v1, v10, v7}, Ly12;->a(Ljava/lang/StringBuffer;Lx7;Ljava/util/Hashtable;)V

    .line 69
    .line 70
    .line 71
    add-int/lit8 v8, v8, 0x1

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_2
    invoke-virtual {v6}, Lln0;->i()Lx7;

    .line 75
    .line 76
    .line 77
    move-result-object v8

    .line 78
    if-eqz v8, :cond_3

    .line 79
    .line 80
    invoke-virtual {v6}, Lln0;->i()Lx7;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    invoke-static {v1, v6, v7}, Ly12;->a(Ljava/lang/StringBuffer;Lx7;Ljava/util/Hashtable;)V

    .line 85
    .line 86
    .line 87
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    return-object p0
.end method
