.class public final Lc01;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final g:Ly31;


# instance fields
.field public final a:Ljava/lang/Class;

.field public b:Ljava/lang/Class;

.field public final c:Lww0;

.field public transient d:Lzl0;

.field public transient e:Z

.field public f:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-class v0, Lc01;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Ly31;

    .line 12
    .line 13
    invoke-direct {v1, v0}, Ly31;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    sput-object v1, Lc01;->g:Ly31;

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 15
    new-instance v0, Lww0;

    const-class v1, Lorg/mozilla/gecko/util/DebugConfig;

    invoke-direct {v0, v1}, Lww0;-><init>(Ljava/lang/Class;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lc01;-><init>(Ljava/lang/Class;Lww0;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Lww0;Ljava/lang/Class;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 5
    .line 6
    iput-object v0, p0, Lc01;->f:Ljava/util/Map;

    .line 7
    .line 8
    iput-object p1, p0, Lc01;->a:Ljava/lang/Class;

    .line 9
    .line 10
    iput-object p2, p0, Lc01;->c:Lww0;

    .line 11
    .line 12
    iput-object p3, p0, Lc01;->b:Ljava/lang/Class;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final varargs a(Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lc01;->f:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_6

    .line 9
    .line 10
    new-instance v0, Lyl0;

    .line 11
    .line 12
    invoke-direct {v0, v1, p1}, Lxl0;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    array-length p1, p2

    .line 16
    if-lez p1, :cond_0

    .line 17
    .line 18
    iput-object p2, v0, Lyl0;->m:[Ljava/lang/Class;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iput-object v1, v0, Lyl0;->m:[Ljava/lang/Class;

    .line 22
    .line 23
    :goto_0
    const/4 p1, 0x0

    .line 24
    iput-boolean p1, v0, Lyl0;->o:Z

    .line 25
    .line 26
    sget-object p2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 27
    .line 28
    iget-object v1, p0, Lc01;->f:Ljava/util/Map;

    .line 29
    .line 30
    if-ne p2, v1, :cond_1

    .line 31
    .line 32
    new-instance p2, Ljava/util/LinkedHashMap;

    .line 33
    .line 34
    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object p2, p0, Lc01;->f:Ljava/util/Map;

    .line 38
    .line 39
    :cond_1
    iget-object p2, v0, Lyl0;->k:Ljava/lang/Class;

    .line 40
    .line 41
    iget-object v1, p0, Lc01;->a:Ljava/lang/Class;

    .line 42
    .line 43
    if-eq p2, v1, :cond_5

    .line 44
    .line 45
    iput-object v1, v0, Lyl0;->k:Ljava/lang/Class;

    .line 46
    .line 47
    invoke-virtual {v0}, Lyl0;->b()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    move-object v2, v1

    .line 52
    :goto_1
    if-eqz v2, :cond_4

    .line 53
    .line 54
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    array-length v4, v3

    .line 59
    move v5, p1

    .line 60
    :goto_2
    if-ge v5, v4, :cond_3

    .line 61
    .line 62
    aget-object v6, v3, v5

    .line 63
    .line 64
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v7

    .line 72
    if-eqz v7, :cond_2

    .line 73
    .line 74
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getModifiers()I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    if-nez v4, :cond_3

    .line 83
    .line 84
    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isTransient(I)Z

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    if-nez v3, :cond_3

    .line 89
    .line 90
    const/4 v3, 0x1

    .line 91
    invoke-virtual {v6, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 92
    .line 93
    .line 94
    iput-object v6, v0, Lyl0;->l:Ljava/lang/reflect/Field;

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :cond_3
    :goto_3
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    goto :goto_1

    .line 105
    :cond_4
    iget-object p1, v0, Lyl0;->l:Ljava/lang/reflect/Field;

    .line 106
    .line 107
    if-nez p1, :cond_5

    .line 108
    .line 109
    sget-object p1, Lyl0;->p:Ly31;

    .line 110
    .line 111
    sget-object p2, Lz80;->c:Lz80;

    .line 112
    .line 113
    iget-object v2, p1, Ly31;->j:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast v2, Ljava/util/logging/Logger;

    .line 116
    .line 117
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    sget-object p2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    .line 121
    .line 122
    invoke-virtual {v2, p2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    .line 123
    .line 124
    .line 125
    move-result p2

    .line 126
    if-eqz p2, :cond_5

    .line 127
    .line 128
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p2

    .line 132
    invoke-virtual {v0}, Lyl0;->b()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    new-instance v2, Ljava/lang/StringBuilder;

    .line 137
    .line 138
    const-string v3, "Failed to find field for "

    .line 139
    .line 140
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    const-string p2, "."

    .line 147
    .line 148
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    invoke-virtual {p1, p2}, Ly31;->q(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    :cond_5
    iget-object p0, p0, Lc01;->f:Ljava/util/Map;

    .line 162
    .line 163
    invoke-virtual {v0}, Lyl0;->b()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :cond_6
    iget-object p0, p0, Lc01;->f:Ljava/util/Map;

    .line 172
    .line 173
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object p0

    .line 177
    check-cast p0, Lyl0;

    .line 178
    .line 179
    array-length p1, p2

    .line 180
    if-lez p1, :cond_7

    .line 181
    .line 182
    iput-object p2, p0, Lyl0;->m:[Ljava/lang/Class;

    .line 183
    .line 184
    return-void

    .line 185
    :cond_7
    iput-object v1, p0, Lyl0;->m:[Ljava/lang/Class;

    .line 186
    .line 187
    return-void
.end method

.method public final b(Ljava/lang/String;)Lxl0;
    .locals 7

    .line 1
    iget-boolean v0, p0, Lc01;->e:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Lc01;->a:Ljava/lang/Class;

    .line 5
    .line 6
    if-nez v0, :cond_2

    .line 7
    .line 8
    iget-object v0, p0, Lc01;->f:Ljava/util/Map;

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_1

    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, Lyl0;

    .line 29
    .line 30
    :try_start_0
    invoke-virtual {v3}, Lyl0;->b()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    iget-object v5, p0, Lc01;->d:Lzl0;

    .line 35
    .line 36
    if-eqz v5, :cond_0

    .line 37
    .line 38
    iget v6, v5, Lzl0;->b:I

    .line 39
    .line 40
    invoke-virtual {v5, v2, v4, v6}, Lzl0;->b(Ljava/lang/Class;Ljava/lang/String;I)Lxl0;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    goto :goto_1

    .line 45
    :cond_0
    move-object v4, v1

    .line 46
    :goto_1
    iput-object v4, v3, Lyl0;->n:Lxl0;
    :try_end_0
    .catch Lj61; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lc01;->e:Z

    .line 51
    .line 52
    :cond_2
    iget-object v0, p0, Lc01;->f:Ljava/util/Map;

    .line 53
    .line 54
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_3

    .line 59
    .line 60
    iget-object p0, p0, Lc01;->f:Ljava/util/Map;

    .line 61
    .line 62
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    check-cast p0, Lxl0;

    .line 67
    .line 68
    goto :goto_2

    .line 69
    :cond_3
    iget-object p0, p0, Lc01;->d:Lzl0;

    .line 70
    .line 71
    if-eqz p0, :cond_4

    .line 72
    .line 73
    iget v0, p0, Lzl0;->b:I

    .line 74
    .line 75
    invoke-virtual {p0, v2, p1, v0}, Lzl0;->b(Ljava/lang/Class;Ljava/lang/String;I)Lxl0;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    :cond_4
    move-object p0, v1

    .line 80
    :goto_2
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "TypeDescription for "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lc01;->a:Ljava/lang/Class;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, " (tag=\'"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lc01;->c:Lww0;

    .line 19
    .line 20
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p0, "\')"

    .line 24
    .line 25
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method
