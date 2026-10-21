.class public Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;
.super Lcom/tom_roush/pdfbox/pdfparser/BaseParser;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public e:Ljava/util/ArrayList;

.field public final f:I

.field public final g:I


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSDocument;)V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 4
    .line 5
    invoke-virtual {p1, v1}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 10
    .line 11
    .line 12
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;-><init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V

    .line 13
    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->e:Ljava/util/ArrayList;

    .line 17
    .line 18
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 19
    .line 20
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->l3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    const/4 v1, -0x1

    .line 23
    invoke-virtual {p1, p2, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 24
    .line 25
    .line 26
    move-result p2

    .line 27
    iput p2, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->f:I

    .line 28
    .line 29
    if-eq p2, v1, :cond_3

    .line 30
    .line 31
    if-ltz p2, :cond_2

    .line 32
    .line 33
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->E1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 34
    .line 35
    invoke-virtual {p1, p2, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    iput p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->g:I

    .line 40
    .line 41
    if-eq p1, v1, :cond_1

    .line 42
    .line 43
    if-ltz p1, :cond_0

    .line 44
    .line 45
    return-void

    .line 46
    :cond_0
    const-string p0, "Illegal /First entry in object stream: "

    .line 47
    .line 48
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v0

    .line 56
    :cond_1
    const-string p0, "/First entry missing in object stream"

    .line 57
    .line 58
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw v0

    .line 62
    :cond_2
    const-string p0, "Illegal /N entry in object stream: "

    .line 63
    .line 64
    invoke-static {p2, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw v0

    .line 72
    :cond_3
    const-string p0, "/N entry missing in object stream"

    .line 73
    .line 74
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    throw v0
.end method


# virtual methods
.method public final w()V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    :try_start_0
    new-instance v1, Ljava/util/TreeMap;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 9
    .line 10
    .line 11
    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    iget v4, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->g:I

    .line 13
    .line 14
    int-to-long v5, v4

    .line 15
    add-long/2addr v2, v5

    .line 16
    const-wide/16 v5, 0x1

    .line 17
    .line 18
    sub-long/2addr v2, v5

    .line 19
    const/4 v5, 0x0

    .line 20
    move v6, v5

    .line 21
    :goto_0
    :try_start_1
    iget v7, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->f:I

    .line 22
    .line 23
    if-ge v6, v7, :cond_1

    .line 24
    .line 25
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 26
    .line 27
    .line 28
    move-result-wide v7

    .line 29
    cmp-long v7, v7, v2

    .line 30
    .line 31
    if-ltz v7, :cond_0

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 35
    .line 36
    .line 37
    move-result-wide v7

    .line 38
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->q()J

    .line 39
    .line 40
    .line 41
    move-result-wide v9

    .line 42
    long-to-int v9, v9

    .line 43
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object v9

    .line 47
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-virtual {v1, v9, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    add-int/lit8 v6, v6, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/util/TreeMap;->size()I

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 64
    .line 65
    .line 66
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->e:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    if-eqz v2, :cond_3

    .line 81
    .line 82
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    check-cast v2, Ljava/util/Map$Entry;

    .line 87
    .line 88
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    check-cast v3, Ljava/lang/Integer;

    .line 93
    .line 94
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 99
    .line 100
    .line 101
    move-result-wide v6

    .line 102
    add-int/2addr v3, v4

    .line 103
    if-lez v3, :cond_2

    .line 104
    .line 105
    int-to-long v8, v3

    .line 106
    cmp-long v8, v6, v8

    .line 107
    .line 108
    if-gez v8, :cond_2

    .line 109
    .line 110
    long-to-int v6, v6

    .line 111
    sub-int/2addr v3, v6

    .line 112
    invoke-interface {v0, v3}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->k(I)[B

    .line 113
    .line 114
    .line 115
    :cond_2
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->l()Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 116
    .line 117
    .line 118
    move-result-object v3

    .line 119
    new-instance v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 120
    .line 121
    invoke-direct {v6, v3}, Lcom/tom_roush/pdfbox/cos/COSObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 122
    .line 123
    .line 124
    iput v5, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 125
    .line 126
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    check-cast v2, Ljava/lang/Long;

    .line 131
    .line 132
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 133
    .line 134
    .line 135
    move-result-wide v2

    .line 136
    iput-wide v2, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 137
    .line 138
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->e:Ljava/util/ArrayList;

    .line 139
    .line 140
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 141
    .line 142
    .line 143
    goto :goto_2

    .line 144
    :catchall_0
    move-exception p0

    .line 145
    goto :goto_3

    .line 146
    :cond_3
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 147
    .line 148
    .line 149
    return-void

    .line 150
    :goto_3
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 151
    .line 152
    .line 153
    throw p0
.end method
