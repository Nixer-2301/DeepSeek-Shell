.class public final Li02;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lnw1;


# direct methods
.method public constructor <init>(Lnw1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li02;->a:Lnw1;

    .line 5
    .line 6
    return-void
.end method

.method public static b(Lwz2;)Lm03;
    .locals 4

    .line 1
    new-instance v0, Lox1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p0, v0, Lox1;->p:Lwz2;

    .line 7
    .line 8
    new-instance v1, Ly71;

    .line 9
    .line 10
    const/16 v2, 0x1c

    .line 11
    .line 12
    invoke-direct {v1, v0, v2}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    new-instance v2, Ll92;

    .line 19
    .line 20
    sget-object v3, Lr13;->c:Lr13;

    .line 21
    .line 22
    invoke-direct {v2, v3, v1}, Ll92;-><init>(Ljava/util/concurrent/Executor;Lii0;)V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Lwz2;->b:Ln7;

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ln7;->c(Ltr2;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Lwz2;->m()V

    .line 31
    .line 32
    .line 33
    const-class p0, Lh4;

    .line 34
    .line 35
    sget-object v1, Ld02;->b:Ld02;

    .line 36
    .line 37
    invoke-static {v0, p0, v1, v3}, Lnm2;->b(Lg23;Ljava/lang/Class;Lo13;Ljava/util/concurrent/Executor;)Lm03;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method


# virtual methods
.method public final a(Lqz0;)Lm03;
    .locals 6

    .line 1
    iget-object p0, p0, Li02;->a:Lnw1;

    .line 2
    .line 3
    const-class v0, Lbx1;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, p0, Lb00;->g:Landroid/os/Looper;

    .line 10
    .line 11
    const-string v3, "Looper must not be null"

    .line 12
    .line 13
    invoke-static {v2, v3}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    new-instance v3, Lpg0;

    .line 17
    .line 18
    invoke-direct {v3, v2, p1, v1}, Lpg0;-><init>(Landroid/os/Looper;Lqz0;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Lm4;->c()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const/4 v1, 0x1

    .line 26
    if-nez p1, :cond_0

    .line 27
    .line 28
    const-string p1, "__PH_INTERNAL__NO_PROCESS__"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    add-int/2addr v2, v1

    .line 36
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    new-instance v5, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    add-int/2addr v2, v4

    .line 51
    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string p1, "|"

    .line 58
    .line 59
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    :goto_0
    new-instance v0, Liw1;

    .line 70
    .line 71
    invoke-direct {v0, p0, p1, v3}, Liw1;-><init>(Lnw1;Ljava/lang/String;Lpg0;)V

    .line 72
    .line 73
    .line 74
    sget-object p1, Loy2;->l:Loy2;

    .line 75
    .line 76
    new-instance v2, Lae;

    .line 77
    .line 78
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 79
    .line 80
    .line 81
    iput-object v3, v2, Lae;->d:Ljava/lang/Object;

    .line 82
    .line 83
    iput-object v0, v2, Lae;->b:Ljava/lang/Object;

    .line 84
    .line 85
    iput-object p1, v2, Lae;->c:Ljava/lang/Object;

    .line 86
    .line 87
    sget-object p1, Ltv1;->b:Lhv;

    .line 88
    .line 89
    filled-new-array {p1}, [Lhv;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    iput-object p1, v2, Lae;->e:Ljava/lang/Object;

    .line 94
    .line 95
    const/4 p1, 0x0

    .line 96
    iput-boolean p1, v2, Lae;->a:Z

    .line 97
    .line 98
    iget-object v0, v2, Lae;->c:Ljava/lang/Object;

    .line 99
    .line 100
    check-cast v0, Loy2;

    .line 101
    .line 102
    if-eqz v0, :cond_1

    .line 103
    .line 104
    move v0, v1

    .line 105
    goto :goto_1

    .line 106
    :cond_1
    move v0, p1

    .line 107
    :goto_1
    const-string v3, "Must set unregister function"

    .line 108
    .line 109
    invoke-static {v3, v0}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 110
    .line 111
    .line 112
    iget-object v0, v2, Lae;->d:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, Lpg0;

    .line 115
    .line 116
    if-eqz v0, :cond_2

    .line 117
    .line 118
    goto :goto_2

    .line 119
    :cond_2
    move v1, p1

    .line 120
    :goto_2
    const-string v0, "Must set holder"

    .line 121
    .line 122
    invoke-static {v0, v1}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 123
    .line 124
    .line 125
    iget-object v0, v2, Lae;->d:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast v0, Lpg0;

    .line 128
    .line 129
    iget-object v0, v0, Lpg0;->c:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast v0, La80;

    .line 132
    .line 133
    const-string v1, "Key must not be null"

    .line 134
    .line 135
    invoke-static {v0, v1}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    new-instance v1, Lb8;

    .line 139
    .line 140
    iget-object v3, v2, Lae;->d:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v3, Lpg0;

    .line 143
    .line 144
    iget-object v4, v2, Lae;->e:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast v4, [Lhv;

    .line 147
    .line 148
    iget-boolean v5, v2, Lae;->a:Z

    .line 149
    .line 150
    invoke-direct {v1, v2, v3, v4, v5}, Lb8;-><init>(Lae;Lpg0;[Lhv;Z)V

    .line 151
    .line 152
    .line 153
    new-instance v4, Ly31;

    .line 154
    .line 155
    invoke-direct {v4, v2, v0}, Ly31;-><init>(Lae;La80;)V

    .line 156
    .line 157
    .line 158
    iget-object v0, v3, Lpg0;->c:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v0, La80;

    .line 161
    .line 162
    const-string v2, "Listener has already been released."

    .line 163
    .line 164
    invoke-static {v0, v2}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    iget-object v0, p0, Lb00;->j:Lg00;

    .line 168
    .line 169
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 170
    .line 171
    .line 172
    new-instance v2, Lyw0;

    .line 173
    .line 174
    invoke-direct {v2}, Lyw0;-><init>()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v0, v2, p1, p0}, Lg00;->b(Lyw0;ILb00;)V

    .line 178
    .line 179
    .line 180
    new-instance p1, Lj71;

    .line 181
    .line 182
    new-instance v3, Lc71;

    .line 183
    .line 184
    invoke-direct {v3, v1, v4}, Lc71;-><init>(Lb8;Ly31;)V

    .line 185
    .line 186
    .line 187
    invoke-direct {p1, v3, v2}, Lj71;-><init>(Lc71;Lyw0;)V

    .line 188
    .line 189
    .line 190
    iget-object v1, v0, Lg00;->q:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 191
    .line 192
    new-instance v3, Lb71;

    .line 193
    .line 194
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    invoke-direct {v3, p1, v1, p0}, Lb71;-><init>(La71;ILb00;)V

    .line 199
    .line 200
    .line 201
    iget-object p0, v0, Lg00;->u:Lt71;

    .line 202
    .line 203
    const/16 p1, 0x8

    .line 204
    .line 205
    invoke-virtual {p0, p1, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 206
    .line 207
    .line 208
    move-result-object p1

    .line 209
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 210
    .line 211
    .line 212
    iget-object p0, v2, Lyw0;->a:Lwz2;

    .line 213
    .line 214
    invoke-static {p0}, Li02;->b(Lwz2;)Lm03;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    return-object p0
.end method
