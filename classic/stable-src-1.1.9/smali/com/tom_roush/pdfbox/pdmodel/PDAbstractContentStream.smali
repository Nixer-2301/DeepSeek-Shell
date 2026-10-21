.class abstract Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final c:Ljava/io/OutputStream;

.field public final j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

.field public k:Z

.field public final l:Ljava/util/ArrayDeque;

.field public final m:Ljava/util/ArrayDeque;

.field public final n:Ljava/util/ArrayDeque;

.field public final o:Ljava/text/NumberFormat;

.field public final p:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 6
    .line 7
    new-instance v1, Ljava/util/ArrayDeque;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->l:Ljava/util/ArrayDeque;

    .line 13
    .line 14
    new-instance v1, Ljava/util/ArrayDeque;

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->m:Ljava/util/ArrayDeque;

    .line 20
    .line 21
    new-instance v1, Ljava/util/ArrayDeque;

    .line 22
    .line 23
    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->n:Ljava/util/ArrayDeque;

    .line 27
    .line 28
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 29
    .line 30
    invoke-static {v1}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->o:Ljava/text/NumberFormat;

    .line 35
    .line 36
    const/16 v2, 0x20

    .line 37
    .line 38
    new-array v2, v2, [B

    .line 39
    .line 40
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->p:[B

    .line 41
    .line 42
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 43
    .line 44
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 45
    .line 46
    const/4 p0, 0x4

    .line 47
    invoke-virtual {v1, p0}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, v0}, Ljava/text/NumberFormat;->setGroupingUsed(Z)V

    .line 51
    .line 52
    .line 53
    return-void
.end method


# virtual methods
.method public b(FFFF)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p3}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, p4}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 15
    .line 16
    .line 17
    const-string p1, "re"

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "Error: addRect is not allowed within a text block."

    .line 24
    .line 25
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public c(FFFFFF)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p3}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, p4}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p5}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p6}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 21
    .line 22
    .line 23
    const-string p1, "c"

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    const-string p0, "Error: curveTo is not allowed within a text block."

    .line 30
    .line 31
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public close()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string v0, "PdfBox-Android"

    .line 6
    .line 7
    const-string v1, "You did not call endText(), some viewers won\'t display your text"

    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public d(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->p5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 11
    .line 12
    const-string v2, "Form"

    .line 13
    .line 14
    invoke-virtual {v0, v1, v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->a(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->u(Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 19
    .line 20
    .line 21
    const-string p1, "Do"

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_0
    const-string p0, "Error: drawForm is not allowed within a text block."

    .line 28
    .line 29
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public g()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string v0, "f"

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "Error: fill is not allowed within a text block."

    .line 12
    .line 13
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public m(FF)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 9
    .line 10
    .line 11
    const-string p1, "l"

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    const-string p0, "Error: lineTo is not allowed within a text block."

    .line 18
    .line 19
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public n(FF)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 9
    .line 10
    .line 11
    const-string p1, "m"

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    const-string p0, "Error: moveTo is not allowed within a text block."

    .line 18
    .line 19
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public o(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->m:Ljava/util/ArrayDeque;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object v2, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 14
    .line 15
    if-eq v1, v2, :cond_4

    .line 16
    .line 17
    :cond_0
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 18
    .line 19
    instance-of v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 20
    .line 21
    const-string v3, "cs"

    .line 22
    .line 23
    if-nez v2, :cond_2

    .line 24
    .line 25
    instance-of v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 26
    .line 27
    if-eqz v2, :cond_1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 36
    .line 37
    invoke-virtual {v2, v4, v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->a(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    goto :goto_1

    .line 42
    :cond_2
    :goto_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->f()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-static {v1}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    :goto_1
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->u(Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_3

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    :cond_4
    :goto_2
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    array-length v0, p1

    .line 79
    const/4 v1, 0x0

    .line 80
    :goto_3
    if-ge v1, v0, :cond_5

    .line 81
    .line 82
    aget v2, p1, v1

    .line 83
    .line 84
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 85
    .line 86
    .line 87
    add-int/lit8 v1, v1, 0x1

    .line 88
    .line 89
    goto :goto_3

    .line 90
    :cond_5
    const-string p1, "sc"

    .line 91
    .line 92
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    return-void
.end method

.method public p()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string v0, "S"

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "Error: stroke is not allowed within a text block."

    .line 12
    .line 13
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final r(Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final t(F)V
    .locals 5

    .line 1
    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->o:Ljava/text/NumberFormat;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/text/NumberFormat;->getMaximumFractionDigits()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->p:[B

    .line 20
    .line 21
    invoke-static {p1, v1, v2}, Lcom/tom_roush/pdfbox/util/NumberFormatUtil;->a(FI[B)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const/4 v3, -0x1

    .line 26
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 27
    .line 28
    if-ne v1, v3, :cond_0

    .line 29
    .line 30
    float-to-double v1, p1

    .line 31
    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->r(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const/4 p0, 0x0

    .line 40
    invoke-virtual {v4, v2, p0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 41
    .line 42
    .line 43
    :goto_0
    const/16 p0, 0x20

    .line 44
    .line 45
    invoke-virtual {v4, p0}, Ljava/io/OutputStream;->write(I)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 50
    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string p1, " is not a finite number"

    .line 60
    .line 61
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw p0
.end method

.method public final u(Lcom/tom_roush/pdfbox/cos/COSName;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->z(Ljava/io/OutputStream;)V

    .line 4
    .line 5
    .line 6
    const/16 p1, 0x20

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final v(Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 10
    .line 11
    .line 12
    const/16 p1, 0xa

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
