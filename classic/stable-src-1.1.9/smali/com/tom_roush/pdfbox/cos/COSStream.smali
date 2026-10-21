.class public Lcom/tom_roush/pdfbox/cos/COSStream;
.super Lcom/tom_roush/pdfbox/cos/COSDictionary;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public j:Lcom/tom_roush/pdfbox/io/RandomAccess;

.field public final k:Lcom/tom_roush/pdfbox/io/ScratchFile;

.field public l:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-static {}, Lcom/tom_roush/pdfbox/io/ScratchFile;->g()Lcom/tom_roush/pdfbox/io/ScratchFile;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSStream;-><init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 8
    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-static {}, Lcom/tom_roush/pdfbox/io/ScratchFile;->g()Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    :goto_0
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final Y()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->isClosed()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const-string p0, "COSStream has been closed and cannot be read. Perhaps its enclosing PDDocument has been closed?"

    .line 13
    .line 14
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    :cond_1
    :goto_0
    return-void
.end method

.method public final Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;
    .locals 11

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Y()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-nez v0, :cond_6

    .line 8
    .line 9
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 10
    .line 11
    iget-object v2, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 20
    .line 21
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;

    .line 22
    .line 23
    iget-object v3, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 24
    .line 25
    invoke-direct {v0, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->d0()Ljava/util/ArrayList;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    sget v4, Lcom/tom_roush/pdfbox/cos/COSInputStream;->j:I

    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_1

    .line 39
    .line 40
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 41
    .line 42
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 43
    .line 44
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/cos/COSInputStream;-><init>(Ljava/io/InputStream;Ljava/util/List;)V

    .line 45
    .line 46
    .line 47
    return-object p0

    .line 48
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    const/4 v6, 0x1

    .line 62
    if-le v5, v6, :cond_3

    .line 63
    .line 64
    new-instance v5, Ljava/util/HashSet;

    .line 65
    .line 66
    invoke-direct {v5, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 74
    .line 75
    .line 76
    move-result v6

    .line 77
    if-ne v5, v6, :cond_2

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_2
    const-string p0, "Duplicate"

    .line 81
    .line 82
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    return-object v1

    .line 86
    :cond_3
    :goto_0
    const/4 v1, 0x0

    .line 87
    move-object v6, v0

    .line 88
    move v9, v1

    .line 89
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-ge v9, v0, :cond_5

    .line 94
    .line 95
    if-eqz v2, :cond_4

    .line 96
    .line 97
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    move-object v5, v1

    .line 106
    check-cast v5, Lcom/tom_roush/pdfbox/filter/Filter;

    .line 107
    .line 108
    new-instance v7, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;

    .line 109
    .line 110
    invoke-direct {v7, v0}, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessWrite;)V

    .line 111
    .line 112
    .line 113
    move-object v8, p0

    .line 114
    move-object v10, p1

    .line 115
    invoke-virtual/range {v5 .. v10}, Lcom/tom_roush/pdfbox/filter/Filter;->b(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;ILcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSInputStream$1;

    .line 123
    .line 124
    invoke-direct {p0, v0, v0}, Lcom/tom_roush/pdfbox/cos/COSInputStream$1;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;Lcom/tom_roush/pdfbox/io/RandomAccess;)V

    .line 125
    .line 126
    .line 127
    :goto_2
    move-object v6, p0

    .line 128
    goto :goto_3

    .line 129
    :cond_4
    move-object v8, p0

    .line 130
    move-object v10, p1

    .line 131
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    .line 132
    .line 133
    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    move-object v5, p0

    .line 141
    check-cast v5, Lcom/tom_roush/pdfbox/filter/Filter;

    .line 142
    .line 143
    invoke-virtual/range {v5 .. v10}, Lcom/tom_roush/pdfbox/filter/Filter;->b(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;ILcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    new-instance p0, Ljava/io/ByteArrayInputStream;

    .line 151
    .line 152
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    invoke-direct {p0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 157
    .line 158
    .line 159
    goto :goto_2

    .line 160
    :goto_3
    add-int/lit8 v9, v9, 0x1

    .line 161
    .line 162
    move-object p0, v8

    .line 163
    move-object p1, v10

    .line 164
    goto :goto_1

    .line 165
    :cond_5
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 166
    .line 167
    invoke-direct {p0, v6, v4}, Lcom/tom_roush/pdfbox/cos/COSInputStream;-><init>(Ljava/io/InputStream;Ljava/util/List;)V

    .line 168
    .line 169
    .line 170
    return-object p0

    .line 171
    :cond_6
    const-string p0, "Cannot read while there is an open stream writer"

    .line 172
    .line 173
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    return-object v1
.end method

.method public final a0(Lcom/tom_roush/pdfbox/cos/COSBase;)Ljava/io/OutputStream;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Y()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->D1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    iget-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 16
    .line 17
    invoke-static {p1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 21
    .line 22
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 27
    .line 28
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;

    .line 29
    .line 30
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 31
    .line 32
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessWrite;)V

    .line 33
    .line 34
    .line 35
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSOutputStream;

    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->d0()Ljava/util/ArrayList;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-direct {v1, v2, p0, v0, p1}, Lcom/tom_roush/pdfbox/cos/COSOutputStream;-><init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;Lcom/tom_roush/pdfbox/io/ScratchFile;)V

    .line 42
    .line 43
    .line 44
    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 46
    .line 47
    new-instance p1, Lcom/tom_roush/pdfbox/cos/COSStream$1;

    .line 48
    .line 49
    invoke-direct {p1, p0, v1}, Lcom/tom_roush/pdfbox/cos/COSStream$1;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSOutputStream;)V

    .line 50
    .line 51
    .line 52
    return-object p1

    .line 53
    :cond_1
    const-string p0, "Cannot have more than one open stream writer."

    .line 54
    .line 55
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    const/4 p0, 0x0

    .line 59
    return-object p0
.end method

.method public final b0()Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Y()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 19
    .line 20
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;

    .line 21
    .line 22
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 23
    .line 24
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;)V

    .line 25
    .line 26
    .line 27
    return-object v0

    .line 28
    :cond_1
    const-string p0, "Cannot read while there is an open stream writer"

    .line 29
    .line 30
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x0

    .line 34
    return-object p0
