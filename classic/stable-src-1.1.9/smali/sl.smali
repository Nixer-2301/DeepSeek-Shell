.class public final Lsl;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyb0;
.implements Lwp2;


# instance fields
.field public c:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lsl;->c:Landroid/content/Context;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a()Ltl;
    .locals 11

    .line 1
    iget-object p0, p0, Lsl;->c:Landroid/content/Context;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ltl;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    sget-object v1, Lzq1;->a:Luf0;

    .line 11
    .line 12
    invoke-static {v1}, Lup;->a(Lev;)Lbm0;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iput-object v1, v0, Ltl;->c:Lbm0;

    .line 17
    .line 18
    new-instance v1, Lup0;

    .line 19
    .line 20
    const/16 v2, 0xd

    .line 21
    .line 22
    invoke-direct {v1, p0, v2}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 23
    .line 24
    .line 25
    iput-object v1, v0, Ltl;->j:Lup0;

    .line 26
    .line 27
    new-instance p0, Lor1;

    .line 28
    .line 29
    const/4 v2, 0x7

    .line 30
    invoke-direct {p0, v1, v2}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 31
    .line 32
    .line 33
    new-instance v2, Lm5;

    .line 34
    .line 35
    const/16 v3, 0x18

    .line 36
    .line 37
    invoke-direct {v2, v3, v1, p0}, Lm5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    invoke-static {v2}, Lup;->a(Lev;)Lbm0;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    iput-object p0, v0, Ltl;->k:Lbm0;

    .line 45
    .line 46
    iget-object p0, v0, Ltl;->j:Lup0;

    .line 47
    .line 48
    new-instance v1, Ly31;

    .line 49
    .line 50
    const/16 v2, 0x11

    .line 51
    .line 52
    invoke-direct {v1, p0, v2}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 53
    .line 54
    .line 55
    new-instance p0, Ly31;

    .line 56
    .line 57
    const/16 v2, 0x10

    .line 58
    .line 59
    invoke-direct {p0, v1, v2}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 60
    .line 61
    .line 62
    invoke-static {p0}, Lup;->a(Lev;)Lbm0;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    iput-object v6, v0, Ltl;->l:Lbm0;

    .line 67
    .line 68
    new-instance p0, Loy2;

    .line 69
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    .line 72
    .line 73
    iget-object v1, v0, Ltl;->j:Lup0;

    .line 74
    .line 75
    new-instance v7, Lv6;

    .line 76
    .line 77
    const/16 v2, 0x14

    .line 78
    .line 79
    invoke-direct {v7, v1, v6, p0, v2}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 80
    .line 81
    .line 82
    iget-object v4, v0, Ltl;->c:Lbm0;

    .line 83
    .line 84
    iget-object v5, v0, Ltl;->k:Lbm0;

    .line 85
    .line 86
    new-instance v3, Lbo;

    .line 87
    .line 88
    move-object v8, v6

    .line 89
    move-object v10, v7

    .line 90
    move-object v7, v6

    .line 91
    move-object v6, v10

    .line 92
    invoke-direct/range {v3 .. v8}, Lbo;-><init>(Lbm0;Lbm0;Lv6;Lbm0;Lbm0;)V

    .line 93
    .line 94
    .line 95
    move-object p0, v7

    .line 96
    move-object v7, v6

    .line 97
    move-object v6, p0

    .line 98
    move-object p0, v3

    .line 99
    new-instance v3, Lh5;

    .line 100
    .line 101
    move-object v9, v6

    .line 102
    move-object v8, v4

    .line 103
    move-object v4, v1

    .line 104
    invoke-direct/range {v3 .. v9}, Lh5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    move-object v1, v3

    .line 108
    move-object v4, v8

    .line 109
    new-instance v3, Lk9;

    .line 110
    .line 111
    move-object v5, v4

    .line 112
    const/16 v4, 0xd

    .line 113
    .line 114
    move-object v8, v6

    .line 115
    invoke-direct/range {v3 .. v8}, Lk9;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    new-instance v2, Lv6;

    .line 119
    .line 120
    const/16 v4, 0x19

    .line 121
    .line 122
    invoke-direct {v2, p0, v1, v3, v4}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 123
    .line 124
    .line 125
    invoke-static {v2}, Lup;->a(Lev;)Lbm0;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    iput-object p0, v0, Ltl;->m:Lbm0;

    .line 130
    .line 131
    return-object v0

    .line 132
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 133
    .line 134
    const-class v0, Landroid/content/Context;

    .line 135
    .line 136
    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    const-string v0, " must be set"

    .line 149
    .line 150
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    throw p0
.end method

