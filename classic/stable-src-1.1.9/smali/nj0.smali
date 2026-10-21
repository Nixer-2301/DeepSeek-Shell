.class public final Lnj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lll0;


# instance fields
.field public final synthetic a:I

.field public final b:Lkd;

.field public final synthetic c:Lpj0;


# direct methods
.method public synthetic constructor <init>(Lpj0;Lkd;I)V
    .locals 0

    .line 1
    iput p3, p0, Lnj0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lnj0;->c:Lpj0;

    .line 4
    .line 5
    iput-object p2, p0, Lnj0;->b:Lkd;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Let;
    .locals 8

    .line 1
    iget v0, p0, Lnj0;->a:I

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    const/16 v2, 0x16

    .line 5
    .line 6
    iget-object v3, p0, Lnj0;->c:Lpj0;

    .line 7
    .line 8
    iget-object p0, p0, Lnj0;->b:Lkd;

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    const/4 v5, 0x1

    .line 12
    const/4 v6, 0x4

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    iget-object v0, v3, Lpj0;->a:Luq0;

    .line 17
    .line 18
    iget-object v7, v3, Lpj0;->a:Luq0;

    .line 19
    .line 20
    filled-new-array {v2}, [I

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-virtual {v0, v2}, Luq0;->c([I)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    new-instance v0, Lnj0;

    .line 31
    .line 32
    invoke-direct {v0, v3, p0, v5}, Lnj0;-><init>(Lpj0;Lkd;I)V

    .line 33
    .line 34
    .line 35
    iput-object v0, v3, Lpj0;->e:Lll0;

    .line 36
    .line 37
    invoke-virtual {v7}, Luq0;->j()Lgy0;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    check-cast p0, Lxh;

    .line 42
    .line 43
    invoke-static {v3, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    goto :goto_0

    .line 48
    :cond_0
    const/16 v0, 0xf

    .line 49
    .line 50
    const/16 v2, 0x14

    .line 51
    .line 52
    filled-new-array {v6, v0, v2, v1}, [I

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {v7, v0}, Luq0;->c([I)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    const/16 v1, 0x12

    .line 61
    .line 62
    if-nez v0, :cond_1

    .line 63
    .line 64
    iget-object p0, v3, Lpj0;->c:Ly31;

    .line 65
    .line 66
    new-instance v0, Llj0;

    .line 67
    .line 68
    invoke-direct {v0, v3, v1}, Llj0;-><init>(Lpj0;I)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0, v0}, Ly31;->p(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    sget-object p0, Lpj0;->g:Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-virtual {v3, v5, v4}, Lpj0;->e(ZZ)Lqh0;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    goto :goto_0

    .line 81
    :cond_1
    new-instance v0, Llj0;

    .line 82
    .line 83
    invoke-direct {v0, v3, v1}, Llj0;-><init>(Lpj0;I)V

    .line 84
    .line 85
    .line 86
    iput-object v0, v3, Lpj0;->e:Lll0;

    .line 87
    .line 88
    iget-object p0, p0, Lgy0;->b:Lpb0;

    .line 89
    .line 90
    invoke-static {v3, p0}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    :goto_0
    return-object p0

    .line 95
    :pswitch_0
    iget-object v0, v3, Lpj0;->a:Luq0;

    .line 96
    .line 97
    iget-object v7, v3, Lpj0;->a:Luq0;

    .line 98
    .line 99
    filled-new-array {v2}, [I

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    invoke-virtual {v0, v2}, Luq0;->c([I)Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eqz v0, :cond_2

    .line 108
    .line 109
    new-instance v0, Lnj0;

    .line 110
    .line 111
    invoke-direct {v0, v3, p0, v4}, Lnj0;-><init>(Lpj0;Lkd;I)V

    .line 112
    .line 113
    .line 114
    iput-object v0, v3, Lpj0;->e:Lll0;

    .line 115
    .line 116
    invoke-virtual {v7}, Luq0;->j()Lgy0;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    check-cast p0, Lxh;

    .line 121
    .line 122
    invoke-static {v3, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    goto :goto_1

    .line 127
    :cond_2
    filled-new-array {v6, v1}, [I

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-virtual {v7, v0}, Luq0;->c([I)Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    if-nez v0, :cond_3

    .line 136
    .line 137
    iget-object p0, v3, Lpj0;->c:Ly31;

    .line 138
    .line 139
    new-instance v0, Llj0;

    .line 140
    .line 141
    invoke-direct {v0, v3, v6}, Llj0;-><init>(Lpj0;I)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0, v0}, Ly31;->p(Ljava/lang/Object;)V

    .line 145
    .line 146
    .line 147
    sget-object p0, Lpj0;->g:Ljava/util/HashMap;

    .line 148
    .line 149
    invoke-virtual {v3, v5, v4}, Lpj0;->e(ZZ)Lqh0;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    goto :goto_1

    .line 154
    :cond_3
    new-instance v0, Llj0;

    .line 155
    .line 156
    invoke-direct {v0, v3, v6}, Llj0;-><init>(Lpj0;I)V

    .line 157
    .line 158
    .line 159
    iput-object v0, v3, Lpj0;->e:Lll0;

    .line 160
    .line 161
    iget-object p0, p0, Lgy0;->b:Lpb0;

    .line 162
    .line 163
    invoke-static {v3, p0}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    :goto_1
    return-object p0

    .line 168
    nop

    .line 169
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
