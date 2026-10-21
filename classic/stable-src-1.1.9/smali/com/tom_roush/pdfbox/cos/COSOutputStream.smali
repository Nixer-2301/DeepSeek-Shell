.class public final Lcom/tom_roush/pdfbox/cos/COSOutputStream;
.super Ljava/io/FilterOutputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Ljava/util/ArrayList;

.field public final j:Lcom/tom_roush/pdfbox/cos/COSStream;

.field public final k:Lcom/tom_roush/pdfbox/io/ScratchFile;

.field public l:Lcom/tom_roush/pdfbox/io/RandomAccess;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;Lcom/tom_roush/pdfbox/io/ScratchFile;)V
    .locals 0

    .line 1
    invoke-direct {p0, p3}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->c:Ljava/util/ArrayList;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 7
    .line 8
    iput-object p4, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    invoke-virtual {p4}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    :try_start_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 4
    .line 5
    if-eqz v1, :cond_2

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    :try_start_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    add-int/lit8 v2, v2, -0x1

    .line 13
    .line 14
    :goto_0
    if-ltz v2, :cond_1

    .line 15
    .line 16
    new-instance v3, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;

    .line 17
    .line 18
    iget-object v4, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 19
    .line 20
    invoke-direct {v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    iget-object v4, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 24
    .line 25
    if-nez v2, :cond_0

    .line 26
    .line 27
    :try_start_2
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    check-cast v5, Lcom/tom_roush/pdfbox/filter/Filter;

    .line 32
    .line 33
    iget-object v6, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    .line 34
    .line 35
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->z()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v5, v3, v6, v4}, Lcom/tom_roush/pdfbox/filter/Filter;->c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :catchall_0
    move-exception v0

    .line 47
    goto :goto_3

    .line 48
    :cond_0
    iget-object v5, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 49
    .line 50
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 51
    .line 52
    .line 53
    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 54
    :try_start_3
    new-instance v6, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;

    .line 55
    .line 56
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessWrite;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 57
    .line 58
    .line 59
    :try_start_4
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    check-cast v7, Lcom/tom_roush/pdfbox/filter/Filter;

    .line 64
    .line 65
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->z()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    invoke-virtual {v7, v3, v6, v4}, Lcom/tom_roush/pdfbox/filter/Filter;->c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 73
    .line 74
    .line 75
    :try_start_5
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 76
    .line 77
    .line 78
    iget-object v4, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 79
    .line 80
    :try_start_6
    iput-object v5, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 81
    .line 82
    :try_start_7
    invoke-interface {v4}, Ljava/io/Closeable;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 83
    .line 84
    .line 85
    :goto_1
    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 86
    .line 87
    .line 88
    add-int/lit8 v2, v2, -0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :catchall_1
    move-exception v0

    .line 92
    goto :goto_4

    .line 93
    :catchall_2
    move-exception v0

    .line 94
    move-object v5, v4

    .line 95
    goto :goto_2

    .line 96
    :catchall_3
    move-exception v0

    .line 97
    goto :goto_2

    .line 98
    :catchall_4
    move-exception v0

    .line 99
    :try_start_9
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 100
    .line 101
    .line 102
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 103
    :goto_2
    :try_start_a
    invoke-interface {v5}, Ljava/io/Closeable;->close()V

    .line 104
    .line 105
    .line 106
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 107
    :goto_3
    :try_start_b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 108
    .line 109
    .line 110
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 111
    :cond_1
    :try_start_c
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 112
    .line 113
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 114
    .line 115
    .line 116
    iput-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 117
    .line 118
    goto :goto_5

    .line 119
    :catchall_5
    move-exception v0

    .line 120
    goto :goto_6

    .line 121
    :goto_4
    iget-object v2, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 122
    .line 123
    invoke-interface {v2}, Ljava/io/Closeable;->close()V

    .line 124
    .line 125
    .line 126
    iput-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 127
    .line 128
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 129
    :cond_2
    :goto_5
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :goto_6
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    .line 134
    .line 135
    .line 136
    throw v0
.end method

.method public final flush()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0}, Ljava/io/FilterOutputStream;->flush()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final write(I)V
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    if-eqz v0, :cond_0

    .line 17
    invoke-interface {v0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write(I)V

    return-void

    .line 18
    :cond_0
    invoke-super {p0, p1}, Ljava/io/FilterOutputStream;->write(I)V

    return-void
.end method

.method public final write([B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write([B)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-super {p0, p1}, Ljava/io/FilterOutputStream;->write([B)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final write([BII)V
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSOutputStream;->l:Lcom/tom_roush/pdfbox/io/RandomAccess;

    if-eqz v0, :cond_0

    .line 14
    invoke-interface {v0, p1, p2, p3}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write([BII)V

    return-void

    .line 15
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterOutputStream;->write([BII)V

    return-void
.end method
