.class public final Lij;
.super Lmc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final p:Lgq0;

.field public static final q:Ljava/util/HashMap;

.field public static final r:[[I

.field public static final s:Ljava/util/regex/Pattern;

.field public static final t:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lgq0;

    .line 2
    .line 3
    invoke-direct {v0}, Lgq0;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lij;->p:Lgq0;

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lij;->q:Ljava/util/HashMap;

    .line 14
    .line 15
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 16
    .line 17
    const-string v2, "yes"

    .line 18
    .line 19
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    const-string v3, "no"

    .line 25
    .line 26
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v3, "true"

    .line 30
    .line 31
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    const-string v3, "false"

    .line 35
    .line 36
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    const-string v3, "on"

    .line 40
    .line 41
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    const-string v1, "off"

    .line 45
    .line 46
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    const/4 v0, 0x2

    .line 50
    new-array v1, v0, [I

    .line 51
    .line 52
    const/4 v2, 0x1

    .line 53
    aput v0, v1, v2

    .line 54
    .line 55
    const/4 v2, 0x0

    .line 56
    const/16 v3, 0x11

    .line 57
    .line 58
    aput v3, v1, v2

    .line 59
    .line 60
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 61
    .line 62
    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    check-cast v1, [[I

    .line 67
    .line 68
    sput-object v1, Lij;->r:[[I

    .line 69
    .line 70
    const/16 v1, 0xa

    .line 71
    .line 72
    const/16 v3, 0x10

    .line 73
    .line 74
    const/16 v4, 0x8

    .line 75
    .line 76
    filled-new-array {v0, v4, v1, v3}, [I

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    :goto_0
    const/4 v1, 0x4

    .line 81
    if-ge v2, v1, :cond_0

    .line 82
    .line 83
    aget v1, v0, v2

    .line 84
    .line 85
    sget-object v3, Lij;->r:[[I

    .line 86
    .line 87
    const v4, 0x7fffffff

    .line 88
    .line 89
    .line 90
    invoke-static {v4, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    const-wide v5, 0x7fffffffffffffffL

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    invoke-static {v5, v6, v1}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    filled-new-array {v4, v5}, [I

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    aput-object v4, v3, v1

    .line 116
    .line 117
    add-int/lit8 v2, v2, 0x1

    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_0
    const-string v0, "^([0-9][0-9][0-9][0-9])-([0-9][0-9]?)-([0-9][0-9]?)(?:(?:[Tt]|[ \t]+)([0-9][0-9]?):([0-9][0-9]):([0-9][0-9])(?:\\.([0-9]*))?(?:[ \t]*(?:Z|([-+][0-9][0-9]?)(?::([0-9][0-9])?)?))?)?$"

    .line 121
    .line 122
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    sput-object v0, Lij;->s:Ljava/util/regex/Pattern;

    .line 127
    .line 128
    const-string v0, "^([0-9][0-9][0-9][0-9])-([0-9][0-9]?)-([0-9][0-9]?)$"

    .line 129
    .line 130
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    sput-object v0, Lij;->t:Ljava/util/regex/Pattern;

    .line 135
    .line 136
    return-void
.end method

.method public static i(Lij;ILjava/lang/String;I)Ljava/lang/Number;
    .locals 2

    .line 1
    const/4 p0, 0x0

    .line 2
    if-eqz p2, :cond_0

    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    move v0, p0

    .line 10
    :goto_0
    if-gez p1, :cond_1

    .line 11
    .line 12
    const-string p1, "-"

    .line 13
    .line 14
    invoke-static {p1, p2}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    :cond_1
    sget-object p1, Lij;->r:[[I

    .line 19
    .line 20
    array-length v1, p1

    .line 21
    if-ge p3, v1, :cond_2

    .line 22
    .line 23
    aget-object p1, p1, p3

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_2
    const/4 p1, 0x0

    .line 27
    :goto_1
    if-eqz p1, :cond_4

    .line 28
    .line 29
    aget p0, p1, p0

    .line 30
    .line 31
    if-le v0, p0, :cond_4

    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    aget p0, p1, p0

    .line 35
    .line 36
    if-le v0, p0, :cond_3

    .line 37
    .line 38
    new-instance p0, Ljava/math/BigInteger;

    .line 39
    .line 40
    invoke-direct {p0, p2, p3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_3
    :try_start_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;I)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    goto :goto_2

    .line 49
    :catch_0
    new-instance p0, Ljava/math/BigInteger;

    .line 50
    .line 51
    invoke-direct {p0, p2, p3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_4
    :try_start_1
    invoke-static {p2, p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 59
    return-object p0

    .line 60
    :catch_1
    :try_start_2
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;I)Ljava/lang/Long;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 64
    goto :goto_2

    .line 65
    :catch_2
    new-instance p0, Ljava/math/BigInteger;

    .line 66
    .line 67
    invoke-direct {p0, p2, p3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 68
    .line 69
    .line 70
    :goto_2
    return-object p0
.end method


# virtual methods
.method public final j(Llb0;Ljava/util/Map;)V
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lij;->l(Llb0;Z)V

    .line 3
    .line 4
    .line 5
    iget-object v0, p1, Llb0;->k:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_2

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lsh0;

    .line 22
    .line 23
    iget-object v2, v1, Lsh0;->a:Lph0;

    .line 24
    .line 25
    iget-object v3, v1, Lsh0;->b:Lph0;

    .line 26
    .line 27
    invoke-virtual {p0, v2}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    if-eqz v4, :cond_0

    .line 32
    .line 33
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    .line 36
    goto :goto_1

    .line 37
    :catch_0
    move-exception v0

    .line 38
    move-object v10, v0

    .line 39
    new-instance v5, Ljj;

    .line 40
    .line 41
    iget-object v7, p1, Lph0;->b:Lpb0;

    .line 42
    .line 43
    const-string p0, "found unacceptable key "

    .line 44
    .line 45
    invoke-static {v4, p0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v8

    .line 49
    iget-object p0, v1, Lsh0;->a:Lph0;

    .line 50
    .line 51
    iget-object v9, p0, Lph0;->b:Lpb0;

    .line 52
    .line 53
    const-string v6, "while constructing a mapping"

    .line 54
    .line 55
    invoke-direct/range {v5 .. v10}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 56
    .line 57
    .line 58
    throw v5

    .line 59
    :cond_0
    :goto_1
    invoke-virtual {p0, v3}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    iget-boolean v2, v2, Lph0;->e:Z

    .line 64
    .line 65
    if-nez v2, :cond_1

    .line 66
    .line 67
    invoke-interface {p2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    iget-object p0, p0, Lmc;->n:Ly71;

    .line 72
    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    new-instance p0, Lj61;

    .line 77
    .line 78
    const-string p1, "Recursive key for mapping is detected but it is not configured to be allowed."

    .line 79
    .line 80
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw p0

    .line 84
    :cond_2
    return-void
.end method

.method public final k(Llb0;Ljava/util/Set;)V
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lij;->l(Llb0;Z)V

    .line 3
    .line 4
    .line 5
    iget-object v1, p1, Llb0;->k:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_2

    .line 16
    .line 17
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, Lsh0;

    .line 22
    .line 23
    iget-object v3, v2, Lsh0;->a:Lph0;

    .line 24
    .line 25
    invoke-virtual {p0, v3}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    if-eqz v4, :cond_0

    .line 30
    .line 31
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    goto :goto_1

    .line 35
    :catch_0
    move-exception v0

    .line 36
    move-object v10, v0

    .line 37
    new-instance v5, Ljj;

    .line 38
    .line 39
    iget-object v7, p1, Lph0;->b:Lpb0;

    .line 40
    .line 41
    const-string p0, "found unacceptable key "

    .line 42
    .line 43
    invoke-static {v4, p0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v8

    .line 47
    iget-object p0, v2, Lsh0;->a:Lph0;

    .line 48
    .line 49
    iget-object v9, p0, Lph0;->b:Lpb0;

    .line 50
    .line 51
    const-string v6, "while constructing a Set"

    .line 52
    .line 53
    invoke-direct/range {v5 .. v10}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 54
    .line 55
    .line 56
    throw v5

    .line 57
    :cond_0
    :goto_1
    iget-boolean v2, v3, Lph0;->e:Z

    .line 58
    .line 59
    if-eqz v2, :cond_1

    .line 60
    .line 61
    new-instance v2, Llc;

    .line 62
    .line 63
    invoke-direct {v2, p2, v4}, Llc;-><init>(Ljava/util/Set;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iget-object v3, p0, Lmc;->g:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-virtual {v3, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_1
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_2
    return-void
.end method

.method public final l(Llb0;Z)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v1, Llb0;->k:Ljava/util/List;

    .line 6
    .line 7
    new-instance v3, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 14
    .line 15
    .line 16
    new-instance v4, Ljava/util/TreeSet;

    .line 17
    .line 18
    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    .line 19
    .line 20
    .line 21
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    const/4 v6, 0x0

    .line 26
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v7

    .line 30
    if-eqz v7, :cond_7

    .line 31
    .line 32
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v7

    .line 36
    check-cast v7, Lsh0;

    .line 37
    .line 38
    iget-object v8, v7, Lsh0;->a:Lph0;

    .line 39
    .line 40
    iget-object v9, v8, Lph0;->a:Lww0;

    .line 41
    .line 42
    sget-object v10, Lww0;->d:Lww0;

    .line 43
    .line 44
    invoke-virtual {v9, v10}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v9

    .line 48
    if-nez v9, :cond_6

    .line 49
    .line 50
    if-eqz p2, :cond_2

    .line 51
    .line 52
    instance-of v9, v8, Lrq0;

    .line 53
    .line 54
    if-eqz v9, :cond_1

    .line 55
    .line 56
    const-class v9, Ljava/lang/String;

    .line 57
    .line 58
    invoke-virtual {v8, v9}, Lph0;->b(Ljava/lang/Class;)V

    .line 59
    .line 60
    .line 61
    sget-object v9, Lww0;->n:Lww0;

    .line 62
    .line 63
    if-eqz v9, :cond_0

    .line 64
    .line 65
    iput-object v9, v8, Lph0;->a:Lww0;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_0
    const-string v0, "tag in a Node is required."

    .line 69
    .line 70
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :cond_1
    const-string v0, "Keys must be scalars but found: "

    .line 75
    .line 76
    invoke-static {v8, v0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_2
    :goto_1
    invoke-virtual {v0, v8}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v9

    .line 84
    if-eqz v9, :cond_4

    .line 85
    .line 86
    if-nez p2, :cond_4

    .line 87
    .line 88
    iget-boolean v8, v8, Lph0;->e:Z

    .line 89
    .line 90
    if-nez v8, :cond_3

    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_3
    iget-object v0, v0, Lmc;->n:Ly71;

    .line 94
    .line 95
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    new-instance v0, Lj61;

    .line 99
    .line 100
    const-string v1, "Recursive key for mapping is detected but it is not configured to be allowed."

    .line 101
    .line 102
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw v0

    .line 106
    :cond_4
    :goto_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v8

    .line 110
    invoke-virtual {v3, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    check-cast v8, Ljava/lang/Integer;

    .line 115
    .line 116
    if-eqz v8, :cond_6

    .line 117
    .line 118
    iget-boolean v10, v0, Lmc;->k:Z

    .line 119
    .line 120
    if-eqz v10, :cond_5

    .line 121
    .line 122
    invoke-virtual {v4, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    goto :goto_3

    .line 126
    :cond_5
    new-instance v11, Lxq;

    .line 127
    .line 128
    iget-object v13, v1, Lph0;->b:Lpb0;

    .line 129
    .line 130
    iget-object v0, v7, Lsh0;->a:Lph0;

    .line 131
    .line 132
    iget-object v15, v0, Lph0;->b:Lpb0;

    .line 133
    .line 134
    const-string v0, "found duplicate key "

    .line 135
    .line 136
    invoke-static {v9, v0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v14

    .line 140
    const/16 v16, 0x0

    .line 141
    .line 142
    const-string v12, "while constructing a mapping"

    .line 143
    .line 144
    invoke-direct/range {v11 .. v16}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 145
    .line 146
    .line 147
    throw v11

    .line 148
    :cond_6
    :goto_3
    add-int/lit8 v6, v6, 0x1

    .line 149
    .line 150
    goto :goto_0

    .line 151
    :cond_7
    invoke-virtual {v4}, Ljava/util/TreeSet;->descendingIterator()Ljava/util/Iterator;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 156
    .line 157
    .line 158
    move-result v4

    .line 159
    if-eqz v4, :cond_8

    .line 160
    .line 161
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    check-cast v4, Ljava/lang/Integer;

    .line 166
    .line 167
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 168
    .line 169
    .line 170
    move-result v4

    .line 171
    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    goto :goto_4

    .line 175
    :cond_8
    iget-boolean v2, v1, Llb0;->l:Z

    .line 176
    .line 177
    if-eqz v2, :cond_9

    .line 178
    .line 179
    new-instance v3, Ljava/util/HashMap;

    .line 180
    .line 181
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 182
    .line 183
    .line 184
    new-instance v4, Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 187
    .line 188
    .line 189
    const/4 v2, 0x1

    .line 190
    move/from16 v5, p2

    .line 191
    .line 192
    invoke-virtual/range {v0 .. v5}, Lij;->m(Llb0;ZLjava/util/HashMap;Ljava/util/ArrayList;Z)V

    .line 193
    .line 194
    .line 195
    iput-object v4, v1, Llb0;->k:Ljava/util/List;

    .line 196
    .line 197
    :cond_9
    return-void
.end method

.method public final m(Llb0;ZLjava/util/HashMap;Ljava/util/ArrayList;Z)V
    .locals 11

    .line 1
    iget-object v0, p1, Llb0;->k:Ljava/util/List;

    .line 2
    .line 3
    iget-object p1, p1, Lph0;->b:Lpb0;

    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v6

    .line 9
    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_9

    .line 14
    .line 15
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Lsh0;

    .line 20
    .line 21
    iget-object v1, v0, Lsh0;->a:Lph0;

    .line 22
    .line 23
    iget-object v2, v0, Lsh0;->b:Lph0;

    .line 24
    .line 25
    iget-object v3, v1, Lph0;->a:Lww0;

    .line 26
    .line 27
    sget-object v4, Lww0;->d:Lww0;

    .line 28
    .line 29
    invoke-virtual {v3, v4}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    const/4 v4, 0x1

    .line 34
    if-eqz v3, :cond_4

    .line 35
    .line 36
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2}, Lph0;->a()Lrh0;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    const-string v1, "while constructing a mapping"

    .line 48
    .line 49
    if-eq v0, v4, :cond_2

    .line 50
    .line 51
    const/4 v3, 0x2

    .line 52
    if-ne v0, v3, :cond_1

    .line 53
    .line 54
    move-object v1, v2

    .line 55
    check-cast v1, Llb0;

    .line 56
    .line 57
    const/4 v2, 0x0

    .line 58
    move-object v0, p0

    .line 59
    move-object v3, p3

    .line 60
    move-object v4, p4

    .line 61
    move/from16 v5, p5

    .line 62
    .line 63
    invoke-virtual/range {v0 .. v5}, Lij;->m(Llb0;ZLjava/util/HashMap;Ljava/util/ArrayList;Z)V

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_1
    new-instance p0, Ljj;

    .line 68
    .line 69
    new-instance p2, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string p3, "expected a mapping or list of mappings for merging, but found "

    .line 72
    .line 73
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Lph0;->a()Lrh0;

    .line 77
    .line 78
    .line 79
    move-result-object p3

    .line 80
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p3

    .line 87
    iget-object p2, v2, Lph0;->b:Lpb0;

    .line 88
    .line 89
    const/4 v0, 0x0

    .line 90
    move-object p4, p2

    .line 91
    move-object/from16 p5, v0

    .line 92
    .line 93
    move-object p2, p1

    .line 94
    move-object p1, v1

    .line 95
    invoke-direct/range {p0 .. p5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 96
    .line 97
    .line 98
    throw p0

    .line 99
    :cond_2
    move-object v7, v1

    .line 100
    check-cast v2, Lbs0;

    .line 101
    .line 102
    iget-object v8, v2, Lbs0;->k:Ljava/util/ArrayList;

    .line 103
    .line 104
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 105
    .line 106
    .line 107
    move-result v9

    .line 108
    const/4 v0, 0x0

    .line 109
    :goto_1
    if-ge v0, v9, :cond_0

    .line 110
    .line 111
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    add-int/lit8 v10, v0, 0x1

    .line 116
    .line 117
    check-cast v1, Lph0;

    .line 118
    .line 119
    instance-of v0, v1, Llb0;

    .line 120
    .line 121
    if-eqz v0, :cond_3

    .line 122
    .line 123
    check-cast v1, Llb0;

    .line 124
    .line 125
    const/4 v2, 0x0

    .line 126
    move-object v0, p0

    .line 127
    move-object v3, p3

    .line 128
    move-object v4, p4

    .line 129
    move/from16 v5, p5

    .line 130
    .line 131
    invoke-virtual/range {v0 .. v5}, Lij;->m(Llb0;ZLjava/util/HashMap;Ljava/util/ArrayList;Z)V

    .line 132
    .line 133
    .line 134
    move v0, v10

    .line 135
    goto :goto_1

    .line 136
    :cond_3
    new-instance p0, Ljj;

    .line 137
    .line 138
    new-instance p2, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    const-string p3, "expected a mapping for merging, but found "

    .line 141
    .line 142
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1}, Lph0;->a()Lrh0;

    .line 146
    .line 147
    .line 148
    move-result-object p3

    .line 149
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p3

    .line 156
    iget-object p2, v1, Lph0;->b:Lpb0;

    .line 157
    .line 158
    const/4 v0, 0x0

    .line 159
    move-object p4, p2

    .line 160
    move-object/from16 p5, v0

    .line 161
    .line 162
    move-object p2, p1

    .line 163
    move-object p1, v7

    .line 164
    invoke-direct/range {p0 .. p5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 165
    .line 166
    .line 167
    throw p0

    .line 168
    :cond_4
    if-eqz p5, :cond_7

    .line 169
    .line 170
    instance-of v7, v1, Lrq0;

    .line 171
    .line 172
    if-eqz v7, :cond_6

    .line 173
    .line 174
    const-class v7, Ljava/lang/String;

    .line 175
    .line 176
    invoke-virtual {v1, v7}, Lph0;->b(Ljava/lang/Class;)V

    .line 177
    .line 178
    .line 179
    sget-object v7, Lww0;->n:Lww0;

    .line 180
    .line 181
    if-eqz v7, :cond_5

    .line 182
    .line 183
    iput-object v7, v1, Lph0;->a:Lww0;

    .line 184
    .line 185
    goto :goto_2

    .line 186
    :cond_5
    const-string p0, "tag in a Node is required."

    .line 187
    .line 188
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    return-void

    .line 192
    :cond_6
    const-string p0, "Keys must be scalars but found: "

    .line 193
    .line 194
    invoke-static {v1, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :cond_7
    :goto_2
    invoke-virtual {p0, v1}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    invoke-virtual {p3, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v7

    .line 206
    if-nez v7, :cond_8

    .line 207
    .line 208
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    .line 210
    .line 211
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    .line 212
    .line 213
    .line 214
    move-result v0

    .line 215
    sub-int/2addr v0, v4

    .line 216
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {p3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    goto/16 :goto_0

    .line 224
    .line 225
    :cond_8
    if-eqz p2, :cond_0

    .line 226
    .line 227
    invoke-virtual {p3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    check-cast v1, Ljava/lang/Integer;

    .line 232
    .line 233
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 234
    .line 235
    .line 236
    move-result v1

    .line 237
    invoke-virtual {p4, v1, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    goto/16 :goto_0

    .line 241
    .line 242
    :cond_9
    return-void
.end method
