.class public Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final c:Lcom/tom_roush/fontbox/ttf/RAFDataStream;

.field public final j:I

.field public final k:[J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->c:Lcom/tom_roush/fontbox/ttf/RAFDataStream;

    .line 10
    .line 11
    new-instance p1, Ljava/lang/String;

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->g(I)[B

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    sget-object v2, Lcom/tom_roush/fontbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 19
    .line 20
    invoke-direct {p1, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 21
    .line 22
    .line 23
    const-string v1, "ttcf"

    .line 24
    .line 25
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    const/4 v1, 0x0

    .line 30
    if-eqz p1, :cond_3

    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->m()F

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 37
    .line 38
    .line 39
    move-result-wide v2

    .line 40
    long-to-int v2, v2

    .line 41
    iput v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->j:I

    .line 42
    .line 43
    if-lez v2, :cond_2

    .line 44
    .line 45
    const/16 v3, 0x400

    .line 46
    .line 47
    if-gt v2, v3, :cond_2

    .line 48
    .line 49
    new-array v1, v2, [J

    .line 50
    .line 51
    iput-object v1, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->k:[J

    .line 52
    .line 53
    const/4 v1, 0x0

    .line 54
    :goto_0
    iget v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->j:I

    .line 55
    .line 56
    if-ge v1, v2, :cond_0

    .line 57
    .line 58
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->k:[J

    .line 59
    .line 60
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 61
    .line 62
    .line 63
    move-result-wide v3

    .line 64
    aput-wide v3, v2, v1

    .line 65
    .line 66
    add-int/lit8 v1, v1, 0x1

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_0
    const/high16 p0, 0x40000000    # 2.0f

    .line 70
    .line 71
    cmpl-float p0, p1, p0

    .line 72
    .line 73
    if-ltz p0, :cond_1

    .line 74
    .line 75
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->w()I

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->w()I

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->w()I

    .line 82
    .line 83
    .line 84
    :cond_1
    return-void

    .line 85
    :cond_2
    const-string p0, "Invalid number of fonts "

    .line 86
    .line 87
    invoke-static {v2, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v1

    .line 95
    :cond_3
    const-string p0, "Missing TTC header"

    .line 96
    .line 97
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    throw v1
.end method


# virtual methods
.method public final b(I)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->k:[J

    .line 2
    .line 3
    aget-wide v1, v0, p1

    .line 4
    .line 5
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->c:Lcom/tom_roush/fontbox/ttf/RAFDataStream;

    .line 6
    .line 7
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->seek(J)V

    .line 8
    .line 9
    .line 10
    new-instance v1, Ljava/lang/String;

    .line 11
    .line 12
    const/4 v2, 0x4

    .line 13
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->g(I)[B

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    sget-object v3, Lcom/tom_roush/fontbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 18
    .line 19
    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 20
    .line 21
    .line 22
    const-string v2, "OTTO"

    .line 23
    .line 24
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x1

    .line 29
    const/4 v3, 0x0

    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    new-instance v1, Lcom/tom_roush/fontbox/ttf/OTFParser;

    .line 33
    .line 34
    invoke-direct {v1, v3, v2}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/ttf/TTFParser;

    .line 39
    .line 40
    invoke-direct {v1, v3, v2}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 41
    .line 42
    .line 43
    :goto_0
    aget-wide v2, v0, p1

    .line 44
    .line 45
    invoke-virtual {p0, v2, v3}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->seek(J)V

    .line 46
    .line 47
    .line 48
    new-instance p1, Lcom/tom_roush/fontbox/ttf/TTCDataStream;

    .line 49
    .line 50
    invoke-direct {p1, p0}, Lcom/tom_roush/fontbox/ttf/TTCDataStream;-><init>(Lcom/tom_roush/fontbox/ttf/RAFDataStream;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, p1}, Lcom/tom_roush/fontbox/ttf/TTFParser;->b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0
.end method

.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->c:Lcom/tom_roush/fontbox/ttf/RAFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
