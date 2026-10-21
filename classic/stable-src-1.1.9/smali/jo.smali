.class public final synthetic Ljo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lqo;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lkj;


# instance fields
.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ljo;->c:Ljava/lang/Object;

    .line 2
    .line 3
    iput-object p2, p0, Ljo;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Ljo;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ljo;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljq;

    .line 4
    .line 5
    iget-object v1, p0, Ljo;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lmd0;

    .line 8
    .line 9
    iget-object p0, p0, Ljo;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lbd0;

    .line 12
    .line 13
    check-cast p1, Lrd0;

    .line 14
    .line 15
    iget v0, v0, Ljq;->a:I

    .line 16
    .line 17
    invoke-interface {p1, v0, v1, p0}, Lrd0;->b(ILmd0;Lbd0;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public b(ILyy0;[I)Lzn0;
    .locals 9

    .line 1
    iget-object v0, p0, Ljo;->c:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v5, v0

    .line 4
    check-cast v5, Loo;

    .line 5
    .line 6
    iget-object v0, p0, Ljo;->j:Ljava/lang/Object;

    .line 7
    .line 8
    move-object v7, v0

    .line 9
    check-cast v7, Ljava/lang/String;

    .line 10
    .line 11
    iget-object p0, p0, Ljo;->k:Ljava/lang/Object;

    .line 12
    .line 13
    move-object v8, p0

    .line 14
    check-cast v8, Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {}, Lv40;->i()Lr40;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const/4 v0, 0x0

    .line 21
    move v4, v0

    .line 22
    :goto_0
    iget v0, p2, Lyy0;->a:I

    .line 23
    .line 24
    if-ge v4, v0, :cond_0

    .line 25
    .line 26
    new-instance v1, Lpo;

    .line 27
    .line 28
    aget v6, p3, v4

    .line 29
    .line 30
    move v2, p1

    .line 31
    move-object v3, p2

    .line 32
    invoke-direct/range {v1 .. v8}, Lpo;-><init>(ILyy0;ILoo;ILjava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v1}, Ln40;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    add-int/lit8 v4, v4, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0}, Lr40;->f()Lzn0;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0
.end method

.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5

    .line 1
    iget-object v0, p0, Ljo;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 4
    .line 5
    iget-object v1, p0, Ljo;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lk9;

    .line 8
    .line 9
    iget-object p0, p0, Ljo;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Ljava/util/ArrayList;

    .line 12
    .line 13
    sget-object v2, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    instance-of v2, p1, Lvy;

    .line 19
    .line 20
    if-eqz v2, :cond_0

    .line 21
    .line 22
    move-object v2, p1

    .line 23
    check-cast v2, Lvy;

    .line 24
    .line 25
    iget-object v3, v1, Lk9;->j:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v3, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 28
    .line 29
    invoke-static {v3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-eqz v3, :cond_0

    .line 34
    .line 35
    iget v2, v2, Lvy;->c:I

    .line 36
    .line 37
    const/4 v3, 0x2

    .line 38
    if-ne v2, v3, :cond_0

    .line 39
    .line 40
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->l(Lk9;Ljava/util/ArrayList;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    const/4 v3, 0x3

    .line 50
    if-ge v2, v3, :cond_2

    .line 51
    .line 52
    instance-of p1, p1, Lwy;

    .line 53
    .line 54
    if-eqz p1, :cond_1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->l(Lk9;Ljava/util/ArrayList;)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    :cond_2
    :goto_0
    new-instance p1, Ljava/lang/RuntimeException;

    .line 63
    .line 64
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    if-nez v0, :cond_3

    .line 69
    .line 70
    const-string v0, "Empty log."

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 79
    .line 80
    .line 81
    move-result v1

    .line 82
    const/4 v2, 0x0

    .line 83
    :goto_1
    if-ge v2, v1, :cond_6

    .line 84
    .line 85
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    add-int/lit8 v2, v2, 0x1

    .line 90
    .line 91
    check-cast v3, Ljava/lang/Throwable;

    .line 92
    .line 93
    instance-of v4, v3, Lwy;

    .line 94
    .line 95
    if-eqz v4, :cond_4

    .line 96
    .line 97
    const-string v4, "Could not unbind: "

    .line 98
    .line 99
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_4
    instance-of v4, v3, Lvy;

    .line 104
    .line 105
    if-eqz v4, :cond_5

    .line 106
    .line 107
    const-string v4, "Cannot restart child: "

    .line 108
    .line 109
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    goto :goto_2

    .line 113
    :cond_5
    const-string v4, "Error while binding: "

    .line 114
    .line 115
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    :goto_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    const-string v3, ";"

    .line 122
    .line 123
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    :goto_3
    const/4 v1, 0x1

    .line 132
    invoke-static {v1, p0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    check-cast p0, Ljava/lang/Throwable;

    .line 137
    .line 138
    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 139
    .line 140
    .line 141
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    return-object p0
.end method

.method public onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    iget-object v0, p0, Ljo;->c:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v2, v0

    .line 4
    check-cast v2, Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 5
    .line 6
    iget-object v0, p0, Ljo;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lk9;

    .line 9
    .line 10
    iget-object p0, p0, Ljo;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 13
    .line 14
    move-object v1, p1

    .line 15
    check-cast v1, Lw20;

    .line 16
    .line 17
    iget-object v3, v2, Lorg/mozilla/gecko/process/GeckoProcessManager;->c:Ljava/lang/String;

    .line 18
    .line 19
    iget-object p1, v0, Lk9;->l:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p1, Loz;

    .line 22
    .line 23
    iget-object v4, p1, Loz;->a:[Ljava/lang/String;

    .line 24
    .line 25
    iget-object v5, p1, Loz;->b:Landroid/os/Bundle;

    .line 26
    .line 27
    iget v6, p1, Loz;->c:I

    .line 28
    .line 29
    iget-object v7, p1, Loz;->e:Ljava/lang/String;

    .line 30
    .line 31
    iget-object p1, v0, Lk9;->k:Ljava/lang/Object;

    .line 32
    .line 33
    move-object v8, p1

    .line 34
    check-cast v8, Ljava/lang/String;

    .line 35
    .line 36
    iget-object p1, v0, Lk9;->m:Ljava/lang/Object;

    .line 37
    .line 38
    move-object v9, p1

    .line 39
    check-cast v9, [Landroid/os/ParcelFileDescriptor;

    .line 40
    .line 41
    invoke-interface/range {v1 .. v9}, Lw20;->v(Lt30;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    if-nez p1, :cond_0

    .line 46
    .line 47
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/c;->a()I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0

    .line 56
    :cond_0
    new-instance v0, Lvy;

    .line 57
    .line 58
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/c;->a()I

    .line 59
    .line 60
    .line 61
    move-result p0

    .line 62
    invoke-direct {v0, p1, p0}, Lvy;-><init>(II)V

    .line 63
    .line 64
    .line 65
    throw v0
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 66
    iget-object v0, p0, Ljo;->c:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    iget-object v1, p0, Ljo;->j:Ljava/lang/Object;

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    iget-object p0, p0, Ljo;->k:Ljava/lang/Object;

    check-cast p0, Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, v1, p0, p1}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->c(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
