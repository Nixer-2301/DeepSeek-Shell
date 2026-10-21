.class Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

.field public final b:Lcom/tom_roush/pdfbox/cos/COSName;

.field public final c:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

.field public final d:F

.field public e:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSString;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, 0x41400000    # 12.0f

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->d:F

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    if-eqz p1, :cond_b

    .line 10
    .line 11
    if-eqz p2, :cond_a

    .line 12
    .line 13
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->a:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 14
    .line 15
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 16
    .line 17
    new-instance p2, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 20
    .line 21
    .line 22
    new-instance v1, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    .line 23
    .line 24
    invoke-direct {v1, p1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>([B)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    :goto_0
    if-eqz p1, :cond_9

    .line 32
    .line 33
    instance-of v2, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 34
    .line 35
    if-eqz v2, :cond_8

    .line 36
    .line 37
    check-cast p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 38
    .line 39
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 40
    .line 41
    const-string v2, "Tf"

    .line 42
    .line 43
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    if-eqz v2, :cond_4

    .line 48
    .line 49
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    const/4 v2, 0x2

    .line 54
    if-lt p1, v2, :cond_3

    .line 55
    .line 56
    const/4 p1, 0x0

    .line 57
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 62
    .line 63
    const/4 v2, 0x1

    .line 64
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 69
    .line 70
    instance-of v2, p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 71
    .line 72
    if-nez v2, :cond_0

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_0
    instance-of v2, p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 76
    .line 77
    if-nez v2, :cond_1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_1
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 81
    .line 82
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->a:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 83
    .line 84
    invoke-virtual {v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 89
    .line 90
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 91
    .line 92
    .line 93
    move-result p2

    .line 94
    if-eqz v2, :cond_2

    .line 95
    .line 96
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->b:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 97
    .line 98
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 99
    .line 100
    iput p2, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->d:F

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_2
    const-string p0, "Could not find font: /"

    .line 104
    .line 105
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 106
    .line 107
    invoke-static {p1, p0}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    throw v0

    .line 111
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    const-string p1, "Missing operands for set font operator "

    .line 120
    .line 121
    invoke-static {p0, p1}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw v0

    .line 125
    :cond_4
    const-string v2, "g"

    .line 126
    .line 127
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    if-eqz v2, :cond_5

    .line 132
    .line 133
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->a(Ljava/util/ArrayList;)V

    .line 134
    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_5
    const-string v2, "rg"

    .line 138
    .line 139
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    if-eqz v2, :cond_6

    .line 144
    .line 145
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->a(Ljava/util/ArrayList;)V

    .line 146
    .line 147
    .line 148
    goto :goto_1

    .line 149
    :cond_6
    const-string v2, "k"

    .line 150
    .line 151
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result p1

    .line 155
    if-eqz p1, :cond_7

    .line 156
    .line 157
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->a(Ljava/util/ArrayList;)V

    .line 158
    .line 159
    .line 160
    :cond_7
    :goto_1
    new-instance p1, Ljava/util/ArrayList;

    .line 161
    .line 162
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 163
    .line 164
    .line 165
    move-object p2, p1

    .line 166
    goto :goto_2

    .line 167
    :cond_8
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 168
    .line 169
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    :goto_2
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    goto/16 :goto_0

    .line 177
    .line 178
    :cond_9
    return-void

    .line 179
    :cond_a
    const-string p0, "/DR is a required entry"

    .line 180
    .line 181
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    throw v0

    .line 185
    :cond_b
    const-string p0, "/DA is a required entry. Please set a default appearance first."

    .line 186
    .line 187
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    throw v0
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 3

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eq v0, v1, :cond_2

    .line 7
    .line 8
    const/4 v1, 0x3

    .line 9
    if-eq v0, v1, :cond_1

    .line 10
    .line 11
    const/4 v1, 0x4

    .line 12
    if-ne v0, v1, :cond_0

    .line 13
    .line 14
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string p1, "Missing operands for set non stroking color operator "

    .line 26
    .line 27
    invoke-static {p0, p1}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 35
    .line 36
    :goto_0
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 37
    .line 38
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 39
    .line 40
    .line 41
    iget-object v2, v1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 44
    .line 45
    .line 46
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 47
    .line 48
    invoke-direct {p1, v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 49
    .line 50
    .line 51
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->e:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 52
    .line 53
    return-void
.end method
