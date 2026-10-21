.class public final Lnu0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Laa;

.field public final b:Lup0;

.field public final c:Ltw0;

.field public d:Landroid/net/Uri;

.field public e:Lor1;

.field public f:Ljq;

.field public g:Llu0;

.field public h:Ltw0;

.field public i:Lv6;

.field public j:Z


# direct methods
.method public constructor <init>(Laa;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lnu0;->a:Laa;

    .line 5
    .line 6
    new-instance p1, Lup0;

    .line 7
    .line 8
    const/16 v0, 0x15

    .line 9
    .line 10
    invoke-direct {p1, p0, v0}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lnu0;->b:Lup0;

    .line 14
    .line 15
    invoke-static {}, Lb11;->u()Landroid/os/Looper;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    new-instance v0, Ltw0;

    .line 20
    .line 21
    new-instance v1, Landroid/os/Handler;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-direct {v1, p1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 25
    .line 26
    .line 27
    invoke-direct {v0, v1}, Ltw0;-><init>(Landroid/os/Handler;)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lnu0;->c:Ltw0;

    .line 31
    .line 32
    return-void
.end method

.method public static a(Lrj0;JJ)Ln80;
    .locals 6

    .line 1
    new-instance v0, Lm80;

    .line 2
    .line 3
    iget-wide v1, p0, Lrj0;->a:J

    .line 4
    .line 5
    iget-object v3, p0, Lrj0;->b:Lam;

    .line 6
    .line 7
    move-wide v4, p1

    .line 8
    invoke-direct/range {v0 .. v5}, Lm80;-><init>(JLam;J)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lrj0;->d:Liu0;

    .line 12
    .line 13
    iget-object p1, p0, Liu0;->c:Landroid/net/Uri;

    .line 14
    .line 15
    iput-object p1, v0, Lm80;->d:Landroid/net/Uri;

    .line 16
    .line 17
    iget-object p1, p0, Liu0;->d:Ljava/util/Map;

    .line 18
    .line 19
    iput-object p1, v0, Lm80;->e:Ljava/util/Map;

    .line 20
    .line 21
    iput-wide p3, v0, Lm80;->f:J

    .line 22
    .line 23
    iget-wide p0, p0, Liu0;->b:J

    .line 24
    .line 25
    iput-wide p0, v0, Lm80;->g:J

    .line 26
    .line 27
    new-instance p0, Ln80;

    .line 28
    .line 29
    invoke-direct {p0, v0}, Ln80;-><init>(Lm80;)V

    .line 30
    .line 31
    .line 32
    return-object p0
.end method


# virtual methods
.method public final b()V
    .locals 14

    .line 1
    iget-boolean v0, p0, Lnu0;->j:Z

    .line 2
    .line 3
    invoke-static {v0}, Lza2;->p(Z)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lnu0;->d:Landroid/net/Uri;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Lnu0;->e:Lor1;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    iget-object v1, v1, Lor1;->j:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v1, Lh10;

    .line 23
    .line 24
    iget-boolean v2, v1, Lh10;->k:Z

    .line 25
    .line 26
    invoke-static {v2}, Lza2;->p(Z)V

    .line 27
    .line 28
    .line 29
    iget-object v2, v1, Lh10;->l:Ljava/lang/String;

    .line 30
    .line 31
    iget-object v1, v1, Lh10;->c:Lic;

    .line 32
    .line 33
    invoke-interface {v1}, Lic;->c()J

    .line 34
    .line 35
    .line 36
    move-result-wide v3

    .line 37
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    const-string v3, "_HLS_pathway"

    .line 42
    .line 43
    invoke-static {v3, v2}, Luz1;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    const-string v4, "_HLS_throughput"

    .line 47
    .line 48
    invoke-static {v4, v1}, Luz1;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    filled-new-array {v3, v2, v4, v1}, [Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    const/4 v2, 0x0

    .line 56
    const/4 v3, 0x2

    .line 57
    invoke-static {v3, v1, v2}, Leo0;->e(I[Ljava/lang/Object;La0;)Leo0;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    new-instance v2, Ljava/util/TreeMap;

    .line 62
    .line 63
    invoke-direct {v2, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v2}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 75
    .line 76
    .line 77
    move-result v2

    .line 78
    if-eqz v2, :cond_0

    .line 79
    .line 80
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    check-cast v2, Ljava/util/Map$Entry;

    .line 85
    .line 86
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    check-cast v3, Ljava/lang/String;

    .line 91
    .line 92
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    check-cast v2, Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {v0, v3, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 99
    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_0
    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 103
    .line 104
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 109
    .line 110
    .line 111
    new-instance v4, Lam;

    .line 112
    .line 113
    const/4 v6, 0x1

    .line 114
    const/4 v7, 0x0

    .line 115
    const-wide/16 v9, 0x0

    .line 116
    .line 117
    const-wide/16 v11, -0x1

    .line 118
    .line 119
    const/4 v13, 0x0

    .line 120
    invoke-direct/range {v4 .. v13}, Lam;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 121
    .line 122
    .line 123
    new-instance v0, Lrj0;

    .line 124
    .line 125
    iget-object v1, p0, Lnu0;->a:Laa;

    .line 126
    .line 127
    invoke-virtual {v1}, Laa;->f()Lxl;

    .line 128
    .line 129
    .line 130
    move-result-object v1

    .line 131
    new-instance v2, Ly62;

    .line 132
    .line 133
    const/16 v3, 0xc

    .line 134
    .line 135
    invoke-direct {v2, v3}, Ly62;-><init>(I)V

    .line 136
    .line 137
    .line 138
    const/16 v3, 0x8

    .line 139
    .line 140
    invoke-direct {v0, v1, v4, v3, v2}, Lrj0;-><init>(Lxl;Lam;ILqj0;)V

    .line 141
    .line 142
    .line 143
    iget-object v1, p0, Lnu0;->i:Lv6;

    .line 144
    .line 145
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    .line 147
    .line 148
    iget-object p0, p0, Lnu0;->b:Lup0;

    .line 149
    .line 150
    const/4 v2, 0x0

    .line 151
    invoke-virtual {v1, v0, p0, v2}, Lv6;->H(Lq80;Lo80;I)V

    .line 152
    .line 153
    .line 154
    return-void
.end method
