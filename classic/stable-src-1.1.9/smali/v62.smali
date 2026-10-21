.class public final Lv62;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public volatile a:Lu42;

.field public b:Lq62;


# virtual methods
.method public final a(Lhy1;)Lq62;
    .locals 7

    .line 1
    iget-object v0, p0, Lv62;->a:Lu42;

    .line 2
    .line 3
    sget-object v1, Lq62;->j:Lu42;

    .line 4
    .line 5
    if-eq v0, v1, :cond_4

    .line 6
    .line 7
    sget-object v2, Lq62;->i:Ly31;

    .line 8
    .line 9
    iget-object v3, v2, Ly31;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Ljava/util/concurrent/ConcurrentHashMap;

    .line 12
    .line 13
    const/4 v4, 0x1

    .line 14
    new-array v4, v4, [Z

    .line 15
    .line 16
    iget-object v5, p1, Lhy1;->b:Landroid/content/Context;

    .line 17
    .line 18
    invoke-virtual {v0, v5}, Lu42;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    new-instance v6, Lg62;

    .line 23
    .line 24
    invoke-direct {v6, p1, v0, v4}, Lg62;-><init>(Lhy1;Lu42;[Z)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v3, v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Lx42;

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    aget-boolean v3, v4, v3

    .line 35
    .line 36
    if-eqz v3, :cond_3

    .line 37
    .line 38
    iget-object v3, p1, Lhy1;->g:Lpb2;

    .line 39
    .line 40
    iget-object p1, p1, Lhy1;->b:Landroid/content/Context;

    .line 41
    .line 42
    sget-object v4, Lq23;->m:Lq23;

    .line 43
    .line 44
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lby1;->a()Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-eqz v5, :cond_0

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {v3}, Lpb2;->d()Lj22;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-virtual {v3}, Lj22;->u()Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-eqz v5, :cond_2

    .line 63
    .line 64
    invoke-virtual {v3}, Lj22;->z()Lgr1;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    invoke-virtual {v5, v4}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    if-eqz v4, :cond_2

    .line 73
    .line 74
    invoke-virtual {v3}, Lj22;->F()Z

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-nez v3, :cond_1

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_1
    :goto_0
    new-instance v2, Lkw2;

    .line 82
    .line 83
    const/16 v3, 0x12

    .line 84
    .line 85
    invoke-direct {v2, v3}, Lkw2;-><init>(I)V

    .line 86
    .line 87
    .line 88
    const/4 v3, 0x0

    .line 89
    invoke-static {p1, v3, v2}, Lr92;->a(Landroid/content/Context;Lb62;Li92;)V

    .line 90
    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_2
    :goto_1
    new-instance v3, Lb62;

    .line 94
    .line 95
    invoke-direct {v3, v2}, Lb62;-><init>(Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    new-instance v2, Loy2;

    .line 99
    .line 100
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    invoke-static {p1, v3, v2}, Lr92;->a(Landroid/content/Context;Lb62;Li92;)V

    .line 104
    .line 105
    .line 106
    :cond_3
    :goto_2
    iget-object p1, v0, Lx42;->a:Lq62;

    .line 107
    .line 108
    iput-object p1, p0, Lv62;->b:Lq62;

    .line 109
    .line 110
    iput-object v1, p0, Lv62;->a:Lu42;

    .line 111
    .line 112
    :cond_4
    iget-object p0, p0, Lv62;->b:Lq62;

    .line 113
    .line 114
    return-object p0
.end method
