.class Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Paragraph"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;FF)Ljava/util/ArrayList;
    .locals 18

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    invoke-static {}, Ljava/text/BreakIterator;->getLineInstance()Ljava/text/BreakIterator;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    move-object/from16 v3, p0

    .line 10
    .line 11
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v2, v3}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/high16 v4, 0x447a0000    # 1000.0f

    .line 17
    .line 18
    div-float v4, v1, v4

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/text/BreakIterator;->first()I

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    invoke-virtual {v2}, Ljava/text/BreakIterator;->next()I

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    new-instance v7, Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .line 32
    .line 33
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;

    .line 34
    .line 35
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;-><init>()V

    .line 36
    .line 37
    .line 38
    const/4 v9, 0x0

    .line 39
    :goto_0
    const/4 v10, -0x1

    .line 40
    if-eq v6, v10, :cond_5

    .line 41
    .line 42
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v11

    .line 46
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 47
    .line 48
    .line 49
    move-result v12

    .line 50
    mul-float/2addr v12, v4

    .line 51
    sub-int v13, v6, v5

    .line 52
    .line 53
    add-float/2addr v9, v12

    .line 54
    cmpl-float v14, v9, p3

    .line 55
    .line 56
    const/4 v15, 0x1

    .line 57
    if-ltz v14, :cond_0

    .line 58
    .line 59
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 60
    .line 61
    .line 62
    move-result v14

    .line 63
    sub-int/2addr v14, v15

    .line 64
    invoke-virtual {v11, v14}, Ljava/lang/String;->charAt(I)C

    .line 65
    .line 66
    .line 67
    move-result v14

    .line 68
    invoke-static {v14}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 69
    .line 70
    .line 71
    move-result v14

    .line 72
    if-eqz v14, :cond_0

    .line 73
    .line 74
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 75
    .line 76
    .line 77
    move-result v14

    .line 78
    sub-int/2addr v14, v15

    .line 79
    invoke-virtual {v11, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v14

    .line 83
    invoke-virtual {v0, v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 84
    .line 85
    .line 86
    move-result v14

    .line 87
    mul-float/2addr v14, v4

    .line 88
    sub-float/2addr v9, v14

    .line 89
    :cond_0
    cmpl-float v14, v9, p3

    .line 90
    .line 91
    if-ltz v14, :cond_1

    .line 92
    .line 93
    iget-object v14, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a:Ljava/util/ArrayList;

    .line 94
    .line 95
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    .line 96
    .line 97
    .line 98
    move-result v14

    .line 99
    if-nez v14, :cond_1

    .line 100
    .line 101
    invoke-virtual {v8, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)F

    .line 102
    .line 103
    .line 104
    move-result v9

    .line 105
    iput v9, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->b:F

    .line 106
    .line 107
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;

    .line 111
    .line 112
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;-><init>()V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 116
    .line 117
    .line 118
    move-result v9

    .line 119
    mul-float/2addr v9, v4

    .line 120
    :cond_1
    cmpl-float v14, v12, p3

    .line 121
    .line 122
    move/from16 p0, v10

    .line 123
    .line 124
    const/4 v10, 0x0

    .line 125
    iget-object v15, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a:Ljava/util/ArrayList;

    .line 126
    .line 127
    if-lez v14, :cond_3

    .line 128
    .line 129
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    .line 130
    .line 131
    .line 132
    move-result v14

    .line 133
    if-eqz v14, :cond_3

    .line 134
    .line 135
    :cond_2
    add-int/lit8 v13, v13, -0x1

    .line 136
    .line 137
    invoke-virtual {v11, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v9

    .line 141
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 142
    .line 143
    .line 144
    move-result v12

    .line 145
    mul-float/2addr v12, v4

    .line 146
    cmpg-float v12, v12, p3

    .line 147
    .line 148
    if-gez v12, :cond_2

    .line 149
    .line 150
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 151
    .line 152
    .line 153
    move-result v10

    .line 154
    mul-float v12, v10, v4

    .line 155
    .line 156
    move-object v11, v9

    .line 157
    move v9, v12

    .line 158
    const/16 v16, 0x1

    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_3
    move/from16 v16, v10

    .line 162
    .line 163
    :goto_1
    new-instance v10, Ljava/text/AttributedString;

    .line 164
    .line 165
    invoke-direct {v10, v11}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    sget-object v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$TextAttribute;->c:Ljava/text/AttributedCharacterIterator$Attribute;

    .line 169
    .line 170
    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 171
    .line 172
    .line 173
    move-result-object v12

    .line 174
    invoke-virtual {v10, v14, v12}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    new-instance v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;

    .line 178
    .line 179
    invoke-direct {v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;-><init>(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    iput-object v10, v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;->a:Ljava/text/AttributedString;

    .line 183
    .line 184
    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    if-eqz v16, :cond_4

    .line 188
    .line 189
    add-int/2addr v5, v13

    .line 190
    goto/16 :goto_0

    .line 191
    .line 192
    :cond_4
    invoke-virtual {v2}, Ljava/text/BreakIterator;->next()I

    .line 193
    .line 194
    .line 195
    move-result v5

    .line 196
    move/from16 v17, v6

    .line 197
    .line 198
    move v6, v5

    .line 199
    move/from16 v5, v17

    .line 200
    .line 201
    goto/16 :goto_0

    .line 202
    .line 203
    :cond_5
    invoke-virtual {v8, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)F

    .line 204
    .line 205
    .line 206
    move-result v0

    .line 207
    iput v0, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->b:F

    .line 208
    .line 209
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    return-object v7
.end method
