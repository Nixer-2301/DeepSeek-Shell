.class public final Lim2;
.super Le0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lim2;->c:I

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    invoke-direct {p0, p1}, Le0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    iget p0, p0, Lim2;->c:I

    .line 2
    .line 3
    const-class v0, Lps0;

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Lqx2;

    .line 9
    .line 10
    new-instance p0, Ldy2;

    .line 11
    .line 12
    invoke-static {}, Lof0;->c()Lof0;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    new-instance v2, Lsx2;

    .line 17
    .line 18
    invoke-static {}, Lof0;->c()Lof0;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-virtual {v3}, Lof0;->b()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    const/4 v4, 0x0

    .line 27
    invoke-direct {v2, v3, p1, v4}, Lsx2;-><init>(Landroid/content/Context;Lqx2;I)V

    .line 28
    .line 29
    .line 30
    iget-object p1, p1, Lqx2;->a:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {v1}, Lof0;->b()Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    invoke-virtual {v1, v0}, Lof0;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lps0;

    .line 41
    .line 42
    invoke-direct {p0, v3, v0, v2, p1}, Ldy2;-><init>(Landroid/content/Context;Lps0;Lsx2;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-object p0

    .line 46
    :pswitch_0
    check-cast p1, Ltu2;

    .line 47
    .line 48
    new-instance p0, Lmv2;

    .line 49
    .line 50
    invoke-static {}, Lof0;->c()Lof0;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-static {}, Lof0;->c()Lof0;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {v1}, Lof0;->b()Landroid/content/Context;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    new-instance v2, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    new-instance v3, Ly62;

    .line 68
    .line 69
    const/16 v4, 0x15

    .line 70
    .line 71
    invoke-direct {v3, v4}, Ly62;-><init>(I)V

    .line 72
    .line 73
    .line 74
    sget-object v4, Lde;->e:Lde;

    .line 75
    .line 76
    invoke-static {v1}, Loz0;->b(Landroid/content/Context;)V

    .line 77
    .line 78
    .line 79
    invoke-static {}, Loz0;->a()Loz0;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-virtual {v1, v4}, Loz0;->c(Lde;)Lv6;

    .line 84
    .line 85
    .line 86
    sget-object v1, Lde;->d:Ljava/util/Set;

    .line 87
    .line 88
    new-instance v4, Lws;

    .line 89
    .line 90
    const-string v5, "json"

    .line 91
    .line 92
    invoke-direct {v4, v5}, Lws;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    invoke-virtual {p1}, Lof0;->b()Landroid/content/Context;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {p1, v0}, Lof0;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    check-cast p1, Lps0;

    .line 110
    .line 111
    invoke-direct {p0, v1, p1}, Lmv2;-><init>(Landroid/content/Context;Lps0;)V

    .line 112
    .line 113
    .line 114
    return-object p0

    .line 115
    :pswitch_1
    check-cast p1, Ldl2;

    .line 116
    .line 117
    new-instance p0, Lvl2;

    .line 118
    .line 119
    invoke-static {}, Lof0;->c()Lof0;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    new-instance v2, Lml2;

    .line 124
    .line 125
    invoke-static {}, Lof0;->c()Lof0;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    invoke-virtual {v3}, Lof0;->b()Landroid/content/Context;

    .line 130
    .line 131
    .line 132
    move-result-object v3

    .line 133
    invoke-direct {v2, v3, p1}, Lml2;-><init>(Landroid/content/Context;Ldl2;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v1}, Lof0;->b()Landroid/content/Context;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    invoke-virtual {v1, v0}, Lof0;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    check-cast v0, Lps0;

    .line 145
    .line 146
    invoke-direct {p0, p1, v0, v2}, Lvl2;-><init>(Landroid/content/Context;Lps0;Lml2;)V

    .line 147
    .line 148
    .line 149
    return-object p0

    .line 150
    nop

    .line 151
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
