.class public final Lgm2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lil2;


# instance fields
.field public final a:Lx60;

.field public final b:Ldl2;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldl2;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lgm2;->b:Ldl2;

    .line 5
    .line 6
    sget-object p2, Lde;->e:Lde;

    .line 7
    .line 8
    invoke-static {p1}, Loz0;->b(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Loz0;->a()Loz0;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p1, p2}, Loz0;->c(Lde;)Lv6;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    sget-object p2, Lde;->d:Ljava/util/Set;

    .line 20
    .line 21
    new-instance v0, Lws;

    .line 22
    .line 23
    const-string v1, "json"

    .line 24
    .line 25
    invoke-direct {v0, v1}, Lws;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p2

    .line 32
    if-eqz p2, :cond_0

    .line 33
    .line 34
    new-instance p2, Lx60;

    .line 35
    .line 36
    new-instance v0, Lzl2;

    .line 37
    .line 38
    const/4 v1, 0x0

    .line 39
    invoke-direct {v0, p1, v1}, Lzl2;-><init>(Ljava/lang/Object;I)V

    .line 40
    .line 41
    .line 42
    invoke-direct {p2, v0}, Lx60;-><init>(Lcm0;)V

    .line 43
    .line 44
    .line 45
    :cond_0
    new-instance p2, Lx60;

    .line 46
    .line 47
    new-instance v0, Lzl2;

    .line 48
    .line 49
    const/4 v1, 0x1

    .line 50
    invoke-direct {v0, p1, v1}, Lzl2;-><init>(Ljava/lang/Object;I)V

    .line 51
    .line 52
    .line 53
    invoke-direct {p2, v0}, Lx60;-><init>(Lcm0;)V

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lgm2;->a:Lx60;

    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final a(Lqz0;)V
    .locals 6

    .line 1
    iget-object p0, p0, Lgm2;->a:Lx60;

    .line 2
    .line 3
    invoke-virtual {p0}, Lx60;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lnz0;

    .line 8
    .line 9
    const-class v0, Lzd2;

    .line 10
    .line 11
    sget-object v1, Loy2;->k:Loy2;

    .line 12
    .line 13
    iget-object v2, p1, Lqz0;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v2, Liw1;

    .line 16
    .line 17
    iget-object v3, p1, Lqz0;->k:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v3, Lsi2;

    .line 20
    .line 21
    const/4 v4, 0x0

    .line 22
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    iput-object v4, v3, Lsi2;->h:Ljava/lang/Boolean;

    .line 27
    .line 28
    iget-object p1, p1, Lqz0;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p1, Lsi2;

    .line 31
    .line 32
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 33
    .line 34
    iput-object v3, p1, Lsi2;->f:Ljava/lang/Boolean;

    .line 35
    .line 36
    new-instance v3, Lxi2;

    .line 37
    .line 38
    invoke-direct {v3, p1}, Lxi2;-><init>(Lsi2;)V

    .line 39
    .line 40
    .line 41
    iput-object v3, v2, Liw1;->j:Ljava/lang/Object;

    .line 42
    .line 43
    :try_start_0
    invoke-static {}, Ltm2;->n()V

    .line 44
    .line 45
    .line 46
    new-instance p1, Lzd2;

    .line 47
    .line 48
    invoke-direct {p1, v2}, Lzd2;-><init>(Liw1;)V

    .line 49
    .line 50
    .line 51
    new-instance v2, Lv6;

    .line 52
    .line 53
    const/16 v3, 0x1d

    .line 54
    .line 55
    invoke-direct {v2, v3}, Lv6;-><init>(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, v2}, Loy2;->i(Lvs;)V

    .line 59
    .line 60
    .line 61
    new-instance v1, Ljava/util/HashMap;

    .line 62
    .line 63
    iget-object v3, v2, Lv6;->j:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v3, Ljava/util/HashMap;

    .line 66
    .line 67
    invoke-direct {v1, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 68
    .line 69
    .line 70
    new-instance v3, Ljava/util/HashMap;

    .line 71
    .line 72
    iget-object v4, v2, Lv6;->k:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v4, Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 77
    .line 78
    .line 79
    iget-object v2, v2, Lv6;->l:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast v2, Le60;

    .line 82
    .line 83
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    .line 84
    .line 85
    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 86
    .line 87
    .line 88
    :try_start_1
    new-instance v5, Lcu1;

    .line 89
    .line 90
    invoke-direct {v5, v4, v1, v3, v2}, Lcu1;-><init>(Ljava/io/ByteArrayOutputStream;Ljava/util/HashMap;Ljava/util/HashMap;Lxh0;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    check-cast v1, Lxh0;

    .line 98
    .line 99
    if-eqz v1, :cond_0

    .line 100
    .line 101
    invoke-interface {v1, p1, v5}, Lus;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    goto :goto_0

    .line 105
    :cond_0
    new-instance p1, Lxs;

    .line 106
    .line 107
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    const-string v1, "No encoder for "

    .line 112
    .line 113
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    throw p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 121
    :catch_0
    :goto_0
    :try_start_2
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 122
    .line 123
    .line 124
    move-result-object p1
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_1

    .line 125
    new-instance v0, Lab;

    .line 126
    .line 127
    sget-object v1, Lfl0;->j:Lfl0;

    .line 128
    .line 129
    invoke-direct {v0, p1, v1}, Lab;-><init>(Ljava/lang/Object;Lfl0;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, v0}, Lnz0;->a(Lab;)V

    .line 133
    .line 134
    .line 135
    return-void

    .line 136
    :catch_1
    move-exception p0

    .line 137
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 138
    .line 139
    const-string v0, "Failed to covert logging to UTF-8 byte array"

    .line 140
    .line 141
    invoke-direct {p1, v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 142
    .line 143
    .line 144
    throw p1
.end method
