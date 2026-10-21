.class public abstract Lcom/tom_roush/pdfbox/pdfparser/COSParser;
.super Lcom/tom_roush/pdfbox/pdfparser/BaseParser;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final A:[B

.field public static final B:[C

.field public static final C:[C

.field public static final D:[C

.field public static final E:[C

.field public static final w:[C

.field public static final x:[C

.field public static final y:[C

.field public static final z:[B


# instance fields
.field public final e:[B

.field public final f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

.field public g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

.field public final h:Ljava/lang/String;

.field public i:J

.field public j:J

.field public final k:Z

.field public l:Z

.field public m:Z

.field public n:Ljava/util/HashMap;

.field public o:Ljava/lang/Long;

.field public p:Ljava/util/ArrayList;

.field public q:Ljava/util/ArrayList;

.field public r:Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

.field public s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

.field public t:I

.field public final u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

.field public final v:[B


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v0, v0, [C

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w:[C

    .line 8
    .line 9
    const/4 v0, 0x5

    .line 10
    new-array v1, v0, [C

    .line 11
    .line 12
    fill-array-data v1, :array_1

    .line 13
    .line 14
    .line 15
    sput-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->x:[C

    .line 16
    .line 17
    const/16 v1, 0x9

    .line 18
    .line 19
    new-array v2, v1, [C

    .line 20
    .line 21
    fill-array-data v2, :array_2

    .line 22
    .line 23
    .line 24
    sput-object v2, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y:[C

    .line 25
    .line 26
    new-array v1, v1, [B

    .line 27
    .line 28
    fill-array-data v1, :array_3

    .line 29
    .line 30
    .line 31
    sput-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->z:[B

    .line 32
    .line 33
    const/4 v1, 0x6

    .line 34
    new-array v1, v1, [B

    .line 35
    .line 36
    fill-array-data v1, :array_4

    .line 37
    .line 38
    .line 39
    sput-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->A:[B

    .line 40
    .line 41
    new-array v0, v0, [C

    .line 42
    .line 43
    fill-array-data v0, :array_5

    .line 44
    .line 45
    .line 46
    sput-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->B:[C

    .line 47
    .line 48
    const/4 v0, 0x3

    .line 49
    new-array v0, v0, [C

    .line 50
    .line 51
    fill-array-data v0, :array_6

    .line 52
    .line 53
    .line 54
    sput-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 55
    .line 56
    const/4 v0, 0x7

    .line 57
    new-array v1, v0, [C

    .line 58
    .line 59
    fill-array-data v1, :array_7

    .line 60
    .line 61
    .line 62
    sput-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->D:[C

    .line 63
    .line 64
    new-array v0, v0, [C

    .line 65
    .line 66
    fill-array-data v0, :array_8

    .line 67
    .line 68
    .line 69
    sput-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E:[C

    .line 70
    .line 71
    return-void

    .line 72
    nop

    .line 73
    :array_0
    .array-data 2
        0x78s
        0x72s
        0x65s
        0x66s
    .end array-data

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    :array_1
    .array-data 2
        0x2fs
        0x58s
        0x52s
        0x65s
        0x66s
    .end array-data

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    nop

    .line 91
    :array_2
    .array-data 2
        0x73s
        0x74s
        0x61s
        0x72s
        0x74s
        0x78s
        0x72s
        0x65s
        0x66s
    .end array-data

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    nop

    .line 105
    :array_3
    .array-data 1
        0x65t
        0x6et
        0x64t
        0x73t
        0x74t
        0x72t
        0x65t
        0x61t
        0x6dt
    .end array-data

    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    nop

    .line 115
    :array_4
    .array-data 1
        0x65t
        0x6et
        0x64t
        0x6ft
        0x62t
        0x6at
    .end array-data

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    nop

    .line 123
    :array_5
    .array-data 2
        0x25s
        0x25s
        0x45s
        0x4fs
        0x46s
    .end array-data

    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    nop

    .line 133
    :array_6
    .array-data 2
        0x6fs
        0x62s
        0x6as
    .end array-data

    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    nop

    .line 141
    :array_7
    .array-data 2
        0x74s
        0x72s
        0x61s
        0x69s
        0x6cs
        0x65s
        0x72s
    .end array-data

    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    nop

    .line 153
    :array_8
    .array-data 2
        0x2fs
        0x4fs
        0x62s
        0x6as
        0x53s
        0x74s
        0x6ds
    .end array-data
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;)V
    .locals 3

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;-><init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V

    .line 7
    .line 8
    .line 9
    const/16 v0, 0x800

    .line 10
    .line 11
    new-array v1, v0, [B

    .line 12
    .line 13
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->e:[B

    .line 14
    .line 15
    const-string v1, ""

    .line 16
    .line 17
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->h:Ljava/lang/String;

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    iput-boolean v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    iput-boolean v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->l:Z

    .line 24
    .line 25
    iput-boolean v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->m:Z

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 29
    .line 30
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 31
    .line 32
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 33
    .line 34
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 35
    .line 36
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->r:Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

    .line 37
    .line 38
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 39
    .line 40
    iput v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->t:I

    .line 41
    .line 42
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 43
    .line 44
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;-><init>()V

    .line 45
    .line 46
    .line 47
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 48
    .line 49
    const/16 v0, 0x2000

    .line 50
    .line 51
    new-array v0, v0, [B

    .line 52
    .line 53
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->v:[B

    .line 54
    .line 55
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 56
    .line 57
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->h:Ljava/lang/String;

    .line 58
    .line 59
    return-void
.end method

.method public static B(Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;)Lcom/tom_roush/pdfbox/cos/COSObject;
    .locals 4

    .line 1
    if-eqz p2, :cond_2

    .line 2
    .line 3
    iget-wide v0, p2, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 6
    .line 7
    cmp-long v0, v0, v2

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    iget p1, p2, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 12
    .line 13
    iget p3, p0, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 14
    .line 15
    if-ge p1, p3, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    if-eqz p3, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 25
    .line 26
    .line 27
    move-result-wide v2

    .line 28
    cmp-long p1, v0, v2

    .line 29
    .line 30
    if-lez p1, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    return-object p2

    .line 34
    :cond_2
    :goto_0
    return-object p0
.end method

.method public static D(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z
    .locals 2

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->N3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 4
    .line 5
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_2

    .line 10
    .line 11
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->m:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 14
    .line 15
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_2

    .line 20
    .line 21
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->d1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 22
    .line 23
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 24
    .line 25
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->j3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 35
    .line 36
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-nez v0, :cond_1

    .line 41
    .line 42
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->P4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 43
    .line 44
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 45
    .line 46
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-nez v0, :cond_1

    .line 51
    .line 52
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->J:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 53
    .line 54
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 55
    .line 56
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-nez v0, :cond_1

    .line 61
    .line 62
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->J4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 63
    .line 64
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 65
    .line 66
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-nez v0, :cond_1

    .line 71
    .line 72
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->C2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 73
    .line 74
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 75
    .line 76
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-nez v0, :cond_1

    .line 81
    .line 82
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->M0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 83
    .line 84
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 85
    .line 86
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    if-nez v0, :cond_1

    .line 91
    .line 92
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 93
    .line 94
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 95
    .line 96
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-nez v0, :cond_1

    .line 101
    .line 102
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->L0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 103
    .line 104
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 105
    .line 106
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result p0

    .line 110
    if-eqz p0, :cond_2

    .line 111
    .line 112
    :cond_1
    const/4 p0, 0x1

    .line 113
    return p0

    .line 114
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 115
    return p0
.end method

.method public static F([C[BI)I
    .locals 4

    .line 1
    array-length v0, p0

    .line 2
    add-int/lit8 v0, v0, -0x1

    .line 3
    .line 4
    aget-char v1, p0, v0

    .line 5
    .line 6
    :goto_0
    move v2, v0

    .line 7
    :cond_0
    :goto_1
    const/4 v3, -0x1

    .line 8
    add-int/2addr p2, v3

    .line 9
    if-ltz p2, :cond_3

    .line 10
    .line 11
    aget-byte v3, p1, p2

    .line 12
    .line 13
    if-ne v3, v1, :cond_2

    .line 14
    .line 15
    add-int/lit8 v2, v2, -0x1

    .line 16
    .line 17
    if-gez v2, :cond_1

    .line 18
    .line 19
    return p2

    .line 20
    :cond_1
    aget-char v1, p0, v2

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_2
    if-ge v2, v0, :cond_0

    .line 24
    .line 25
    aget-char v1, p0, v0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_3
    return v3
.end method

.method public static U(Ljava/util/ArrayList;J)J
    .locals 11

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, -0x1

    .line 7
    const/4 v3, 0x0

    .line 8
    move v4, v2

    .line 9
    :goto_0
    if-ge v3, v0, :cond_2

    .line 10
    .line 11
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v5

    .line 15
    check-cast v5, Ljava/lang/Long;

    .line 16
    .line 17
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 18
    .line 19
    .line 20
    move-result-wide v5

    .line 21
    sub-long v5, p1, v5

    .line 22
    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 26
    .line 27
    .line 28
    move-result-wide v7

    .line 29
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    .line 30
    .line 31
    .line 32
    move-result-wide v7

    .line 33
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    .line 34
    .line 35
    .line 36
    move-result-wide v9

    .line 37
    cmp-long v7, v7, v9

    .line 38
    .line 39
    if-lez v7, :cond_1

    .line 40
    .line 41
    :cond_0
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    move v4, v3

    .line 46
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    if-le v4, v2, :cond_3

    .line 50
    .line 51
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Ljava/lang/Long;

    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 58
    .line 59
    .line 60
    move-result-wide p0

    .line 61
    return-wide p0

    .line 62
    :cond_3
    const-wide/16 p0, -0x1

    .line 63
    .line 64
    return-wide p0
.end method

.method public static w(Ljava/util/LinkedList;Lcom/tom_roush/pdfbox/cos/COSBase;Ljava/util/HashSet;)V
    .locals 5

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 7
    .line 8
    iget-wide v1, v0, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 9
    .line 10
    const/16 v3, 0x20

    .line 11
    .line 12
    shl-long/2addr v1, v3

    .line 13
    iget v0, v0, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 14
    .line 15
    int-to-long v3, v0

    .line 16
    or-long v0, v1, v3

    .line 17
    .line 18
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {p2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result p2

    .line 26
    if-nez p2, :cond_0

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    instance-of p2, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 34
    .line 35
    if-nez p2, :cond_3

    .line 36
    .line 37
    instance-of p2, p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 38
    .line 39
    if-eqz p2, :cond_2

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_2
    :goto_0
    return-void

    .line 43
    :cond_3
    :goto_1
    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public static z(Lcom/tom_roush/pdfbox/cos/COSDictionary;Ljava/util/HashSet;)I
    .locals 9

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->D2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_6

    .line 11
    .line 12
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 13
    .line 14
    new-instance v1, Ljava/util/ArrayList;

    .line 15
    .line 16
    iget-object v3, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    move v4, v2

    .line 26
    :cond_0
    :goto_0
    if-ge v4, v3, :cond_6

    .line 27
    .line 28
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 35
    .line 36
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 37
    .line 38
    if-eqz v6, :cond_5

    .line 39
    .line 40
    move-object v6, v5

    .line 41
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 42
    .line 43
    invoke-virtual {p1, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    if-eqz v7, :cond_1

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_1
    iget-object v7, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 51
    .line 52
    if-eqz v7, :cond_4

    .line 53
    .line 54
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 55
    .line 56
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v8

    .line 60
    if-eqz v8, :cond_2

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    instance-of v5, v7, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 64
    .line 65
    if-eqz v5, :cond_0

    .line 66
    .line 67
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 68
    .line 69
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 70
    .line 71
    invoke-virtual {v7, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->K3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 76
    .line 77
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    if-eqz v8, :cond_3

    .line 82
    .line 83
    invoke-virtual {p1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    invoke-static {v7, p1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->z(Lcom/tom_roush/pdfbox/cos/COSDictionary;Ljava/util/HashSet;)I

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    add-int/2addr v5, v2

    .line 91
    move v2, v5

    .line 92
    goto :goto_0

    .line 93
    :cond_3
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->J3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 94
    .line 95
    invoke-virtual {v6, v5}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    if-eqz v5, :cond_0

    .line 100
    .line 101
    add-int/lit8 v2, v2, 0x1

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_4
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    const-string v7, "Removed null object "

    .line 107
    .line 108
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string v7, " from pages dictionary"

    .line 115
    .line 116
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v6

    .line 123
    const-string v7, "PdfBox-Android"

    .line 124
    .line 125
    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->E(Lcom/tom_roush/pdfbox/cos/COSBase;)Z

    .line 129
    .line 130
    .line 131
    goto :goto_0

    .line 132
    :cond_5
    :goto_2
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->E(Lcom/tom_roush/pdfbox/cos/COSBase;)Z

    .line 133
    .line 134
    .line 135
    goto :goto_0

    .line 136
    :cond_6
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->J0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 137
    .line 138
    invoke-virtual {p0, p1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 139
    .line 140
    .line 141
    return v2
.end method


# virtual methods
.method public final A(J)J
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v3, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 6
    .line 7
    if-nez v3, :cond_0

    .line 8
    .line 9
    goto/16 :goto_f

    .line 10
    .line 11
    :cond_0
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 12
    .line 13
    invoke-virtual {v4, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    const/16 v6, 0x78

    .line 24
    .line 25
    sget-object v7, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w:[C

    .line 26
    .line 27
    if-ne v5, v6, :cond_1

    .line 28
    .line 29
    invoke-virtual {v0, v7}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    if-eqz v5, :cond_1

    .line 34
    .line 35
    goto/16 :goto_f

    .line 36
    .line 37
    :cond_1
    const-wide/16 v5, 0x0

    .line 38
    .line 39
    cmp-long v8, v1, v5

    .line 40
    .line 41
    if-lez v8, :cond_1b

    .line 42
    .line 43
    if-eqz v3, :cond_1a

    .line 44
    .line 45
    if-nez v8, :cond_2

    .line 46
    .line 47
    goto/16 :goto_f

    .line 48
    .line 49
    :cond_2
    const-wide/16 v11, 0x1

    .line 50
    .line 51
    sub-long v13, v1, v11

    .line 52
    .line 53
    invoke-virtual {v4, v13, v14}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    invoke-static {v3}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-eqz v3, :cond_3

    .line 65
    .line 66
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_3

    .line 74
    .line 75
    :try_start_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 79
    .line 80
    .line 81
    sget-object v3, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 82
    .line 83
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    invoke-virtual {v4, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 91
    .line 92
    .line 93
    const-string v13, "XRef"

    .line 94
    .line 95
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 96
    .line 97
    invoke-virtual {v3, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    if-eqz v3, :cond_3

    .line 106
    .line 107
    goto/16 :goto_f

    .line 108
    .line 109
    :catch_0
    invoke-virtual {v4, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 110
    .line 111
    .line 112
    :cond_3
    const-string v3, "PdfBox-Android"

    .line 113
    .line 114
    if-gez v8, :cond_4

    .line 115
    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    .line 117
    .line 118
    const-string v4, "Invalid object offset "

    .line 119
    .line 120
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string v1, " when searching for a xref table/stream"

    .line 127
    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    goto/16 :goto_e

    .line 139
    .line 140
    :cond_4
    iget-object v8, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 141
    .line 142
    iget-object v13, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 143
    .line 144
    const-wide/16 v14, 0x6

    .line 145
    .line 146
    if-nez v8, :cond_8

    .line 147
    .line 148
    new-instance v8, Ljava/util/ArrayList;

    .line 149
    .line 150
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 151
    .line 152
    .line 153
    iput-object v8, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 154
    .line 155
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 156
    .line 157
    .line 158
    move-wide/from16 v16, v5

    .line 159
    .line 160
    iget-wide v5, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 161
    .line 162
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 163
    .line 164
    .line 165
    :goto_0
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 166
    .line 167
    .line 168
    move-result v8

    .line 169
    if-nez v8, :cond_7

    .line 170
    .line 171
    invoke-virtual {v0, v7}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 172
    .line 173
    .line 174
    move-result v8

    .line 175
    if-eqz v8, :cond_6

    .line 176
    .line 177
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 178
    .line 179
    .line 180
    const-wide/16 v18, -0x1

    .line 181
    .line 182
    iget-wide v9, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 183
    .line 184
    move-wide/from16 v20, v11

    .line 185
    .line 186
    sub-long v11, v9, v20

    .line 187
    .line 188
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 189
    .line 190
    .line 191
    invoke-interface {v13}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 192
    .line 193
    .line 194
    move-result v8

    .line 195
    invoke-static {v8}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 196
    .line 197
    .line 198
    move-result v8

    .line 199
    if-eqz v8, :cond_5

    .line 200
    .line 201
    iget-object v8, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 202
    .line 203
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 204
    .line 205
    .line 206
    move-result-object v11

    .line 207
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    .line 209
    .line 210
    :cond_5
    const-wide/16 v11, 0x4

    .line 211
    .line 212
    add-long/2addr v9, v11

    .line 213
    invoke-virtual {v4, v9, v10}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 214
    .line 215
    .line 216
    goto :goto_1

    .line 217
    :cond_6
    move-wide/from16 v20, v11

    .line 218
    .line 219
    const-wide/16 v18, -0x1

    .line 220
    .line 221
    :goto_1
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 222
    .line 223
    .line 224
    move-wide/from16 v11, v20

    .line 225
    .line 226
    goto :goto_0

    .line 227
    :cond_7
    move-wide/from16 v20, v11

    .line 228
    .line 229
    const-wide/16 v18, -0x1

    .line 230
    .line 231
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 232
    .line 233
    .line 234
    goto :goto_2

    .line 235
    :cond_8
    move-wide/from16 v16, v5

    .line 236
    .line 237
    move-wide/from16 v20, v11

    .line 238
    .line 239
    const-wide/16 v18, -0x1

    .line 240
    .line 241
    :goto_2
    iget-object v5, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 242
    .line 243
    const-string v6, " -> "

    .line 244
    .line 245
    if-nez v5, :cond_12

    .line 246
    .line 247
    new-instance v5, Ljava/util/ArrayList;

    .line 248
    .line 249
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 250
    .line 251
    .line 252
    iput-object v5, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 253
    .line 254
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 255
    .line 256
    .line 257
    iget-wide v7, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 258
    .line 259
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 260
    .line 261
    .line 262
    const-string v5, " obj"

    .line 263
    .line 264
    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    .line 265
    .line 266
    .line 267
    move-result-object v5

    .line 268
    :goto_3
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 269
    .line 270
    .line 271
    move-result v9

    .line 272
    if-nez v9, :cond_11

    .line 273
    .line 274
    sget-object v9, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->x:[C

    .line 275
    .line 276
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 277
    .line 278
    .line 279
    move-result v9

    .line 280
    if-eqz v9, :cond_10

    .line 281
    .line 282
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 283
    .line 284
    .line 285
    iget-wide v9, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 286
    .line 287
    move-wide/from16 v23, v18

    .line 288
    .line 289
    const/4 v11, 0x1

    .line 290
    const/16 v22, 0x0

    .line 291
    .line 292
    :goto_4
    const/16 v12, 0x28

    .line 293
    .line 294
    if-ge v11, v12, :cond_e

    .line 295
    .line 296
    if-nez v22, :cond_e

    .line 297
    .line 298
    mul-int/lit8 v12, v11, 0xa

    .line 299
    .line 300
    move-wide/from16 v25, v14

    .line 301
    .line 302
    int-to-long v14, v12

    .line 303
    sub-long v14, v9, v14

    .line 304
    .line 305
    cmp-long v12, v14, v16

    .line 306
    .line 307
    if-lez v12, :cond_c

    .line 308
    .line 309
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 310
    .line 311
    .line 312
    move/from16 v27, v11

    .line 313
    .line 314
    const/4 v12, 0x0

    .line 315
    :goto_5
    const/16 v11, 0xa

    .line 316
    .line 317
    if-ge v12, v11, :cond_d

    .line 318
    .line 319
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 320
    .line 321
    .line 322
    move-result v11

    .line 323
    if-eqz v11, :cond_b

    .line 324
    .line 325
    sub-long v11, v14, v20

    .line 326
    .line 327
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 328
    .line 329
    .line 330
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 331
    .line 332
    .line 333
    move-result v11

    .line 334
    invoke-static {v11}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 335
    .line 336
    .line 337
    move-result v11

    .line 338
    if-eqz v11, :cond_a

    .line 339
    .line 340
    const-wide/16 v11, 0x2

    .line 341
    .line 342
    sub-long v11, v14, v11

    .line 343
    .line 344
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 345
    .line 346
    .line 347
    invoke-interface {v13}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 348
    .line 349
    .line 350
    move-result v11

    .line 351
    const/16 v12, 0x20

    .line 352
    .line 353
    if-ne v12, v11, :cond_a

    .line 354
    .line 355
    const-wide/16 v11, 0x3

    .line 356
    .line 357
    sub-long/2addr v14, v11

    .line 358
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 359
    .line 360
    .line 361
    const/4 v11, 0x0

    .line 362
    :goto_6
    cmp-long v12, v14, v25

    .line 363
    .line 364
    if-lez v12, :cond_9

    .line 365
    .line 366
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 367
    .line 368
    .line 369
    move-result v12

    .line 370
    if-eqz v12, :cond_9

    .line 371
    .line 372
    sub-long v14, v14, v20

    .line 373
    .line 374
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 375
    .line 376
    .line 377
    add-int/lit8 v11, v11, 0x1

    .line 378
    .line 379
    goto :goto_6

    .line 380
    :cond_9
    if-lez v11, :cond_a

    .line 381
    .line 382
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 383
    .line 384
    .line 385
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 386
    .line 387
    .line 388
    iget-wide v11, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 389
    .line 390
    goto :goto_7

    .line 391
    :cond_a
    move-wide/from16 v11, v23

    .line 392
    .line 393
    :goto_7
    new-instance v14, Ljava/lang/StringBuilder;

    .line 394
    .line 395
    const-string v15, "Fixed reference for xref stream "

    .line 396
    .line 397
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 401
    .line 402
    .line 403
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .line 405
    .line 406
    invoke-virtual {v14, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 407
    .line 408
    .line 409
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v14

    .line 413
    invoke-static {v3, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    .line 415
    .line 416
    move-wide/from16 v23, v11

    .line 417
    .line 418
    const/16 v22, 0x1

    .line 419
    .line 420
    goto :goto_8

    .line 421
    :cond_b
    add-long v14, v14, v20

    .line 422
    .line 423
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 424
    .line 425
    .line 426
    add-int/lit8 v12, v12, 0x1

    .line 427
    .line 428
    goto :goto_5

    .line 429
    :cond_c
    move/from16 v27, v11

    .line 430
    .line 431
    :cond_d
    :goto_8
    add-int/lit8 v11, v27, 0x1

    .line 432
    .line 433
    move-wide/from16 v14, v25

    .line 434
    .line 435
    goto/16 :goto_4

    .line 436
    .line 437
    :cond_e
    move-wide/from16 v25, v14

    .line 438
    .line 439
    cmp-long v11, v23, v18

    .line 440
    .line 441
    if-lez v11, :cond_f

    .line 442
    .line 443
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 444
    .line 445
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 446
    .line 447
    .line 448
    move-result-object v12

    .line 449
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 450
    .line 451
    .line 452
    :cond_f
    const-wide/16 v11, 0x5

    .line 453
    .line 454
    add-long/2addr v9, v11

    .line 455
    invoke-virtual {v4, v9, v10}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 456
    .line 457
    .line 458
    goto :goto_9

    .line 459
    :cond_10
    move-wide/from16 v25, v14

    .line 460
    .line 461
    :goto_9
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 462
    .line 463
    .line 464
    move-wide/from16 v14, v25

    .line 465
    .line 466
    goto/16 :goto_3

    .line 467
    .line 468
    :cond_11
    invoke-virtual {v4, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 469
    .line 470
    .line 471
    :cond_12
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 472
    .line 473
    if-eqz v4, :cond_13

    .line 474
    .line 475
    invoke-static {v4, v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->U(Ljava/util/ArrayList;J)J

    .line 476
    .line 477
    .line 478
    move-result-wide v4

    .line 479
    goto :goto_a

    .line 480
    :cond_13
    move-wide/from16 v4, v18

    .line 481
    .line 482
    :goto_a
    iget-object v7, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 483
    .line 484
    if-eqz v7, :cond_14

    .line 485
    .line 486
    invoke-static {v7, v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->U(Ljava/util/ArrayList;J)J

    .line 487
    .line 488
    .line 489
    move-result-wide v7

    .line 490
    goto :goto_b

    .line 491
    :cond_14
    move-wide/from16 v7, v18

    .line 492
    .line 493
    :goto_b
    cmp-long v9, v4, v18

    .line 494
    .line 495
    if-lez v9, :cond_16

    .line 496
    .line 497
    cmp-long v10, v7, v18

    .line 498
    .line 499
    if-lez v10, :cond_16

    .line 500
    .line 501
    sub-long v9, v1, v4

    .line 502
    .line 503
    sub-long v11, v1, v7

    .line 504
    .line 505
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    .line 506
    .line 507
    .line 508
    move-result-wide v9

    .line 509
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    .line 510
    .line 511
    .line 512
    move-result-wide v11

    .line 513
    cmp-long v9, v9, v11

    .line 514
    .line 515
    if-lez v9, :cond_15

    .line 516
    .line 517
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 518
    .line 519
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 520
    .line 521
    .line 522
    move-result-object v4

    .line 523
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    :goto_c
    move-wide v4, v7

    .line 527
    goto :goto_d

    .line 528
    :cond_15
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 529
    .line 530
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 531
    .line 532
    .line 533
    move-result-object v7

    .line 534
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 535
    .line 536
    .line 537
    goto :goto_d

    .line 538
    :cond_16
    if-lez v9, :cond_17

    .line 539
    .line 540
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->p:Ljava/util/ArrayList;

    .line 541
    .line 542
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 543
    .line 544
    .line 545
    move-result-object v7

    .line 546
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 547
    .line 548
    .line 549
    goto :goto_d

    .line 550
    :cond_17
    cmp-long v4, v7, v18

    .line 551
    .line 552
    if-lez v4, :cond_18

    .line 553
    .line 554
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->q:Ljava/util/ArrayList;

    .line 555
    .line 556
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 557
    .line 558
    .line 559
    move-result-object v4

    .line 560
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 561
    .line 562
    .line 563
    goto :goto_c

    .line 564
    :cond_18
    move-wide/from16 v4, v18

    .line 565
    .line 566
    :goto_d
    cmp-long v0, v4, v18

    .line 567
    .line 568
    if-lez v0, :cond_19

    .line 569
    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    .line 571
    .line 572
    const-string v7, "Fixed reference for xref table/stream "

    .line 573
    .line 574
    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 575
    .line 576
    .line 577
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 584
    .line 585
    .line 586
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 587
    .line 588
    .line 589
    move-result-object v0

    .line 590
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    .line 592
    .line 593
    move-wide v5, v4

    .line 594
    goto :goto_e

    .line 595
    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    .line 596
    .line 597
    const-string v4, "Can\'t find the object xref table/stream at offset "

    .line 598
    .line 599
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 600
    .line 601
    .line 602
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 603
    .line 604
    .line 605
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 606
    .line 607
    .line 608
    move-result-object v0

    .line 609
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    .line 611
    .line 612
    move-wide/from16 v5, v16

    .line 613
    .line 614
    :goto_e
    return-wide v5

    .line 615
    :cond_1a
    :goto_f
    return-wide v1

    .line 616
    :cond_1b
    const-wide/16 v18, -0x1

    .line 617
    .line 618
    return-wide v18
.end method

.method public final C()J
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    :try_start_0
    iget-wide v3, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->j:J

    .line 6
    .line 7
    iget v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->t:I

    .line 8
    .line 9
    int-to-long v6, v5

    .line 10
    cmp-long v6, v3, v6

    .line 11
    .line 12
    if-gez v6, :cond_0

    .line 13
    .line 14
    long-to-int v5, v3

    .line 15
    :cond_0
    new-array v6, v5, [B

    .line 16
    .line 17
    int-to-long v7, v5

    .line 18
    sub-long/2addr v3, v7

    .line 19
    invoke-virtual {v0, v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 20
    .line 21
    .line 22
    const/4 v7, 0x0

    .line 23
    :goto_0
    if-ge v7, v5, :cond_2

    .line 24
    .line 25
    sub-int v8, v5, v7

    .line 26
    .line 27
    invoke-virtual {v0, v6, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 28
    .line 29
    .line 30
    move-result v9

    .line 31
    const/4 v10, 0x1

    .line 32
    if-lt v9, v10, :cond_1

    .line 33
    .line 34
    add-int/2addr v7, v9

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 37
    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 41
    .line 42
    .line 43
    const-string v4, "No more bytes to read for trailing buffer, but expected: "

    .line 44
    .line 45
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :catchall_0
    move-exception p0

    .line 60
    goto :goto_2

    .line 61
    :cond_2
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 62
    .line 63
    .line 64
    sget-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->B:[C

    .line 65
    .line 66
    invoke-static {v0, v6, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->F([C[BI)I

    .line 67
    .line 68
    .line 69
    move-result v7

    .line 70
    if-gez v7, :cond_4

    .line 71
    .line 72
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 73
    .line 74
    const-string v7, "\'"

    .line 75
    .line 76
    const-string v8, "Missing end of file marker \'"

    .line 77
    .line 78
    if-eqz p0, :cond_3

    .line 79
    .line 80
    new-instance p0, Ljava/lang/StringBuilder;

    .line 81
    .line 82
    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    new-instance v8, Ljava/lang/String;

    .line 86
    .line 87
    invoke-direct {v8, v0}, Ljava/lang/String;-><init>([C)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string v0, "PdfBox-Android"

    .line 101
    .line 102
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 107
    .line 108
    new-instance v1, Ljava/lang/String;

    .line 109
    .line 110
    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    .line 111
    .line 112
    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    .line 114
    .line 115
    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    throw p0

    .line 132
    :cond_4
    move v5, v7

    .line 133
    :goto_1
    sget-object p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y:[C

    .line 134
    .line 135
    invoke-static {p0, v6, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->F([C[BI)I

    .line 136
    .line 137
    .line 138
    move-result p0

    .line 139
    if-ltz p0, :cond_5

    .line 140
    .line 141
    int-to-long v0, p0

    .line 142
    add-long/2addr v3, v0

    .line 143
    return-wide v3

    .line 144
    :cond_5
    const-string p0, "Missing \'startxref\' marker."

    .line 145
    .line 146
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    return-wide v1

    .line 150
    :goto_2
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 151
    .line 152
    .line 153
    throw p0
.end method

.method public final E([C)Z
    .locals 7

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 4
    .line 5
    .line 6
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 7
    .line 8
    array-length v2, p1

    .line 9
    const/4 v3, 0x0

    .line 10
    move v4, v3

    .line 11
    :goto_0
    if-ge v4, v2, :cond_1

    .line 12
    .line 13
    aget-char v5, p1, v4

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 16
    .line 17
    .line 18
    move-result v6

    .line 19
    if-eq v6, v5, :cond_0

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const/4 v3, 0x1

    .line 26
    :goto_1
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 27
    .line 28
    .line 29
    return v3
.end method

.method public final G(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/cos/COSStream;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 6
    .line 7
    new-instance v3, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 8
    .line 9
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSDocument;->p:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 10
    .line 11
    invoke-direct {v3, v2}, Lcom/tom_roush/pdfbox/cos/COSStream;-><init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V

    .line 12
    .line 13
    .line 14
    iget-object v2, v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 15
    .line 16
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-eqz v4, :cond_0

    .line 29
    .line 30
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, Ljava/util/Map$Entry;

    .line 35
    .line 36
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 41
    .line 42
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 47
    .line 48
    invoke-virtual {v3, v5, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->v()V

    .line 56
    .line 57
    .line 58
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 59
    .line 60
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 65
    .line 66
    invoke-virtual {v1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    const/4 v4, 0x0

    .line 71
    const-string v5, "PdfBox-Android"

    .line 72
    .line 73
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 74
    .line 75
    if-nez v2, :cond_1

    .line 76
    .line 77
    :goto_1
    move-object v2, v4

    .line 78
    goto :goto_2

    .line 79
    :cond_1
    instance-of v7, v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 80
    .line 81
    if-eqz v7, :cond_2

    .line 82
    .line 83
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 84
    .line 85
    goto :goto_2

    .line 86
    :cond_2
    instance-of v7, v2, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 87
    .line 88
    if-eqz v7, :cond_15

    .line 89
    .line 90
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 91
    .line 92
    iget-object v7, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 93
    .line 94
    if-nez v7, :cond_3

    .line 95
    .line 96
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 97
    .line 98
    .line 99
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 100
    .line 101
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->s3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 102
    .line 103
    invoke-virtual {v9, v1}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    iget-wide v9, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 108
    .line 109
    iget v11, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 110
    .line 111
    invoke-virtual {v0, v11, v9, v10, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v6, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 115
    .line 116
    .line 117
    iget-object v7, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 118
    .line 119
    :cond_3
    if-eqz v7, :cond_14

    .line 120
    .line 121
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 122
    .line 123
    if-ne v1, v7, :cond_4

    .line 124
    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    const-string v7, "Length object ("

    .line 128
    .line 129
    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iget-wide v7, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 133
    .line 134
    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    const-string v7, " "

    .line 138
    .line 139
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    iget v2, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 143
    .line 144
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    const-string v2, ") not found"

    .line 148
    .line 149
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_4
    instance-of v1, v7, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 161
    .line 162
    if-eqz v1, :cond_13

    .line 163
    .line 164
    move-object v2, v7

    .line 165
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 166
    .line 167
    :goto_2
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 168
    .line 169
    if-nez v2, :cond_6

    .line 170
    .line 171
    if-eqz v1, :cond_5

    .line 172
    .line 173
    new-instance v4, Ljava/lang/StringBuilder;

    .line 174
    .line 175
    const-string v7, "The stream doesn\'t provide any stream length, using fallback readUntilEnd, at offset "

    .line 176
    .line 177
    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 181
    .line 182
    .line 183
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 184
    .line 185
    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v4

    .line 192
    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    .line 194
    .line 195
    goto :goto_3

    .line 196
    :cond_5
    const-string v0, "Missing length for stream."

    .line 197
    .line 198
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    return-object v4

    .line 202
    :cond_6
    :goto_3
    if-eqz v2, :cond_d

    .line 203
    .line 204
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->B()J

    .line 205
    .line 206
    .line 207
    move-result-wide v9

    .line 208
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 209
    .line 210
    .line 211
    iget-wide v11, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 212
    .line 213
    add-long v13, v11, v9

    .line 214
    .line 215
    const/16 p1, 0x0

    .line 216
    .line 217
    iget-wide v7, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->j:J

    .line 218
    .line 219
    cmp-long v7, v13, v7

    .line 220
    .line 221
    const-string v8, ", expected end position: "

    .line 222
    .line 223
    const-string v15, ", length: "

    .line 224
    .line 225
    if-lez v7, :cond_7

    .line 226
    .line 227
    new-instance v7, Ljava/lang/StringBuilder;

    .line 228
    .line 229
    const-string v4, "The end of the stream is out of range, using workaround to read the stream, stream start position: "

    .line 230
    .line 231
    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    invoke-virtual {v7, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 247
    .line 248
    .line 249
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    .line 255
    .line 256
    move/from16 v17, v1

    .line 257
    .line 258
    move-object/from16 v16, v3

    .line 259
    .line 260
    move/from16 v3, p1

    .line 261
    .line 262
    goto :goto_8

    .line 263
    :cond_7
    invoke-virtual {v6, v13, v14}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 267
    .line 268
    .line 269
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 270
    .line 271
    .line 272
    move-result v4

    .line 273
    sget-object v7, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->z:[B

    .line 274
    .line 275
    move/from16 v17, v1

    .line 276
    .line 277
    aget-byte v1, v7, p1

    .line 278
    .line 279
    if-ne v4, v1, :cond_a

    .line 280
    .line 281
    const/16 v1, 0x9

    .line 282
    .line 283
    new-array v4, v1, [B

    .line 284
    .line 285
    move-object/from16 v16, v3

    .line 286
    .line 287
    move/from16 v3, p1

    .line 288
    .line 289
    invoke-virtual {v6, v4, v3, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 290
    .line 291
    .line 292
    move-result v18

    .line 293
    move/from16 v3, v18

    .line 294
    .line 295
    :goto_4
    if-ge v3, v1, :cond_9

    .line 296
    .line 297
    rsub-int/lit8 v1, v3, 0x9

    .line 298
    .line 299
    invoke-virtual {v6, v4, v3, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 300
    .line 301
    .line 302
    move-result v1

    .line 303
    if-gez v1, :cond_8

    .line 304
    .line 305
    goto :goto_5

    .line 306
    :cond_8
    add-int/2addr v3, v1

    .line 307
    const/16 v1, 0x9

    .line 308
    .line 309
    goto :goto_4

    .line 310
    :cond_9
    :goto_5
    invoke-static {v7, v4}, Ljava/util/Arrays;->equals([B[B)Z

    .line 311
    .line 312
    .line 313
    move-result v1

    .line 314
    invoke-virtual {v6, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 315
    .line 316
    .line 317
    move v3, v1

    .line 318
    goto :goto_6

    .line 319
    :cond_a
    move-object/from16 v16, v3

    .line 320
    .line 321
    const/4 v3, 0x0

    .line 322
    :goto_6
    if-nez v3, :cond_b

    .line 323
    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    .line 325
    .line 326
    const-string v3, "The end of the stream doesn\'t point to the correct offset, using workaround to read the stream, stream start position: "

    .line 327
    .line 328
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 332
    .line 333
    .line 334
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    .line 336
    .line 337
    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    .line 342
    .line 343
    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 344
    .line 345
    .line 346
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    .line 352
    .line 353
    const/4 v3, 0x0

    .line 354
    goto :goto_7

    .line 355
    :cond_b
    const/4 v3, 0x1

    .line 356
    :goto_7
    invoke-virtual {v6, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 357
    .line 358
    .line 359
    :goto_8
    if-eqz v3, :cond_c

    .line 360
    .line 361
    invoke-virtual/range {v16 .. v16}, Lcom/tom_roush/pdfbox/cos/COSStream;->c0()Ljava/io/OutputStream;

    .line 362
    .line 363
    .line 364
    move-result-object v1

    .line 365
    :try_start_0
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->Q(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSNumber;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    .line 367
    .line 368
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 369
    .line 370
    .line 371
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 372
    .line 373
    move-object/from16 v3, v16

    .line 374
    .line 375
    invoke-virtual {v3, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 376
    .line 377
    .line 378
    goto :goto_a

    .line 379
    :catchall_0
    move-exception v0

    .line 380
    move-object/from16 v3, v16

    .line 381
    .line 382
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 383
    .line 384
    .line 385
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 386
    .line 387
    invoke-virtual {v3, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 388
    .line 389
    .line 390
    throw v0

    .line 391
    :cond_c
    move-object/from16 v3, v16

    .line 392
    .line 393
    goto :goto_9

    .line 394
    :cond_d
    move/from16 v17, v1

    .line 395
    .line 396
    :goto_9
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSStream;->c0()Ljava/io/OutputStream;

    .line 397
    .line 398
    .line 399
    move-result-object v1

    .line 400
    :try_start_1
    new-instance v4, Lcom/tom_roush/pdfbox/pdfparser/EndstreamOutputStream;

    .line 401
    .line 402
    invoke-direct {v4, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 403
    .line 404
    .line 405
    const/4 v7, 0x0

    .line 406
    iput-boolean v7, v4, Lcom/tom_roush/pdfbox/pdfparser/EndstreamOutputStream;->c:Z

    .line 407
    .line 408
    iput-boolean v7, v4, Lcom/tom_roush/pdfbox/pdfparser/EndstreamOutputStream;->j:Z

    .line 409
    .line 410
    iput v7, v4, Lcom/tom_roush/pdfbox/pdfparser/EndstreamOutputStream;->k:I

    .line 411
    .line 412
    const/4 v7, 0x1

    .line 413
    iput-boolean v7, v4, Lcom/tom_roush/pdfbox/pdfparser/EndstreamOutputStream;->l:Z

    .line 414
    .line 415
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->P(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 416
    .line 417
    .line 418
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 419
    .line 420
    .line 421
    if-eqz v2, :cond_e

    .line 422
    .line 423
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 424
    .line 425
    invoke-virtual {v3, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 426
    .line 427
    .line 428
    :cond_e
    :goto_a
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 429
    .line 430
    .line 431
    move-result-object v0

    .line 432
    const-string v1, "endobj"

    .line 433
    .line 434
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 435
    .line 436
    .line 437
    move-result v1

    .line 438
    if-eqz v1, :cond_f

    .line 439
    .line 440
    if-eqz v17, :cond_f

    .line 441
    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    .line 443
    .line 444
    const-string v1, "stream ends with \'endobj\' instead of \'endstream\' at offset "

    .line 445
    .line 446
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 450
    .line 451
    .line 452
    iget-wide v1, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 453
    .line 454
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 455
    .line 456
    .line 457
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object v0

    .line 461
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    .line 463
    .line 464
    const/4 v0, 0x6

    .line 465
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 466
    .line 467
    .line 468
    return-object v3

    .line 469
    :cond_f
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 470
    .line 471
    .line 472
    move-result v1

    .line 473
    const-string v2, "endstream"

    .line 474
    .line 475
    const/16 v15, 0x9

    .line 476
    .line 477
    if-le v1, v15, :cond_10

    .line 478
    .line 479
    if-eqz v17, :cond_10

    .line 480
    .line 481
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 482
    .line 483
    .line 484
    move-result v1

    .line 485
    if-eqz v1, :cond_10

    .line 486
    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    .line 488
    .line 489
    const-string v2, "stream ends with \'"

    .line 490
    .line 491
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    .line 496
    .line 497
    const-string v2, "\' instead of \'endstream\' at offset "

    .line 498
    .line 499
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    .line 501
    .line 502
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 503
    .line 504
    .line 505
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 506
    .line 507
    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 508
    .line 509
    .line 510
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 511
    .line 512
    .line 513
    move-result-object v1

    .line 514
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    .line 516
    .line 517
    const/16 v15, 0x9

    .line 518
    .line 519
    invoke-virtual {v0, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 520
    .line 521
    .line 522
    move-result-object v0

    .line 523
    sget-object v1, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 524
    .line 525
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 526
    .line 527
    .line 528
    move-result-object v0

    .line 529
    array-length v0, v0

    .line 530
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 531
    .line 532
    .line 533
    return-object v3

    .line 534
    :cond_10
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 535
    .line 536
    .line 537
    move-result v1

    .line 538
    if-eqz v1, :cond_11

    .line 539
    .line 540
    return-object v3

    .line 541
    :cond_11
    new-instance v1, Ljava/io/IOException;

    .line 542
    .line 543
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 544
    .line 545
    .line 546
    iget-wide v2, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 547
    .line 548
    new-instance v4, Ljava/lang/StringBuilder;

    .line 549
    .line 550
    const-string v5, "Error reading stream, expected=\'endstream\' actual=\'"

    .line 551
    .line 552
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 556
    .line 557
    .line 558
    const-string v0, "\' at offset "

    .line 559
    .line 560
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 561
    .line 562
    .line 563
    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 564
    .line 565
    .line 566
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 567
    .line 568
    .line 569
    move-result-object v0

    .line 570
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 571
    .line 572
    .line 573
    throw v1

    .line 574
    :catchall_1
    move-exception v0

    .line 575
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 576
    .line 577
    .line 578
    if-eqz v2, :cond_12

    .line 579
    .line 580
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 581
    .line 582
    invoke-virtual {v3, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 583
    .line 584
    .line 585
    :cond_12
    throw v0

    .line 586
    :cond_13
    new-instance v0, Ljava/io/IOException;

    .line 587
    .line 588
    new-instance v1, Ljava/lang/StringBuilder;

    .line 589
    .line 590
    const-string v3, "Wrong type of referenced length object "

    .line 591
    .line 592
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 596
    .line 597
    .line 598
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 599
    .line 600
    .line 601
    move-result-object v2

    .line 602
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 603
    .line 604
    .line 605
    move-result-object v2

    .line 606
    const-string v3, ": "

    .line 607
    .line 608
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 609
    .line 610
    .line 611
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    .line 613
    .line 614
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 615
    .line 616
    .line 617
    move-result-object v1

    .line 618
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    throw v0

    .line 622
    :cond_14
    const-string v0, "Length object content was not read."

    .line 623
    .line 624
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 625
    .line 626
    .line 627
    return-object v4

    .line 628
    :cond_15
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 629
    .line 630
    .line 631
    move-result-object v0

    .line 632
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 633
    .line 634
    .line 635
    move-result-object v0

    .line 636
    const-string v1, "Wrong type of length object: "

    .line 637
    .line 638
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 639
    .line 640
    .line 641
    move-result-object v0

    .line 642
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 643
    .line 644
    .line 645
    return-object v4
.end method

.method public final varargs H(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/util/LinkedList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v2, Ljava/util/TreeMap;

    .line 9
    .line 10
    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v3, Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 16
    .line 17
    .line 18
    new-instance v4, Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 21
    .line 22
    .line 23
    move-object/from16 v5, p1

    .line 24
    .line 25
    iget-object v5, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 26
    .line 27
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_0

    .line 40
    .line 41
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 46
    .line 47
    invoke-static {v1, v6, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w(Ljava/util/LinkedList;Lcom/tom_roush/pdfbox/cos/COSBase;Ljava/util/HashSet;)V

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    if-eqz v5, :cond_1

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    if-nez v5, :cond_f

    .line 62
    .line 63
    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 68
    .line 69
    const/16 v6, 0x20

    .line 70
    .line 71
    if-eqz v5, :cond_e

    .line 72
    .line 73
    instance-of v8, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 74
    .line 75
    if-eqz v8, :cond_2

    .line 76
    .line 77
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 78
    .line 79
    iget-object v5, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 80
    .line 81
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 82
    .line 83
    .line 84
    move-result-object v5

    .line 85
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 90
    .line 91
    .line 92
    move-result v6

    .line 93
    if-eqz v6, :cond_1

    .line 94
    .line 95
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 100
    .line 101
    invoke-static {v1, v6, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w(Ljava/util/LinkedList;Lcom/tom_roush/pdfbox/cos/COSBase;Ljava/util/HashSet;)V

    .line 102
    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_2
    instance-of v8, v5, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 106
    .line 107
    if-eqz v8, :cond_3

    .line 108
    .line 109
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 110
    .line 111
    iget-object v5, v5, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 114
    .line 115
    .line 116
    move-result v6

    .line 117
    const/4 v7, 0x0

    .line 118
    :goto_3
    if-ge v7, v6, :cond_1

    .line 119
    .line 120
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v8

    .line 124
    add-int/lit8 v7, v7, 0x1

    .line 125
    .line 126
    check-cast v8, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 127
    .line 128
    invoke-static {v1, v8, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w(Ljava/util/LinkedList;Lcom/tom_roush/pdfbox/cos/COSBase;Ljava/util/HashSet;)V

    .line 129
    .line 130
    .line 131
    goto :goto_3

    .line 132
    :cond_3
    instance-of v8, v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 133
    .line 134
    if-eqz v8, :cond_1

    .line 135
    .line 136
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 137
    .line 138
    iget-wide v8, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 139
    .line 140
    shl-long v10, v8, v6

    .line 141
    .line 142
    iget v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 143
    .line 144
    int-to-long v12, v6

    .line 145
    or-long/2addr v10, v12

    .line 146
    new-instance v12, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 147
    .line 148
    invoke-direct {v12, v8, v9, v6}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 149
    .line 150
    .line 151
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 152
    .line 153
    .line 154
    move-result-object v6

    .line 155
    invoke-virtual {v3, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v6

    .line 159
    if-nez v6, :cond_1

    .line 160
    .line 161
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 162
    .line 163
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 164
    .line 165
    invoke-virtual {v6, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    check-cast v6, Ljava/lang/Long;

    .line 170
    .line 171
    const-string v8, " for object "

    .line 172
    .line 173
    const-string v9, "Set missing "

    .line 174
    .line 175
    iget-boolean v10, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 176
    .line 177
    const-string v11, "PdfBox-Android"

    .line 178
    .line 179
    if-nez v6, :cond_4

    .line 180
    .line 181
    if-eqz v10, :cond_4

    .line 182
    .line 183
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 184
    .line 185
    .line 186
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 187
    .line 188
    invoke-virtual {v6, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v6

    .line 192
    check-cast v6, Ljava/lang/Long;

    .line 193
    .line 194
    if-eqz v6, :cond_4

    .line 195
    .line 196
    new-instance v13, Ljava/lang/StringBuilder;

    .line 197
    .line 198
    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    .line 207
    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 208
    .line 209
    .line 210
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v13

    .line 214
    invoke-static {v11, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    .line 216
    .line 217
    iget-object v13, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 218
    .line 219
    iget-object v13, v13, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 220
    .line 221
    invoke-virtual {v13, v12, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    :cond_4
    if-eqz v6, :cond_d

    .line 225
    .line 226
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 227
    .line 228
    .line 229
    move-result-wide v13

    .line 230
    const-wide/16 v15, 0x0

    .line 231
    .line 232
    cmp-long v13, v13, v15

    .line 233
    .line 234
    if-eqz v13, :cond_d

    .line 235
    .line 236
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 237
    .line 238
    .line 239
    move-result-wide v13

    .line 240
    cmp-long v13, v13, v15

    .line 241
    .line 242
    if-lez v13, :cond_5

    .line 243
    .line 244
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 245
    .line 246
    .line 247
    move-result-object v5

    .line 248
    invoke-virtual {v2, v6, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    goto/16 :goto_1

    .line 252
    .line 253
    :cond_5
    new-instance v13, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 254
    .line 255
    move-object v14, v8

    .line 256
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 257
    .line 258
    .line 259
    move-result-wide v7

    .line 260
    neg-long v6, v7

    .line 261
    long-to-int v6, v6

    .line 262
    int-to-long v6, v6

    .line 263
    const/4 v8, 0x0

    .line 264
    invoke-direct {v13, v6, v7, v8}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 265
    .line 266
    .line 267
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 268
    .line 269
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 270
    .line 271
    invoke-virtual {v6, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v6

    .line 275
    check-cast v6, Ljava/lang/Long;

    .line 276
    .line 277
    if-eqz v6, :cond_6

    .line 278
    .line 279
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 280
    .line 281
    .line 282
    move-result-wide v7

    .line 283
    cmp-long v7, v7, v15

    .line 284
    .line 285
    if-gtz v7, :cond_7

    .line 286
    .line 287
    :cond_6
    const-string v7, "\': "

    .line 288
    .line 289
    const-string v8, "Invalid object stream xref object reference for key \'"

    .line 290
    .line 291
    if-eqz v10, :cond_b

    .line 292
    .line 293
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 294
    .line 295
    .line 296
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 297
    .line 298
    invoke-virtual {v6, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v6

    .line 302
    check-cast v6, Ljava/lang/Long;

    .line 303
    .line 304
    if-eqz v6, :cond_a

    .line 305
    .line 306
    new-instance v7, Ljava/lang/StringBuilder;

    .line 307
    .line 308
    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 312
    .line 313
    .line 314
    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .line 316
    .line 317
    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    move-result-object v7

    .line 324
    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    .line 326
    .line 327
    iget-object v7, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 328
    .line 329
    iget-object v7, v7, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 330
    .line 331
    invoke-virtual {v7, v13, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    :cond_7
    invoke-virtual {v2, v6}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v7

    .line 338
    check-cast v7, Ljava/util/List;

    .line 339
    .line 340
    if-nez v7, :cond_8

    .line 341
    .line 342
    new-instance v7, Ljava/util/ArrayList;

    .line 343
    .line 344
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 345
    .line 346
    .line 347
    invoke-virtual {v2, v6, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    goto :goto_4

    .line 351
    :cond_8
    instance-of v8, v7, Ljava/util/ArrayList;

    .line 352
    .line 353
    if-eqz v8, :cond_9

    .line 354
    .line 355
    :goto_4
    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    goto/16 :goto_1

    .line 359
    .line 360
    :cond_9
    new-instance v0, Ljava/io/IOException;

    .line 361
    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 365
    .line 366
    .line 367
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 368
    .line 369
    .line 370
    const-string v2, " cannot be assigned to offset "

    .line 371
    .line 372
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    .line 374
    .line 375
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 376
    .line 377
    .line 378
    const/4 v8, 0x0

    .line 379
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    move-result-object v2

    .line 383
    const-string v3, ", this belongs to "

    .line 384
    .line 385
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    .line 387
    .line 388
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 392
    .line 393
    .line 394
    move-result-object v1

    .line 395
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 396
    .line 397
    .line 398
    throw v0

    .line 399
    :cond_a
    new-instance v5, Ljava/lang/StringBuilder;

    .line 400
    .line 401
    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 402
    .line 403
    .line 404
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 405
    .line 406
    .line 407
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    .line 409
    .line 410
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 411
    .line 412
    .line 413
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v5

    .line 417
    invoke-static {v11, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    .line 419
    .line 420
    goto/16 :goto_1

    .line 421
    .line 422
    :cond_b
    new-instance v5, Ljava/lang/StringBuilder;

    .line 423
    .line 424
    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 425
    .line 426
    .line 427
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    .line 432
    .line 433
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 434
    .line 435
    .line 436
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v5

    .line 440
    if-eqz v10, :cond_c

    .line 441
    .line 442
    if-nez v6, :cond_c

    .line 443
    .line 444
    invoke-static {v11, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    .line 446
    .line 447
    goto/16 :goto_1

    .line 448
    .line 449
    :cond_c
    invoke-static {v5}, Lky0;->g(Ljava/lang/String;)V

    .line 450
    .line 451
    .line 452
    return-void

    .line 453
    :cond_d
    iget-object v5, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 454
    .line 455
    invoke-virtual {v5, v12}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 456
    .line 457
    .line 458
    move-result-object v5

    .line 459
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 460
    .line 461
    iput-object v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 462
    .line 463
    goto/16 :goto_1

    .line 464
    .line 465
    :cond_e
    invoke-virtual {v2}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 466
    .line 467
    .line 468
    move-result v5

    .line 469
    if-eqz v5, :cond_10

    .line 470
    .line 471
    :cond_f
    return-void

    .line 472
    :cond_10
    invoke-virtual {v2}, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v5

    .line 476
    invoke-virtual {v2, v5}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    .line 478
    .line 479
    move-result-object v5

    .line 480
    check-cast v5, Ljava/util/List;

    .line 481
    .line 482
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 483
    .line 484
    .line 485
    move-result-object v5

    .line 486
    :cond_11
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 487
    .line 488
    .line 489
    move-result v7

    .line 490
    if-eqz v7, :cond_0

    .line 491
    .line 492
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 493
    .line 494
    .line 495
    move-result-object v7

    .line 496
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 497
    .line 498
    iget-wide v8, v7, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 499
    .line 500
    iget v10, v7, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 501
    .line 502
    const/4 v11, 0x0

    .line 503
    invoke-virtual {v0, v10, v8, v9, v11}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 504
    .line 505
    .line 506
    move-result-object v8

    .line 507
    if-eqz v8, :cond_11

    .line 508
    .line 509
    iput-object v8, v7, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 510
    .line 511
    invoke-static {v1, v8, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w(Ljava/util/LinkedList;Lcom/tom_roush/pdfbox/cos/COSBase;Ljava/util/HashSet;)V

    .line 512
    .line 513
    .line 514
    iget-wide v8, v7, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 515
    .line 516
    shl-long/2addr v8, v6

    .line 517
    iget v7, v7, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 518
    .line 519
    int-to-long v12, v7

    .line 520
    or-long v7, v8, v12

    .line 521
    .line 522
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 523
    .line 524
    .line 525
    move-result-object v7

    .line 526
    invoke-virtual {v3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    goto :goto_5
.end method

.method public final I(Lcom/tom_roush/pdfbox/cos/COSObject;)V
    .locals 4

    .line 1
    iget-wide v0, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 2
    .line 3
    iget v2, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 4
    .line 5
    const/4 v3, 0x1

    .line 6
    invoke-virtual {p0, v2, v0, v1, v3}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 7
    .line 8
    .line 9
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 10
    .line 11
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    if-eqz v0, :cond_2

    .line 14
    .line 15
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 18
    .line 19
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 38
    .line 39
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 40
    .line 41
    if-eqz v1, :cond_0

    .line 42
    .line 43
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 44
    .line 45
    iget-object v1, v0, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 46
    .line 47
    if-nez v1, :cond_0

    .line 48
    .line 49
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->I(Lcom/tom_roush/pdfbox/cos/COSObject;)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    return-void

    .line 54
    :cond_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 55
    .line 56
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 57
    .line 58
    .line 59
    iget-wide p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 60
    .line 61
    const-string v0, "Dictionary object expected at offset "

    .line 62
    .line 63
    invoke-static {p0, p1, v0}, Lw9;->c(JLjava/lang/String;)V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public final J(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-nez v1, :cond_1

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-lez v1, :cond_0

    .line 27
    .line 28
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_0

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    goto :goto_0

    .line 44
    :cond_1
    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    const-wide/16 v3, 0x0

    .line 49
    .line 50
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 51
    .line 52
    if-nez v1, :cond_2

    .line 53
    .line 54
    invoke-virtual {v5, v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 55
    .line 56
    .line 57
    return v2

    .line 58
    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-lez v1, :cond_3

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    :cond_3
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    const-string v6, "PdfBox-Android"

    .line 73
    .line 74
    if-eqz v1, :cond_5

    .line 75
    .line 76
    const-string v1, "\\d.\\d"

    .line 77
    .line 78
    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    if-nez v1, :cond_5

    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 93
    .line 94
    .line 95
    move-result v7

    .line 96
    add-int/lit8 v7, v7, 0x3

    .line 97
    .line 98
    if-ge v1, v7, :cond_4

    .line 99
    .line 100
    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    new-instance p1, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    const-string v1, "No version found, set to "

    .line 107
    .line 108
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string p2, " as default."

    .line 115
    .line 116
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    goto :goto_2

    .line 127
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 128
    .line 129
    .line 130
    move-result p2

    .line 131
    add-int/lit8 p2, p2, 0x3

    .line 132
    .line 133
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    invoke-virtual {v0, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    const-string v1, "\n"

    .line 142
    .line 143
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 148
    .line 149
    .line 150
    move-result p1

    .line 151
    add-int/lit8 p1, p1, 0x3

    .line 152
    .line 153
    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    sget-object p1, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 158
    .line 159
    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    array-length p1, p1

    .line 164
    invoke-virtual {v5, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 165
    .line 166
    .line 167
    :cond_5
    :goto_2
    const/4 p1, 0x1

    .line 168
    const/high16 p2, -0x40800000    # -1.0f

    .line 169
    .line 170
    :try_start_0
    const-string v1, "-"

    .line 171
    .line 172
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    array-length v7, v1

    .line 177
    const/4 v8, 0x2

    .line 178
    if-ne v7, v8, :cond_6

    .line 179
    .line 180
    aget-object v1, v1, p1

    .line 181
    .line 182
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 183
    .line 184
    .line 185
    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 186
    goto :goto_3

    .line 187
    :catch_0
    move-exception v1

    .line 188
    const-string v7, "Can\'t parse the header version."

    .line 189
    .line 190
    invoke-static {v6, v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 191
    .line 192
    .line 193
    :cond_6
    :goto_3
    const/4 v1, 0x0

    .line 194
    cmpg-float v1, p2, v1

    .line 195
    .line 196
    if-gez v1, :cond_8

    .line 197
    .line 198
    iget-boolean p2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 199
    .line 200
    if-eqz p2, :cond_7

    .line 201
    .line 202
    const p2, 0x3fd9999a    # 1.7f

    .line 203
    .line 204
    .line 205
    goto :goto_4

    .line 206
    :cond_7
    const-string p0, "Error getting header version: "

    .line 207
    .line 208
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    return v2

    .line 216
    :cond_8
    :goto_4
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 217
    .line 218
    iput p2, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->c:F

    .line 219
    .line 220
    invoke-virtual {v5, v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 221
    .line 222
    .line 223
    return p1
.end method

.method public final K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v2, p2

    .line 6
    .line 7
    new-instance v4, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 8
    .line 9
    invoke-direct {v4, v2, v3, v1}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 10
    .line 11
    .line 12
    iget-object v5, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 13
    .line 14
    invoke-virtual {v5, v4}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 15
    .line 16
    .line 17
    move-result-object v5

    .line 18
    iget-object v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 19
    .line 20
    if-nez v6, :cond_11

    .line 21
    .line 22
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 23
    .line 24
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    check-cast v6, Ljava/lang/Long;

    .line 31
    .line 32
    const-string v7, "PdfBox-Android"

    .line 33
    .line 34
    iget-boolean v8, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 35
    .line 36
    if-nez v6, :cond_0

    .line 37
    .line 38
    if-eqz v8, :cond_0

    .line 39
    .line 40
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 41
    .line 42
    .line 43
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 44
    .line 45
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    check-cast v6, Ljava/lang/Long;

    .line 50
    .line 51
    if-eqz v6, :cond_0

    .line 52
    .line 53
    new-instance v9, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    const-string v10, "Set missing offset "

    .line 56
    .line 57
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    const-string v10, " for object "

    .line 64
    .line 65
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v9

    .line 75
    invoke-static {v7, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    .line 77
    .line 78
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 79
    .line 80
    iget-object v9, v9, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 81
    .line 82
    invoke-virtual {v9, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    :cond_0
    const-string v9, ":"

    .line 86
    .line 87
    const-wide/16 v10, 0x0

    .line 88
    .line 89
    if-eqz p4, :cond_2

    .line 90
    .line 91
    if-eqz v6, :cond_1

    .line 92
    .line 93
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 94
    .line 95
    .line 96
    move-result-wide v12

    .line 97
    cmp-long v12, v12, v10

    .line 98
    .line 99
    if-lez v12, :cond_1

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_1
    new-instance v0, Ljava/io/IOException;

    .line 103
    .line 104
    new-instance v4, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    const-string v5, "Object must be defined and must not be compressed object: "

    .line 107
    .line 108
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    throw v0

    .line 128
    :cond_2
    :goto_0
    iget-boolean v12, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->l:Z

    .line 129
    .line 130
    if-nez v12, :cond_10

    .line 131
    .line 132
    const/4 v1, 0x1

    .line 133
    iput-boolean v1, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->l:Z

    .line 134
    .line 135
    if-nez v6, :cond_5

    .line 136
    .line 137
    if-eqz v8, :cond_5

    .line 138
    .line 139
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 140
    .line 141
    if-nez v1, :cond_5

    .line 142
    .line 143
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 144
    .line 145
    .line 146
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 147
    .line 148
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 149
    .line 150
    .line 151
    move-result v1

    .line 152
    if-nez v1, :cond_5

    .line 153
    .line 154
    const-string v1, "Add all new read objects from brute force search to the xref table"

    .line 155
    .line 156
    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    .line 158
    .line 159
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 160
    .line 161
    iget-object v1, v1, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 162
    .line 163
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 164
    .line 165
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 170
    .line 171
    .line 172
    move-result-object v6

    .line 173
    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 174
    .line 175
    .line 176
    move-result v12

    .line 177
    if-eqz v12, :cond_4

    .line 178
    .line 179
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v12

    .line 183
    check-cast v12, Ljava/util/Map$Entry;

    .line 184
    .line 185
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object v13

    .line 189
    check-cast v13, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 190
    .line 191
    invoke-virtual {v1, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    move-result v14

    .line 195
    if-nez v14, :cond_3

    .line 196
    .line 197
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v12

    .line 201
    invoke-virtual {v1, v13, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    goto :goto_1

    .line 205
    :cond_4
    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    move-object v6, v1

    .line 210
    check-cast v6, Ljava/lang/Long;

    .line 211
    .line 212
    :cond_5
    if-nez v6, :cond_6

    .line 213
    .line 214
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 215
    .line 216
    iput-object v0, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 217
    .line 218
    goto/16 :goto_4

    .line 219
    .line 220
    :cond_6
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 221
    .line 222
    .line 223
    move-result-wide v12

    .line 224
    cmp-long v1, v12, v10

    .line 225
    .line 226
    if-lez v1, :cond_e

    .line 227
    .line 228
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 229
    .line 230
    .line 231
    move-result-wide v10

    .line 232
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 233
    .line 234
    invoke-virtual {v1, v10, v11}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 238
    .line 239
    .line 240
    move-result-wide v10

    .line 241
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 242
    .line 243
    .line 244
    move-result v12

    .line 245
    sget-object v13, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 246
    .line 247
    invoke-virtual {v0, v13}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 248
    .line 249
    .line 250
    cmp-long v13, v10, v2

    .line 251
    .line 252
    iget v14, v4, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 253
    .line 254
    if-nez v13, :cond_d

    .line 255
    .line 256
    if-ne v12, v14, :cond_d

    .line 257
    .line 258
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->l()Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 262
    .line 263
    .line 264
    move-result-object v2

    .line 265
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v3

    .line 269
    const-string v13, "stream"

    .line 270
    .line 271
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v13

    .line 275
    const-string v15, "endobj"

    .line 276
    .line 277
    if-eqz v13, :cond_a

    .line 278
    .line 279
    sget-object v13, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 280
    .line 281
    invoke-virtual {v3, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 282
    .line 283
    .line 284
    move-result-object v3

    .line 285
    array-length v3, v3

    .line 286
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 287
    .line 288
    .line 289
    instance-of v1, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 290
    .line 291
    if-eqz v1, :cond_9

    .line 292
    .line 293
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 294
    .line 295
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->G(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 296
    .line 297
    .line 298
    move-result-object v17

    .line 299
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 300
    .line 301
    if-eqz v1, :cond_7

    .line 302
    .line 303
    iget-wide v2, v4, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 304
    .line 305
    int-to-long v13, v14

    .line 306
    move-object/from16 v16, v1

    .line 307
    .line 308
    move-wide/from16 v18, v2

    .line 309
    .line 310
    move-wide/from16 v20, v13

    .line 311
    .line 312
    invoke-virtual/range {v16 .. v21}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c(Lcom/tom_roush/pdfbox/cos/COSStream;JJ)V

    .line 313
    .line 314
    .line 315
    :cond_7
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 316
    .line 317
    .line 318
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    invoke-virtual {v3, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 323
    .line 324
    .line 325
    move-result v1

    .line 326
    if-nez v1, :cond_8

    .line 327
    .line 328
    const-string v1, "endstream"

    .line 329
    .line 330
    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 331
    .line 332
    .line 333
    move-result v1

    .line 334
    if-eqz v1, :cond_8

    .line 335
    .line 336
    const/16 v1, 0x9

    .line 337
    .line 338
    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v1

    .line 342
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v3

    .line 346
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 347
    .line 348
    .line 349
    move-result v1

    .line 350
    if-nez v1, :cond_8

    .line 351
    .line 352
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v3

    .line 356
    :cond_8
    move-object v1, v15

    .line 357
    move-object/from16 v2, v17

    .line 358
    .line 359
    goto :goto_3

    .line 360
    :cond_9
    new-instance v0, Ljava/io/IOException;

    .line 361
    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    const-string v2, "Stream not preceded by dictionary (offset: "

    .line 365
    .line 366
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    const-string v2, ")."

    .line 373
    .line 374
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    throw v0

    .line 385
    :cond_a
    move-object v1, v15

    .line 386
    iget-object v15, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 387
    .line 388
    if-eqz v15, :cond_b

    .line 389
    .line 390
    move-object/from16 p1, v1

    .line 391
    .line 392
    iget-wide v0, v4, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 393
    .line 394
    int-to-long v13, v14

    .line 395
    move-wide/from16 v17, v0

    .line 396
    .line 397
    move-object/from16 v16, v2

    .line 398
    .line 399
    move-wide/from16 v19, v13

    .line 400
    .line 401
    move-object/from16 v1, p1

    .line 402
    .line 403
    invoke-virtual/range {v15 .. v20}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a(Lcom/tom_roush/pdfbox/cos/COSBase;JJ)V

    .line 404
    .line 405
    .line 406
    goto :goto_2

    .line 407
    :cond_b
    move-object/from16 v16, v2

    .line 408
    .line 409
    :goto_2
    move-object/from16 v2, v16

    .line 410
    .line 411
    :goto_3
    iput-object v2, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 412
    .line 413
    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 414
    .line 415
    .line 416
    move-result v0

    .line 417
    if-nez v0, :cond_f

    .line 418
    .line 419
    const-string v0, "\'"

    .line 420
    .line 421
    const-string v1, " does not end with \'endobj\' but with \'"

    .line 422
    .line 423
    const-string v2, ") at offset "

    .line 424
    .line 425
    const-string v4, "Object ("

    .line 426
    .line 427
    if-eqz v8, :cond_c

    .line 428
    .line 429
    new-instance v8, Ljava/lang/StringBuilder;

    .line 430
    .line 431
    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 435
    .line 436
    .line 437
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    .line 439
    .line 440
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 447
    .line 448
    .line 449
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    .line 451
    .line 452
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    .line 454
    .line 455
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    .line 457
    .line 458
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 459
    .line 460
    .line 461
    move-result-object v0

    .line 462
    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    .line 464
    .line 465
    goto :goto_4

    .line 466
    :cond_c
    new-instance v5, Ljava/io/IOException;

    .line 467
    .line 468
    new-instance v7, Ljava/lang/StringBuilder;

    .line 469
    .line 470
    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 474
    .line 475
    .line 476
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    .line 478
    .line 479
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 480
    .line 481
    .line 482
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    .line 484
    .line 485
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 486
    .line 487
    .line 488
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    .line 490
    .line 491
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    .line 493
    .line 494
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    .line 496
    .line 497
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    invoke-direct {v5, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 502
    .line 503
    .line 504
    throw v5

    .line 505
    :cond_d
    new-instance v0, Ljava/io/IOException;

    .line 506
    .line 507
    new-instance v1, Ljava/lang/StringBuilder;

    .line 508
    .line 509
    const-string v4, "XREF for "

    .line 510
    .line 511
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 512
    .line 513
    .line 514
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 515
    .line 516
    .line 517
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    .line 519
    .line 520
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    const-string v2, " points to wrong object: "

    .line 524
    .line 525
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    .line 527
    .line 528
    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 529
    .line 530
    .line 531
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 532
    .line 533
    .line 534
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 535
    .line 536
    .line 537
    const-string v2, " at offset "

    .line 538
    .line 539
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    .line 541
    .line 542
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 543
    .line 544
    .line 545
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 546
    .line 547
    .line 548
    move-result-object v1

    .line 549
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 550
    .line 551
    .line 552
    throw v0

    .line 553
    :cond_e
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 554
    .line 555
    .line 556
    move-result-wide v1

    .line 557
    neg-long v1, v1

    .line 558
    long-to-int v1, v1

    .line 559
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->L(I)V

    .line 560
    .line 561
    .line 562
    :cond_f
    :goto_4
    const/4 v0, 0x0

    .line 563
    iput-boolean v0, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->l:Z

    .line 564
    .line 565
    goto :goto_5

    .line 566
    :cond_10
    new-instance v0, Ljava/io/IOException;

    .line 567
    .line 568
    new-instance v4, Ljava/lang/StringBuilder;

    .line 569
    .line 570
    const-string v5, "Possible recursion detected when dereferencing object "

    .line 571
    .line 572
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 573
    .line 574
    .line 575
    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 576
    .line 577
    .line 578
    const-string v2, " "

    .line 579
    .line 580
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 584
    .line 585
    .line 586
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 587
    .line 588
    .line 589
    move-result-object v1

    .line 590
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 591
    .line 592
    .line 593
    throw v0

    .line 594
    :cond_11
    :goto_5
    iget-object v0, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 595
    .line 596
    return-object v0
.end method

.method public final L(I)V
    .locals 10

    .line 1
    const-string v0, "PdfBox-Android"

    .line 2
    .line 3
    iget-boolean v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 4
    .line 5
    int-to-long v2, p1

    .line 6
    const/4 v4, 0x1

    .line 7
    const/4 v5, 0x0

    .line 8
    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 13
    .line 14
    if-eqz v3, :cond_4

    .line 15
    .line 16
    :try_start_0
    new-instance v3, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;

    .line 17
    .line 18
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 19
    .line 20
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 21
    .line 22
    invoke-direct {v3, v2, v4}, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSDocument;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 23
    .line 24
    .line 25
    :try_start_1
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->w()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 26
    .line 27
    .line 28
    iget-object v0, v3, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;->e:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    :cond_0
    :goto_0
    if-ge v5, v1, :cond_4

    .line 35
    .line 36
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    add-int/lit8 v5, v5, 0x1

    .line 41
    .line 42
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 43
    .line 44
    new-instance v3, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 45
    .line 46
    iget-wide v6, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 47
    .line 48
    iget v4, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 49
    .line 50
    invoke-direct {v3, v6, v7, v4}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 51
    .line 52
    .line 53
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 54
    .line 55
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 56
    .line 57
    if-nez v4, :cond_1

    .line 58
    .line 59
    const/4 v4, 0x0

    .line 60
    goto :goto_1

    .line 61
    :cond_1
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 62
    .line 63
    :goto_1
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    check-cast v4, Ljava/lang/Long;

    .line 68
    .line 69
    if-eqz v4, :cond_0

    .line 70
    .line 71
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 72
    .line 73
    .line 74
    move-result-wide v6

    .line 75
    neg-int v4, p1

    .line 76
    int-to-long v8, v4

    .line 77
    cmp-long v4, v6, v8

    .line 78
    .line 79
    if-nez v4, :cond_0

    .line 80
    .line 81
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 82
    .line 83
    invoke-virtual {v4, v3}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 88
    .line 89
    iput-object v2, v3, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 90
    .line 91
    goto :goto_0

    .line 92
    :catch_0
    move-exception p0

    .line 93
    if-eqz v1, :cond_2

    .line 94
    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string v2, "Stop reading object stream "

    .line 98
    .line 99
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    const-string p1, " due to an exception"

    .line 106
    .line 107
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-static {v0, p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :cond_2
    throw p0

    .line 119
    :catch_1
    move-exception p0

    .line 120
    if-eqz v1, :cond_3

    .line 121
    .line 122
    new-instance v1, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    const-string v2, "object stream "

    .line 125
    .line 126
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string p1, " could not be parsed due to an exception"

    .line 133
    .line 134
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p1

    .line 141
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .line 143
    .line 144
    return-void

    .line 145
    :cond_3
    throw p0

    .line 146
    :cond_4
    return-void
.end method

.method public final M(J)Lcom/tom_roush/pdfbox/cos/COSDictionary;
    .locals 30

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 4
    .line 5
    move-wide/from16 v3, p1

    .line 6
    .line 7
    invoke-virtual {v2, v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 8
    .line 9
    .line 10
    sget-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y:[C

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const-wide/16 v3, -0x1

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->q()J

    .line 27
    .line 28
    .line 29
    move-result-wide v5

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    move-wide v5, v3

    .line 32
    :goto_0
    const-wide/16 v7, 0x0

    .line 33
    .line 34
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 35
    .line 36
    .line 37
    move-result-wide v5

    .line 38
    invoke-virtual {v1, v5, v6}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->A(J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v9

    .line 42
    cmp-long v0, v9, v3

    .line 43
    .line 44
    if-lez v0, :cond_1

    .line 45
    .line 46
    move-wide v5, v9

    .line 47
    :cond_1
    iget-object v0, v1, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    new-instance v9, Ljava/util/HashSet;

    .line 53
    .line 54
    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 55
    .line 56
    .line 57
    move-wide v10, v5

    .line 58
    :goto_1
    cmp-long v0, v10, v7

    .line 59
    .line 60
    iget-boolean v15, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 61
    .line 62
    move-wide/from16 p1, v3

    .line 63
    .line 64
    const-string v3, "PdfBox-Android"

    .line 65
    .line 66
    iget-object v4, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 67
    .line 68
    if-lez v0, :cond_19

    .line 69
    .line 70
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {v9, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2, v10, v11}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 84
    .line 85
    .line 86
    move-wide/from16 v16, v7

    .line 87
    .line 88
    iget-wide v7, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 89
    .line 90
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    invoke-virtual {v9, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    const/16 v7, 0x78

    .line 102
    .line 103
    if-ne v0, v7, :cond_16

    .line 104
    .line 105
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    const-wide/16 v18, 0x1

    .line 110
    .line 111
    const-string v13, "Expected trailer object at offset "

    .line 112
    .line 113
    if-ne v0, v7, :cond_15

    .line 114
    .line 115
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    const-string v7, "xref"

    .line 124
    .line 125
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    if-eqz v0, :cond_15

    .line 130
    .line 131
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    sget-object v7, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 136
    .line 137
    invoke-virtual {v0, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 138
    .line 139
    .line 140
    move-result-object v7

    .line 141
    array-length v7, v7

    .line 142
    invoke-virtual {v2, v7}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 143
    .line 144
    .line 145
    sget-object v7, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;

    .line 146
    .line 147
    invoke-virtual {v4, v10, v11, v7}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a(JLcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;)V

    .line 148
    .line 149
    .line 150
    const-string v7, "trailer"

    .line 151
    .line 152
    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    if-nez v0, :cond_14

    .line 157
    .line 158
    :goto_2
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    const-string v14, "\\s"

    .line 163
    .line 164
    const/16 v20, 0x1

    .line 165
    .line 166
    invoke-virtual {v0, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    const/16 v21, 0x0

    .line 171
    .line 172
    array-length v12, v8

    .line 173
    move-object/from16 v22, v8

    .line 174
    .line 175
    const/4 v8, 0x2

    .line 176
    if-ne v12, v8, :cond_13

    .line 177
    .line 178
    const/4 v12, 0x0

    .line 179
    :try_start_0
    aget-object v23, v22, v12

    .line 180
    .line 181
    invoke-static/range {v23 .. v23}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 182
    .line 183
    .line 184
    move-result-wide v23
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_3

    .line 185
    :try_start_1
    aget-object v22, v22, v20

    .line 186
    .line 187
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 188
    .line 189
    .line 190
    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_2

    .line 191
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 192
    .line 193
    .line 194
    move/from16 v25, v8

    .line 195
    .line 196
    move-object/from16 v22, v9

    .line 197
    .line 198
    move-wide/from16 v8, v23

    .line 199
    .line 200
    move/from16 v23, v12

    .line 201
    .line 202
    move/from16 v24, v15

    .line 203
    .line 204
    :goto_3
    if-ge v12, v0, :cond_8

    .line 205
    .line 206
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 207
    .line 208
    .line 209
    move-result v26

    .line 210
    if-nez v26, :cond_8

    .line 211
    .line 212
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 213
    .line 214
    .line 215
    move-result v15

    .line 216
    int-to-char v15, v15

    .line 217
    invoke-static {v15}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->e(I)Z

    .line 218
    .line 219
    .line 220
    move-result v15

    .line 221
    if-eqz v15, :cond_2

    .line 222
    .line 223
    goto/16 :goto_5

    .line 224
    .line 225
    :cond_2
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 226
    .line 227
    .line 228
    move-result v15

    .line 229
    move/from16 v27, v0

    .line 230
    .line 231
    const/16 v0, 0x74

    .line 232
    .line 233
    if-ne v15, v0, :cond_3

    .line 234
    .line 235
    goto :goto_5

    .line 236
    :cond_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-virtual {v0, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object v15

    .line 244
    move/from16 v28, v12

    .line 245
    .line 246
    array-length v12, v15

    .line 247
    move-object/from16 v29, v14

    .line 248
    .line 249
    const/4 v14, 0x3

    .line 250
    if-ge v12, v14, :cond_4

    .line 251
    .line 252
    const-string v8, "invalid xref line: "

    .line 253
    .line 254
    invoke-virtual {v8, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    .line 260
    .line 261
    goto :goto_5

    .line 262
    :cond_4
    array-length v0, v15

    .line 263
    add-int/lit8 v0, v0, -0x1

    .line 264
    .line 265
    aget-object v0, v15, v0

    .line 266
    .line 267
    const-string v12, "n"

    .line 268
    .line 269
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v0

    .line 273
    if-eqz v0, :cond_5

    .line 274
    .line 275
    :try_start_2
    aget-object v0, v15, v23

    .line 276
    .line 277
    move-object v12, v15

    .line 278
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 279
    .line 280
    .line 281
    move-result-wide v14

    .line 282
    cmp-long v0, v14, v16

    .line 283
    .line 284
    if-lez v0, :cond_6

    .line 285
    .line 286
    aget-object v0, v12, v20

    .line 287
    .line 288
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 289
    .line 290
    .line 291
    move-result v0

    .line 292
    new-instance v12, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 293
    .line 294
    invoke-direct {v12, v8, v9, v0}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v4, v12, v14, v15}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0

    .line 298
    .line 299
    .line 300
    goto :goto_4

    .line 301
    :catch_0
    move-exception v0

    .line 302
    new-instance v1, Ljava/io/IOException;

    .line 303
    .line 304
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 305
    .line 306
    .line 307
    throw v1

    .line 308
    :cond_5
    move-object v12, v15

    .line 309
    aget-object v0, v12, v25

    .line 310
    .line 311
    const-string v12, "f"

    .line 312
    .line 313
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 314
    .line 315
    .line 316
    move-result v0

    .line 317
    if-eqz v0, :cond_7

    .line 318
    .line 319
    :cond_6
    :goto_4
    add-long v8, v8, v18

    .line 320
    .line 321
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 322
    .line 323
    .line 324
    add-int/lit8 v12, v28, 0x1

    .line 325
    .line 326
    move/from16 v0, v27

    .line 327
    .line 328
    move-object/from16 v14, v29

    .line 329
    .line 330
    goto :goto_3

    .line 331
    :cond_7
    const-string v0, "Corrupt XRefTable Entry - ObjID:"

    .line 332
    .line 333
    invoke-static {v8, v9, v0}, Lw9;->g(JLjava/lang/String;)V

    .line 334
    .line 335
    .line 336
    return-object v21

    .line 337
    :cond_8
    :goto_5
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 338
    .line 339
    .line 340
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 341
    .line 342
    .line 343
    move-result v0

    .line 344
    if-nez v0, :cond_12

    .line 345
    .line 346
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 347
    .line 348
    .line 349
    iget-wide v8, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 350
    .line 351
    iput-wide v8, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->i:J

    .line 352
    .line 353
    if-eqz v24, :cond_a

    .line 354
    .line 355
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 356
    .line 357
    .line 358
    move-result v0

    .line 359
    :goto_6
    const/16 v8, 0x74

    .line 360
    .line 361
    if-eq v0, v8, :cond_a

    .line 362
    .line 363
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 364
    .line 365
    .line 366
    move-result v0

    .line 367
    if-eqz v0, :cond_a

    .line 368
    .line 369
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 370
    .line 371
    .line 372
    iget-wide v8, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 373
    .line 374
    iget-wide v14, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->i:J

    .line 375
    .line 376
    cmp-long v0, v8, v14

    .line 377
    .line 378
    if-nez v0, :cond_9

    .line 379
    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    .line 381
    .line 382
    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    iget-wide v8, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->i:J

    .line 386
    .line 387
    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    const-string v8, ", keep trying"

    .line 391
    .line 392
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    .line 394
    .line 395
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    .line 401
    .line 402
    :cond_9
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 406
    .line 407
    .line 408
    move-result v0

    .line 409
    goto :goto_6

    .line 410
    :cond_a
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 411
    .line 412
    .line 413
    move-result v0

    .line 414
    const/16 v8, 0x74

    .line 415
    .line 416
    if-ne v0, v8, :cond_15

    .line 417
    .line 418
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 419
    .line 420
    .line 421
    iget-wide v8, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 422
    .line 423
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->p()Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object v0

    .line 427
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v12

    .line 431
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 432
    .line 433
    .line 434
    move-result v12

    .line 435
    if-nez v12, :cond_b

    .line 436
    .line 437
    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 438
    .line 439
    .line 440
    move-result v0

    .line 441
    if-eqz v0, :cond_15

    .line 442
    .line 443
    const-wide/16 v12, 0x7

    .line 444
    .line 445
    add-long/2addr v8, v12

    .line 446
    invoke-virtual {v2, v8, v9}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 447
    .line 448
    .line 449
    :cond_b
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 453
    .line 454
    .line 455
    move-result-object v0

    .line 456
    iget-object v7, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 457
    .line 458
    if-nez v7, :cond_c

    .line 459
    .line 460
    const-string v0, "Cannot add trailer because XRef start was not signalled."

    .line 461
    .line 462
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    .line 464
    .line 465
    goto :goto_7

    .line 466
    :cond_c
    iput-object v0, v7, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 467
    .line 468
    :goto_7
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 469
    .line 470
    .line 471
    iget-object v0, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 472
    .line 473
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 474
    .line 475
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->r5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 476
    .line 477
    iget-object v7, v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 478
    .line 479
    invoke-interface {v7, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 480
    .line 481
    .line 482
    move-result v7

    .line 483
    if-eqz v7, :cond_11

    .line 484
    .line 485
    const/4 v7, -0x1

    .line 486
    move-object/from16 v8, v21

    .line 487
    .line 488
    invoke-virtual {v4, v0, v8, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 489
    .line 490
    .line 491
    move-result v7

    .line 492
    int-to-long v8, v7

    .line 493
    invoke-virtual {v1, v8, v9}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->A(J)J

    .line 494
    .line 495
    .line 496
    move-result-wide v12

    .line 497
    cmp-long v14, v12, p1

    .line 498
    .line 499
    if-lez v14, :cond_d

    .line 500
    .line 501
    cmp-long v8, v12, v8

    .line 502
    .line 503
    if-eqz v8, :cond_d

    .line 504
    .line 505
    new-instance v8, Ljava/lang/StringBuilder;

    .line 506
    .line 507
    const-string v9, "/XRefStm offset "

    .line 508
    .line 509
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 510
    .line 511
    .line 512
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 513
    .line 514
    .line 515
    const-string v7, " is incorrect, corrected to "

    .line 516
    .line 517
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    .line 519
    .line 520
    invoke-virtual {v8, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 524
    .line 525
    .line 526
    move-result-object v7

    .line 527
    invoke-static {v3, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    .line 529
    .line 530
    long-to-int v7, v12

    .line 531
    invoke-virtual {v4, v0, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 532
    .line 533
    .line 534
    :cond_d
    if-lez v7, :cond_f

    .line 535
    .line 536
    int-to-long v8, v7

    .line 537
    invoke-virtual {v2, v8, v9}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 538
    .line 539
    .line 540
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 541
    .line 542
    .line 543
    move/from16 v0, v23

    .line 544
    .line 545
    :try_start_3
    invoke-virtual {v1, v10, v11, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->N(JZ)J
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 546
    .line 547
    .line 548
    goto :goto_8

    .line 549
    :catch_1
    move-exception v0

    .line 550
    if-eqz v24, :cond_e

    .line 551
    .line 552
    new-instance v8, Ljava/lang/StringBuilder;

    .line 553
    .line 554
    const-string v9, "Failed to parse /XRefStm at offset "

    .line 555
    .line 556
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 560
    .line 561
    .line 562
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 563
    .line 564
    .line 565
    move-result-object v7

    .line 566
    invoke-static {v3, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 567
    .line 568
    .line 569
    goto :goto_8

    .line 570
    :cond_e
    throw v0

    .line 571
    :cond_f
    const-string v0, "Skipped XRef stream due to a corrupt offset:"

    .line 572
    .line 573
    if-eqz v24, :cond_10

    .line 574
    .line 575
    new-instance v8, Ljava/lang/StringBuilder;

    .line 576
    .line 577
    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    .line 589
    .line 590
    goto :goto_8

    .line 591
    :cond_10
    invoke-static {v7, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 592
    .line 593
    .line 594
    move-result-object v0

    .line 595
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    const/16 v21, 0x0

    .line 599
    .line 600
    return-object v21

    .line 601
    :cond_11
    :goto_8
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->W3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 602
    .line 603
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->N(Lcom/tom_roush/pdfbox/cos/COSName;)J

    .line 604
    .line 605
    .line 606
    move-result-wide v7

    .line 607
    goto :goto_a

    .line 608
    :cond_12
    move-object/from16 v9, v22

    .line 609
    .line 610
    move/from16 v15, v24

    .line 611
    .line 612
    goto/16 :goto_2

    .line 613
    .line 614
    :catch_2
    const-string v1, "XRefTable: invalid number of objects: "

    .line 615
    .line 616
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 617
    .line 618
    .line 619
    move-result-object v0

    .line 620
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    .line 622
    .line 623
    goto :goto_9

    .line 624
    :catch_3
    const-string v1, "XRefTable: invalid ID for the first object: "

    .line 625
    .line 626
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 627
    .line 628
    .line 629
    move-result-object v0

    .line 630
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    .line 632
    .line 633
    goto :goto_9

    .line 634
    :cond_13
    const-string v1, "Unexpected XRefTable Entry: "

    .line 635
    .line 636
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 637
    .line 638
    .line 639
    move-result-object v0

    .line 640
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    .line 642
    .line 643
    goto :goto_9

    .line 644
    :cond_14
    const-string v0, "skipping empty xref table"

    .line 645
    .line 646
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    .line 648
    .line 649
    :cond_15
    :goto_9
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 650
    .line 651
    .line 652
    iget-wide v0, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 653
    .line 654
    invoke-static {v0, v1, v13}, Lw9;->c(JLjava/lang/String;)V

    .line 655
    .line 656
    .line 657
    const/16 v21, 0x0

    .line 658
    .line 659
    return-object v21

    .line 660
    :cond_16
    move-object/from16 v22, v9

    .line 661
    .line 662
    const/4 v0, 0x1

    .line 663
    invoke-virtual {v1, v10, v11, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->N(JZ)J

    .line 664
    .line 665
    .line 666
    move-result-wide v7

    .line 667
    iget-object v0, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 668
    .line 669
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 670
    .line 671
    :goto_a
    cmp-long v0, v7, v16

    .line 672
    .line 673
    if-lez v0, :cond_17

    .line 674
    .line 675
    invoke-virtual {v1, v7, v8}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->A(J)J

    .line 676
    .line 677
    .line 678
    move-result-wide v9

    .line 679
    cmp-long v0, v9, p1

    .line 680
    .line 681
    if-lez v0, :cond_17

    .line 682
    .line 683
    cmp-long v0, v9, v7

    .line 684
    .line 685
    if-eqz v0, :cond_17

    .line 686
    .line 687
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->W3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 688
    .line 689
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 690
    .line 691
    .line 692
    invoke-static {v9, v10}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 693
    .line 694
    .line 695
    move-result-object v3

    .line 696
    invoke-virtual {v4, v0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 697
    .line 698
    .line 699
    move-wide v10, v9

    .line 700
    goto :goto_b

    .line 701
    :cond_17
    move-wide v10, v7

    .line 702
    :goto_b
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 703
    .line 704
    .line 705
    move-result-object v0

    .line 706
    move-object/from16 v3, v22

    .line 707
    .line 708
    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 709
    .line 710
    .line 711
    move-result v0

    .line 712
    if-nez v0, :cond_18

    .line 713
    .line 714
    move-object v9, v3

    .line 715
    move-wide/from16 v7, v16

    .line 716
    .line 717
    move-wide/from16 v3, p1

    .line 718
    .line 719
    goto/16 :goto_1

    .line 720
    .line 721
    :cond_18
    const-string v0, "/Prev loop at offset "

    .line 722
    .line 723
    invoke-static {v10, v11, v0}, Lw9;->g(JLjava/lang/String;)V

    .line 724
    .line 725
    .line 726
    const/16 v21, 0x0

    .line 727
    .line 728
    return-object v21

    .line 729
    :cond_19
    move-wide/from16 v16, v7

    .line 730
    .line 731
    move/from16 v24, v15

    .line 732
    .line 733
    const-wide/16 v18, 0x1

    .line 734
    .line 735
    const/16 v21, 0x0

    .line 736
    .line 737
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b(J)V

    .line 738
    .line 739
    .line 740
    iget-object v0, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 741
    .line 742
    if-nez v0, :cond_1a

    .line 743
    .line 744
    move-object/from16 v8, v21

    .line 745
    .line 746
    goto :goto_c

    .line 747
    :cond_1a
    iget-object v8, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 748
    .line 749
    :goto_c
    iget-object v5, v1, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 750
    .line 751
    iput-object v8, v5, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 752
    .line 753
    if-nez v24, :cond_1b

    .line 754
    .line 755
    :goto_d
    move-object/from16 v20, v8

    .line 756
    .line 757
    goto/16 :goto_1c

    .line 758
    .line 759
    :cond_1b
    if-nez v0, :cond_1c

    .line 760
    .line 761
    move-object/from16 v5, v21

    .line 762
    .line 763
    goto :goto_e

    .line 764
    :cond_1c
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 765
    .line 766
    move-object v5, v0

    .line 767
    :goto_e
    if-nez v5, :cond_1d

    .line 768
    .line 769
    goto :goto_d

    .line 770
    :cond_1d
    new-instance v6, Ljava/util/HashMap;

    .line 771
    .line 772
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 773
    .line 774
    .line 775
    new-instance v7, Ljava/util/HashSet;

    .line 776
    .line 777
    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 778
    .line 779
    .line 780
    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 781
    .line 782
    .line 783
    move-result-object v0

    .line 784
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 785
    .line 786
    .line 787
    move-result-object v9

    .line 788
    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 789
    .line 790
    .line 791
    move-result v0

    .line 792
    if-eqz v0, :cond_2a

    .line 793
    .line 794
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 795
    .line 796
    .line 797
    move-result-object v0

    .line 798
    check-cast v0, Ljava/util/Map$Entry;

    .line 799
    .line 800
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 801
    .line 802
    .line 803
    move-result-object v10

    .line 804
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 805
    .line 806
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 807
    .line 808
    .line 809
    move-result-object v0

    .line 810
    check-cast v0, Ljava/lang/Long;

    .line 811
    .line 812
    if-eqz v0, :cond_29

    .line 813
    .line 814
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 815
    .line 816
    .line 817
    move-result-wide v11

    .line 818
    cmp-long v11, v11, v16

    .line 819
    .line 820
    if-ltz v11, :cond_29

    .line 821
    .line 822
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 823
    .line 824
    .line 825
    move-result-wide v11

    .line 826
    const-string v13, " - ignoring"

    .line 827
    .line 828
    const-wide/16 v14, 0x6

    .line 829
    .line 830
    cmp-long v0, v11, v14

    .line 831
    .line 832
    if-gez v0, :cond_1f

    .line 833
    .line 834
    move-object/from16 v20, v8

    .line 835
    .line 836
    :goto_10
    move-object/from16 p1, v9

    .line 837
    .line 838
    :cond_1e
    :goto_11
    move-object/from16 v8, v21

    .line 839
    .line 840
    goto/16 :goto_17

    .line 841
    .line 842
    :cond_1f
    :try_start_4
    invoke-virtual {v2, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 843
    .line 844
    .line 845
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->v()V

    .line 846
    .line 847
    .line 848
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 849
    .line 850
    .line 851
    iget-wide v14, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 852
    .line 853
    cmp-long v0, v14, v11

    .line 854
    .line 855
    if-nez v0, :cond_20

    .line 856
    .line 857
    sub-long v14, v11, v18

    .line 858
    .line 859
    invoke-virtual {v2, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 860
    .line 861
    .line 862
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 863
    .line 864
    .line 865
    iget-wide v14, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 866
    .line 867
    cmp-long v0, v14, v11

    .line 868
    .line 869
    if-gez v0, :cond_20

    .line 870
    .line 871
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 872
    .line 873
    .line 874
    move-result v0

    .line 875
    if-nez v0, :cond_21

    .line 876
    .line 877
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 878
    .line 879
    .line 880
    :cond_20
    move-object/from16 v20, v8

    .line 881
    .line 882
    goto/16 :goto_14

    .line 883
    .line 884
    :catch_4
    move-exception v0

    .line 885
    move-object/from16 v20, v8

    .line 886
    .line 887
    :goto_12
    move-object/from16 p1, v9

    .line 888
    .line 889
    goto/16 :goto_16

    .line 890
    .line 891
    :cond_21
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 892
    .line 893
    .line 894
    iget-wide v14, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 895
    .line 896
    sub-long v14, v14, v18

    .line 897
    .line 898
    invoke-virtual {v2, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 899
    .line 900
    .line 901
    :goto_13
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 902
    .line 903
    .line 904
    move-result v0

    .line 905
    if-eqz v0, :cond_22

    .line 906
    .line 907
    sub-long v14, v14, v18

    .line 908
    .line 909
    invoke-virtual {v2, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 910
    .line 911
    .line 912
    goto :goto_13

    .line 913
    :cond_22
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 914
    .line 915
    .line 916
    move-result-wide v14

    .line 917
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 918
    .line 919
    .line 920
    move-result v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    .line 921
    move-object/from16 v20, v8

    .line 922
    .line 923
    :try_start_5
    new-instance v8, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 924
    .line 925
    invoke-direct {v8, v14, v15, v0}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 926
    .line 927
    .line 928
    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    check-cast v0, Ljava/lang/Long;

    .line 933
    .line 934
    if-eqz v0, :cond_23

    .line 935
    .line 936
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 937
    .line 938
    .line 939
    move-result-wide v14

    .line 940
    cmp-long v14, v14, v16

    .line 941
    .line 942
    if-lez v14, :cond_23

    .line 943
    .line 944
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 945
    .line 946
    .line 947
    move-result-wide v14

    .line 948
    sub-long v14, v11, v14

    .line 949
    .line 950
    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    .line 951
    .line 952
    .line 953
    move-result-wide v14

    .line 954
    const-wide/16 v22, 0xa

    .line 955
    .line 956
    cmp-long v0, v14, v22

    .line 957
    .line 958
    if-gez v0, :cond_23

    .line 959
    .line 960
    new-instance v0, Ljava/lang/StringBuilder;

    .line 961
    .line 962
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 963
    .line 964
    .line 965
    const-string v14, "Found the object "

    .line 966
    .line 967
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    .line 969
    .line 970
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 971
    .line 972
    .line 973
    const-string v8, " instead of "

    .line 974
    .line 975
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 976
    .line 977
    .line 978
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 979
    .line 980
    .line 981
    const-string v8, " at offset "

    .line 982
    .line 983
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 984
    .line 985
    .line 986
    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 987
    .line 988
    .line 989
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 990
    .line 991
    .line 992
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 993
    .line 994
    .line 995
    move-result-object v0

    .line 996
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    .line 998
    .line 999
    goto/16 :goto_10

    .line 1000
    .line 1001
    :catch_5
    move-exception v0

    .line 1002
    goto :goto_12

    .line 1003
    :cond_23
    invoke-virtual {v2, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 1004
    .line 1005
    .line 1006
    :goto_14
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 1007
    .line 1008
    .line 1009
    move-result-wide v14
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5

    .line 1010
    move-object/from16 p1, v9

    .line 1011
    .line 1012
    :try_start_6
    iget-wide v8, v10, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 1013
    .line 1014
    cmp-long v0, v8, v14

    .line 1015
    .line 1016
    if-eqz v0, :cond_25

    .line 1017
    .line 1018
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1019
    .line 1020
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1021
    .line 1022
    .line 1023
    const-string v8, "found wrong object number. expected ["

    .line 1024
    .line 1025
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1026
    .line 1027
    .line 1028
    iget-wide v8, v10, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 1029
    .line 1030
    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1031
    .line 1032
    .line 1033
    const-string v8, "] found ["

    .line 1034
    .line 1035
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1036
    .line 1037
    .line 1038
    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1039
    .line 1040
    .line 1041
    const-string v8, "]"

    .line 1042
    .line 1043
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1044
    .line 1045
    .line 1046
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1047
    .line 1048
    .line 1049
    move-result-object v0

    .line 1050
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1051
    .line 1052
    .line 1053
    if-nez v24, :cond_24

    .line 1054
    .line 1055
    goto/16 :goto_11

    .line 1056
    .line 1057
    :cond_24
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 1058
    .line 1059
    iget v8, v10, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 1060
    .line 1061
    invoke-direct {v0, v14, v15, v8}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 1062
    .line 1063
    .line 1064
    move-object v8, v0

    .line 1065
    goto :goto_15

    .line 1066
    :catch_6
    move-exception v0

    .line 1067
    goto :goto_16

    .line 1068
    :cond_25
    move-object v8, v10

    .line 1069
    :goto_15
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 1070
    .line 1071
    .line 1072
    move-result v0

    .line 1073
    sget-object v9, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 1074
    .line 1075
    invoke-virtual {v1, v9}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 1076
    .line 1077
    .line 1078
    iget v9, v8, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 1079
    .line 1080
    if-ne v0, v9, :cond_26

    .line 1081
    .line 1082
    goto :goto_17

    .line 1083
    :cond_26
    if-eqz v24, :cond_1e

    .line 1084
    .line 1085
    if-le v0, v9, :cond_1e

    .line 1086
    .line 1087
    new-instance v9, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 1088
    .line 1089
    iget-wide v14, v8, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 1090
    .line 1091
    invoke-direct {v9, v14, v15, v0}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    .line 1092
    .line 1093
    .line 1094
    move-object v8, v9

    .line 1095
    goto :goto_17

    .line 1096
    :goto_16
    new-instance v8, Ljava/lang/StringBuilder;

    .line 1097
    .line 1098
    const-string v9, "No valid object at given location "

    .line 1099
    .line 1100
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1101
    .line 1102
    .line 1103
    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1104
    .line 1105
    .line 1106
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1107
    .line 1108
    .line 1109
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v8

    .line 1113
    invoke-static {v3, v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1114
    .line 1115
    .line 1116
    goto/16 :goto_11

    .line 1117
    .line 1118
    :goto_17
    if-nez v8, :cond_27

    .line 1119
    .line 1120
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1121
    .line 1122
    const-string v2, "Stop checking xref offsets as at least one ("

    .line 1123
    .line 1124
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1125
    .line 1126
    .line 1127
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1128
    .line 1129
    .line 1130
    const-string v2, ") couldn\'t be dereferenced"

    .line 1131
    .line 1132
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1133
    .line 1134
    .line 1135
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1136
    .line 1137
    .line 1138
    move-result-object v0

    .line 1139
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    .line 1141
    .line 1142
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 1143
    .line 1144
    .line 1145
    iget-object v0, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 1146
    .line 1147
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 1148
    .line 1149
    .line 1150
    move-result v0

    .line 1151
    if-nez v0, :cond_2e

    .line 1152
    .line 1153
    const-string v0, "Replaced read xref table with the results of a brute force search"

    .line 1154
    .line 1155
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    .line 1157
    .line 1158
    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    .line 1159
    .line 1160
    .line 1161
    iget-object v0, v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 1162
    .line 1163
    invoke-virtual {v5, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 1164
    .line 1165
    .line 1166
    goto/16 :goto_1c

    .line 1167
    .line 1168
    :cond_27
    if-eq v8, v10, :cond_28

    .line 1169
    .line 1170
    invoke-virtual {v6, v10, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1171
    .line 1172
    .line 1173
    goto :goto_18

    .line 1174
    :cond_28
    invoke-virtual {v7, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1175
    .line 1176
    .line 1177
    goto :goto_18

    .line 1178
    :cond_29
    move-object/from16 v20, v8

    .line 1179
    .line 1180
    move-object/from16 p1, v9

    .line 1181
    .line 1182
    :goto_18
    move-object/from16 v9, p1

    .line 1183
    .line 1184
    move-object/from16 v8, v20

    .line 1185
    .line 1186
    goto/16 :goto_f

    .line 1187
    .line 1188
    :cond_2a
    move-object/from16 v20, v8

    .line 1189
    .line 1190
    new-instance v0, Ljava/util/HashMap;

    .line 1191
    .line 1192
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1193
    .line 1194
    .line 1195
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v2

    .line 1199
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v2

    .line 1203
    :cond_2b
    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1204
    .line 1205
    .line 1206
    move-result v3

    .line 1207
    if-eqz v3, :cond_2c

    .line 1208
    .line 1209
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1210
    .line 1211
    .line 1212
    move-result-object v3

    .line 1213
    check-cast v3, Ljava/util/Map$Entry;

    .line 1214
    .line 1215
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1216
    .line 1217
    .line 1218
    move-result-object v8

    .line 1219
    invoke-virtual {v7, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1220
    .line 1221
    .line 1222
    move-result v8

    .line 1223
    if-nez v8, :cond_2b

    .line 1224
    .line 1225
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1226
    .line 1227
    .line 1228
    move-result-object v8

    .line 1229
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1230
    .line 1231
    .line 1232
    move-result-object v3

    .line 1233
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1234
    .line 1235
    .line 1236
    move-result-object v3

    .line 1237
    invoke-virtual {v0, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1238
    .line 1239
    .line 1240
    goto :goto_19

    .line 1241
    :cond_2c
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 1242
    .line 1243
    .line 1244
    move-result-object v2

    .line 1245
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1246
    .line 1247
    .line 1248
    move-result-object v2

    .line 1249
    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1250
    .line 1251
    .line 1252
    move-result v3

    .line 1253
    if-eqz v3, :cond_2d

    .line 1254
    .line 1255
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1256
    .line 1257
    .line 1258
    move-result-object v3

    .line 1259
    check-cast v3, Ljava/util/Map$Entry;

    .line 1260
    .line 1261
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1262
    .line 1263
    .line 1264
    move-result-object v3

    .line 1265
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1266
    .line 1267
    .line 1268
    goto :goto_1a

    .line 1269
    :cond_2d
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 1270
    .line 1271
    .line 1272
    move-result-object v0

    .line 1273
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1274
    .line 1275
    .line 1276
    move-result-object v0

    .line 1277
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1278
    .line 1279
    .line 1280
    move-result v2

    .line 1281
    if-eqz v2, :cond_2e

    .line 1282
    .line 1283
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v2

    .line 1287
    check-cast v2, Ljava/util/Map$Entry;

    .line 1288
    .line 1289
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1290
    .line 1291
    .line 1292
    move-result-object v3

    .line 1293
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1294
    .line 1295
    .line 1296
    move-result-object v2

    .line 1297
    invoke-virtual {v5, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1298
    .line 1299
    .line 1300
    goto :goto_1b

    .line 1301
    :cond_2e
    :goto_1c
    iget-object v0, v1, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 1302
    .line 1303
    iget-object v1, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 1304
    .line 1305
    if-nez v1, :cond_2f

    .line 1306
    .line 1307
    move-object/from16 v12, v21

    .line 1308
    .line 1309
    goto :goto_1d

    .line 1310
    :cond_2f
    iget-object v12, v1, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 1311
    .line 1312
    :goto_1d
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 1313
    .line 1314
    invoke-virtual {v0, v12}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 1315
    .line 1316
    .line 1317
    return-object v20
.end method

.method public final N(JZ)J
    .locals 11

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 6
    .line 7
    iget-wide v3, v2, Lcom/tom_roush/pdfbox/cos/COSDocument;->q:J

    .line 8
    .line 9
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    iput-wide v0, v2, Lcom/tom_roush/pdfbox/cos/COSDocument;->q:J

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 16
    .line 17
    .line 18
    sget-object v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->G(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 32
    .line 33
    if-eqz p3, :cond_1

    .line 34
    .line 35
    sget-object p3, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;->j:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;

    .line 36
    .line 37
    invoke-virtual {v2, p1, p2, p3}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a(JLcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;)V

    .line 38
    .line 39
    .line 40
    iget-object p1, v2, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 41
    .line 42
    if-nez p1, :cond_0

    .line 43
    .line 44
    const-string p1, "PdfBox-Android"

    .line 45
    .line 46
    const-string p2, "Cannot add trailer because XRef start was not signalled."

    .line 47
    .line 48
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    iput-object v1, p1, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 53
    .line 54
    :cond_1
    :goto_0
    new-instance p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;

    .line 55
    .line 56
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 57
    .line 58
    invoke-direct {p1, v1, p0, v2}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSDocument;Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;)V

    .line 59
    .line 60
    .line 61
    iget-object p0, p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->f:[I

    .line 62
    .line 63
    const/4 p2, 0x0

    .line 64
    aget p3, p0, p2

    .line 65
    .line 66
    const/4 v2, 0x1

    .line 67
    aget v3, p0, v2

    .line 68
    .line 69
    add-int/2addr p3, v3

    .line 70
    const/4 v3, 0x2

    .line 71
    aget v4, p0, v3

    .line 72
    .line 73
    add-int/2addr p3, v4

    .line 74
    new-array p3, p3, [B

    .line 75
    .line 76
    :goto_1
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 77
    .line 78
    invoke-interface {v4}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->a()Z

    .line 79
    .line 80
    .line 81
    move-result v5

    .line 82
    if-nez v5, :cond_6

    .line 83
    .line 84
    iget-object v5, p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->g:Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;

    .line 85
    .line 86
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;->hasNext()Z

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    if-eqz v5, :cond_6

    .line 91
    .line 92
    invoke-interface {v4, p3}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read([B)I

    .line 93
    .line 94
    .line 95
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->g:Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;

    .line 96
    .line 97
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;->next()Ljava/lang/Long;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 102
    .line 103
    .line 104
    move-result-wide v4

    .line 105
    aget v6, p0, p2

    .line 106
    .line 107
    if-nez v6, :cond_2

    .line 108
    .line 109
    move v6, v2

    .line 110
    goto :goto_2

    .line 111
    :cond_2
    invoke-static {p3, p2, v6}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->x([BII)J

    .line 112
    .line 113
    .line 114
    move-result-wide v6

    .line 115
    long-to-int v6, v6

    .line 116
    :goto_2
    if-nez v6, :cond_3

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_3
    aget v7, p0, p2

    .line 120
    .line 121
    aget v8, p0, v2

    .line 122
    .line 123
    invoke-static {p3, v7, v8}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->x([BII)J

    .line 124
    .line 125
    .line 126
    move-result-wide v7

    .line 127
    if-ne v6, v2, :cond_4

    .line 128
    .line 129
    aget v9, p0, p2

    .line 130
    .line 131
    aget v10, p0, v2

    .line 132
    .line 133
    add-int/2addr v9, v10

    .line 134
    aget v10, p0, v3

    .line 135
    .line 136
    invoke-static {p3, v9, v10}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->x([BII)J

    .line 137
    .line 138
    .line 139
    move-result-wide v9

    .line 140
    long-to-int v9, v9

    .line 141
    goto :goto_3

    .line 142
    :cond_4
    move v9, p2

    .line 143
    :goto_3
    new-instance v10, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 144
    .line 145
    invoke-direct {v10, v4, v5, v9}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 146
    .line 147
    .line 148
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->e:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 149
    .line 150
    if-ne v6, v2, :cond_5

    .line 151
    .line 152
    invoke-virtual {v4, v10, v7, v8}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)V

    .line 153
    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_5
    neg-long v5, v7

    .line 157
    invoke-virtual {v4, v10, v5, v6}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)V

    .line 158
    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_6
    if-eqz v4, :cond_7

    .line 162
    .line 163
    invoke-interface {v4}, Ljava/io/Closeable;->close()V

    .line 164
    .line 165
    .line 166
    :cond_7
    const/4 p0, 0x0

    .line 167
    iput-object p0, p1, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 168
    .line 169
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSStream;->close()V

    .line 170
    .line 171
    .line 172
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->W3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 173
    .line 174
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->N(Lcom/tom_roush/pdfbox/cos/COSName;)J

    .line 175
    .line 176
    .line 177
    move-result-wide p0

    .line 178
    return-wide p0
.end method

.method public final O()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->h:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->r:Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 9
    .line 10
    iget-object v1, v1, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 11
    .line 12
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->w1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    if-eqz v1, :cond_3

    .line 19
    .line 20
    instance-of v3, v1, Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 21
    .line 22
    if-eqz v3, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    instance-of v3, v1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 26
    .line 27
    if-eqz v3, :cond_2

    .line 28
    .line 29
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 30
    .line 31
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->I(Lcom/tom_roush/pdfbox/cos/COSObject;)V

    .line 32
    .line 33
    .line 34
    :cond_2
    :try_start_0
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

    .line 35
    .line 36
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 37
    .line 38
    iget-object v3, v3, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 39
    .line 40
    invoke-virtual {v3, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-direct {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 45
    .line 46
    .line 47
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->r:Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

    .line 48
    .line 49
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardDecryptionMaterial;

    .line 50
    .line 51
    invoke-direct {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardDecryptionMaterial;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->e()Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 59
    .line 60
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->r:Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;

    .line 61
    .line 62
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 63
    .line 64
    iget-object v3, v3, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 65
    .line 66
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->k2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 67
    .line 68
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    invoke-virtual {v0, v1, v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->h(Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/encryption/DecryptionMaterial;)V

    .line 73
    .line 74
    .line 75
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;

    .line 76
    .line 77
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 78
    .line 79
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    .line 81
    return-void

    .line 82
    :catchall_0
    move-exception p0

    .line 83
    throw p0

    .line 84
    :catch_0
    move-exception p0

    .line 85
    new-instance v0, Ljava/io/IOException;

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string v3, "Error ("

    .line 98
    .line 99
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    const-string v1, ") while creating security handler for decryption"

    .line 106
    .line 107
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 115
    .line 116
    .line 117
    throw v0

    .line 118
    :catch_1
    move-exception p0

    .line 119
    throw p0

    .line 120
    :cond_3
    :goto_0
    return-void
.end method

.method public final P(Ljava/io/OutputStream;)V
    .locals 13

    .line 1
    const/4 v0, 0x0

    .line 2
    sget-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->z:[B

    .line 3
    .line 4
    move v2, v0

    .line 5
    move-object v3, v1

    .line 6
    :goto_0
    rsub-int v4, v2, 0x800

    .line 7
    .line 8
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 9
    .line 10
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->e:[B

    .line 11
    .line 12
    invoke-virtual {v5, v6, v2, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    if-lez v4, :cond_a

    .line 17
    .line 18
    add-int/2addr v4, v2

    .line 19
    add-int/lit8 v7, v4, -0x5

    .line 20
    .line 21
    move-object v8, v3

    .line 22
    move v3, v2

    .line 23
    :goto_1
    if-ge v2, v4, :cond_7

    .line 24
    .line 25
    add-int/lit8 v9, v2, 0x5

    .line 26
    .line 27
    const/4 v10, 0x1

    .line 28
    if-nez v3, :cond_1

    .line 29
    .line 30
    if-ge v9, v7, :cond_1

    .line 31
    .line 32
    aget-byte v11, v6, v9

    .line 33
    .line 34
    const/16 v12, 0x74

    .line 35
    .line 36
    if-gt v11, v12, :cond_0

    .line 37
    .line 38
    const/16 v12, 0x61

    .line 39
    .line 40
    if-ge v11, v12, :cond_1

    .line 41
    .line 42
    :cond_0
    move v2, v9

    .line 43
    goto :goto_3

    .line 44
    :cond_1
    aget-byte v9, v6, v2

    .line 45
    .line 46
    aget-byte v11, v8, v3

    .line 47
    .line 48
    if-ne v9, v11, :cond_2

    .line 49
    .line 50
    add-int/lit8 v3, v3, 0x1

    .line 51
    .line 52
    array-length v9, v8

    .line 53
    if-ne v3, v9, :cond_6

    .line 54
    .line 55
    add-int/lit8 v2, v2, 0x1

    .line 56
    .line 57
    goto :goto_4

    .line 58
    :cond_2
    const/4 v8, 0x3

    .line 59
    if-ne v3, v8, :cond_3

    .line 60
    .line 61
    sget-object v8, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->A:[B

    .line 62
    .line 63
    aget-byte v11, v8, v3

    .line 64
    .line 65
    if-ne v9, v11, :cond_3

    .line 66
    .line 67
    add-int/lit8 v3, v3, 0x1

    .line 68
    .line 69
    goto :goto_3

    .line 70
    :cond_3
    const/16 v8, 0x65

    .line 71
    .line 72
    if-ne v9, v8, :cond_4

    .line 73
    .line 74
    move v3, v10

    .line 75
    goto :goto_2

    .line 76
    :cond_4
    const/16 v8, 0x6e

    .line 77
    .line 78
    if-ne v9, v8, :cond_5

    .line 79
    .line 80
    const/4 v8, 0x7

    .line 81
    if-ne v3, v8, :cond_5

    .line 82
    .line 83
    const/4 v3, 0x2

    .line 84
    goto :goto_2

    .line 85
    :cond_5
    move v3, v0

    .line 86
    :goto_2
    move-object v8, v1

    .line 87
    :cond_6
    :goto_3
    add-int/2addr v2, v10

    .line 88
    goto :goto_1

    .line 89
    :cond_7
    :goto_4
    sub-int/2addr v2, v3

    .line 90
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    if-lez v2, :cond_8

    .line 95
    .line 96
    invoke-virtual {p1, v6, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 97
    .line 98
    .line 99
    :cond_8
    array-length v7, v8

    .line 100
    if-ne v3, v7, :cond_9

    .line 101
    .line 102
    sub-int/2addr v4, v2

    .line 103
    invoke-virtual {v5, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 104
    .line 105
    .line 106
    goto :goto_5

    .line 107
    :cond_9
    invoke-static {v8, v0, v6, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    .line 109
    .line 110
    move v2, v3

    .line 111
    move-object v3, v8

    .line 112
    goto :goto_0

    .line 113
    :cond_a
    :goto_5
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public final Q(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSNumber;)V
    .locals 6

    .line 1
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->B()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :goto_0
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long p2, v0, v2

    .line 8
    .line 9
    if-lez p2, :cond_2

    .line 10
    .line 11
    const-wide/16 v2, 0x2000

    .line 12
    .line 13
    cmp-long p2, v0, v2

    .line 14
    .line 15
    if-lez p2, :cond_0

    .line 16
    .line 17
    const/16 p2, 0x2000

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    long-to-int p2, v0

    .line 21
    :goto_1
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 22
    .line 23
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->v:[B

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    invoke-virtual {v2, v3, v4, p2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    if-lez v5, :cond_1

    .line 31
    .line 32
    invoke-virtual {p1, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 33
    .line 34
    .line 35
    int-to-long v2, v5

    .line 36
    sub-long/2addr v0, v2

    .line 37
    goto :goto_0

    .line 38
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string p1, "read error at offset "

    .line 41
    .line 42
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 46
    .line 47
    .line 48
    iget-wide v0, v2, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 49
    .line 50
    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p1, ": expected "

    .line 54
    .line 55
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string p1, " bytes, but read() returns "

    .line 62
    .line 63
    invoke-static {p0, p1, v5}, Lyh;->l(Ljava/lang/StringBuilder;Ljava/lang/String;I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    :cond_2
    return-void
.end method

.method public final R(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/cos/COSDictionary;
    .locals 6

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 2
    .line 3
    iget-wide v1, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 4
    .line 5
    iget p1, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 6
    .line 7
    invoke-direct {v0, v1, v2, p1}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ljava/lang/Long;

    .line 17
    .line 18
    if-eqz p1, :cond_0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 21
    .line 22
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 23
    .line 24
    .line 25
    iget-wide v2, v1, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 28
    .line 29
    .line 30
    move-result-wide v4

    .line 31
    invoke-virtual {p0, v0, v4, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->S(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 36
    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_0
    const/4 p0, 0x0

    .line 40
    return-object p0
.end method

.method public final S(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)Lcom/tom_roush/pdfbox/cos/COSDictionary;
    .locals 2

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p2, v0

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-gez v0, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iget-object v0, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    neg-long p2, p2

    .line 19
    long-to-int p2, p2

    .line 20
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->L(I)V

    .line 21
    .line 22
    .line 23
    :cond_0
    iget-object p0, p1, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 24
    .line 25
    instance-of p1, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 26
    .line 27
    if-eqz p1, :cond_2

    .line 28
    .line 29
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 30
    .line 31
    return-object p0

    .line 32
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 33
    .line 34
    invoke-virtual {v0, p2, p3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 41
    .line 42
    .line 43
    sget-object p2, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 44
    .line 45
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    const/16 p3, 0x3c

    .line 53
    .line 54
    if-eq p2, p3, :cond_3

    .line 55
    .line 56
    :cond_2
    return-object v1

    .line 57
    :cond_3
    :try_start_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 58
    .line 59
    .line 60
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    return-object p0

    .line 62
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string p2, "Skipped object "

    .line 65
    .line 66
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string p1, ", either it\'s corrupt or not a dictionary"

    .line 73
    .line 74
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "PdfBox-Android"

    .line 82
    .line 83
    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    return-object v1
.end method

.method public final T(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/4 v1, 0x0

    .line 12
    move-object v2, v1

    .line 13
    move-object v3, v2

    .line 14
    move-object v4, v3

    .line 15
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v5

    .line 19
    if-eqz v5, :cond_3

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    check-cast v5, Ljava/util/Map$Entry;

    .line 26
    .line 27
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 32
    .line 33
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v7

    .line 37
    check-cast v7, Ljava/lang/Long;

    .line 38
    .line 39
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 40
    .line 41
    .line 42
    move-result-wide v7

    .line 43
    invoke-virtual {p0, v6, v7, v8}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->S(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 44
    .line 45
    .line 46
    move-result-object v6

    .line 47
    if-nez v6, :cond_1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->n0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 53
    .line 54
    invoke-virtual {v6, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    invoke-virtual {v7, v8}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v7

    .line 62
    if-eqz v7, :cond_2

    .line 63
    .line 64
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 65
    .line 66
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v7

    .line 70
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 71
    .line 72
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v7

    .line 80
    check-cast v7, Ljava/lang/Long;

    .line 81
    .line 82
    invoke-static {v6, v7, v1, v3}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->B(Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    if-ne v1, v6, :cond_0

    .line 87
    .line 88
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    check-cast v3, Ljava/lang/Long;

    .line 93
    .line 94
    goto :goto_0

    .line 95
    :cond_2
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->D(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z

    .line 96
    .line 97
    .line 98
    move-result v6

    .line 99
    if-eqz v6, :cond_0

    .line 100
    .line 101
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 102
    .line 103
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v7

    .line 107
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 108
    .line 109
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    check-cast v7, Ljava/lang/Long;

    .line 118
    .line 119
    invoke-static {v6, v7, v2, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->B(Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;Lcom/tom_roush/pdfbox/cos/COSObject;Ljava/lang/Long;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    if-ne v2, v6, :cond_0

    .line 124
    .line 125
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    check-cast v4, Ljava/lang/Long;

    .line 130
    .line 131
    goto :goto_0

    .line 132
    :cond_3
    if-eqz v1, :cond_4

    .line 133
    .line 134
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 135
    .line 136
    invoke-virtual {p1, p0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 137
    .line 138
    .line 139
    :cond_4
    if-eqz v2, :cond_5

    .line 140
    .line 141
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->u2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 142
    .line 143
    invoke-virtual {p1, p0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 144
    .line 145
    .line 146
    :cond_5
    if-eqz v1, :cond_6

    .line 147
    .line 148
    const/4 p0, 0x1

    .line 149
    return p0

    .line 150
    :cond_6
    const/4 p0, 0x0

    .line 151
    return p0
.end method

.method public final x()V
    .locals 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, " 0 at offset "

    .line 4
    .line 5
    const-string v2, "Skipped corrupt stream: ("

    .line 6
    .line 7
    new-instance v3, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 10
    .line 11
    .line 12
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 13
    .line 14
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 15
    .line 16
    .line 17
    iget-wide v5, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 18
    .line 19
    const-wide/16 v7, 0x6

    .line 20
    .line 21
    invoke-virtual {v4, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 22
    .line 23
    .line 24
    const-string v9, " obj"

    .line 25
    .line 26
    invoke-virtual {v9}, Ljava/lang/String;->toCharArray()[C

    .line 27
    .line 28
    .line 29
    move-result-object v9

    .line 30
    :goto_0
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 31
    .line 32
    .line 33
    move-result v10

    .line 34
    const-string v13, "PdfBox-Android"

    .line 35
    .line 36
    if-nez v10, :cond_7

    .line 37
    .line 38
    sget-object v10, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E:[C

    .line 39
    .line 40
    invoke-virtual {v0, v10}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 41
    .line 42
    .line 43
    move-result v10

    .line 44
    if-eqz v10, :cond_6

    .line 45
    .line 46
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 47
    .line 48
    .line 49
    move-wide v15, v7

    .line 50
    iget-wide v7, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 51
    .line 52
    const-wide/16 v17, -0x1

    .line 53
    .line 54
    const/4 v10, 0x1

    .line 55
    const/16 v20, 0x0

    .line 56
    .line 57
    const-wide/16 v21, 0x0

    .line 58
    .line 59
    :goto_1
    const/16 v11, 0x28

    .line 60
    .line 61
    if-ge v10, v11, :cond_5

    .line 62
    .line 63
    if-nez v20, :cond_5

    .line 64
    .line 65
    mul-int/lit8 v11, v10, 0xa

    .line 66
    .line 67
    int-to-long v11, v11

    .line 68
    sub-long v11, v7, v11

    .line 69
    .line 70
    cmp-long v23, v11, v21

    .line 71
    .line 72
    if-lez v23, :cond_4

    .line 73
    .line 74
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 75
    .line 76
    .line 77
    move-wide/from16 v23, v15

    .line 78
    .line 79
    const/4 v15, 0x0

    .line 80
    :goto_2
    const/16 v14, 0xa

    .line 81
    .line 82
    if-ge v15, v14, :cond_3

    .line 83
    .line 84
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 85
    .line 86
    .line 87
    move-result v14

    .line 88
    const-wide/16 v25, 0x1

    .line 89
    .line 90
    if-eqz v14, :cond_2

    .line 91
    .line 92
    sub-long v14, v11, v25

    .line 93
    .line 94
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 98
    .line 99
    .line 100
    move-result v14

    .line 101
    invoke-static {v14}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 102
    .line 103
    .line 104
    move-result v14

    .line 105
    if-eqz v14, :cond_1

    .line 106
    .line 107
    const-wide/16 v14, 0x2

    .line 108
    .line 109
    sub-long v14, v11, v14

    .line 110
    .line 111
    invoke-virtual {v4, v14, v15}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 112
    .line 113
    .line 114
    iget-object v14, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 115
    .line 116
    invoke-interface {v14}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 117
    .line 118
    .line 119
    move-result v14

    .line 120
    const/16 v15, 0x20

    .line 121
    .line 122
    if-ne v15, v14, :cond_1

    .line 123
    .line 124
    const-wide/16 v14, 0x3

    .line 125
    .line 126
    sub-long/2addr v11, v14

    .line 127
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 128
    .line 129
    .line 130
    const/4 v14, 0x0

    .line 131
    :goto_3
    cmp-long v15, v11, v23

    .line 132
    .line 133
    if-lez v15, :cond_0

    .line 134
    .line 135
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 136
    .line 137
    .line 138
    move-result v15

    .line 139
    if-eqz v15, :cond_0

    .line 140
    .line 141
    sub-long v11, v11, v25

    .line 142
    .line 143
    invoke-virtual {v4, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 144
    .line 145
    .line 146
    add-int/lit8 v14, v14, 0x1

    .line 147
    .line 148
    goto :goto_3

    .line 149
    :cond_0
    if-lez v14, :cond_1

    .line 150
    .line 151
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 152
    .line 153
    .line 154
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 155
    .line 156
    .line 157
    iget-wide v11, v4, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 158
    .line 159
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 160
    .line 161
    .line 162
    move-result-wide v14

    .line 163
    move-wide/from16 v27, v7

    .line 164
    .line 165
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 166
    .line 167
    .line 168
    move-result v7

    .line 169
    new-instance v8, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 170
    .line 171
    invoke-direct {v8, v14, v15, v7}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 172
    .line 173
    .line 174
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 175
    .line 176
    .line 177
    move-result-object v7

    .line 178
    invoke-virtual {v3, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_1
    move-wide/from16 v27, v7

    .line 183
    .line 184
    move-wide/from16 v11, v17

    .line 185
    .line 186
    :goto_4
    new-instance v7, Ljava/lang/StringBuilder;

    .line 187
    .line 188
    const-string v8, "Dictionary start for object stream -> "

    .line 189
    .line 190
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    invoke-static {v13, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .line 202
    .line 203
    move-wide/from16 v17, v11

    .line 204
    .line 205
    const/16 v20, 0x1

    .line 206
    .line 207
    goto :goto_6

    .line 208
    :cond_2
    move-wide/from16 v27, v7

    .line 209
    .line 210
    add-long v11, v11, v25

    .line 211
    .line 212
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 213
    .line 214
    .line 215
    add-int/lit8 v15, v15, 0x1

    .line 216
    .line 217
    goto/16 :goto_2

    .line 218
    .line 219
    :cond_3
    :goto_5
    move-wide/from16 v27, v7

    .line 220
    .line 221
    goto :goto_6

    .line 222
    :cond_4
    move-wide/from16 v23, v15

    .line 223
    .line 224
    goto :goto_5

    .line 225
    :goto_6
    add-int/lit8 v10, v10, 0x1

    .line 226
    .line 227
    move-wide/from16 v15, v23

    .line 228
    .line 229
    move-wide/from16 v7, v27

    .line 230
    .line 231
    goto/16 :goto_1

    .line 232
    .line 233
    :cond_5
    move-wide/from16 v27, v7

    .line 234
    .line 235
    move-wide/from16 v23, v15

    .line 236
    .line 237
    const-wide/16 v7, 0x7

    .line 238
    .line 239
    add-long v7, v27, v7

    .line 240
    .line 241
    invoke-virtual {v4, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 242
    .line 243
    .line 244
    goto :goto_7

    .line 245
    :cond_6
    move-wide/from16 v23, v7

    .line 246
    .line 247
    :goto_7
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 248
    .line 249
    .line 250
    move-wide/from16 v7, v23

    .line 251
    .line 252
    goto/16 :goto_0

    .line 253
    .line 254
    :cond_7
    const-wide/16 v21, 0x0

    .line 255
    .line 256
    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 257
    .line 258
    .line 259
    move-result-object v7

    .line 260
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 261
    .line 262
    .line 263
    move-result-object v7

    .line 264
    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 265
    .line 266
    .line 267
    move-result v8

    .line 268
    if-eqz v8, :cond_16

    .line 269
    .line 270
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v8

    .line 274
    check-cast v8, Ljava/lang/Long;

    .line 275
    .line 276
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 277
    .line 278
    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object v10

    .line 282
    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v9

    .line 286
    check-cast v9, Ljava/lang/Long;

    .line 287
    .line 288
    if-nez v9, :cond_8

    .line 289
    .line 290
    new-instance v9, Ljava/lang/StringBuilder;

    .line 291
    .line 292
    const-string v10, "Skipped incomplete object stream:"

    .line 293
    .line 294
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v10

    .line 301
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    const-string v10, " at "

    .line 305
    .line 306
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v8

    .line 316
    invoke-static {v13, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    .line 318
    .line 319
    goto :goto_8

    .line 320
    :cond_8
    invoke-virtual {v8, v9}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    .line 321
    .line 322
    .line 323
    move-result v9

    .line 324
    if-eqz v9, :cond_15

    .line 325
    .line 326
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 327
    .line 328
    .line 329
    move-result-wide v9

    .line 330
    invoke-virtual {v4, v9, v10}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 334
    .line 335
    .line 336
    move-result-wide v25

    .line 337
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I

    .line 338
    .line 339
    .line 340
    move-result v9

    .line 341
    sget-object v10, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 342
    .line 343
    invoke-virtual {v0, v10}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 344
    .line 345
    .line 346
    const/4 v10, 0x0

    .line 347
    :try_start_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 348
    .line 349
    .line 350
    move-result-object v11

    .line 351
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->E1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 352
    .line 353
    const/4 v14, -0x1

    .line 354
    invoke-virtual {v11, v12, v10, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 355
    .line 356
    .line 357
    move-result v12

    .line 358
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->l3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 359
    .line 360
    invoke-virtual {v11, v15, v10, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 361
    .line 362
    .line 363
    move-result v15

    .line 364
    if-eq v12, v14, :cond_9

    .line 365
    .line 366
    if-ne v15, v14, :cond_b

    .line 367
    .line 368
    :cond_9
    move-object/from16 v18, v3

    .line 369
    .line 370
    :cond_a
    :goto_9
    move-object/from16 v16, v4

    .line 371
    .line 372
    move-wide/from16 v25, v5

    .line 373
    .line 374
    move-object/from16 v19, v7

    .line 375
    .line 376
    const/4 v15, 0x0

    .line 377
    goto/16 :goto_10

    .line 378
    .line 379
    :cond_b
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->G(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 380
    .line 381
    .line 382
    move-result-object v24
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 383
    :try_start_1
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->s:Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 384
    .line 385
    if-eqz v11, :cond_c

    .line 386
    .line 387
    move-object/from16 v23, v11

    .line 388
    .line 389
    int-to-long v10, v9

    .line 390
    move-wide/from16 v27, v10

    .line 391
    .line 392
    :try_start_2
    invoke-virtual/range {v23 .. v28}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c(Lcom/tom_roush/pdfbox/cos/COSStream;JJ)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 393
    .line 394
    .line 395
    move-object/from16 v11, v24

    .line 396
    .line 397
    move-wide/from16 v9, v25

    .line 398
    .line 399
    goto :goto_b

    .line 400
    :catchall_0
    move-exception v0

    .line 401
    move-object/from16 v11, v24

    .line 402
    .line 403
    :goto_a
    move-object v10, v11

    .line 404
    goto/16 :goto_12

    .line 405
    .line 406
    :catch_0
    move-object/from16 v11, v24

    .line 407
    .line 408
    move-wide/from16 v9, v25

    .line 409
    .line 410
    :catch_1
    move-object/from16 v18, v3

    .line 411
    .line 412
    :catch_2
    move-object/from16 v16, v4

    .line 413
    .line 414
    move-wide/from16 v25, v5

    .line 415
    .line 416
    move-object/from16 v19, v7

    .line 417
    .line 418
    const/4 v15, 0x0

    .line 419
    goto/16 :goto_11

    .line 420
    .line 421
    :cond_c
    move-object/from16 v11, v24

    .line 422
    .line 423
    move-wide/from16 v9, v25

    .line 424
    .line 425
    :goto_b
    :try_start_3
    new-instance v14, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;

    .line 426
    .line 427
    iget-object v12, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 428
    .line 429
    invoke-direct {v14, v11, v12}, Lcom/tom_roush/pdfbox/pdfparser/PDFObjectStreamParser;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSDocument;)V

    .line 430
    .line 431
    .line 432
    new-instance v12, Ljava/util/ArrayList;

    .line 433
    .line 434
    invoke-direct {v12, v15}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 435
    .line 436
    .line 437
    move-object/from16 v18, v3

    .line 438
    .line 439
    const/4 v3, 0x0

    .line 440
    :goto_c
    if-ge v3, v15, :cond_d

    .line 441
    .line 442
    :try_start_4
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 443
    .line 444
    .line 445
    move-result-wide v19

    .line 446
    move/from16 v23, v3

    .line 447
    .line 448
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 449
    .line 450
    .line 451
    move-result-object v3

    .line 452
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 453
    .line 454
    .line 455
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->q()J
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 456
    .line 457
    .line 458
    add-int/lit8 v3, v23, 0x1

    .line 459
    .line 460
    goto :goto_c

    .line 461
    :catchall_1
    move-exception v0

    .line 462
    goto :goto_a

    .line 463
    :cond_d
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/cos/COSStream;->close()V

    .line 464
    .line 465
    .line 466
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 467
    .line 468
    .line 469
    move-result v3

    .line 470
    if-ge v3, v15, :cond_e

    .line 471
    .line 472
    new-instance v3, Ljava/lang/StringBuilder;

    .line 473
    .line 474
    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 475
    .line 476
    .line 477
    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 478
    .line 479
    .line 480
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    .line 482
    .line 483
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 484
    .line 485
    .line 486
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v3

    .line 490
    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    .line 492
    .line 493
    move-object/from16 v3, v18

    .line 494
    .line 495
    goto/16 :goto_8

    .line 496
    .line 497
    :cond_e
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 498
    .line 499
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 500
    .line 501
    if-nez v3, :cond_f

    .line 502
    .line 503
    const/4 v3, 0x0

    .line 504
    goto :goto_d

    .line 505
    :cond_f
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 506
    .line 507
    :goto_d
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 508
    .line 509
    .line 510
    move-result v11

    .line 511
    const/4 v14, 0x0

    .line 512
    :goto_e
    if-ge v14, v11, :cond_a

    .line 513
    .line 514
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    move-result-object v15

    .line 518
    add-int/lit8 v14, v14, 0x1

    .line 519
    .line 520
    check-cast v15, Ljava/lang/Long;

    .line 521
    .line 522
    move-object/from16 v19, v7

    .line 523
    .line 524
    new-instance v7, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 525
    .line 526
    move/from16 v17, v11

    .line 527
    .line 528
    move-object/from16 v20, v12

    .line 529
    .line 530
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    .line 531
    .line 532
    .line 533
    move-result-wide v11

    .line 534
    const/4 v15, 0x0

    .line 535
    invoke-direct {v7, v11, v12, v15}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 536
    .line 537
    .line 538
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 539
    .line 540
    invoke-virtual {v11, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    .line 542
    .line 543
    move-result-object v11

    .line 544
    check-cast v11, Ljava/lang/Long;

    .line 545
    .line 546
    if-eqz v11, :cond_10

    .line 547
    .line 548
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    .line 549
    .line 550
    .line 551
    move-result-wide v23

    .line 552
    cmp-long v12, v23, v21

    .line 553
    .line 554
    if-gez v12, :cond_10

    .line 555
    .line 556
    new-instance v12, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 557
    .line 558
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    .line 559
    .line 560
    .line 561
    move-result-wide v23

    .line 562
    move-object/from16 v16, v4

    .line 563
    .line 564
    move-wide/from16 v25, v5

    .line 565
    .line 566
    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->abs(J)J

    .line 567
    .line 568
    .line 569
    move-result-wide v4

    .line 570
    invoke-direct {v12, v4, v5, v15}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 571
    .line 572
    .line 573
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 574
    .line 575
    invoke-virtual {v4, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    .line 577
    .line 578
    move-result-object v4

    .line 579
    move-object v11, v4

    .line 580
    check-cast v11, Ljava/lang/Long;

    .line 581
    .line 582
    goto :goto_f

    .line 583
    :cond_10
    move-object/from16 v16, v4

    .line 584
    .line 585
    move-wide/from16 v25, v5

    .line 586
    .line 587
    :goto_f
    if-eqz v11, :cond_11

    .line 588
    .line 589
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 590
    .line 591
    .line 592
    move-result-wide v4

    .line 593
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    .line 594
    .line 595
    .line 596
    move-result-wide v11

    .line 597
    cmp-long v4, v4, v11

    .line 598
    .line 599
    if-lez v4, :cond_12

    .line 600
    .line 601
    :cond_11
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 602
    .line 603
    neg-long v5, v9

    .line 604
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 605
    .line 606
    .line 607
    move-result-object v11

    .line 608
    invoke-virtual {v4, v7, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    .line 610
    .line 611
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 612
    .line 613
    .line 614
    move-result-object v4

    .line 615
    invoke-virtual {v3, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    .line 617
    .line 618
    :cond_12
    move-object/from16 v4, v16

    .line 619
    .line 620
    move/from16 v11, v17

    .line 621
    .line 622
    move-object/from16 v7, v19

    .line 623
    .line 624
    move-object/from16 v12, v20

    .line 625
    .line 626
    move-wide/from16 v5, v25

    .line 627
    .line 628
    goto :goto_e

    .line 629
    :catch_3
    move-object/from16 v18, v3

    .line 630
    .line 631
    move-object/from16 v16, v4

    .line 632
    .line 633
    move-object/from16 v19, v7

    .line 634
    .line 635
    move-object/from16 v11, v24

    .line 636
    .line 637
    move-wide/from16 v9, v25

    .line 638
    .line 639
    const/4 v15, 0x0

    .line 640
    move-wide/from16 v25, v5

    .line 641
    .line 642
    goto :goto_11

    .line 643
    :catchall_2
    move-exception v0

    .line 644
    const/4 v10, 0x0

    .line 645
    goto :goto_12

    .line 646
    :catch_4
    move-object/from16 v18, v3

    .line 647
    .line 648
    move-object/from16 v16, v4

    .line 649
    .line 650
    move-object/from16 v19, v7

    .line 651
    .line 652
    move-wide/from16 v9, v25

    .line 653
    .line 654
    const/4 v15, 0x0

    .line 655
    move-wide/from16 v25, v5

    .line 656
    .line 657
    const/4 v11, 0x0

    .line 658
    goto :goto_11

    .line 659
    :cond_13
    :goto_10
    move-object/from16 v4, v16

    .line 660
    .line 661
    move-object/from16 v3, v18

    .line 662
    .line 663
    move-object/from16 v7, v19

    .line 664
    .line 665
    move-wide/from16 v5, v25

    .line 666
    .line 667
    goto/16 :goto_8

    .line 668
    .line 669
    :goto_11
    :try_start_5
    new-instance v3, Ljava/lang/StringBuilder;

    .line 670
    .line 671
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 672
    .line 673
    .line 674
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 675
    .line 676
    .line 677
    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 678
    .line 679
    .line 680
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 681
    .line 682
    .line 683
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 684
    .line 685
    .line 686
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 687
    .line 688
    .line 689
    move-result-object v3

    .line 690
    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 691
    .line 692
    .line 693
    if-eqz v11, :cond_13

    .line 694
    .line 695
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/cos/COSStream;->close()V

    .line 696
    .line 697
    .line 698
    goto :goto_10

    .line 699
    :goto_12
    if-eqz v10, :cond_14

    .line 700
    .line 701
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/cos/COSStream;->close()V

    .line 702
    .line 703
    .line 704
    :cond_14
    throw v0

    .line 705
    :cond_15
    move-object/from16 v18, v3

    .line 706
    .line 707
    goto/16 :goto_9

    .line 708
    .line 709
    :cond_16
    move-wide/from16 v29, v5

    .line 710
    .line 711
    move-object v5, v4

    .line 712
    move-wide/from16 v3, v29

    .line 713
    .line 714
    invoke-virtual {v5, v3, v4}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 715
    .line 716
    .line 717
    return-void
.end method

.method public final y()V
    .locals 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 4
    .line 5
    if-nez v1, :cond_10

    .line 6
    .line 7
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 8
    .line 9
    const-wide v2, 0x7fffffffffffffffL

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    const-wide/16 v4, 0x6

    .line 15
    .line 16
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 17
    .line 18
    if-nez v1, :cond_2

    .line 19
    .line 20
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 21
    .line 22
    .line 23
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 24
    .line 25
    invoke-virtual {v6, v4, v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 26
    .line 27
    .line 28
    :goto_0
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-nez v1, :cond_1

    .line 33
    .line 34
    sget-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->B:[C

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_0

    .line 41
    .line 42
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 43
    .line 44
    .line 45
    iget-wide v9, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 46
    .line 47
    const-wide/16 v11, 0x5

    .line 48
    .line 49
    add-long/2addr v11, v9

    .line 50
    invoke-virtual {v6, v11, v12}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 51
    .line 52
    .line 53
    :try_start_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 54
    .line 55
    .line 56
    sget-object v1, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->w:[C

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-nez v1, :cond_0

    .line 63
    .line 64
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->o()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    .line 69
    .line 70
    goto :goto_1

    .line 71
    :catch_0
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 76
    .line 77
    :cond_0
    :goto_1
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    invoke-virtual {v6, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 82
    .line 83
    .line 84
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 85
    .line 86
    if-nez v1, :cond_2

    .line 87
    .line 88
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 93
    .line 94
    :cond_2
    new-instance v1, Ljava/util/HashMap;

    .line 95
    .line 96
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 97
    .line 98
    .line 99
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 100
    .line 101
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 102
    .line 103
    .line 104
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 105
    .line 106
    const-string v1, "ndo"

    .line 107
    .line 108
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    const-string v9, "bj"

    .line 113
    .line 114
    invoke-virtual {v9}, Ljava/lang/String;->toCharArray()[C

    .line 115
    .line 116
    .line 117
    move-result-object v9

    .line 118
    const-wide/high16 v10, -0x8000000000000000L

    .line 119
    .line 120
    const/high16 v13, -0x80000000

    .line 121
    .line 122
    move-wide/from16 v16, v2

    .line 123
    .line 124
    move-wide v2, v4

    .line 125
    move v15, v13

    .line 126
    const/16 v18, 0x0

    .line 127
    .line 128
    move-wide v13, v10

    .line 129
    :goto_2
    invoke-virtual {v6, v2, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 130
    .line 131
    .line 132
    move-wide/from16 v19, v4

    .line 133
    .line 134
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    const-wide/16 v21, 0x1

    .line 139
    .line 140
    add-long v23, v2, v21

    .line 141
    .line 142
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 143
    .line 144
    .line 145
    move-result v5

    .line 146
    const-wide/16 v25, 0x0

    .line 147
    .line 148
    const/16 v27, 0x1

    .line 149
    .line 150
    if-eqz v5, :cond_8

    .line 151
    .line 152
    sget-object v5, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C:[C

    .line 153
    .line 154
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 155
    .line 156
    .line 157
    move-result v5

    .line 158
    if-eqz v5, :cond_8

    .line 159
    .line 160
    const-wide/16 v4, -0x1

    .line 161
    .line 162
    add-long/2addr v4, v2

    .line 163
    invoke-virtual {v6, v4, v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 167
    .line 168
    .line 169
    move-result v4

    .line 170
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    if-eqz v5, :cond_6

    .line 175
    .line 176
    add-int/lit8 v4, v4, -0x30

    .line 177
    .line 178
    const-wide/16 v28, -0x2

    .line 179
    .line 180
    move-wide/from16 v30, v13

    .line 181
    .line 182
    add-long v12, v2, v28

    .line 183
    .line 184
    invoke-virtual {v6, v12, v13}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 185
    .line 186
    .line 187
    iget-object v14, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 188
    .line 189
    invoke-interface {v14}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 190
    .line 191
    .line 192
    move-result v28

    .line 193
    invoke-static/range {v28 .. v28}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 194
    .line 195
    .line 196
    move-result v28

    .line 197
    if-eqz v28, :cond_7

    .line 198
    .line 199
    :goto_3
    cmp-long v28, v12, v19

    .line 200
    .line 201
    if-lez v28, :cond_3

    .line 202
    .line 203
    invoke-interface {v14}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 204
    .line 205
    .line 206
    move-result v28

    .line 207
    invoke-static/range {v28 .. v28}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 208
    .line 209
    .line 210
    move-result v28

    .line 211
    if-eqz v28, :cond_3

    .line 212
    .line 213
    sub-long v12, v12, v21

    .line 214
    .line 215
    invoke-virtual {v6, v12, v13}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 216
    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_3
    const/4 v14, 0x0

    .line 220
    :goto_4
    cmp-long v28, v12, v19

    .line 221
    .line 222
    if-lez v28, :cond_4

    .line 223
    .line 224
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 225
    .line 226
    .line 227
    move-result v28

    .line 228
    if-eqz v28, :cond_4

    .line 229
    .line 230
    sub-long v12, v12, v21

    .line 231
    .line 232
    invoke-virtual {v6, v12, v13}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 233
    .line 234
    .line 235
    move/from16 v14, v27

    .line 236
    .line 237
    goto :goto_4

    .line 238
    :cond_4
    if-eqz v14, :cond_7

    .line 239
    .line 240
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 241
    .line 242
    .line 243
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->r()J

    .line 244
    .line 245
    .line 246
    move-result-wide v23

    .line 247
    cmp-long v14, v30, v25

    .line 248
    .line 249
    if-lez v14, :cond_5

    .line 250
    .line 251
    iget-object v14, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 252
    .line 253
    new-instance v5, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 254
    .line 255
    invoke-direct {v5, v10, v11, v15}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 256
    .line 257
    .line 258
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 259
    .line 260
    .line 261
    move-result-object v10

    .line 262
    invoke-virtual {v14, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    :cond_5
    add-long v13, v12, v21

    .line 266
    .line 267
    const-wide/16 v10, 0x3

    .line 268
    .line 269
    add-long/2addr v2, v10

    .line 270
    move v15, v4

    .line 271
    move-wide/from16 v10, v23

    .line 272
    .line 273
    const/16 v18, 0x0

    .line 274
    .line 275
    move-wide/from16 v23, v2

    .line 276
    .line 277
    goto :goto_5

    .line 278
    :cond_6
    move-wide/from16 v30, v13

    .line 279
    .line 280
    :cond_7
    move-wide/from16 v13, v30

    .line 281
    .line 282
    :goto_5
    move-wide/from16 v2, v23

    .line 283
    .line 284
    goto :goto_8

    .line 285
    :cond_8
    move-wide/from16 v30, v13

    .line 286
    .line 287
    const/16 v2, 0x65

    .line 288
    .line 289
    if-ne v4, v2, :cond_b

    .line 290
    .line 291
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 292
    .line 293
    .line 294
    move-result v2

    .line 295
    if-eqz v2, :cond_b

    .line 296
    .line 297
    array-length v2, v1

    .line 298
    int-to-long v2, v2

    .line 299
    add-long v2, v23, v2

    .line 300
    .line 301
    invoke-virtual {v6, v2, v3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 302
    .line 303
    .line 304
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 305
    .line 306
    .line 307
    move-result v4

    .line 308
    if-eqz v4, :cond_a

    .line 309
    .line 310
    :goto_6
    move/from16 v18, v27

    .line 311
    .line 312
    :cond_9
    :goto_7
    move-wide/from16 v13, v30

    .line 313
    .line 314
    goto :goto_8

    .line 315
    :cond_a
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 316
    .line 317
    .line 318
    move-result v4

    .line 319
    if-eqz v4, :cond_9

    .line 320
    .line 321
    array-length v4, v9

    .line 322
    int-to-long v4, v4

    .line 323
    add-long/2addr v2, v4

    .line 324
    goto :goto_6

    .line 325
    :cond_b
    move-wide/from16 v2, v23

    .line 326
    .line 327
    goto :goto_7

    .line 328
    :goto_8
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 329
    .line 330
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 331
    .line 332
    .line 333
    move-result-wide v4

    .line 334
    cmp-long v4, v2, v4

    .line 335
    .line 336
    if-gez v4, :cond_d

    .line 337
    .line 338
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 339
    .line 340
    .line 341
    move-result v4

    .line 342
    if-eqz v4, :cond_c

    .line 343
    .line 344
    goto :goto_9

    .line 345
    :cond_c
    move-wide/from16 v4, v19

    .line 346
    .line 347
    goto/16 :goto_2

    .line 348
    .line 349
    :cond_d
    :goto_9
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->o:Ljava/lang/Long;

    .line 350
    .line 351
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 352
    .line 353
    .line 354
    move-result-wide v1

    .line 355
    cmp-long v1, v1, v16

    .line 356
    .line 357
    if-ltz v1, :cond_e

    .line 358
    .line 359
    if-eqz v18, :cond_f

    .line 360
    .line 361
    :cond_e
    cmp-long v1, v13, v25

    .line 362
    .line 363
    if-lez v1, :cond_f

    .line 364
    .line 365
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 366
    .line 367
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 368
    .line 369
    invoke-direct {v1, v10, v11, v15}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 370
    .line 371
    .line 372
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 373
    .line 374
    .line 375
    move-result-object v2

    .line 376
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    :cond_f
    invoke-virtual {v6, v7, v8}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 380
    .line 381
    .line 382
    :cond_10
    return-void
.end method
