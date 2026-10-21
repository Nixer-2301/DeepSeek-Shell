.class public Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat2;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat1;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat2;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat1;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;,
        Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;
    }
.end annotation


# instance fields
.field public f:Ljava/util/LinkedHashMap;

.field public g:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

.field public h:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;

.field public final i:Ljava/util/HashMap;

.field public final j:Ljava/util/HashMap;

.field public k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->i:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance p1, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->j:Ljava/util/HashMap;

    .line 17
    .line 18
    return-void
.end method

.method public static b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;
    .locals 4

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    const/4 p2, 0x1

    .line 9
    const/4 v0, 0x0

    .line 10
    if-eq p1, p2, :cond_2

    .line 11
    .line 12
    const/4 p2, 0x2

    .line 13
    if-ne p1, p2, :cond_1

    .line 14
    .line 15
    new-instance p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat2;

    .line 16
    .line 17
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput p1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;->a:I

    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    new-array v1, p1, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;

    .line 27
    .line 28
    iput-object v1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat2;->b:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;

    .line 29
    .line 30
    :goto_0
    if-ge v0, p1, :cond_0

    .line 31
    .line 32
    iget-object v1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat2;->b:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;

    .line 33
    .line 34
    new-instance v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;

    .line 35
    .line 36
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    iput v3, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;->a:I

    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    iput v3, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;->b:I

    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    iput v3, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$RangeRecord;->c:I

    .line 56
    .line 57
    aput-object v2, v1, v0

    .line 58
    .line 59
    add-int/lit8 v0, v0, 0x1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    return-object p2

    .line 63
    :cond_1
    const-string p0, "Unknown coverage format: "

    .line 64
    .line 65
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    const/4 p0, 0x0

    .line 73
    return-object p0

    .line 74
    :cond_2
    new-instance p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat1;

    .line 75
    .line 76
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    iput p1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;->a:I

    .line 80
    .line 81
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    new-array v1, p1, [I

    .line 86
    .line 87
    iput-object v1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat1;->b:[I

    .line 88
    .line 89
    :goto_1
    if-ge v0, p1, :cond_3

    .line 90
    .line 91
    iget-object v1, p2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTableFormat1;->b:[I

    .line 92
    .line 93
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    aput v2, v1, v0

    .line 98
    .line 99
    add-int/lit8 v0, v0, 0x1

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_3
    return-object p2
.end method

.method public static c(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;
    .locals 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 13
    .line 14
    .line 15
    move-result p2

    .line 16
    iput p2, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;->a:I

    .line 17
    .line 18
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    new-array v0, p2, [I

    .line 23
    .line 24
    iput-object v0, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;->b:[I

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    :goto_0
    if-ge v0, p2, :cond_0

    .line 28
    .line 29
    iget-object v1, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;->b:[I

    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    aput v2, v1, v0

    .line 36
    .line 37
    add-int/lit8 v0, v0, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    return-object p1
.end method


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 25
    .line 26
    .line 27
    move-result v7

    .line 28
    int-to-long v8, v4

    .line 29
    const-wide/16 v10, 0x1

    .line 30
    .line 31
    cmp-long v4, v8, v10

    .line 32
    .line 33
    if-nez v4, :cond_0

    .line 34
    .line 35
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 36
    .line 37
    .line 38
    :cond_0
    int-to-long v4, v5

    .line 39
    add-long/2addr v4, v2

    .line 40
    invoke-virtual {v1, v4, v5}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 44
    .line 45
    .line 46
    move-result v8

    .line 47
    new-array v9, v8, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;

    .line 48
    .line 49
    new-array v10, v8, [I

    .line 50
    .line 51
    const/4 v12, 0x0

    .line 52
    :goto_0
    const/4 v13, 0x4

    .line 53
    if-ge v12, v8, :cond_1

    .line 54
    .line 55
    new-instance v14, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;

    .line 56
    .line 57
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    sget-object v15, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 61
    .line 62
    invoke-virtual {v1, v13, v15}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v13

    .line 66
    iput-object v13, v14, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;->a:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 69
    .line 70
    .line 71
    move-result v13

    .line 72
    aput v13, v10, v12

    .line 73
    .line 74
    aput-object v14, v9, v12

    .line 75
    .line 76
    add-int/lit8 v12, v12, 0x1

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_1
    const/4 v12, 0x0

    .line 80
    :goto_1
    const-string v14, ""

    .line 81
    .line 82
    if-ge v12, v8, :cond_8

    .line 83
    .line 84
    aget-object v15, v9, v12

    .line 85
    .line 86
    aget v11, v10, v12

    .line 87
    .line 88
    move-object/from16 v17, v14

    .line 89
    .line 90
    int-to-long v13, v11

    .line 91
    add-long/2addr v13, v4

    .line 92
    invoke-virtual {v1, v13, v14}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 93
    .line 94
    .line 95
    new-instance v11, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;

    .line 96
    .line 97
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 98
    .line 99
    .line 100
    move-wide/from16 v18, v2

    .line 101
    .line 102
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 103
    .line 104
    .line 105
    move-result v2

    .line 106
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    move-wide/from16 v20, v4

    .line 111
    .line 112
    new-array v4, v3, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;

    .line 113
    .line 114
    new-array v5, v3, [I

    .line 115
    .line 116
    move-object/from16 v22, v4

    .line 117
    .line 118
    move-object/from16 v23, v5

    .line 119
    .line 120
    move-object/from16 v4, v17

    .line 121
    .line 122
    const/4 v5, 0x0

    .line 123
    :goto_2
    if-ge v5, v3, :cond_4

    .line 124
    .line 125
    move/from16 v17, v5

    .line 126
    .line 127
    new-instance v5, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;

    .line 128
    .line 129
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 130
    .line 131
    .line 132
    move-object/from16 v24, v9

    .line 133
    .line 134
    sget-object v9, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 135
    .line 136
    move-object/from16 v25, v10

    .line 137
    .line 138
    const/4 v10, 0x4

    .line 139
    invoke-virtual {v1, v10, v9}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v9

    .line 143
    iput-object v9, v5, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->a:Ljava/lang/String;

    .line 144
    .line 145
    if-lez v17, :cond_3

    .line 146
    .line 147
    invoke-virtual {v9, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    move-result v9

    .line 151
    if-lez v9, :cond_2

    .line 152
    .line 153
    goto :goto_3

    .line 154
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 155
    .line 156
    const-string v1, "LangSysRecords not alphabetically sorted by LangSys tag: "

    .line 157
    .line 158
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    iget-object v1, v5, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->a:Ljava/lang/String;

    .line 162
    .line 163
    const-string v2, " <= "

    .line 164
    .line 165
    invoke-static {v0, v1, v2, v4}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    return-void

    .line 173
    :cond_3
    :goto_3
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 174
    .line 175
    .line 176
    move-result v4

    .line 177
    aput v4, v23, v17

    .line 178
    .line 179
    aput-object v5, v22, v17

    .line 180
    .line 181
    iget-object v4, v5, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->a:Ljava/lang/String;

    .line 182
    .line 183
    add-int/lit8 v5, v17, 0x1

    .line 184
    .line 185
    move-object/from16 v9, v24

    .line 186
    .line 187
    move-object/from16 v10, v25

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_4
    move-object/from16 v24, v9

    .line 191
    .line 192
    move-object/from16 v25, v10

    .line 193
    .line 194
    if-eqz v2, :cond_5

    .line 195
    .line 196
    int-to-long v4, v2

    .line 197
    add-long/2addr v4, v13

    .line 198
    invoke-static {v1, v4, v5}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->c(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 199
    .line 200
    .line 201
    move-result-object v2

    .line 202
    iput-object v2, v11, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->a:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 203
    .line 204
    :cond_5
    const/4 v2, 0x0

    .line 205
    :goto_4
    if-ge v2, v3, :cond_6

    .line 206
    .line 207
    aget-object v4, v22, v2

    .line 208
    .line 209
    aget v5, v23, v2

    .line 210
    .line 211
    int-to-long v9, v5

    .line 212
    add-long/2addr v9, v13

    .line 213
    invoke-static {v1, v9, v10}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->c(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    iput-object v5, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 218
    .line 219
    add-int/lit8 v2, v2, 0x1

    .line 220
    .line 221
    goto :goto_4

    .line 222
    :cond_6
    new-instance v2, Ljava/util/LinkedHashMap;

    .line 223
    .line 224
    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 225
    .line 226
    .line 227
    iput-object v2, v11, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->b:Ljava/util/LinkedHashMap;

    .line 228
    .line 229
    const/4 v2, 0x0

    .line 230
    :goto_5
    if-ge v2, v3, :cond_7

    .line 231
    .line 232
    aget-object v4, v22, v2

    .line 233
    .line 234
    iget-object v5, v11, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->b:Ljava/util/LinkedHashMap;

    .line 235
    .line 236
    iget-object v9, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->a:Ljava/lang/String;

    .line 237
    .line 238
    iget-object v4, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 239
    .line 240
    invoke-virtual {v5, v9, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    add-int/lit8 v2, v2, 0x1

    .line 244
    .line 245
    goto :goto_5

    .line 246
    :cond_7
    iput-object v11, v15, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;

    .line 247
    .line 248
    add-int/lit8 v12, v12, 0x1

    .line 249
    .line 250
    move-wide/from16 v2, v18

    .line 251
    .line 252
    move-wide/from16 v4, v20

    .line 253
    .line 254
    move-object/from16 v9, v24

    .line 255
    .line 256
    move-object/from16 v10, v25

    .line 257
    .line 258
    const/4 v13, 0x4

    .line 259
    goto/16 :goto_1

    .line 260
    .line 261
    :cond_8
    move-wide/from16 v18, v2

    .line 262
    .line 263
    move-object/from16 v24, v9

    .line 264
    .line 265
    move-object/from16 v17, v14

    .line 266
    .line 267
    new-instance v2, Ljava/util/LinkedHashMap;

    .line 268
    .line 269
    invoke-direct {v2, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 270
    .line 271
    .line 272
    const/4 v3, 0x0

    .line 273
    :goto_6
    if-ge v3, v8, :cond_9

    .line 274
    .line 275
    aget-object v4, v24, v3

    .line 276
    .line 277
    iget-object v5, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;->a:Ljava/lang/String;

    .line 278
    .line 279
    iget-object v4, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;

    .line 280
    .line 281
    invoke-virtual {v2, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    add-int/lit8 v3, v3, 0x1

    .line 285
    .line 286
    goto :goto_6

    .line 287
    :cond_9
    iput-object v2, v0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->f:Ljava/util/LinkedHashMap;

    .line 288
    .line 289
    int-to-long v2, v6

    .line 290
    add-long v2, v18, v2

    .line 291
    .line 292
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 296
    .line 297
    .line 298
    move-result v4

    .line 299
    new-array v5, v4, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 300
    .line 301
    new-array v6, v4, [I

    .line 302
    .line 303
    move-object/from16 v14, v17

    .line 304
    .line 305
    const/4 v8, 0x0

    .line 306
    :goto_7
    const-string v9, "PdfBox-Android"

    .line 307
    .line 308
    if-ge v8, v4, :cond_c

    .line 309
    .line 310
    new-instance v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 311
    .line 312
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 313
    .line 314
    .line 315
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 316
    .line 317
    const/4 v12, 0x4

    .line 318
    invoke-virtual {v1, v12, v11}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v11

    .line 322
    iput-object v11, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 323
    .line 324
    if-lez v8, :cond_a

    .line 325
    .line 326
    invoke-virtual {v11, v14}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 327
    .line 328
    .line 329
    move-result v11

    .line 330
    if-gez v11, :cond_a

    .line 331
    .line 332
    iget-object v11, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 333
    .line 334
    const-string v13, "\\w{4}"

    .line 335
    .line 336
    invoke-virtual {v11, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 337
    .line 338
    .line 339
    move-result v11

    .line 340
    const-string v15, " < "

    .line 341
    .line 342
    const-string v12, "FeatureRecord array not alphabetically sorted by FeatureTag: "

    .line 343
    .line 344
    if-eqz v11, :cond_b

    .line 345
    .line 346
    invoke-virtual {v14, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 347
    .line 348
    .line 349
    move-result v11

    .line 350
    if-eqz v11, :cond_b

    .line 351
    .line 352
    new-instance v11, Ljava/lang/StringBuilder;

    .line 353
    .line 354
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    iget-object v12, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 358
    .line 359
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    .line 364
    .line 365
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    .line 367
    .line 368
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 369
    .line 370
    .line 371
    move-result-object v11

    .line 372
    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    .line 374
    .line 375
    :cond_a
    const/4 v11, 0x0

    .line 376
    goto :goto_8

    .line 377
    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    .line 378
    .line 379
    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 380
    .line 381
    .line 382
    iget-object v3, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 383
    .line 384
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    .line 386
    .line 387
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    .line 392
    .line 393
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v2

    .line 397
    invoke-static {v9, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    .line 399
    .line 400
    const/4 v11, 0x0

    .line 401
    new-array v5, v11, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 402
    .line 403
    goto :goto_b

    .line 404
    :goto_8
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 405
    .line 406
    .line 407
    move-result v9

    .line 408
    aput v9, v6, v8

    .line 409
    .line 410
    aput-object v10, v5, v8

    .line 411
    .line 412
    iget-object v14, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 413
    .line 414
    add-int/lit8 v8, v8, 0x1

    .line 415
    .line 416
    goto :goto_7

    .line 417
    :cond_c
    const/4 v11, 0x0

    .line 418
    move v8, v11

    .line 419
    :goto_9
    if-ge v8, v4, :cond_e

    .line 420
    .line 421
    aget-object v10, v5, v8

    .line 422
    .line 423
    aget v12, v6, v8

    .line 424
    .line 425
    int-to-long v12, v12

    .line 426
    add-long/2addr v12, v2

    .line 427
    invoke-virtual {v1, v12, v13}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 428
    .line 429
    .line 430
    new-instance v12, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;

    .line 431
    .line 432
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 433
    .line 434
    .line 435
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 436
    .line 437
    .line 438
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 439
    .line 440
    .line 441
    move-result v13

    .line 442
    new-array v14, v13, [I

    .line 443
    .line 444
    iput-object v14, v12, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;->a:[I

    .line 445
    .line 446
    move v14, v11

    .line 447
    :goto_a
    if-ge v14, v13, :cond_d

    .line 448
    .line 449
    iget-object v15, v12, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;->a:[I

    .line 450
    .line 451
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 452
    .line 453
    .line 454
    move-result v16

    .line 455
    aput v16, v15, v14

    .line 456
    .line 457
    add-int/lit8 v14, v14, 0x1

    .line 458
    .line 459
    goto :goto_a

    .line 460
    :cond_d
    iput-object v12, v10, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;

    .line 461
    .line 462
    add-int/lit8 v8, v8, 0x1

    .line 463
    .line 464
    goto :goto_9

    .line 465
    :cond_e
    :goto_b
    iput-object v5, v0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->g:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 466
    .line 467
    int-to-long v2, v7

    .line 468
    add-long v2, v18, v2

    .line 469
    .line 470
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 474
    .line 475
    .line 476
    move-result v4

    .line 477
    new-array v5, v4, [I

    .line 478
    .line 479
    move v6, v11

    .line 480
    :goto_c
    if-ge v6, v4, :cond_f

    .line 481
    .line 482
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 483
    .line 484
    .line 485
    move-result v7

    .line 486
    aput v7, v5, v6

    .line 487
    .line 488
    add-int/lit8 v6, v6, 0x1

    .line 489
    .line 490
    goto :goto_c

    .line 491
    :cond_f
    new-array v6, v4, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;

    .line 492
    .line 493
    move v7, v11

    .line 494
    :goto_d
    if-ge v7, v4, :cond_17

    .line 495
    .line 496
    aget v8, v5, v7

    .line 497
    .line 498
    int-to-long v12, v8

    .line 499
    add-long/2addr v12, v2

    .line 500
    invoke-virtual {v1, v12, v13}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 501
    .line 502
    .line 503
    new-instance v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;

    .line 504
    .line 505
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 506
    .line 507
    .line 508
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 509
    .line 510
    .line 511
    move-result v10

    .line 512
    iput v10, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->a:I

    .line 513
    .line 514
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 515
    .line 516
    .line 517
    move-result v10

    .line 518
    iput v10, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->b:I

    .line 519
    .line 520
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 521
    .line 522
    .line 523
    move-result v10

    .line 524
    new-array v14, v10, [I

    .line 525
    .line 526
    move v15, v11

    .line 527
    :goto_e
    if-ge v15, v10, :cond_10

    .line 528
    .line 529
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 530
    .line 531
    .line 532
    move-result v16

    .line 533
    aput v16, v14, v15

    .line 534
    .line 535
    add-int/lit8 v15, v15, 0x1

    .line 536
    .line 537
    goto :goto_e

    .line 538
    :cond_10
    iget v15, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->b:I

    .line 539
    .line 540
    and-int/lit8 v15, v15, 0x10

    .line 541
    .line 542
    if-eqz v15, :cond_11

    .line 543
    .line 544
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 545
    .line 546
    .line 547
    move-result v15

    .line 548
    iput v15, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->c:I

    .line 549
    .line 550
    :cond_11
    new-array v15, v10, [Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;

    .line 551
    .line 552
    iput-object v15, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->d:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;

    .line 553
    .line 554
    iget v15, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->a:I

    .line 555
    .line 556
    const/4 v11, 0x1

    .line 557
    if-eq v15, v11, :cond_13

    .line 558
    .line 559
    new-instance v10, Ljava/lang/StringBuilder;

    .line 560
    .line 561
    const-string v11, "Type "

    .line 562
    .line 563
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 564
    .line 565
    .line 566
    iget v11, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->a:I

    .line 567
    .line 568
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 569
    .line 570
    .line 571
    const-string v11, " GSUB lookup table is not supported and will be ignored"

    .line 572
    .line 573
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 574
    .line 575
    .line 576
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 577
    .line 578
    .line 579
    move-result-object v10

    .line 580
    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    .line 582
    .line 583
    :cond_12
    move-wide/from16 v17, v2

    .line 584
    .line 585
    move/from16 v21, v4

    .line 586
    .line 587
    move-object/from16 v22, v5

    .line 588
    .line 589
    goto/16 :goto_12

    .line 590
    .line 591
    :cond_13
    const/4 v15, 0x0

    .line 592
    :goto_f
    if-ge v15, v10, :cond_12

    .line 593
    .line 594
    iget-object v11, v8, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->d:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;

    .line 595
    .line 596
    move-wide/from16 v17, v2

    .line 597
    .line 598
    aget v2, v14, v15

    .line 599
    .line 600
    int-to-long v2, v2

    .line 601
    add-long/2addr v2, v12

    .line 602
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 603
    .line 604
    .line 605
    move-wide/from16 v19, v2

    .line 606
    .line 607
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 608
    .line 609
    .line 610
    move-result v2

    .line 611
    const/4 v3, 0x1

    .line 612
    if-eq v2, v3, :cond_16

    .line 613
    .line 614
    const/4 v3, 0x2

    .line 615
    if-ne v2, v3, :cond_15

    .line 616
    .line 617
    new-instance v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat2;

    .line 618
    .line 619
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 620
    .line 621
    .line 622
    iput v2, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->a:I

    .line 623
    .line 624
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 625
    .line 626
    .line 627
    move-result v2

    .line 628
    move/from16 v21, v4

    .line 629
    .line 630
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 631
    .line 632
    .line 633
    move-result v4

    .line 634
    move-object/from16 v22, v5

    .line 635
    .line 636
    new-array v5, v4, [I

    .line 637
    .line 638
    iput-object v5, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat2;->c:[I

    .line 639
    .line 640
    const/4 v5, 0x0

    .line 641
    :goto_10
    if-ge v5, v4, :cond_14

    .line 642
    .line 643
    move/from16 v23, v4

    .line 644
    .line 645
    iget-object v4, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat2;->c:[I

    .line 646
    .line 647
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 648
    .line 649
    .line 650
    move-result v24

    .line 651
    aput v24, v4, v5

    .line 652
    .line 653
    add-int/lit8 v5, v5, 0x1

    .line 654
    .line 655
    move/from16 v4, v23

    .line 656
    .line 657
    goto :goto_10

    .line 658
    :cond_14
    int-to-long v4, v2

    .line 659
    add-long v4, v19, v4

    .line 660
    .line 661
    invoke-static {v1, v4, v5}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;

    .line 662
    .line 663
    .line 664
    move-result-object v2

    .line 665
    iput-object v2, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;

    .line 666
    .line 667
    goto :goto_11

    .line 668
    :cond_15
    const-string v0, "Unknown substFormat: "

    .line 669
    .line 670
    invoke-static {v2, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 671
    .line 672
    .line 673
    move-result-object v0

    .line 674
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 675
    .line 676
    .line 677
    return-void

    .line 678
    :cond_16
    move/from16 v21, v4

    .line 679
    .line 680
    move-object/from16 v22, v5

    .line 681
    .line 682
    new-instance v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat1;

    .line 683
    .line 684
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 685
    .line 686
    .line 687
    iput v2, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->a:I

    .line 688
    .line 689
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 690
    .line 691
    .line 692
    move-result v2

    .line 693
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 694
    .line 695
    .line 696
    move-result v4

    .line 697
    iput-short v4, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTypeSingleSubstFormat1;->c:S

    .line 698
    .line 699
    int-to-long v4, v2

    .line 700
    add-long v4, v19, v4

    .line 701
    .line 702
    invoke-static {v1, v4, v5}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;J)Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;

    .line 703
    .line 704
    .line 705
    move-result-object v2

    .line 706
    iput-object v2, v3, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;

    .line 707
    .line 708
    :goto_11
    aput-object v3, v11, v15

    .line 709
    .line 710
    add-int/lit8 v15, v15, 0x1

    .line 711
    .line 712
    move-wide/from16 v2, v17

    .line 713
    .line 714
    move/from16 v4, v21

    .line 715
    .line 716
    move-object/from16 v5, v22

    .line 717
    .line 718
    const/4 v11, 0x1

    .line 719
    goto :goto_f

    .line 720
    :goto_12
    aput-object v8, v6, v7

    .line 721
    .line 722
    add-int/lit8 v7, v7, 0x1

    .line 723
    .line 724
    move-wide/from16 v2, v17

    .line 725
    .line 726
    move/from16 v4, v21

    .line 727
    .line 728
    move-object/from16 v5, v22

    .line 729
    .line 730
    const/4 v11, 0x0

    .line 731
    goto/16 :goto_d

    .line 732
    .line 733
    :cond_17
    iput-object v6, v0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->h:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;

    .line 734
    .line 735
    return-void
.end method
