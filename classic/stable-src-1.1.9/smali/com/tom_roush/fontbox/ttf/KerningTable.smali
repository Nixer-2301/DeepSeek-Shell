.class public Lcom/tom_roush/fontbox/ttf/KerningTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:[Lcom/tom_roush/fontbox/ttf/KerningSubtable;


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    shl-int/lit8 v1, v1, 0x10

    .line 10
    .line 11
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    or-int/2addr v1, v2

    .line 16
    :cond_0
    const-string v2, "PdfBox-Android"

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    const/4 v4, 0x1

    .line 20
    if-nez v1, :cond_1

    .line 21
    .line 22
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    goto :goto_0

    .line 27
    :cond_1
    if-ne v1, v4, :cond_2

    .line 28
    .line 29
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 30
    .line 31
    .line 32
    move-result-wide v5

    .line 33
    long-to-int v5, v5

    .line 34
    goto :goto_0

    .line 35
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    const-string v6, "Skipped kerning table due to an unsupported kerning table version: "

    .line 38
    .line 39
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    move v5, v3

    .line 53
    :goto_0
    if-lez v5, :cond_a

    .line 54
    .line 55
    new-array v6, v5, [Lcom/tom_roush/fontbox/ttf/KerningSubtable;

    .line 56
    .line 57
    iput-object v6, v0, Lcom/tom_roush/fontbox/ttf/KerningTable;->f:[Lcom/tom_roush/fontbox/ttf/KerningSubtable;

    .line 58
    .line 59
    move v6, v3

    .line 60
    :goto_1
    if-ge v6, v5, :cond_a

    .line 61
    .line 62
    new-instance v7, Lcom/tom_roush/fontbox/ttf/KerningSubtable;

    .line 63
    .line 64
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    if-nez v1, :cond_7

    .line 68
    .line 69
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 70
    .line 71
    .line 72
    move-result v8

    .line 73
    if-eqz v8, :cond_3

    .line 74
    .line 75
    new-instance v9, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v10, "Unsupported kerning sub-table version: "

    .line 78
    .line 79
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    goto/16 :goto_3

    .line 93
    .line 94
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 95
    .line 96
    .line 97
    move-result v8

    .line 98
    const/4 v9, 0x6

    .line 99
    if-lt v8, v9, :cond_6

    .line 100
    .line 101
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 102
    .line 103
    .line 104
    move-result v8

    .line 105
    const v9, 0xff00

    .line 106
    .line 107
    .line 108
    and-int/2addr v8, v9

    .line 109
    shr-int/lit8 v8, v8, 0x8

    .line 110
    .line 111
    const/4 v9, 0x2

    .line 112
    if-nez v8, :cond_4

    .line 113
    .line 114
    new-instance v8, Lcom/tom_roush/fontbox/ttf/KerningSubtable$PairData0Format0;

    .line 115
    .line 116
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 120
    .line 121
    .line 122
    move-result v10

    .line 123
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 124
    .line 125
    .line 126
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 127
    .line 128
    .line 129
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 130
    .line 131
    .line 132
    new-array v11, v9, [I

    .line 133
    .line 134
    const/4 v12, 0x3

    .line 135
    aput v12, v11, v4

    .line 136
    .line 137
    aput v10, v11, v3

    .line 138
    .line 139
    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 140
    .line 141
    invoke-static {v12, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v11

    .line 145
    check-cast v11, [[I

    .line 146
    .line 147
    iput-object v11, v8, Lcom/tom_roush/fontbox/ttf/KerningSubtable$PairData0Format0;->c:[[I

    .line 148
    .line 149
    move v11, v3

    .line 150
    :goto_2
    if-ge v11, v10, :cond_8

    .line 151
    .line 152
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 153
    .line 154
    .line 155
    move-result v12

    .line 156
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 157
    .line 158
    .line 159
    move-result v13

    .line 160
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 161
    .line 162
    .line 163
    move-result v14

    .line 164
    iget-object v15, v8, Lcom/tom_roush/fontbox/ttf/KerningSubtable$PairData0Format0;->c:[[I

    .line 165
    .line 166
    aget-object v15, v15, v11

    .line 167
    .line 168
    aput v12, v15, v3

    .line 169
    .line 170
    aput v13, v15, v4

    .line 171
    .line 172
    aput v14, v15, v9

    .line 173
    .line 174
    add-int/lit8 v11, v11, 0x1

    .line 175
    .line 176
    goto :goto_2

    .line 177
    :cond_4
    if-ne v8, v9, :cond_5

    .line 178
    .line 179
    const-string v8, "Kerning subtable format 2 not yet supported."

    .line 180
    .line 181
    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    const-string v10, "Skipped kerning subtable due to an unsupported kerning subtable version: "

    .line 188
    .line 189
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v8

    .line 199
    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    goto :goto_3

    .line 203
    :cond_6
    const-string v0, "Kerning sub-table too short, got "

    .line 204
    .line 205
    const-string v1, " bytes, expect 6 or more."

    .line 206
    .line 207
    invoke-static {v8, v0, v1}, Lyh;->i(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    return-void

    .line 215
    :cond_7
    if-ne v1, v4, :cond_9

    .line 216
    .line 217
    const-string v8, "Kerning subtable format 1 not yet supported."

    .line 218
    .line 219
    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    .line 221
    .line 222
    :cond_8
    :goto_3
    iget-object v8, v0, Lcom/tom_roush/fontbox/ttf/KerningTable;->f:[Lcom/tom_roush/fontbox/ttf/KerningSubtable;

    .line 223
    .line 224
    aput-object v7, v8, v6

    .line 225
    .line 226
    add-int/lit8 v6, v6, 0x1

    .line 227
    .line 228
    goto/16 :goto_1

    .line 229
    .line 230
    :cond_9
    invoke-static {}, Lyf0;->n()V

    .line 231
    .line 232
    .line 233
    return-void

    .line 234
    :cond_a
    iput-boolean v4, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 235
    .line 236
    return-void
.end method
