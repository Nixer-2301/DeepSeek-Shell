.class public abstract Lks0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lls0;

.field public final b:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/EnumMap;

.field public final e:Lhs0;

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field public j:I


# direct methods
.method public constructor <init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lks0;->f:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lks0;->g:Z

    .line 8
    .line 9
    iput-boolean v0, p0, Lks0;->h:Z

    .line 10
    .line 11
    iput v0, p0, Lks0;->j:I

    .line 12
    .line 13
    iput-object p1, p0, Lks0;->a:Lls0;

    .line 14
    .line 15
    iput-object p2, p0, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 21
    .line 22
    .line 23
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-nez v1, :cond_0

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    iget-object v1, p1, Lls0;->a:Lis0;

    .line 32
    .line 33
    if-nez v1, :cond_3

    .line 34
    .line 35
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 36
    .line 37
    const/16 v2, 0x1d

    .line 38
    .line 39
    if-lt v1, v2, :cond_2

    .line 40
    .line 41
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 42
    .line 43
    if-eq p2, v1, :cond_1

    .line 44
    .line 45
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 46
    .line 47
    if-ne p2, v1, :cond_2

    .line 48
    .line 49
    :cond_1
    new-instance v1, Ly31;

    .line 50
    .line 51
    const/16 v2, 0x12

    .line 52
    .line 53
    invoke-direct {v1, v2, v0}, Ly31;-><init>(IB)V

    .line 54
    .line 55
    .line 56
    iput-object v1, p1, Lls0;->a:Lis0;

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    new-instance v1, La0;

    .line 60
    .line 61
    const/4 v2, 0x4

    .line 62
    invoke-direct {v1, v2, v0}, La0;-><init>(IB)V

    .line 63
    .line 64
    .line 65
    iput-object v1, p1, Lls0;->a:Lis0;

    .line 66
    .line 67
    :cond_3
    :goto_0
    iget-object v0, p1, Lls0;->a:Lis0;

    .line 68
    .line 69
    invoke-interface {v0}, Lis0;->d()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    :goto_1
    iput-object v0, p0, Lks0;->c:Ljava/lang/String;

    .line 74
    .line 75
    new-instance v0, Ljava/util/EnumMap;

    .line 76
    .line 77
    const-class v1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 78
    .line 79
    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 80
    .line 81
    .line 82
    iput-object v0, p0, Lks0;->d:Ljava/util/EnumMap;

    .line 83
    .line 84
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 85
    .line 86
    if-eq p2, v0, :cond_5

    .line 87
    .line 88
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 89
    .line 90
    if-eq p2, v0, :cond_5

    .line 91
    .line 92
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 93
    .line 94
    if-ne p2, v0, :cond_4

    .line 95
    .line 96
    goto :goto_2

    .line 97
    :cond_4
    new-instance p1, Lup0;

    .line 98
    .line 99
    move-object p2, p0

    .line 100
    check-cast p2, Lorg/mozilla/gecko/process/c;

    .line 101
    .line 102
    const/16 v0, 0x14

    .line 103
    .line 104
    invoke-direct {p1, p2, v0}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 105
    .line 106
    .line 107
    goto :goto_3

    .line 108
    :cond_5
    :goto_2
    iget-object p1, p1, Lls0;->a:Lis0;

    .line 109
    .line 110
    move-object p2, p0

    .line 111
    check-cast p2, Lorg/mozilla/gecko/process/c;

    .line 112
    .line 113
    invoke-interface {p1, p2}, Lis0;->b(Lorg/mozilla/gecko/process/c;)Lhs0;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    :goto_3
    iput-object p1, p0, Lks0;->e:Lhs0;

    .line 118
    .line 119
    iput-object p3, p0, Lks0;->i:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 120
    .line 121
    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract b(Landroid/os/IBinder;)V
.end method

.method public abstract c()V
.end method

.method public final d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lks0;->i:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 5
    .line 6
    iput p2, p0, Lks0;->j:I

    .line 7
    .line 8
    iget-object p1, p0, Lks0;->d:Ljava/util/EnumMap;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/util/EnumMap;->size()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    const/4 p0, 0x1

    .line 17
    return p0

    .line 18
    :cond_0
    invoke-virtual {p0}, Lks0;->f()Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0
.end method

