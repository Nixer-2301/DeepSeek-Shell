.class public final Lorg/mozilla/gecko/NativeQueue;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public volatile a:Lch0;

.field public final b:Lch0;

.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lch0;Lch0;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    const/16 v1, 0x10

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lorg/mozilla/gecko/NativeQueue;->c:Ljava/util/ArrayList;

    .line 12
    .line 13
    iput-object p1, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 14
    .line 15
    iput-object p2, p0, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 16
    .line 17
    return-void
.end method

.method public static c(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_0
    move-exception p0

    .line 10
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 11
    .line 12
    const-string p2, "Cannot make call"

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-direct {p1, p2, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 19
    .line 20
    .line 21
    throw p1

    .line 22
    :catch_1
    move-exception p0

    .line 23
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 24
    .line 25
    const-string p2, "Unexpected exception"

    .line 26
    .line 27
    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 28
    .line 29
    .line 30
    throw p1
.end method


# virtual methods
.method public final declared-synchronized a(Lch0;Lch0;)Z
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    if-eqz p1, :cond_0

    .line 3
    .line 4
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 5
    .line 6
    invoke-interface {v0, p1}, Lch0;->is(Lch0;)Z

    .line 7
    .line 8
    .line 9
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    monitor-exit p0

    .line 13
    const/4 p0, 0x0

    .line 14
    return p0

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    :try_start_1
    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/NativeQueue;->b(Lch0;)V

    .line 18
    .line 19
    .line 20
    iput-object p2, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    .line 22
    monitor-exit p0

    .line 23
    const/4 p0, 0x1

    .line 24
    return p0

    .line 25
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    throw p1
.end method

.method public final b(Lch0;)V
    .locals 5

    .line 1
    const/4 v0, -0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/NativeQueue;->c:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v3

    .line 9
    if-ge v1, v3, :cond_2

    .line 10
    .line 11
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    check-cast v3, Lbh0;

    .line 16
    .line 17
    if-nez v3, :cond_0

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    iget-object v4, v3, Lbh0;->d:Lch0;

    .line 21
    .line 22
    invoke-interface {p1, v4}, Lch0;->isAtLeast(Lch0;)Z

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    if-nez v4, :cond_1

    .line 27
    .line 28
    move v0, v1

    .line 29
    goto :goto_1

    .line 30
    :cond_1
    const/4 v4, 0x0

    .line 31
    invoke-virtual {v2, v1, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    iget-object v2, v3, Lbh0;->a:Ljava/lang/reflect/Method;

    .line 35
    .line 36
    iget-object v4, v3, Lbh0;->b:Ljava/lang/Object;

    .line 37
    .line 38
    iget-object v3, v3, Lbh0;->c:[Ljava/lang/Object;

    .line 39
    .line 40
    invoke-static {v4, v2, v3}, Lorg/mozilla/gecko/NativeQueue;->c(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    if-gez v0, :cond_3

    .line 47
    .line 48
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    add-int/lit8 p0, p0, -0x1

    .line 57
    .line 58
    if-ge v0, p0, :cond_4

    .line 59
    .line 60
    add-int/lit8 v0, v0, 0x1

    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    invoke-virtual {v2, v0, p0}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 71
    .line 72
    .line 73
    :cond_4
    return-void
.end method

.method public final d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    array-length v1, p4

    .line 4
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Ljava/util/ArrayList;

    .line 8
    .line 9
    array-length v2, p4

    .line 10
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    :goto_0
    array-length v3, p4

    .line 15
    if-ge v2, v3, :cond_9

    .line 16
    .line 17
    aget-object v3, p4, v2

    .line 18
    .line 19
    instance-of v4, v3, Ljava/lang/Class;

    .line 20
    .line 21
    if-eqz v4, :cond_0

    .line 22
    .line 23
    check-cast v3, Ljava/lang/Class;

    .line 24
    .line 25
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    aget-object v3, p4, v2

    .line 31
    .line 32
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    goto :goto_2

    .line 36
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    const-class v4, Ljava/lang/Boolean;

    .line 41
    .line 42
    if-ne v3, v4, :cond_1

    .line 43
    .line 44
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_1
    const-class v4, Ljava/lang/Byte;

    .line 48
    .line 49
    if-ne v3, v4, :cond_2

    .line 50
    .line 51
    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_2
    const-class v4, Ljava/lang/Character;

    .line 55
    .line 56
    if-ne v3, v4, :cond_3

    .line 57
    .line 58
    sget-object v3, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    const-class v4, Ljava/lang/Double;

    .line 62
    .line 63
    if-ne v3, v4, :cond_4

    .line 64
    .line 65
    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_4
    const-class v4, Ljava/lang/Float;

    .line 69
    .line 70
    if-ne v3, v4, :cond_5

    .line 71
    .line 72
    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_5
    const-class v4, Ljava/lang/Integer;

    .line 76
    .line 77
    if-ne v3, v4, :cond_6

    .line 78
    .line 79
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_6
    const-class v4, Ljava/lang/Long;

    .line 83
    .line 84
    if-ne v3, v4, :cond_7

    .line 85
    .line 86
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_7
    const-class v4, Ljava/lang/Short;

    .line 90
    .line 91
    if-ne v3, v4, :cond_8

    .line 92
    .line 93
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    .line 94
    .line 95
    :cond_8
    :goto_1
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    aget-object v3, p4, v2

    .line 99
    .line 100
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_9
    :try_start_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result p4

    .line 110
    new-array p4, p4, [Ljava/lang/Class;

    .line 111
    .line 112
    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p4

    .line 116
    check-cast p4, [Ljava/lang/Class;

    .line 117
    .line 118
    invoke-virtual {p1, p2, p4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 119
    .line 120
    .line 121
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getModifiers()I

    .line 123
    .line 124
    .line 125
    move-result p2

    .line 126
    invoke-static {p2}, Ljava/lang/reflect/Modifier;->isNative(I)Z

    .line 127
    .line 128
    .line 129
    move-result p2

    .line 130
    if-eqz p2, :cond_b

    .line 131
    .line 132
    iget-object p2, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 133
    .line 134
    invoke-interface {p2, p5}, Lch0;->isAtLeast(Lch0;)Z

    .line 135
    .line 136
    .line 137
    move-result p2

    .line 138
    if-eqz p2, :cond_a

    .line 139
    .line 140
    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    invoke-static {p3, p1, p0}, Lorg/mozilla/gecko/NativeQueue;->c(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :cond_a
    iget-object p0, p0, Lorg/mozilla/gecko/NativeQueue;->c:Ljava/util/ArrayList;

    .line 149
    .line 150
    new-instance p2, Lbh0;

    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object p4

    .line 156
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 157
    .line 158
    .line 159
    iput-object p1, p2, Lbh0;->a:Ljava/lang/reflect/Method;

    .line 160
    .line 161
    iput-object p3, p2, Lbh0;->b:Ljava/lang/Object;

    .line 162
    .line 163
    iput-object p4, p2, Lbh0;->c:[Ljava/lang/Object;

    .line 164
    .line 165
    iput-object p5, p2, Lbh0;->d:Lch0;

    .line 166
    .line 167
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :cond_b
    const-string p0, "Not allowed to queue non-native methods"

    .line 172
    .line 173
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :catch_0
    move-exception p0

    .line 178
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 179
    .line 180
    const-string p2, "Cannot find method"

    .line 181
    .line 182
    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 183
    .line 184
    .line 185
    throw p1
.end method
