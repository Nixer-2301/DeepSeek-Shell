.class public Lo0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic c:I

.field public final j:Ljava/util/Iterator;

.field public k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lp0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lo0;->c:I

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    .line 44
    iget-object p1, p1, Lp0;->j:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lo0;->j:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Lp0;B)V
    .locals 0

    const/4 p2, 0x3

    iput p2, p0, Lo0;->c:I

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    iget-object p1, p1, Lp0;->j:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lo0;->j:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Lq0;Ljava/util/Iterator;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lo0;->c:I

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lo0;->j:Ljava/util/Iterator;

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lx0;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lo0;->c:I

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    .line 34
    iget-object p1, p1, Lx0;->k:Ljava/util/Collection;

    iput-object p1, p0, Lo0;->k:Ljava/lang/Object;

    .line 35
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 36
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p1

    goto :goto_0

    .line 37
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 38
    :goto_0
    iput-object p1, p0, Lo0;->j:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Lx0;B)V
    .locals 0

    .line 1
    const/4 p2, 0x4

    .line 2
    iput p2, p0, Lo0;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object p1, p1, Lx0;->k:Ljava/util/Collection;

    .line 10
    .line 11
    iput-object p1, p0, Lo0;->k:Ljava/lang/Object;

    .line 12
    .line 13
    instance-of p2, p1, Ljava/util/List;

    .line 14
    .line 15
    if-eqz p2, :cond_0

    .line 16
    .line 17
    check-cast p1, Ljava/util/List;

    .line 18
    .line 19
    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    :goto_0
    iput-object p1, p0, Lo0;->j:Ljava/util/Iterator;

    .line 29
    .line 30
    return-void
.end method

.method public constructor <init>(Lx0;Ljava/util/ListIterator;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lo0;->c:I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    .line 40
    iget-object p1, p1, Lx0;->k:Ljava/util/Collection;

    iput-object p1, p0, Lo0;->k:Ljava/lang/Object;

    .line 41
    iput-object p2, p0, Lo0;->j:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Lx0;Ljava/util/ListIterator;B)V
    .locals 0

    const/4 p3, 0x4

    iput p3, p0, Lo0;->c:I

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0;->l:Ljava/lang/Object;

    iget-object p1, p1, Lx0;->k:Ljava/util/Collection;

    iput-object p1, p0, Lo0;->k:Ljava/lang/Object;

    iput-object p2, p0, Lo0;->j:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lo0;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx0;

    .line 4
    .line 5
    invoke-virtual {v0}, Lx0;->b()V

    .line 6
    .line 7
    .line 8
    iget-object v0, v0, Lx0;->k:Ljava/util/Collection;

    .line 9
    .line 10
    iget-object p0, p0, Lo0;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ljava/util/Collection;

    .line 13
    .line 14
    if-ne v0, p0, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    new-instance p0, Ljava/util/ConcurrentModificationException;

    .line 18
    .line 19
    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 20
    .line 21
    .line 22
    throw p0
.end method

.method public b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lo0;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx0;

    .line 4
    .line 5
    invoke-virtual {v0}, Lx0;->e()V

    .line 6
    .line 7
    .line 8
    iget-object v0, v0, Lx0;->k:Ljava/util/Collection;

    .line 9
    .line 10
    iget-object p0, p0, Lo0;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ljava/util/Collection;

    .line 13
    .line 14
    if-ne v0, p0, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    new-instance p0, Ljava/util/ConcurrentModificationException;

    .line 18
    .line 19
    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 20
    .line 21
    .line 22
    throw p0
.end method