.method public final e()V
    .locals 5

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lks0;->h:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iget-object v1, p0, Lks0;->d:Ljava/util/EnumMap;

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/util/EnumMap;->clone()Ljava/util/EnumMap;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v2}, Ljava/util/EnumMap;->entrySet()Ljava/util/Set;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eqz v3, :cond_1

    .line 32
    .line 33
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    check-cast v3, Ljava/util/Map$Entry;

    .line 38
    .line 39
    :try_start_0
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    check-cast v4, Landroid/content/ServiceConnection;

    .line 44
    .line 45
    invoke-virtual {v0, v4}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .line 47
    .line 48
    :catch_0
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v1, v3}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_1
    invoke-virtual {v1}, Ljava/util/EnumMap;->size()I

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-nez v0, :cond_5

    .line 61
    .line 62
    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lks0;->h:Z

    .line 64
    .line 65
    iget-object v0, p0, Lks0;->a:Lls0;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 71
    .line 72
    .line 73
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 74
    .line 75
    iget-object v2, p0, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 76
    .line 77
    if-eq v2, v1, :cond_2

    .line 78
    .line 79
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 80
    .line 81
    if-eq v2, v1, :cond_2

    .line 82
    .line 83
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 84
    .line 85
    if-ne v2, v1, :cond_3

    .line 86
    .line 87
    :cond_2
    iget-object v0, v0, Lls0;->a:Lis0;

    .line 88
    .line 89
    iget-object v1, p0, Lks0;->c:Ljava/lang/String;

    .line 90
    .line 91
    if-eqz v1, :cond_4

    .line 92
    .line 93
    invoke-interface {v0, v1}, Lis0;->a(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    :cond_3
    invoke-virtual {p0}, Lks0;->c()V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :cond_4
    const-string p0, "This service does not have a unique id"

    .line 101
    .line 102
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    :cond_5
    const-string p0, "Unable to release all bindings"

    .line 107
    .line 108
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    return-void
.end method

.method public final f()Z
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iget-object v2, v0, Lks0;->i:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 11
    .line 12
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->values()[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    const/4 v5, 0x0

    .line 21
    const/4 v6, 0x0

    .line 22
    const/4 v7, 0x0

    .line 23
    const/4 v8, 0x0

    .line 24
    :goto_0
    array-length v9, v3

    .line 25
    iget-object v10, v0, Lks0;->e:Lhs0;

    .line 26
    .line 27
    const/4 v11, 0x1

    .line 28
    if-ge v5, v9, :cond_7

    .line 29
    .line 30
    aget-object v9, v3, v5

    .line 31
    .line 32
    iget-object v12, v0, Lks0;->d:Ljava/util/EnumMap;

    .line 33
    .line 34
    invoke-virtual {v12, v9}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v13

    .line 38
    check-cast v13, Ljs0;

    .line 39
    .line 40
    if-eqz v13, :cond_0

    .line 41
    .line 42
    move v14, v11

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    const/4 v14, 0x0

    .line 45
    :goto_1
    if-ge v5, v2, :cond_2

    .line 46
    .line 47
    if-eqz v14, :cond_1

    .line 48
    .line 49
    :try_start_0
    invoke-virtual {v1, v13}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 50
    .line 51
    .line 52
    add-int/lit8 v8, v8, 0x1

    .line 53
    .line 54
    invoke-virtual {v12, v9}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    .line 56
    .line 57
    :cond_1
    :goto_2
    const/4 v11, 0x0

    .line 58
    goto :goto_5

    .line 59
    :catch_0
    add-int/2addr v8, v11

    .line 60
    invoke-virtual {v12, v9}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_2
    xor-int/lit8 v15, v14, 0x1

    .line 65
    .line 66
    if-eqz v14, :cond_3

    .line 67
    .line 68
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 69
    .line 70
    const/16 v4, 0x1d

    .line 71
    .line 72
    if-lt v11, v4, :cond_3

    .line 73
    .line 74
    add-int v4, v6, v7

    .line 75
    .line 76
    if-nez v4, :cond_3

    .line 77
    .line 78
    iget v4, v0, Lks0;->j:I

    .line 79
    .line 80
    const/4 v11, 0x0

    .line 81
    invoke-virtual {v1, v13, v11, v4}, Landroid/content/Context;->updateServiceGroup(Landroid/content/ServiceConnection;II)V

    .line 82
    .line 83
    .line 84
    const/4 v15, 0x1

    .line 85
    goto :goto_3

    .line 86
    :cond_3
    const/4 v11, 0x0

    .line 87
    :goto_3
    if-eqz v15, :cond_6

    .line 88
    .line 89
    if-eqz v14, :cond_4

    .line 90
    .line 91
    goto :goto_4

    .line 92
    :cond_4
    new-instance v13, Ljs0;

    .line 93
    .line 94
    invoke-direct {v13, v0}, Ljs0;-><init>(Lks0;)V

    .line 95
    .line 96
    .line 97
    :goto_4
    invoke-interface {v10, v13, v9}, Lhs0;->d(Ljs0;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    if-eqz v4, :cond_5

    .line 102
    .line 103
    add-int/lit8 v6, v6, 0x1

    .line 104
    .line 105
    if-nez v14, :cond_6

    .line 106
    .line 107
    invoke-virtual {v12, v9, v13}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    goto :goto_5

    .line 111
    :cond_5
    add-int/lit8 v7, v7, 0x1

    .line 112
    .line 113
    :cond_6
    :goto_5
    add-int/lit8 v5, v5, 0x1

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_7
    const/4 v11, 0x0

    .line 117
    invoke-interface {v10}, Lhs0;->o()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    :try_start_1
    invoke-virtual {v0}, Lks0;->a()I

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 129
    goto :goto_6

    .line 130
    :catch_1
    const-string v2, "not connected"

    .line 131
    .line 132
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    .line 133
    .line 134
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    const-string v1, " updateBindings: "

    .line 138
    .line 139
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    iget-object v1, v0, Lks0;->i:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 143
    .line 144
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    const-string v1, " priority, "

    .line 148
    .line 149
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    iget v0, v0, Lks0;->j:I

    .line 153
    .line 154
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    const-string v0, " importance, "

    .line 158
    .line 159
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    const-string v0, " pid, "

    .line 166
    .line 167
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    const-string v0, " successful binds, "

    .line 174
    .line 175
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    const-string v0, " failed binds, "

    .line 182
    .line 183
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    const-string v0, " successful unbinds"

    .line 190
    .line 191
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    const-string v0, "ServiceAllocator"

    .line 195
    .line 196
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .line 202
    .line 203
    if-nez v7, :cond_8

    .line 204
    .line 205
    const/4 v4, 0x1

    .line 206
    goto :goto_7

    .line 207
    :cond_8
    move v4, v11

    .line 208
    :goto_7
    return v4
.end method
