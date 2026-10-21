.class final Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/rendering/Glyph2D;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;)V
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
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Path;
    .locals 5

    .line 1
    const-string v0, "PdfBox-Android"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;

    .line 4
    .line 5
    const-string v2, "No glyph for code "

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {p0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Landroid/graphics/Path;

    .line 18
    .line 19
    if-nez v3, :cond_6

    .line 20
    .line 21
    :try_start_0
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 22
    .line 23
    invoke-virtual {v3, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->f(I)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->N(Ljava/lang/String;)Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-nez v4, :cond_4

    .line 32
    .line 33
    new-instance v4, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v2, " ("

    .line 42
    .line 43
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v2, ") in font "

    .line 50
    .line 51
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    const/16 v2, 0xa

    .line 69
    .line 70
    if-ne p1, v2, :cond_0

    .line 71
    .line 72
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->E()Z

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-eqz v2, :cond_0

    .line 77
    .line 78
    new-instance v1, Landroid/graphics/Path;

    .line 79
    .line 80
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-virtual {p0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    return-object v1

    .line 91
    :catch_0
    move-exception p0

    .line 92
    goto :goto_1

    .line 93
    :cond_0
    iget-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->s:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 94
    .line 95
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    if-eqz p0, :cond_4

    .line 100
    .line 101
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    const/4 v2, 0x1

    .line 106
    if-ne p1, v2, :cond_4

    .line 107
    .line 108
    const/4 p1, 0x0

    .line 109
    invoke-virtual {p0, p1}, Ljava/lang/String;->codePointAt(I)I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    const/16 p1, 0x10

    .line 114
    .line 115
    invoke-static {p0, p1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 120
    .line 121
    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    if-eq p1, v2, :cond_3

    .line 130
    .line 131
    const/4 v2, 0x2

    .line 132
    if-eq p1, v2, :cond_2

    .line 133
    .line 134
    const/4 v2, 0x3

    .line 135
    if-eq p1, v2, :cond_1

    .line 136
    .line 137
    const-string p1, "uni"

    .line 138
    .line 139
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    goto :goto_0

    .line 144
    :cond_1
    const-string p1, "uni0"

    .line 145
    .line 146
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    goto :goto_0

    .line 151
    :cond_2
    const-string p1, "uni00"

    .line 152
    .line 153
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    goto :goto_0

    .line 158
    :cond_3
    const-string p1, "uni000"

    .line 159
    .line 160
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    :goto_0
    invoke-virtual {v1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->N(Ljava/lang/String;)Z

    .line 165
    .line 166
    .line 167
    move-result p1

    .line 168
    if-eqz p1, :cond_4

    .line 169
    .line 170
    move-object v3, p0

    .line 171
    :cond_4
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->L(Ljava/lang/String;)Landroid/graphics/Path;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    if-nez p0, :cond_5

    .line 176
    .line 177
    const-string p0, ".notdef"

    .line 178
    .line 179
    invoke-virtual {v1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->L(Ljava/lang/String;)Landroid/graphics/Path;

    .line 180
    .line 181
    .line 182
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :cond_5
    return-object p0

    .line 184
    :goto_1
    const-string p1, "Glyph rendering failed"

    .line 185
    .line 186
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 187
    .line 188
    .line 189
    new-instance p0, Landroid/graphics/Path;

    .line 190
    .line 191
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 192
    .line 193
    .line 194
    return-object p0

    .line 195
    :cond_6
    return-object v3
.end method
