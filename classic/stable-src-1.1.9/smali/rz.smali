.class public abstract Lrz;
.super Lxl0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final k:Ljava/lang/reflect/Type;

.field public l:Z

.field public m:[Ljava/lang/Class;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/reflect/Type;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2, p1}, Lxl0;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lrz;->k:Ljava/lang/reflect/Type;

    .line 5
    .line 6
    if-nez p3, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    :goto_0
    iput-boolean p1, p0, Lrz;->l:Z

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a()[Ljava/lang/Class;
    .locals 7

    .line 1
    iget-boolean v0, p0, Lrz;->l:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    iget-object v0, p0, Lrz;->k:Ljava/lang/reflect/Type;

    .line 6
    .line 7
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    if-eqz v1, :cond_4

    .line 12
    .line 13
    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    array-length v1, v0

    .line 20
    if-lez v1, :cond_6

    .line 21
    .line 22
    array-length v1, v0

    .line 23
    new-array v1, v1, [Ljava/lang/Class;

    .line 24
    .line 25
    iput-object v1, p0, Lrz;->m:[Ljava/lang/Class;

    .line 26
    .line 27
    move v1, v3

    .line 28
    :goto_0
    array-length v4, v0

    .line 29
    if-ge v1, v4, :cond_6

    .line 30
    .line 31
    aget-object v4, v0, v1

    .line 32
    .line 33
    instance-of v5, v4, Ljava/lang/Class;

    .line 34
    .line 35
    if-eqz v5, :cond_0

    .line 36
    .line 37
    iget-object v5, p0, Lrz;->m:[Ljava/lang/Class;

    .line 38
    .line 39
    check-cast v4, Ljava/lang/Class;

    .line 40
    .line 41
    aput-object v4, v5, v1

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    instance-of v5, v4, Ljava/lang/reflect/ParameterizedType;

    .line 45
    .line 46
    if-eqz v5, :cond_1

    .line 47
    .line 48
    iget-object v5, p0, Lrz;->m:[Ljava/lang/Class;

    .line 49
    .line 50
    check-cast v4, Ljava/lang/reflect/ParameterizedType;

    .line 51
    .line 52
    invoke-interface {v4}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    check-cast v4, Ljava/lang/Class;

    .line 57
    .line 58
    aput-object v4, v5, v1

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_1
    instance-of v5, v4, Ljava/lang/reflect/GenericArrayType;

    .line 62
    .line 63
    const/4 v6, 0x0

    .line 64
    if-eqz v5, :cond_3

    .line 65
    .line 66
    check-cast v4, Ljava/lang/reflect/GenericArrayType;

    .line 67
    .line 68
    invoke-interface {v4}, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    instance-of v5, v4, Ljava/lang/Class;

    .line 73
    .line 74
    if-eqz v5, :cond_2

    .line 75
    .line 76
    iget-object v5, p0, Lrz;->m:[Ljava/lang/Class;

    .line 77
    .line 78
    check-cast v4, Ljava/lang/Class;

    .line 79
    .line 80
    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    move-result-object v4

    .line 88
    aput-object v4, v5, v1

    .line 89
    .line 90
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_2
    iput-object v6, p0, Lrz;->m:[Ljava/lang/Class;

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_3
    iput-object v6, p0, Lrz;->m:[Ljava/lang/Class;

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_4
    instance-of v1, v0, Ljava/lang/reflect/GenericArrayType;

    .line 100
    .line 101
    if-eqz v1, :cond_5

    .line 102
    .line 103
    check-cast v0, Ljava/lang/reflect/GenericArrayType;

    .line 104
    .line 105
    invoke-interface {v0}, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    instance-of v1, v0, Ljava/lang/Class;

    .line 110
    .line 111
    if-eqz v1, :cond_6

    .line 112
    .line 113
    check-cast v0, Ljava/lang/Class;

    .line 114
    .line 115
    filled-new-array {v0}, [Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    iput-object v0, p0, Lrz;->m:[Ljava/lang/Class;

    .line 120
    .line 121
    goto :goto_2

    .line 122
    :cond_5
    instance-of v1, v0, Ljava/lang/Class;

    .line 123
    .line 124
    if-eqz v1, :cond_6

    .line 125
    .line 126
    check-cast v0, Ljava/lang/Class;

    .line 127
    .line 128
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    .line 129
    .line 130
    .line 131
    move-result v0

    .line 132
    if-eqz v0, :cond_6

    .line 133
    .line 134
    new-array v0, v2, [Ljava/lang/Class;

    .line 135
    .line 136
    iput-object v0, p0, Lrz;->m:[Ljava/lang/Class;

    .line 137
    .line 138
    iget-object v1, p0, Lxl0;->j:Ljava/lang/Class;

    .line 139
    .line 140
    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    aput-object v1, v0, v3

    .line 145
    .line 146
    :cond_6
    :goto_2
    iput-boolean v2, p0, Lrz;->l:Z

    .line 147
    .line 148
    :cond_7
    iget-object p0, p0, Lrz;->m:[Ljava/lang/Class;

    .line 149
    .line 150
    return-object p0
.end method