.method public final hasNext()Z
    .locals 1

    .line 1
    iget v0, p0, Lo0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lo0;->b()V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lo0;->j:Ljava/util/Iterator;

    .line 10
    .line 11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :pswitch_0
    iget-object p0, p0, Lo0;->j:Ljava/util/Iterator;

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0

    .line 23
    :pswitch_1
    invoke-virtual {p0}, Lo0;->a()V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lo0;->j:Ljava/util/Iterator;

    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    return p0

    .line 33
    :pswitch_2
    iget-object p0, p0, Lo0;->j:Ljava/util/Iterator;

    .line 34
    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0

    .line 40
    :pswitch_3
    iget-object p0, p0, Lo0;->j:Ljava/util/Iterator;

    .line 41
    .line 42
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    return p0

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 4

    .line 1
    iget v0, p0, Lo0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lo0;->l:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lo0;->j:Ljava/util/Iterator;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lo0;->b()V

    .line 11
    .line 12
    .line 13
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :pswitch_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Ljava/util/Map$Entry;

    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Ljava/util/Collection;

    .line 29
    .line 30
    iput-object v2, p0, Lo0;->k:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Ljava/util/Collection;

    .line 41
    .line 42
    check-cast v1, Lp0;

    .line 43
    .line 44
    iget-object v1, v1, Lp0;->m:Ljava/io/Serializable;

    .line 45
    .line 46
    check-cast v1, Lmu1;

    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    check-cast v0, Ljava/util/List;

    .line 52
    .line 53
    instance-of v2, v0, Ljava/util/RandomAccess;

    .line 54
    .line 55
    const/4 v3, 0x0

    .line 56
    if-eqz v2, :cond_0

    .line 57
    .line 58
    new-instance v2, Lst1;

    .line 59
    .line 60
    invoke-direct {v2, v1, p0, v0, v3}, Lx0;-><init>(Lmu1;Ljava/lang/Object;Ljava/util/List;Lx0;)V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    new-instance v2, Lx0;

    .line 65
    .line 66
    invoke-direct {v2, v1, p0, v0, v3}, Lx0;-><init>(Lmu1;Ljava/lang/Object;Ljava/util/List;Lx0;)V

    .line 67
    .line 68
    .line 69
    :goto_0
    new-instance v0, Law1;

    .line 70
    .line 71
    invoke-direct {v0, p0, v2}, Law1;-><init>(Ljava/lang/Object;Lx0;)V

    .line 72
    .line 73
    .line 74
    return-object v0

    .line 75
    :pswitch_1
    invoke-virtual {p0}, Lo0;->a()V

    .line 76
    .line 77
    .line 78
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0

    .line 83
    :pswitch_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    check-cast v0, Ljava/util/Map$Entry;

    .line 88
    .line 89
    iput-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    return-object p0

    .line 96
    :pswitch_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Ljava/util/Map$Entry;

    .line 101
    .line 102
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    check-cast v2, Ljava/util/Collection;

    .line 107
    .line 108
    iput-object v2, p0, Lo0;->k:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v1, Lp0;

    .line 111
    .line 112
    invoke-virtual {v1, v0}, Lp0;->a(Ljava/util/Map$Entry;)Lp40;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    return-object p0

    .line 117
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 7

    .line 1
    iget v0, p0, Lo0;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "no calls to next() since the last call to remove()"

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    const/4 v4, 0x1

    .line 8
    iget-object v5, p0, Lo0;->l:Ljava/lang/Object;

    .line 9
    .line 10
    iget-object v6, p0, Lo0;->j:Ljava/util/Iterator;

    .line 11
    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 16
    .line 17
    .line 18
    check-cast v5, Lx0;

    .line 19
    .line 20
    invoke-virtual {v5}, Lx0;->f()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_0
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v0, Ljava/util/Collection;

    .line 27
    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    move v3, v4

    .line 31
    :cond_0
    if-eqz v3, :cond_1

    .line 32
    .line 33
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 34
    .line 35
    .line 36
    check-cast v5, Lp0;

    .line 37
    .line 38
    iget-object v0, v5, Lp0;->m:Ljava/io/Serializable;

    .line 39
    .line 40
    check-cast v0, Lmu1;

    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Ljava/util/Collection;

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    .line 50
    .line 51
    .line 52
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v0, Ljava/util/Collection;

    .line 55
    .line 56
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 57
    .line 58
    .line 59
    iput-object v1, p0, Lo0;->k:Ljava/lang/Object;

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    invoke-static {v2}, Loy;->i(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    :goto_0
    return-void

    .line 66
    :pswitch_1
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 67
    .line 68
    .line 69
    check-cast v5, Lx0;

    .line 70
    .line 71
    iget-object p0, v5, Lx0;->n:Ljava/io/Serializable;

    .line 72
    .line 73
    check-cast p0, Ly0;

    .line 74
    .line 75
    iget v0, p0, Ly0;->m:I

    .line 76
    .line 77
    sub-int/2addr v0, v4

    .line 78
    iput v0, p0, Ly0;->m:I

    .line 79
    .line 80
    invoke-virtual {v5}, Lx0;->c()V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :pswitch_2
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v0, Ljava/util/Map$Entry;

    .line 87
    .line 88
    if-eqz v0, :cond_2

    .line 89
    .line 90
    move v3, v4

    .line 91
    :cond_2
    invoke-static {v2, v3}, Lza2;->o(Ljava/lang/String;Z)V

    .line 92
    .line 93
    .line 94
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v0, Ljava/util/Map$Entry;

    .line 97
    .line 98
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    check-cast v0, Ljava/util/Collection;

    .line 103
    .line 104
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 105
    .line 106
    .line 107
    check-cast v5, Lq0;

    .line 108
    .line 109
    iget-object v2, v5, Lq0;->k:Ly0;

    .line 110
    .line 111
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    iget v4, v2, Ly0;->m:I

    .line 116
    .line 117
    sub-int/2addr v4, v3

    .line 118
    iput v4, v2, Ly0;->m:I

    .line 119
    .line 120
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 121
    .line 122
    .line 123
    iput-object v1, p0, Lo0;->k:Ljava/lang/Object;

    .line 124
    .line 125
    return-void

    .line 126
    :pswitch_3
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v0, Ljava/util/Collection;

    .line 129
    .line 130
    if-eqz v0, :cond_3

    .line 131
    .line 132
    move v3, v4

    .line 133
    :cond_3
    invoke-static {v2, v3}, Lza2;->o(Ljava/lang/String;Z)V

    .line 134
    .line 135
    .line 136
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    .line 137
    .line 138
    .line 139
    check-cast v5, Lp0;

    .line 140
    .line 141
    iget-object v0, v5, Lp0;->m:Ljava/io/Serializable;

    .line 142
    .line 143
    check-cast v0, Ly0;

    .line 144
    .line 145
    iget-object v2, p0, Lo0;->k:Ljava/lang/Object;

    .line 146
    .line 147
    check-cast v2, Ljava/util/Collection;

    .line 148
    .line 149
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    .line 150
    .line 151
    .line 152
    move-result v2

    .line 153
    iget v3, v0, Ly0;->m:I

    .line 154
    .line 155
    sub-int/2addr v3, v2

    .line 156
    iput v3, v0, Ly0;->m:I

    .line 157
    .line 158
    iget-object v0, p0, Lo0;->k:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v0, Ljava/util/Collection;

    .line 161
    .line 162
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 163
    .line 164
    .line 165
    iput-object v1, p0, Lo0;->k:Ljava/lang/Object;

    .line 166
    .line 167
    return-void

    .line 168
    nop

    .line 169
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
