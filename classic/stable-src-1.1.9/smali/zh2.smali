.class public final synthetic Lzh2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo13;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lav0;


# direct methods
.method public synthetic constructor <init>(Lav0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lzh2;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lzh2;->b:Lav0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Lg23;
    .locals 3

    .line 1
    iget v0, p0, Lzh2;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lzh2;->b:Lav0;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Landroid/net/Uri;

    .line 9
    .line 10
    const-string v0, ".bak"

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v1, v0}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :try_start_0
    iget-object p0, p0, Lav0;->e:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p0, Lbd2;

    .line 39
    .line 40
    invoke-virtual {p0, v0}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    iget-object v2, v1, Luc2;->a:Lnf2;

    .line 45
    .line 46
    iget-object v1, v1, Luc2;->d:Landroid/net/Uri;

    .line 47
    .line 48
    invoke-interface {v2, v1}, Lnf2;->c(Landroid/net/Uri;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-eqz v1, :cond_1

    .line 53
    .line 54
    invoke-virtual {p0, v0}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-virtual {p0, p1}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    iget-object p1, v0, Luc2;->a:Lnf2;

    .line 63
    .line 64
    iget-object v1, p0, Luc2;->a:Lnf2;

    .line 65
    .line 66
    if-ne p1, v1, :cond_0

    .line 67
    .line 68
    iget-object v0, v0, Luc2;->d:Landroid/net/Uri;

    .line 69
    .line 70
    iget-object p0, p0, Luc2;->d:Landroid/net/Uri;

    .line 71
    .line 72
    invoke-interface {p1, v0, p0}, Lnf2;->f(Landroid/net/Uri;Landroid/net/Uri;)V

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_0
    new-instance p0, Lc20;

    .line 77
    .line 78
    const-string p1, "Cannot rename file across backends"

    .line 79
    .line 80
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :catch_0
    move-exception p0

    .line 85
    goto :goto_1

    .line 86
    :cond_1
    :goto_0
    sget-object p0, Lc23;->j:Lc23;

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :goto_1
    new-instance p1, Lb23;

    .line 90
    .line 91
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1, p0}, Lx03;->e(Ljava/lang/Throwable;)Z

    .line 95
    .line 96
    .line 97
    move-object p0, p1

    .line 98
    :goto_2
    return-object p0

    .line 99
    :pswitch_0
    iget-object v0, p0, Lav0;->b:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v0, Lg23;

    .line 102
    .line 103
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Landroid/net/Uri;

    .line 108
    .line 109
    invoke-virtual {p0, v0, p1}, Lav0;->c(Landroid/net/Uri;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    sget-object p0, Lc23;->j:Lc23;

    .line 113
    .line 114
    return-object p0

    .line 115
    :pswitch_1
    check-cast p1, Ljava/lang/Void;

    .line 116
    .line 117
    iget-object p1, p0, Lav0;->b:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast p1, Lg23;

    .line 120
    .line 121
    invoke-static {p1}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    check-cast p1, Landroid/net/Uri;

    .line 126
    .line 127
    invoke-virtual {p0, p1}, Lav0;->b(Landroid/net/Uri;)Lr23;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-static {p0}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    return-object p0

    .line 136
    :pswitch_2
    iget-object p1, p0, Lav0;->h:Ljava/lang/Object;

    .line 137
    .line 138
    monitor-enter p1

    .line 139
    :try_start_1
    iget-object p0, p0, Lav0;->j:Ljava/lang/Object;

    .line 140
    .line 141
    check-cast p0, Lg23;

    .line 142
    .line 143
    monitor-exit p1

    .line 144
    return-object p0

    .line 145
    :catchall_0
    move-exception p0

    .line 146
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    throw p0

    .line 148
    nop

    .line 149
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