.end method

.method public final c0()Ljava/io/OutputStream;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Y()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 9
    .line 10
    invoke-static {v0}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->k:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/io/ScratchFile;->c()Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 20
    .line 21
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;

    .line 22
    .line 23
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 24
    .line 25
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessWrite;)V

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x1

    .line 29
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 30
    .line 31
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSStream$2;

    .line 32
    .line 33
    invoke-direct {v1, p0, v0}, Lcom/tom_roush/pdfbox/cos/COSStream$2;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;)V

    .line 34
    .line 35
    .line 36
    return-object v1

    .line 37
    :cond_0
    const-string p0, "Cannot have more than one open stream writer."

    .line 38
    .line 39
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    const/4 p0, 0x0

    .line 43
    return-object p0
.end method

.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final d0()Ljava/util/ArrayList;
    .locals 5

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->D1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 15
    .line 16
    .line 17
    sget-object v1, Lcom/tom_roush/pdfbox/filter/FilterFactory;->b:Lcom/tom_roush/pdfbox/filter/FilterFactory;

    .line 18
    .line 19
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 20
    .line 21
    invoke-virtual {v1, p0}, Lcom/tom_roush/pdfbox/filter/FilterFactory;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/filter/Filter;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    return-object v0

    .line 29
    :cond_0
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 30
    .line 31
    if-eqz v0, :cond_4

    .line 32
    .line 33
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 34
    .line 35
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 36
    .line 37
    new-instance v1, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 44
    .line 45
    .line 46
    const/4 v2, 0x0

    .line 47
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-ge v2, v3, :cond_3

    .line 52
    .line 53
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 58
    .line 59
    if-nez v4, :cond_2

    .line 60
    .line 61
    new-instance p0, Ljava/io/IOException;

    .line 62
    .line 63
    if-nez v3, :cond_1

    .line 64
    .line 65
    const-string v0, "null"

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    :goto_1
    const-string v1, "Forbidden type in filter array: "

    .line 77
    .line 78
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw p0

    .line 86
    :cond_2
    sget-object v4, Lcom/tom_roush/pdfbox/filter/FilterFactory;->b:Lcom/tom_roush/pdfbox/filter/FilterFactory;

    .line 87
    .line 88
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 89
    .line 90
    invoke-virtual {v4, v3}, Lcom/tom_roush/pdfbox/filter/FilterFactory;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/filter/Filter;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    add-int/lit8 v2, v2, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    return-object v1

    .line 101
    :cond_4
    new-instance p0, Ljava/util/ArrayList;

    .line 102
    .line 103
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .line 105
    .line 106
    return-object p0
.end method
