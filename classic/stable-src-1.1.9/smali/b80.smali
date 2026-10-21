.class public final synthetic Lb80;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lb80;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lb80;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 6

    .line 1
    iget v0, p0, Lb80;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    iget-object p0, p0, Lb80;->j:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lav0;

    .line 11
    .line 12
    iget p1, p1, Landroid/os/Message;->what:I

    .line 13
    .line 14
    if-eq p1, v2, :cond_3

    .line 15
    .line 16
    const/4 v0, 0x2

    .line 17
    if-eq p1, v0, :cond_2

    .line 18
    .line 19
    const/4 v0, 0x3

    .line 20
    if-eq p1, v0, :cond_1

    .line 21
    .line 22
    const/4 v0, 0x4

    .line 23
    if-eq p1, v0, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    iget-object p0, p0, Lav0;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Lzu0;

    .line 29
    .line 30
    invoke-virtual {p0}, Lzu0;->a()V

    .line 31
    .line 32
    .line 33
    :goto_0
    move v1, v2

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    iget-object p0, p0, Lav0;->i:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Lyu0;

    .line 38
    .line 39
    invoke-virtual {p0}, Lyu0;->a()V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    iget-object p0, p0, Lav0;->h:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p0, Lxu0;

    .line 46
    .line 47
    invoke-virtual {p0}, Lxu0;->a()V

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_3
    iget-object p0, p0, Lav0;->g:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast p0, Lwu0;

    .line 54
    .line 55
    invoke-virtual {p0}, Lwu0;->a()V

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :goto_1
    return v1

    .line 60
    :pswitch_0
    check-cast p0, Lf80;

    .line 61
    .line 62
    iget-object p1, p0, Lf80;->c:Ld80;

    .line 63
    .line 64
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Lf80;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    if-eqz v3, :cond_6

    .line 78
    .line 79
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    check-cast v3, Le80;

    .line 84
    .line 85
    iget-boolean v4, v3, Le80;->d:Z

    .line 86
    .line 87
    if-nez v4, :cond_5

    .line 88
    .line 89
    iget-boolean v4, v3, Le80;->c:Z

    .line 90
    .line 91
    if-eqz v4, :cond_5

    .line 92
    .line 93
    iget-object v4, v3, Le80;->b:Luv;

    .line 94
    .line 95
    invoke-virtual {v4}, Luv;->b()Lvv;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    new-instance v5, Luv;

    .line 100
    .line 101
    invoke-direct {v5}, Luv;-><init>()V

    .line 102
    .line 103
    .line 104
    iput-object v5, v3, Le80;->b:Luv;

    .line 105
    .line 106
    iput-boolean v1, v3, Le80;->c:Z

    .line 107
    .line 108
    iget-object v3, v3, Le80;->a:Ljava/lang/Object;

    .line 109
    .line 110
    invoke-interface {p1, v3, v4}, Ld80;->a(Ljava/lang/Object;Lvv;)V

    .line 111
    .line 112
    .line 113
    :cond_5
    iget-object v3, p0, Lf80;->b:Ltw0;

    .line 114
    .line 115
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    iget-object v3, v3, Ltw0;->a:Landroid/os/Handler;

    .line 119
    .line 120
    invoke-virtual {v3, v2}, Landroid/os/Handler;->hasMessages(I)Z

    .line 121
    .line 122
    .line 123
    move-result v3

    .line 124
    if-eqz v3, :cond_4

    .line 125
    .line 126
    :cond_6
    return v2

    .line 127
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
