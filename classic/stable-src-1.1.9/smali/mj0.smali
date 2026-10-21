.class public final Lmj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lll0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpj0;

.field public final c:Ljava/util/List;


# direct methods
.method public constructor <init>(Lpj0;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lmj0;->a:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lmj0;->b:Lpj0;

    .line 8
    .line 9
    new-instance p1, Ljava/util/LinkedList;

    .line 10
    .line 11
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lmj0;->c:Ljava/util/List;

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>(Lpj0;Ljava/util/LinkedList;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lmj0;->a:I

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmj0;->b:Lpj0;

    .line 18
    iput-object p2, p0, Lmj0;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()Let;
    .locals 7

    .line 1
    iget v0, p0, Lmj0;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Lmj0;->b:Lpj0;

    .line 5
    .line 6
    iget-object v3, p0, Lmj0;->c:Ljava/util/List;

    .line 7
    .line 8
    const/4 v4, 0x1

    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-nez p0, :cond_0

    .line 17
    .line 18
    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Lxh;

    .line 23
    .line 24
    invoke-static {v2, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    new-instance p0, Llj0;

    .line 30
    .line 31
    invoke-direct {p0, v2, v4}, Llj0;-><init>(Lpj0;I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Llj0;->a()Let;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    :goto_0
    return-object p0

    .line 39
    :pswitch_0
    check-cast v3, Ljava/util/LinkedList;

    .line 40
    .line 41
    iget-object v0, v2, Lpj0;->a:Luq0;

    .line 42
    .line 43
    const/16 v5, 0x16

    .line 44
    .line 45
    filled-new-array {v5}, [I

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-virtual {v0, v5}, Luq0;->c([I)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    iget-object v5, v2, Lpj0;->a:Luq0;

    .line 54
    .line 55
    if-eqz v0, :cond_1

    .line 56
    .line 57
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    check-cast v0, Lxh;

    .line 62
    .line 63
    invoke-virtual {v3, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Lmj0;->a()Let;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    goto :goto_1

    .line 71
    :cond_1
    const/16 p0, 0x14

    .line 72
    .line 73
    const/4 v0, 0x3

    .line 74
    const/16 v6, 0xf

    .line 75
    .line 76
    filled-new-array {v6, p0, v0}, [I

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-virtual {v5, p0}, Luq0;->c([I)Z

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    if-nez p0, :cond_3

    .line 85
    .line 86
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    if-nez p0, :cond_2

    .line 91
    .line 92
    invoke-virtual {v3, v1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    check-cast p0, Lxh;

    .line 97
    .line 98
    invoke-static {v2, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    goto :goto_1

    .line 103
    :cond_2
    iget-object p0, v2, Lpj0;->c:Ly31;

    .line 104
    .line 105
    new-instance v0, Llj0;

    .line 106
    .line 107
    invoke-direct {v0, v2, v4}, Llj0;-><init>(Lpj0;I)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0, v0}, Ly31;->p(Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v2, v4, v4}, Lpj0;->e(ZZ)Lqh0;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    goto :goto_1

    .line 118
    :cond_3
    new-instance p0, Lmj0;

    .line 119
    .line 120
    invoke-direct {p0, v2, v3}, Lmj0;-><init>(Lpj0;Ljava/util/LinkedList;)V

    .line 121
    .line 122
    .line 123
    iput-object p0, v2, Lpj0;->e:Lll0;

    .line 124
    .line 125
    invoke-virtual {v5}, Luq0;->l()Lgy0;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    iget-object p0, p0, Lgy0;->a:Lpb0;

    .line 130
    .line 131
    invoke-static {v2, p0}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    :goto_1
    return-object p0

    .line 136
    nop

    .line 137
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
