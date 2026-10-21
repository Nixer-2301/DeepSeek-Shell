.class public abstract Lcom/tom_roush/pdfbox/pdfwriter/COSWriter;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final c:[B

.field public static final j:[B

.field public static final k:[B

.field public static final l:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    const-string v1, "<<"

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    sput-object v1, Lcom/tom_roush/pdfbox/pdfwriter/COSWriter;->c:[B

    .line 10
    .line 11
    const-string v1, ">>"

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    sput-object v1, Lcom/tom_roush/pdfbox/pdfwriter/COSWriter;->j:[B

    .line 18
    .line 19
    const-string v1, "PDF-1.4"

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 22
    .line 23
    .line 24
    const-string v1, "%%EOF"

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 27
    .line 28
    .line 29
    const-string v1, "R"

    .line 30
    .line 31
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 32
    .line 33
    .line 34
    const-string v1, "xref"

    .line 35
    .line 36
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 37
    .line 38
    .line 39
    const-string v1, "f"

    .line 40
    .line 41
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 42
    .line 43
    .line 44
    const-string v1, "n"

    .line 45
    .line 46
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 47
    .line 48
    .line 49
    const-string v1, "trailer"

    .line 50
    .line 51
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 52
    .line 53
    .line 54
    const-string v1, "startxref"

    .line 55
    .line 56
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 57
    .line 58
    .line 59
    const-string v1, "obj"

    .line 60
    .line 61
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 62
    .line 63
    .line 64
    const-string v1, "endobj"

    .line 65
    .line 66
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 67
    .line 68
    .line 69
    const-string v1, "["

    .line 70
    .line 71
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    sput-object v1, Lcom/tom_roush/pdfbox/pdfwriter/COSWriter;->k:[B

    .line 76
    .line 77
    const-string v1, "]"

    .line 78
    .line 79
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    sput-object v1, Lcom/tom_roush/pdfbox/pdfwriter/COSWriter;->l:[B

    .line 84
    .line 85
    const-string v1, "stream"

    .line 86
    .line 87
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 88
    .line 89
    .line 90
    const-string v1, "endstream"

    .line 91
    .line 92
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 93
    .line 94
    .line 95
    return-void
.end method

.method public static b([BLjava/io/OutputStream;)V
    .locals 6

    .line 1
    array-length v0, p0

    .line 2
    const/4 v1, 0x0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    if-ge v2, v0, :cond_4

    .line 5
    .line 6
    aget-byte v3, p0, v2

    .line 7
    .line 8
    if-gez v3, :cond_0

    .line 9
    .line 10
    goto :goto_1

    .line 11
    :cond_0
    const/16 v4, 0xd

    .line 12
    .line 13
    if-eq v3, v4, :cond_2

    .line 14
    .line 15
    const/16 v4, 0xa

    .line 16
    .line 17
    if-ne v3, v4, :cond_1

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_2
    :goto_1
    const/16 v0, 0x3c

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 26
    .line 27
    .line 28
    array-length v0, p0

    .line 29
    :goto_2
    if-ge v1, v0, :cond_3

    .line 30
    .line 31
    aget-byte v2, p0, v1

    .line 32
    .line 33
    invoke-static {v2, p1}, Lcom/tom_roush/pdfbox/util/Hex;->b(BLjava/io/OutputStream;)V

    .line 34
    .line 35
    .line 36
    add-int/lit8 v1, v1, 0x1

    .line 37
    .line 38
    goto :goto_2

    .line 39
    :cond_3
    const/16 p0, 0x3e

    .line 40
    .line 41
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_4
    const/16 v0, 0x28

    .line 46
    .line 47
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 48
    .line 49
    .line 50
    array-length v2, p0

    .line 51
    :goto_3
    const/16 v3, 0x29

    .line 52
    .line 53
    if-ge v1, v2, :cond_6

    .line 54
    .line 55
    aget-byte v4, p0, v1

    .line 56
    .line 57
    const/16 v5, 0x5c

    .line 58
    .line 59
    if-eq v4, v0, :cond_5

    .line 60
    .line 61
    if-eq v4, v3, :cond_5

    .line 62
    .line 63
    if-eq v4, v5, :cond_5

    .line 64
    .line 65
    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write(I)V

    .line 66
    .line 67
    .line 68
    goto :goto_4

    .line 69
    :cond_5
    invoke-virtual {p1, v5}, Ljava/io/OutputStream;->write(I)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write(I)V

    .line 73
    .line 74
    .line 75
    :goto_4
    add-int/lit8 v1, v1, 0x1

    .line 76
    .line 77
    goto :goto_3

    .line 78
    :cond_6
    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write(I)V

    .line 79
    .line 80
    .line 81
    return-void
.end method
