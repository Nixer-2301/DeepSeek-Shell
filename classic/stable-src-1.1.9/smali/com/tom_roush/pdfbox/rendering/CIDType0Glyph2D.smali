.class final Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/rendering/Glyph2D;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;

    .line 12
    .line 13
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->c:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Path;
    .locals 9

    .line 1
    const-string v0, "PdfBox-Android"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;

    .line 4
    .line 5
    const-string v2, "No glyph for "

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    iget-object v4, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Landroid/graphics/Path;

    .line 18
    .line 19
    if-nez v3, :cond_4

    .line 20
    .line 21
    :try_start_0
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 22
    .line 23
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->j(I)I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-virtual {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->C(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    const/4 v7, 0x0

    .line 32
    const/4 v8, 0x1

    .line 33
    if-eqz v6, :cond_0

    .line 34
    .line 35
    iget v3, v6, Lcom/tom_roush/fontbox/cff/Type2CharString;->p:I

    .line 36
    .line 37
    if-eqz v3, :cond_2

    .line 38
    .line 39
    :goto_0
    move v7, v8

    .line 40
    goto :goto_1

    .line 41
    :cond_0
    iget-boolean v6, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 42
    .line 43
    if-eqz v6, :cond_1

    .line 44
    .line 45
    instance-of v6, v3, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 46
    .line 47
    if-eqz v6, :cond_1

    .line 48
    .line 49
    check-cast v3, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 50
    .line 51
    invoke-virtual {v3, v5}, Lcom/tom_roush/fontbox/cff/CFFType1Font;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    iget v3, v3, Lcom/tom_roush/fontbox/cff/Type2CharString;->p:I

    .line 56
    .line 57
    if-eqz v3, :cond_2

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->B(I)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    invoke-interface {v3, v5}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    :cond_2
    :goto_1
    if-nez v7, :cond_3

    .line 69
    .line 70
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 71
    .line 72
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->r:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;

    .line 73
    .line 74
    invoke-virtual {v3, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->j(I)I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    const-string v5, "%04x"

    .line 79
    .line 80
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    new-instance v5, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string v2, " (CID "

    .line 101
    .line 102
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string v2, ") in font "

    .line 109
    .line 110
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;->c:Ljava/lang/String;

    .line 114
    .line 115
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    .line 124
    .line 125
    goto :goto_2

    .line 126
    :catch_0
    move-exception p0

    .line 127
    goto :goto_3

    .line 128
    :cond_3
    :goto_2
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->h(I)Landroid/graphics/Path;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-virtual {v4, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .line 138
    .line 139
    return-object p0

    .line 140
    :goto_3
    const-string p1, "Glyph rendering failed"

    .line 141
    .line 142
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 143
    .line 144
    .line 145
    new-instance p0, Landroid/graphics/Path;

    .line 146
    .line 147
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 148
    .line 149
    .line 150
    return-object p0

    .line 151
    :cond_4
    return-object v3
.end method
