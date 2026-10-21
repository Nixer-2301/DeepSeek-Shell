.class public final Lcom/tom_roush/pdfbox/filter/JPXFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static e(Ljava/io/InputStream;Lcom/tom_roush/pdfbox/filter/DecodeResult;)Landroid/graphics/Bitmap;
    .locals 4

    .line 1
    :try_start_0
    const-string v0, "com.gemalto.jp2.JP2Decoder"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    .line 5
    .line 6
    new-instance v0, Lcom/gemalto/jp2/JP2Decoder;

    .line 7
    .line 8
    invoke-direct {v0, p0}, Lcom/gemalto/jp2/JP2Decoder;-><init>(Ljava/io/InputStream;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/gemalto/jp2/JP2Decoder;->decode()Landroid/graphics/Bitmap;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object v0, p1, Lcom/tom_roush/pdfbox/filter/DecodeResult;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->r2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    const/4 v3, 0x0

    .line 21
    invoke-virtual {v0, v1, v3, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_0

    .line 26
    .line 27
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->V0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->Q(Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->k5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 39
    .line 40
    .line 41
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 42
    .line 43
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 48
    .line 49
    .line 50
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 53
    .line 54
    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-nez v0, :cond_1

    .line 59
    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 61
    .line 62
    const/16 v1, 0x1a

    .line 63
    .line 64
    if-le v0, v1, :cond_1

    .line 65
    .line 66
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDJPXColorSpace;

    .line 67
    .line 68
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDJPXColorSpace;-><init>(Landroid/graphics/ColorSpace;)V

    .line 73
    .line 74
    .line 75
    iput-object v0, p1, Lcom/tom_roush/pdfbox/filter/DecodeResult;->b:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDJPXColorSpace;

    .line 76
    .line 77
    :cond_1
    return-object p0

    .line 78
    :catch_0
    new-instance p0, Lcom/tom_roush/pdfbox/filter/MissingImageReaderException;

    .line 79
    .line 80
    const-string p1, "Cannot read JPX image: JP2Android is not installed."

    .line 81
    .line 82
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw p0
.end method


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 6

    .line 1
    sget-object v5, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 2
    .line 3
    move-object v0, p0

    .line 4
    move-object v1, p1

    .line 5
    move-object v2, p2

    .line 6
    move-object v3, p3

    .line 7
    move v4, p4

    .line 8
    invoke-virtual/range {v0 .. v5}, Lcom/tom_roush/pdfbox/filter/JPXFilter;->b(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;ILcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final b(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;ILcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 8

    .line 1
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 2
    .line 3
    new-instance p4, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 4
    .line 5
    invoke-direct {p4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, p4}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p4, p3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 12
    .line 13
    .line 14
    invoke-static {p1, p0}, Lcom/tom_roush/pdfbox/filter/JPXFilter;->e(Ljava/io/InputStream;Lcom/tom_roush/pdfbox/filter/DecodeResult;)Landroid/graphics/Bitmap;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 23
    .line 24
    .line 25
    move-result p3

    .line 26
    mul-int/2addr p3, p1

    .line 27
    new-array v1, p3, [I

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 38
    .line 39
    .line 40
    move-result v7

    .line 41
    const/4 v2, 0x0

    .line 42
    const/4 v4, 0x0

    .line 43
    const/4 v5, 0x0

    .line 44
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 45
    .line 46
    .line 47
    const/16 p1, 0xc00

    .line 48
    .line 49
    new-array p4, p1, [B

    .line 50
    .line 51
    const/4 p5, 0x0

    .line 52
    move v0, p5

    .line 53
    move v2, v0

    .line 54
    :goto_0
    if-ge v0, p3, :cond_1

    .line 55
    .line 56
    add-int/lit8 v3, v2, 0x3

    .line 57
    .line 58
    if-lt v3, p1, :cond_0

    .line 59
    .line 60
    invoke-virtual {p2, p4, p5, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 61
    .line 62
    .line 63
    move v2, p5

    .line 64
    :cond_0
    aget v3, v1, v0

    .line 65
    .line 66
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    int-to-byte v4, v4

    .line 71
    aput-byte v4, p4, v2

    .line 72
    .line 73
    add-int/lit8 v4, v2, 0x1

    .line 74
    .line 75
    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    int-to-byte v5, v5

    .line 80
    aput-byte v5, p4, v4

    .line 81
    .line 82
    add-int/lit8 v4, v2, 0x2

    .line 83
    .line 84
    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    int-to-byte v3, v3

    .line 89
    aput-byte v3, p4, v4

    .line 90
    .line 91
    add-int/lit8 v2, v2, 0x3

    .line 92
    .line 93
    add-int/lit8 v0, v0, 0x1

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {p2, p4, p5, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 97
    .line 98
    .line 99
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance p1, Lcom/gemalto/jp2/JP2Encoder;

    .line 6
    .line 7
    invoke-direct {p1, p0}, Lcom/gemalto/jp2/JP2Encoder;-><init>(Landroid/graphics/Bitmap;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Lcom/gemalto/jp2/JP2Encoder;->encode()[B

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance p1, Ljava/io/ByteArrayInputStream;

    .line 15
    .line 16
    invoke-direct {p1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 17
    .line 18
    .line 19
    invoke-static {p1, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 23
    .line 24
    .line 25
    return-void
.end method
