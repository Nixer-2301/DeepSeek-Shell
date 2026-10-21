.class public final synthetic Lng2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo13;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lh52;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lh52;ILjava/util/ArrayList;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lng2;->a:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lng2;->b:Lh52;

    .line 8
    .line 9
    iput p2, p0, Lng2;->d:I

    .line 10
    .line 11
    iput-object p3, p0, Lng2;->c:Ljava/util/ArrayList;

    .line 12
    .line 13
    return-void
.end method

.method public synthetic constructor <init>(Lh52;Ljava/util/ArrayList;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lng2;->a:I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lng2;->b:Lh52;

    iput-object p2, p0, Lng2;->c:Ljava/util/ArrayList;

    iput p3, p0, Lng2;->d:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Lg23;
    .locals 5

    .line 1
    iget v0, p0, Lng2;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget v2, p0, Lng2;->d:I

    .line 5
    .line 6
    iget-object v3, p0, Lng2;->c:Ljava/util/ArrayList;

    .line 7
    .line 8
    iget-object p0, p0, Lng2;->b:Lh52;

    .line 9
    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast p1, Lr23;

    .line 14
    .line 15
    invoke-static {v3}, Lfr2;->j(Ljava/lang/Iterable;)Lfr2;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v4, Lek0;

    .line 20
    .line 21
    invoke-direct {v4, p0, p1, v2, v3}, Lek0;-><init>(Lh52;Lr23;ILjava/util/ArrayList;)V

    .line 22
    .line 23
    .line 24
    invoke-static {v4}, Lco2;->a(Ln13;)Lqz0;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 31
    .line 32
    new-instance v2, Lq13;

    .line 33
    .line 34
    invoke-direct {v2, v0, v1}, Lq13;-><init>(Lwq2;Z)V

    .line 35
    .line 36
    .line 37
    new-instance v0, Lp13;

    .line 38
    .line 39
    invoke-direct {v0, v2, p1, p0}, Lp13;-><init>(Lq13;Lqz0;Ljava/util/concurrent/Executor;)V

    .line 40
    .line 41
    .line 42
    iput-object v0, v2, Lq13;->v:Lp13;

    .line 43
    .line 44
    invoke-virtual {v2}, Lq13;->u()V

    .line 45
    .line 46
    .line 47
    return-object v2

    .line 48
    :pswitch_0
    new-instance p1, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 51
    .line 52
    .line 53
    :goto_0
    if-ge v1, v2, :cond_1

    .line 54
    .line 55
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    check-cast v0, Ljava/util/concurrent/Future;

    .line 60
    .line 61
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    check-cast v0, Ljava/lang/Boolean;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-nez v0, :cond_0

    .line 72
    .line 73
    add-int/lit8 v1, v1, 0x1

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_0
    iget-object p0, p0, Lh52;->b:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast p0, Ljava/util/List;

    .line 79
    .line 80
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    invoke-static {}, Lky0;->a()V

    .line 88
    .line 89
    .line 90
    const/4 p0, 0x0

    .line 91
    goto :goto_1

    .line 92
    :cond_1
    invoke-static {p1}, Lfr2;->j(Ljava/lang/Iterable;)Lfr2;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    new-instance p1, Lkv1;

    .line 97
    .line 98
    const/4 v0, 0x2

    .line 99
    invoke-direct {p1, v0}, Lkv1;-><init>(I)V

    .line 100
    .line 101
    .line 102
    new-instance v0, Lq13;

    .line 103
    .line 104
    const/4 v1, 0x1

    .line 105
    invoke-direct {v0, p0, v1}, Lq13;-><init>(Lwq2;Z)V

    .line 106
    .line 107
    .line 108
    new-instance p0, Lp13;

    .line 109
    .line 110
    invoke-direct {p0, v0, p1}, Lp13;-><init>(Lq13;Ljava/util/concurrent/Callable;)V

    .line 111
    .line 112
    .line 113
    iput-object p0, v0, Lq13;->v:Lp13;

    .line 114
    .line 115
    invoke-virtual {v0}, Lq13;->u()V

    .line 116
    .line 117
    .line 118
    move-object p0, v0

    .line 119
    :goto_1
    return-object p0

    .line 120
    nop

    .line 121
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