.method public b(Lh5;)Lzb0;
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object p0, p0, Lsl;->c:Landroid/content/Context;

    .line 9
    .line 10
    if-eqz p0, :cond_2

    .line 11
    .line 12
    const/16 v1, 0x1c

    .line 13
    .line 14
    if-lt v0, v1, :cond_2

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string v0, "com.amazon.hardware.tv_screen"

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-eqz p0, :cond_2

    .line 27
    .line 28
    :goto_0
    iget-object p0, p1, Lh5;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Llw;

    .line 31
    .line 32
    iget-object p0, p0, Llw;->o:Ljava/lang/String;

    .line 33
    .line 34
    invoke-static {p0}, Lnf0;->g(Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    packed-switch p0, :pswitch_data_0

    .line 39
    .line 40
    .line 41
    const/16 v0, 0x2710

    .line 42
    .line 43
    if-lt p0, v0, :cond_1

    .line 44
    .line 45
    const-string v0, "custom ("

    .line 46
    .line 47
    const-string v1, ")"

    .line 48
    .line 49
    invoke-static {p0, v0, v1}, Lyh;->i(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    goto :goto_1

    .line 54
    :cond_1
    const-string v0, "?"

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :pswitch_0
    const-string v0, "camera motion"

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :pswitch_1
    const-string v0, "metadata"

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :pswitch_2
    const-string v0, "image"

    .line 64
    .line 65
    goto :goto_1

    .line 66
    :pswitch_3
    const-string v0, "text"

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :pswitch_4
    const-string v0, "video"

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :pswitch_5
    const-string v0, "audio"

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :pswitch_6
    const-string v0, "default"

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :pswitch_7
    const-string v0, "unknown"

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :pswitch_8
    const-string v0, "none"

    .line 82
    .line 83
    :goto_1
    const-string v1, "Creating an asynchronous MediaCodec adapter for track type "

    .line 84
    .line 85
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    const-string v1, "DMCodecAdapterFactory"

    .line 90
    .line 91
    invoke-static {v1, v0}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    new-instance v0, Ln7;

    .line 95
    .line 96
    new-instance v1, Lm7;

    .line 97
    .line 98
    const/4 v2, 0x0

    .line 99
    invoke-direct {v1, p0, v2}, Lm7;-><init>(II)V

    .line 100
    .line 101
    .line 102
    new-instance v2, Lm7;

    .line 103
    .line 104
    const/4 v3, 0x1

    .line 105
    invoke-direct {v2, p0, v3}, Lm7;-><init>(II)V

    .line 106
    .line 107
    .line 108
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 109
    .line 110
    .line 111
    iput-object v1, v0, Ln7;->j:Ljava/lang/Object;

    .line 112
    .line 113
    iput-object v2, v0, Ln7;->k:Ljava/lang/Object;

    .line 114
    .line 115
    iput-boolean v3, v0, Ln7;->c:Z

    .line 116
    .line 117
    iput-boolean v3, v0, Ln7;->c:Z

    .line 118
    .line 119
    invoke-virtual {v0, p1}, Ln7;->a(Lh5;)Lo7;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    return-object p0

    .line 124
    :cond_2
    new-instance p0, Loy2;

    .line 125
    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0, p1}, Loy2;->b(Lh5;)Lzb0;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    return-object p0

    .line 134
    nop

    .line 135
    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public g()Ljava/lang/Object;
    .locals 9

    .line 1
    sget-object v0, Lhy1;->j:Ljava/lang/Object;

    .line 2
    .line 3
    new-instance v0, Lh5;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lsl;->c:Landroid/content/Context;

    .line 9
    .line 10
    iput-object p0, v0, Lh5;->c:Ljava/lang/Object;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    iget-object p0, v0, Lh5;->j:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Lwp2;

    .line 18
    .line 19
    if-nez p0, :cond_0

    .line 20
    .line 21
    sget-object p0, Lhy1;->m:Lwp2;

    .line 22
    .line 23
    iput-object p0, v0, Lh5;->j:Ljava/lang/Object;

    .line 24
    .line 25
    :cond_0
    iget-object p0, v0, Lh5;->k:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Lwp2;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    if-nez p0, :cond_1

    .line 31
    .line 32
    iget-object p0, v0, Lh5;->c:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p0, Landroid/content/Context;

    .line 35
    .line 36
    new-instance v2, Lii;

    .line 37
    .line 38
    invoke-direct {v2, p0, v1}, Lii;-><init>(Landroid/content/Context;B)V

    .line 39
    .line 40
    .line 41
    invoke-static {v2}, Lfi2;->a(Lwp2;)Lwp2;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    iput-object p0, v0, Lh5;->k:Ljava/lang/Object;

    .line 46
    .line 47
    :cond_1
    iget-object p0, v0, Lh5;->l:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast p0, Lor1;

    .line 50
    .line 51
    if-nez p0, :cond_2

    .line 52
    .line 53
    new-instance p0, Lor1;

    .line 54
    .line 55
    const/16 v2, 0x1a

    .line 56
    .line 57
    invoke-direct {p0, v0, v2}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 58
    .line 59
    .line 60
    iput-object p0, v0, Lh5;->l:Ljava/lang/Object;

    .line 61
    .line 62
    :cond_2
    iget-object p0, v0, Lh5;->m:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast p0, Lwp2;

    .line 65
    .line 66
    if-nez p0, :cond_3

    .line 67
    .line 68
    iget-object p0, v0, Lh5;->c:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast p0, Landroid/content/Context;

    .line 71
    .line 72
    new-instance v2, Ljava/util/ArrayList;

    .line 73
    .line 74
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 75
    .line 76
    .line 77
    new-instance v3, Lii;

    .line 78
    .line 79
    const/4 v4, 0x4

    .line 80
    invoke-direct {v3, p0, v4}, Lii;-><init>(Landroid/content/Context;I)V

    .line 81
    .line 82
    .line 83
    new-instance p0, Lhd2;

    .line 84
    .line 85
    invoke-direct {p0, v3}, Lhd2;-><init>(Lii;)V

    .line 86
    .line 87
    .line 88
    new-instance v3, Lvd2;

    .line 89
    .line 90
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    .line 91
    .line 92
    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 93
    .line 94
    .line 95
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 96
    .line 97
    .line 98
    const/4 v4, 0x2

    .line 99
    new-array v4, v4, [Lnf2;

    .line 100
    .line 101
    aput-object p0, v4, v1

    .line 102
    .line 103
    const/4 p0, 0x1

    .line 104
    aput-object v3, v4, p0

    .line 105
    .line 106
    invoke-static {v2, v4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    new-instance p0, Ly71;

    .line 110
    .line 111
    const/16 v1, 0x1d

    .line 112
    .line 113
    invoke-direct {p0, v2, v1}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 114
    .line 115
    .line 116
    invoke-static {p0}, Lfi2;->a(Lwp2;)Lwp2;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    iput-object p0, v0, Lh5;->m:Ljava/lang/Object;

    .line 121
    .line 122
    :cond_3
    iget-object p0, v0, Lh5;->n:Ljava/lang/Object;

    .line 123
    .line 124
    check-cast p0, Ly31;

    .line 125
    .line 126
    if-nez p0, :cond_4

    .line 127
    .line 128
    new-instance p0, Ly31;

    .line 129
    .line 130
    const/16 v1, 0x1b

    .line 131
    .line 132
    invoke-direct {p0, v0, v1}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 133
    .line 134
    .line 135
    iput-object p0, v0, Lh5;->n:Ljava/lang/Object;

    .line 136
    .line 137
    :cond_4
    new-instance v2, Lhy1;

    .line 138
    .line 139
    iget-object p0, v0, Lh5;->c:Ljava/lang/Object;

    .line 140
    .line 141
    move-object v3, p0

    .line 142
    check-cast v3, Landroid/content/Context;

    .line 143
    .line 144
    iget-object p0, v0, Lh5;->j:Ljava/lang/Object;

    .line 145
    .line 146
    move-object v4, p0

    .line 147
    check-cast v4, Lwp2;

    .line 148
    .line 149
    iget-object p0, v0, Lh5;->k:Ljava/lang/Object;

    .line 150
    .line 151
    move-object v5, p0

    .line 152
    check-cast v5, Lwp2;

    .line 153
    .line 154
    iget-object p0, v0, Lh5;->l:Ljava/lang/Object;

    .line 155
    .line 156
    move-object v6, p0

    .line 157
    check-cast v6, Lor1;

    .line 158
    .line 159
    iget-object p0, v0, Lh5;->m:Ljava/lang/Object;

    .line 160
    .line 161
    move-object v7, p0

    .line 162
    check-cast v7, Lwp2;

    .line 163
    .line 164
    iget-object p0, v0, Lh5;->n:Ljava/lang/Object;

    .line 165
    .line 166
    move-object v8, p0

    .line 167
    check-cast v8, Ly31;

    .line 168
    .line 169
    invoke-direct/range {v2 .. v8}, Lhy1;-><init>(Landroid/content/Context;Lwp2;Lwp2;Lwp2;Lwp2;Lwp2;)V

    .line 170
    .line 171
    .line 172
    return-object v2
.end method
