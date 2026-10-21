.class public Lcom/tom_roush/fontbox/cmap/CMapParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;,
        Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;
    }
.end annotation


# instance fields
.field public final a:[B

.field public b:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x200

    .line 5
    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->a:[B

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->b:Z

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x200

    .line 15
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->a:[B

    const/4 p1, 0x1

    .line 16
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->b:Z

    return-void
.end method

.method public static b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    const-string p1, "Error : ~"

    .line 11
    .line 12
    const-string v0, " contains an unexpected operator : "

    .line 13
    .line 14
    invoke-static {p1, p2, v0, p0}, Lw9;->f(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public static c([B)I
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    aget-byte v0, p0, v0

    .line 3
    .line 4
    and-int/lit16 v0, v0, 0xff

    .line 5
    .line 6
    array-length v1, p0

    .line 7
    const/4 v2, 0x2

    .line 8
    if-ne v1, v2, :cond_0

    .line 9
    .line 10
    shl-int/lit8 v0, v0, 0x8

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    aget-byte p0, p0, v1

    .line 14
    .line 15
    and-int/lit16 p0, p0, 0xff

    .line 16
    .line 17
    add-int/2addr v0, p0

    .line 18
    :cond_0
    return v0
.end method

.method public static e(IZ[B)Z
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lez p0, :cond_1

    .line 3
    .line 4
    aget-byte v1, p2, p0

    .line 5
    .line 6
    const/16 v2, 0xff

    .line 7
    .line 8
    and-int/2addr v1, v2

    .line 9
    if-ne v1, v2, :cond_1

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    return v1

    .line 15
    :cond_0
    aput-byte v1, p2, p0

    .line 16
    .line 17
    sub-int/2addr p0, v0

    .line 18
    invoke-static {p0, p1, p2}, Lcom/tom_roush/fontbox/cmap/CMapParser;->e(IZ[B)Z

    .line 19
    .line 20
    .line 21
    return v0

    .line 22
    :cond_1
    aget-byte p1, p2, p0

    .line 23
    .line 24
    add-int/2addr p1, v0

    .line 25
    int-to-byte p1, p1

    .line 26
    aput-byte p1, p2, p0

    .line 27
    .line 28
    return v0
.end method

.method public static f(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x25

    .line 2
    .line 3
    if-eq p0, v0, :cond_0

    .line 4
    .line 5
    const/16 v0, 0x2f

    .line 6
    .line 7
    if-eq p0, v0, :cond_0

    .line 8
    .line 9
    const/16 v0, 0x3c

    .line 10
    .line 11
    if-eq p0, v0, :cond_0

    .line 12
    .line 13
    const/16 v0, 0x3e

    .line 14
    .line 15
    if-eq p0, v0, :cond_0

    .line 16
    .line 17
    const/16 v0, 0x5b

    .line 18
    .line 19
    if-eq p0, v0, :cond_0

    .line 20
    .line 21
    const/16 v0, 0x5d

    .line 22
    .line 23
    if-eq p0, v0, :cond_0

    .line 24
    .line 25
    const/16 v0, 0x7b

    .line 26
    .line 27
    if-eq p0, v0, :cond_0

    .line 28
    .line 29
    const/16 v0, 0x7d

    .line 30
    .line 31
    if-eq p0, v0, :cond_0

    .line 32
    .line 33
    const/16 v0, 0x28

    .line 34
    .line 35
    if-eq p0, v0, :cond_0

    .line 36
    .line 37
    const/16 v0, 0x29

    .line 38
    .line 39
    if-eq p0, v0, :cond_0

    .line 40
    .line 41
    const/4 p0, 0x0

    .line 42
    return p0

    .line 43
    :cond_0
    const/4 p0, 0x1

    .line 44
    return p0
.end method

.method public static g(I)Z
    .locals 1

    .line 1
    const/4 v0, -0x1

    .line 2
    if-eq p0, v0, :cond_1

    .line 3
    .line 4
    const/16 v0, 0x20

    .line 5
    .line 6
    if-eq p0, v0, :cond_1

    .line 7
    .line 8
    const/16 v0, 0xd

    .line 9
    .line 10
    if-eq p0, v0, :cond_1

    .line 11
    .line 12
    const/16 v0, 0xa

    .line 13
    .line 14
    if-ne p0, v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0

    .line 19
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 20
    return p0
.end method


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/cmap/CMap;[BI[B)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    if-ge v1, p3, :cond_2

    .line 4
    .line 5
    new-instance v2, Ljava/lang/String;

    .line 6
    .line 7
    array-length v3, p4

    .line 8
    const/4 v4, 0x1

    .line 9
    if-ne v3, v4, :cond_0

    .line 10
    .line 11
    sget-object v3, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    sget-object v3, Lcom/tom_roush/fontbox/util/Charsets;->c:Ljava/nio/charset/Charset;

    .line 15
    .line 16
    :goto_1
    invoke-direct {v2, p4, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, v2, p2}, Lcom/tom_roush/fontbox/cmap/CMap;->a(Ljava/lang/String;[B)V

    .line 20
    .line 21
    .line 22
    array-length v2, p4

    .line 23
    sub-int/2addr v2, v4

    .line 24
    iget-boolean v3, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->b:Z

    .line 25
    .line 26
    invoke-static {v2, v3, p4}, Lcom/tom_roush/fontbox/cmap/CMapParser;->e(IZ[B)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-nez v2, :cond_1

    .line 31
    .line 32
    goto :goto_2

    .line 33
    :cond_1
    array-length v2, p2

    .line 34
    sub-int/2addr v2, v4

    .line 35
    invoke-static {v2, v0, p2}, Lcom/tom_roush/fontbox/cmap/CMapParser;->e(IZ[B)Z

    .line 36
    .line 37
    .line 38
    add-int/lit8 v1, v1, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_2
    :goto_2
    return-void
.end method

.method public final d(Ljava/lang/String;)Ljava/io/BufferedInputStream;
    .locals 2

    .line 1
    invoke-static {}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    new-instance p0, Ljava/io/BufferedInputStream;

    .line 8
    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v1, "com/tom_roush/fontbox/resources/cmap/"

    .line 12
    .line 13
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p1}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->a(Ljava/lang/String;)Ljava/io/InputStream;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-direct {p0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 28
    .line 29
    .line 30
    return-object p0

    .line 31
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    const-string v1, "/com/tom_roush/fontbox/resources/cmap/"

    .line 38
    .line 39
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    if-eqz p0, :cond_1

    .line 54
    .line 55
    new-instance p1, Ljava/io/BufferedInputStream;

    .line 56
    .line 57
    invoke-direct {p1, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 58
    .line 59
    .line 60
    return-object p1

    .line 61
    :cond_1
    const-string p0, "Error: Could not find referenced cmap stream "

    .line 62
    .line 63
    invoke-static {p0, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    const/4 p0, 0x0

    .line 71
    return-object p0
.end method

.method public final h(Ljava/io/FilterInputStream;)Lcom/tom_roush/fontbox/cmap/CMap;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/io/PushbackInputStream;

    .line 4
    .line 5
    move-object/from16 v2, p1

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;)V

    .line 8
    .line 9
    .line 10
    new-instance v2, Lcom/tom_roush/fontbox/cmap/CMap;

    .line 11
    .line 12
    invoke-direct {v2}, Lcom/tom_roush/fontbox/cmap/CMap;-><init>()V

    .line 13
    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    move-object v4, v3

    .line 17
    :goto_0
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    if-eqz v5, :cond_2a

    .line 22
    .line 23
    instance-of v6, v5, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 24
    .line 25
    if-eqz v6, :cond_21

    .line 26
    .line 27
    move-object v6, v5

    .line 28
    check-cast v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 29
    .line 30
    iget-object v6, v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;->a:Ljava/lang/String;

    .line 31
    .line 32
    const-string v7, "endcmap"

    .line 33
    .line 34
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v7

    .line 38
    if-eqz v7, :cond_0

    .line 39
    .line 40
    goto/16 :goto_12

    .line 41
    .line 42
    :cond_0
    if-eqz v4, :cond_19

    .line 43
    .line 44
    const-string v7, "usecmap"

    .line 45
    .line 46
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    const/4 v8, 0x0

    .line 51
    iget-object v9, v2, Lcom/tom_roush/fontbox/cmap/CMap;->g:Ljava/util/ArrayList;

    .line 52
    .line 53
    iget-object v10, v2, Lcom/tom_roush/fontbox/cmap/CMap;->j:Ljava/util/HashMap;

    .line 54
    .line 55
    iget-object v11, v2, Lcom/tom_roush/fontbox/cmap/CMap;->k:Ljava/util/ArrayList;

    .line 56
    .line 57
    if-eqz v7, :cond_2

    .line 58
    .line 59
    instance-of v7, v4, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 60
    .line 61
    if-eqz v7, :cond_2

    .line 62
    .line 63
    check-cast v4, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 64
    .line 65
    iget-object v4, v4, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 66
    .line 67
    invoke-virtual {v0, v4}, Lcom/tom_roush/fontbox/cmap/CMapParser;->d(Ljava/lang/String;)Ljava/io/BufferedInputStream;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    invoke-virtual {v0, v4}, Lcom/tom_roush/fontbox/cmap/CMapParser;->h(Ljava/io/FilterInputStream;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    iget-object v6, v4, Lcom/tom_roush/fontbox/cmap/CMap;->g:Ljava/util/ArrayList;

    .line 76
    .line 77
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 78
    .line 79
    .line 80
    move-result v7

    .line 81
    :goto_1
    if-ge v8, v7, :cond_1

    .line 82
    .line 83
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v12

    .line 87
    add-int/lit8 v8, v8, 0x1

    .line 88
    .line 89
    check-cast v12, Lcom/tom_roush/fontbox/cmap/CodespaceRange;

    .line 90
    .line 91
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    iget v13, v2, Lcom/tom_roush/fontbox/cmap/CMap;->f:I

    .line 95
    .line 96
    iget v14, v12, Lcom/tom_roush/fontbox/cmap/CodespaceRange;->c:I

    .line 97
    .line 98
    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    .line 99
    .line 100
    .line 101
    move-result v13

    .line 102
    iput v13, v2, Lcom/tom_roush/fontbox/cmap/CMap;->f:I

    .line 103
    .line 104
    iget v13, v2, Lcom/tom_roush/fontbox/cmap/CMap;->e:I

    .line 105
    .line 106
    iget v12, v12, Lcom/tom_roush/fontbox/cmap/CodespaceRange;->c:I

    .line 107
    .line 108
    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    .line 109
    .line 110
    .line 111
    move-result v12

    .line 112
    iput v12, v2, Lcom/tom_roush/fontbox/cmap/CMap;->e:I

    .line 113
    .line 114
    goto :goto_1

    .line 115
    :cond_1
    iget-object v6, v2, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 116
    .line 117
    iget-object v7, v4, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 118
    .line 119
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 120
    .line 121
    .line 122
    iget-object v6, v4, Lcom/tom_roush/fontbox/cmap/CMap;->j:Ljava/util/HashMap;

    .line 123
    .line 124
    invoke-virtual {v10, v6}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 125
    .line 126
    .line 127
    iget-object v4, v4, Lcom/tom_roush/fontbox/cmap/CMap;->k:Ljava/util/ArrayList;

    .line 128
    .line 129
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 130
    .line 131
    .line 132
    goto/16 :goto_c

    .line 133
    .line 134
    :cond_2
    instance-of v7, v4, Ljava/lang/Number;

    .line 135
    .line 136
    if-eqz v7, :cond_19

    .line 137
    .line 138
    const-string v7, "begincodespacerange"

    .line 139
    .line 140
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result v7

    .line 144
    const-string v12, "start range missing"

    .line 145
    .line 146
    if-eqz v7, :cond_5

    .line 147
    .line 148
    check-cast v4, Ljava/lang/Number;

    .line 149
    .line 150
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 151
    .line 152
    .line 153
    move-result v6

    .line 154
    if-ge v8, v6, :cond_19

    .line 155
    .line 156
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v6

    .line 160
    instance-of v7, v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 161
    .line 162
    if-eqz v7, :cond_3

    .line 163
    .line 164
    check-cast v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 165
    .line 166
    const-string v4, "endcodespacerange"

    .line 167
    .line 168
    const-string v7, "codespacerange"

    .line 169
    .line 170
    invoke-static {v6, v4, v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    goto/16 :goto_c

    .line 174
    .line 175
    :cond_3
    instance-of v7, v6, [B

    .line 176
    .line 177
    if-eqz v7, :cond_4

    .line 178
    .line 179
    check-cast v6, [B

    .line 180
    .line 181
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v7

    .line 185
    check-cast v7, [B

    .line 186
    .line 187
    :try_start_0
    new-instance v10, Lcom/tom_roush/fontbox/cmap/CodespaceRange;

    .line 188
    .line 189
    invoke-direct {v10, v6, v7}, Lcom/tom_roush/fontbox/cmap/CodespaceRange;-><init>([B[B)V

    .line 190
    .line 191
    .line 192
    iget v6, v10, Lcom/tom_roush/fontbox/cmap/CodespaceRange;->c:I

    .line 193
    .line 194
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    iget v7, v2, Lcom/tom_roush/fontbox/cmap/CMap;->f:I

    .line 198
    .line 199
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    .line 200
    .line 201
    .line 202
    move-result v7

    .line 203
    iput v7, v2, Lcom/tom_roush/fontbox/cmap/CMap;->f:I

    .line 204
    .line 205
    iget v7, v2, Lcom/tom_roush/fontbox/cmap/CMap;->e:I

    .line 206
    .line 207
    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    .line 208
    .line 209
    .line 210
    move-result v6

    .line 211
    iput v6, v2, Lcom/tom_roush/fontbox/cmap/CMap;->e:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    .line 213
    add-int/lit8 v8, v8, 0x1

    .line 214
    .line 215
    goto :goto_2

    .line 216
    :catch_0
    move-exception v0

    .line 217
    new-instance v1, Ljava/io/IOException;

    .line 218
    .line 219
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 220
    .line 221
    .line 222
    throw v1

    .line 223
    :cond_4
    invoke-static {v12}, Lky0;->g(Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    return-object v3

    .line 227
    :cond_5
    const-string v7, "beginbfchar"

    .line 228
    .line 229
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v7

    .line 233
    const/4 v9, 0x1

    .line 234
    if-eqz v7, :cond_b

    .line 235
    .line 236
    check-cast v4, Ljava/lang/Number;

    .line 237
    .line 238
    :goto_3
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 239
    .line 240
    .line 241
    move-result v6

    .line 242
    if-ge v8, v6, :cond_19

    .line 243
    .line 244
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    move-result-object v6

    .line 248
    instance-of v7, v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 249
    .line 250
    if-eqz v7, :cond_6

    .line 251
    .line 252
    check-cast v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 253
    .line 254
    const-string v4, "endbfchar"

    .line 255
    .line 256
    const-string v7, "bfchar"

    .line 257
    .line 258
    invoke-static {v6, v4, v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    goto/16 :goto_c

    .line 262
    .line 263
    :cond_6
    instance-of v7, v6, [B

    .line 264
    .line 265
    if-eqz v7, :cond_a

    .line 266
    .line 267
    check-cast v6, [B

    .line 268
    .line 269
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v7

    .line 273
    instance-of v10, v7, [B

    .line 274
    .line 275
    if-eqz v10, :cond_8

    .line 276
    .line 277
    check-cast v7, [B

    .line 278
    .line 279
    new-instance v10, Ljava/lang/String;

    .line 280
    .line 281
    array-length v11, v7

    .line 282
    if-ne v11, v9, :cond_7

    .line 283
    .line 284
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 285
    .line 286
    goto :goto_4

    .line 287
    :cond_7
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->c:Ljava/nio/charset/Charset;

    .line 288
    .line 289
    :goto_4
    invoke-direct {v10, v7, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 290
    .line 291
    .line 292
    invoke-virtual {v2, v10, v6}, Lcom/tom_roush/fontbox/cmap/CMap;->a(Ljava/lang/String;[B)V

    .line 293
    .line 294
    .line 295
    goto :goto_5

    .line 296
    :cond_8
    instance-of v10, v7, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 297
    .line 298
    if-eqz v10, :cond_9

    .line 299
    .line 300
    check-cast v7, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 301
    .line 302
    iget-object v7, v7, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 303
    .line 304
    invoke-virtual {v2, v7, v6}, Lcom/tom_roush/fontbox/cmap/CMap;->a(Ljava/lang/String;[B)V

    .line 305
    .line 306
    .line 307
    :goto_5
    add-int/lit8 v8, v8, 0x1

    .line 308
    .line 309
    goto :goto_3

    .line 310
    :cond_9
    const-string v0, "Error parsing CMap beginbfchar, expected{COSString or COSName} and not "

    .line 311
    .line 312
    invoke-static {v7, v0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    return-object v3

    .line 320
    :cond_a
    const-string v0, "input code missing"

    .line 321
    .line 322
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    return-object v3

    .line 326
    :cond_b
    const-string v7, "beginbfrange"

    .line 327
    .line 328
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    move-result v7

    .line 332
    const-string v13, "start code missing"

    .line 333
    .line 334
    const/4 v14, 0x2

    .line 335
    if-eqz v7, :cond_15

    .line 336
    .line 337
    check-cast v4, Ljava/lang/Number;

    .line 338
    .line 339
    move v6, v8

    .line 340
    :goto_6
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 341
    .line 342
    .line 343
    move-result v7

    .line 344
    if-ge v6, v7, :cond_19

    .line 345
    .line 346
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v7

    .line 350
    instance-of v10, v7, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 351
    .line 352
    const-string v11, "bfrange"

    .line 353
    .line 354
    const-string v12, "endbfrange"

    .line 355
    .line 356
    if-eqz v10, :cond_c

    .line 357
    .line 358
    check-cast v7, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 359
    .line 360
    invoke-static {v7, v12, v11}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    goto/16 :goto_c

    .line 364
    .line 365
    :cond_c
    instance-of v10, v7, [B

    .line 366
    .line 367
    if-eqz v10, :cond_14

    .line 368
    .line 369
    check-cast v7, [B

    .line 370
    .line 371
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 372
    .line 373
    .line 374
    move-result-object v10

    .line 375
    instance-of v15, v10, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 376
    .line 377
    if-eqz v15, :cond_d

    .line 378
    .line 379
    check-cast v10, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 380
    .line 381
    invoke-static {v10, v12, v11}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    goto/16 :goto_c

    .line 385
    .line 386
    :cond_d
    instance-of v11, v10, [B

    .line 387
    .line 388
    if-eqz v11, :cond_13

    .line 389
    .line 390
    check-cast v10, [B

    .line 391
    .line 392
    array-length v11, v7

    .line 393
    invoke-static {v11, v7}, Lcom/tom_roush/fontbox/cmap/CMap;->c(I[B)I

    .line 394
    .line 395
    .line 396
    move-result v11

    .line 397
    array-length v12, v10

    .line 398
    invoke-static {v12, v10}, Lcom/tom_roush/fontbox/cmap/CMap;->c(I[B)I

    .line 399
    .line 400
    .line 401
    move-result v10

    .line 402
    if-ge v10, v11, :cond_e

    .line 403
    .line 404
    goto/16 :goto_c

    .line 405
    .line 406
    :cond_e
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 407
    .line 408
    .line 409
    move-result-object v12

    .line 410
    instance-of v15, v12, Ljava/util/List;

    .line 411
    .line 412
    if-eqz v15, :cond_10

    .line 413
    .line 414
    check-cast v12, Ljava/util/List;

    .line 415
    .line 416
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    .line 417
    .line 418
    .line 419
    move-result v15

    .line 420
    if-nez v15, :cond_12

    .line 421
    .line 422
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 423
    .line 424
    .line 425
    move-result v15

    .line 426
    sub-int/2addr v10, v11

    .line 427
    if-lt v15, v10, :cond_12

    .line 428
    .line 429
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 430
    .line 431
    .line 432
    move-result-object v10

    .line 433
    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 434
    .line 435
    .line 436
    move-result v11

    .line 437
    if-eqz v11, :cond_12

    .line 438
    .line 439
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object v11

    .line 443
    check-cast v11, [B

    .line 444
    .line 445
    new-instance v12, Ljava/lang/String;

    .line 446
    .line 447
    array-length v15, v11

    .line 448
    if-ne v15, v9, :cond_f

    .line 449
    .line 450
    sget-object v15, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 451
    .line 452
    goto :goto_8

    .line 453
    :cond_f
    sget-object v15, Lcom/tom_roush/fontbox/util/Charsets;->c:Ljava/nio/charset/Charset;

    .line 454
    .line 455
    :goto_8
    invoke-direct {v12, v11, v15}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 456
    .line 457
    .line 458
    invoke-virtual {v2, v12, v7}, Lcom/tom_roush/fontbox/cmap/CMap;->a(Ljava/lang/String;[B)V

    .line 459
    .line 460
    .line 461
    array-length v11, v7

    .line 462
    sub-int/2addr v11, v9

    .line 463
    invoke-static {v11, v8, v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->e(IZ[B)Z

    .line 464
    .line 465
    .line 466
    goto :goto_7

    .line 467
    :cond_10
    instance-of v15, v12, [B

    .line 468
    .line 469
    if-eqz v15, :cond_12

    .line 470
    .line 471
    check-cast v12, [B

    .line 472
    .line 473
    array-length v15, v12

    .line 474
    if-lez v15, :cond_12

    .line 475
    .line 476
    array-length v15, v12

    .line 477
    if-ne v15, v14, :cond_11

    .line 478
    .line 479
    if-nez v11, :cond_11

    .line 480
    .line 481
    const v15, 0xffff

    .line 482
    .line 483
    .line 484
    if-ne v10, v15, :cond_11

    .line 485
    .line 486
    aget-byte v15, v12, v8

    .line 487
    .line 488
    if-nez v15, :cond_11

    .line 489
    .line 490
    aget-byte v15, v12, v9

    .line 491
    .line 492
    if-nez v15, :cond_11

    .line 493
    .line 494
    move v10, v8

    .line 495
    :goto_9
    const/16 v11, 0x100

    .line 496
    .line 497
    if-ge v10, v11, :cond_12

    .line 498
    .line 499
    int-to-byte v15, v10

    .line 500
    aput-byte v15, v7, v8

    .line 501
    .line 502
    aput-byte v8, v7, v9

    .line 503
    .line 504
    aput-byte v15, v12, v8

    .line 505
    .line 506
    aput-byte v8, v12, v9

    .line 507
    .line 508
    invoke-virtual {v0, v2, v7, v11, v12}, Lcom/tom_roush/fontbox/cmap/CMapParser;->a(Lcom/tom_roush/fontbox/cmap/CMap;[BI[B)V

    .line 509
    .line 510
    .line 511
    add-int/lit8 v10, v10, 0x1

    .line 512
    .line 513
    goto :goto_9

    .line 514
    :cond_11
    sub-int/2addr v10, v11

    .line 515
    add-int/2addr v10, v9

    .line 516
    invoke-virtual {v0, v2, v7, v10, v12}, Lcom/tom_roush/fontbox/cmap/CMapParser;->a(Lcom/tom_roush/fontbox/cmap/CMap;[BI[B)V

    .line 517
    .line 518
    .line 519
    :cond_12
    add-int/lit8 v6, v6, 0x1

    .line 520
    .line 521
    goto/16 :goto_6

    .line 522
    .line 523
    :cond_13
    const-string v0, "end code missing"

    .line 524
    .line 525
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 526
    .line 527
    .line 528
    return-object v3

    .line 529
    :cond_14
    invoke-static {v13}, Lky0;->g(Ljava/lang/String;)V

    .line 530
    .line 531
    .line 532
    return-object v3

    .line 533
    :cond_15
    const-string v7, "begincidchar"

    .line 534
    .line 535
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 536
    .line 537
    .line 538
    move-result v7

    .line 539
    if-eqz v7, :cond_18

    .line 540
    .line 541
    check-cast v4, Ljava/lang/Number;

    .line 542
    .line 543
    :goto_a
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 544
    .line 545
    .line 546
    move-result v6

    .line 547
    if-ge v8, v6, :cond_19

    .line 548
    .line 549
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 550
    .line 551
    .line 552
    move-result-object v6

    .line 553
    instance-of v7, v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 554
    .line 555
    if-eqz v7, :cond_16

    .line 556
    .line 557
    check-cast v6, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 558
    .line 559
    const-string v4, "endcidchar"

    .line 560
    .line 561
    const-string v7, "cidchar"

    .line 562
    .line 563
    invoke-static {v6, v4, v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    .line 565
    .line 566
    goto :goto_c

    .line 567
    :cond_16
    instance-of v7, v6, [B

    .line 568
    .line 569
    if-eqz v7, :cond_17

    .line 570
    .line 571
    check-cast v6, [B

    .line 572
    .line 573
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 574
    .line 575
    .line 576
    move-result-object v7

    .line 577
    check-cast v7, Ljava/lang/Integer;

    .line 578
    .line 579
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 580
    .line 581
    .line 582
    invoke-static {v6}, Lcom/tom_roush/fontbox/cmap/CMapParser;->c([B)I

    .line 583
    .line 584
    .line 585
    move-result v6

    .line 586
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 587
    .line 588
    .line 589
    move-result-object v6

    .line 590
    invoke-virtual {v10, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    .line 592
    .line 593
    add-int/lit8 v8, v8, 0x1

    .line 594
    .line 595
    goto :goto_a

    .line 596
    :cond_17
    invoke-static {v13}, Lky0;->g(Ljava/lang/String;)V

    .line 597
    .line 598
    .line 599
    return-object v3

    .line 600
    :cond_18
    const-string v7, "begincidrange"

    .line 601
    .line 602
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 603
    .line 604
    .line 605
    move-result v6

    .line 606
    if-eqz v6, :cond_19

    .line 607
    .line 608
    instance-of v6, v4, Ljava/lang/Integer;

    .line 609
    .line 610
    if-eqz v6, :cond_19

    .line 611
    .line 612
    check-cast v4, Ljava/lang/Integer;

    .line 613
    .line 614
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 615
    .line 616
    .line 617
    move-result v4

    .line 618
    move v6, v8

    .line 619
    :goto_b
    if-ge v6, v4, :cond_19

    .line 620
    .line 621
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 622
    .line 623
    .line 624
    move-result-object v7

    .line 625
    instance-of v13, v7, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 626
    .line 627
    if-eqz v13, :cond_1a

    .line 628
    .line 629
    check-cast v7, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 630
    .line 631
    const-string v4, "endcidrange"

    .line 632
    .line 633
    const-string v6, "cidrange"

    .line 634
    .line 635
    invoke-static {v7, v4, v6}, Lcom/tom_roush/fontbox/cmap/CMapParser;->b(Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    .line 637
    .line 638
    :cond_19
    :goto_c
    move-object/from16 p1, v3

    .line 639
    .line 640
    goto/16 :goto_11

    .line 641
    .line 642
    :cond_1a
    instance-of v13, v7, [B

    .line 643
    .line 644
    if-eqz v13, :cond_20

    .line 645
    .line 646
    check-cast v7, [B

    .line 647
    .line 648
    invoke-static {v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->c([B)I

    .line 649
    .line 650
    .line 651
    move-result v13

    .line 652
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 653
    .line 654
    .line 655
    move-result-object v15

    .line 656
    check-cast v15, [B

    .line 657
    .line 658
    move-object/from16 p1, v3

    .line 659
    .line 660
    invoke-static {v15}, Lcom/tom_roush/fontbox/cmap/CMapParser;->c([B)I

    .line 661
    .line 662
    .line 663
    move-result v3

    .line 664
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 665
    .line 666
    .line 667
    move-result-object v16

    .line 668
    move-object/from16 v8, v16

    .line 669
    .line 670
    check-cast v8, Ljava/lang/Integer;

    .line 671
    .line 672
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 673
    .line 674
    .line 675
    move-result v9

    .line 676
    move/from16 v17, v4

    .line 677
    .line 678
    array-length v4, v7

    .line 679
    if-gt v4, v14, :cond_1f

    .line 680
    .line 681
    array-length v4, v15

    .line 682
    if-gt v4, v14, :cond_1f

    .line 683
    .line 684
    if-ne v3, v13, :cond_1c

    .line 685
    .line 686
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 687
    .line 688
    .line 689
    move-result-object v3

    .line 690
    invoke-virtual {v10, v3, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    .line 692
    .line 693
    :cond_1b
    :goto_d
    const/4 v9, 0x0

    .line 694
    const/16 v16, 0x1

    .line 695
    .line 696
    goto :goto_10

    .line 697
    :cond_1c
    int-to-char v4, v13

    .line 698
    int-to-char v3, v3

    .line 699
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    .line 700
    .line 701
    .line 702
    move-result v7

    .line 703
    if-nez v7, :cond_1d

    .line 704
    .line 705
    const/4 v7, 0x1

    .line 706
    invoke-static {v7, v11}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 707
    .line 708
    .line 709
    move-result-object v8

    .line 710
    check-cast v8, Lcom/tom_roush/fontbox/cmap/CIDRange;

    .line 711
    .line 712
    goto :goto_e

    .line 713
    :cond_1d
    move-object/from16 v8, p1

    .line 714
    .line 715
    :goto_e
    if-eqz v8, :cond_1e

    .line 716
    .line 717
    iget-char v7, v8, Lcom/tom_roush/fontbox/cmap/CIDRange;->b:C

    .line 718
    .line 719
    add-int/lit8 v13, v7, 0x1

    .line 720
    .line 721
    if-ne v4, v13, :cond_1e

    .line 722
    .line 723
    iget v13, v8, Lcom/tom_roush/fontbox/cmap/CIDRange;->c:I

    .line 724
    .line 725
    add-int/2addr v13, v7

    .line 726
    iget-char v7, v8, Lcom/tom_roush/fontbox/cmap/CIDRange;->a:C

    .line 727
    .line 728
    sub-int/2addr v13, v7

    .line 729
    const/16 v16, 0x1

    .line 730
    .line 731
    add-int/lit8 v13, v13, 0x1

    .line 732
    .line 733
    if-ne v9, v13, :cond_1e

    .line 734
    .line 735
    iput-char v3, v8, Lcom/tom_roush/fontbox/cmap/CIDRange;->b:C

    .line 736
    .line 737
    goto :goto_d

    .line 738
    :cond_1e
    new-instance v7, Lcom/tom_roush/fontbox/cmap/CIDRange;

    .line 739
    .line 740
    invoke-direct {v7, v4, v3, v9}, Lcom/tom_roush/fontbox/cmap/CIDRange;-><init>(CCI)V

    .line 741
    .line 742
    .line 743
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 744
    .line 745
    .line 746
    goto :goto_d

    .line 747
    :cond_1f
    add-int/2addr v3, v9

    .line 748
    sub-int/2addr v3, v13

    .line 749
    :goto_f
    if-gt v9, v3, :cond_1b

    .line 750
    .line 751
    invoke-static {v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->c([B)I

    .line 752
    .line 753
    .line 754
    move-result v4

    .line 755
    add-int/lit8 v8, v9, 0x1

    .line 756
    .line 757
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 758
    .line 759
    .line 760
    move-result-object v4

    .line 761
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 762
    .line 763
    .line 764
    move-result-object v9

    .line 765
    invoke-virtual {v10, v4, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 766
    .line 767
    .line 768
    array-length v4, v7

    .line 769
    const/16 v16, 0x1

    .line 770
    .line 771
    add-int/lit8 v4, v4, -0x1

    .line 772
    .line 773
    const/4 v9, 0x0

    .line 774
    invoke-static {v4, v9, v7}, Lcom/tom_roush/fontbox/cmap/CMapParser;->e(IZ[B)Z

    .line 775
    .line 776
    .line 777
    move v9, v8

    .line 778
    goto :goto_f

    .line 779
    :goto_10
    add-int/lit8 v6, v6, 0x1

    .line 780
    .line 781
    move-object/from16 v3, p1

    .line 782
    .line 783
    move v8, v9

    .line 784
    move/from16 v9, v16

    .line 785
    .line 786
    move/from16 v4, v17

    .line 787
    .line 788
    goto/16 :goto_b

    .line 789
    .line 790
    :cond_20
    move-object/from16 p1, v3

    .line 791
    .line 792
    invoke-static {v12}, Lky0;->g(Ljava/lang/String;)V

    .line 793
    .line 794
    .line 795
    return-object p1

    .line 796
    :cond_21
    move-object/from16 p1, v3

    .line 797
    .line 798
    instance-of v3, v5, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 799
    .line 800
    if-eqz v3, :cond_29

    .line 801
    .line 802
    move-object v3, v5

    .line 803
    check-cast v3, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 804
    .line 805
    iget-object v3, v3, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 806
    .line 807
    const-string v4, "WMode"

    .line 808
    .line 809
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 810
    .line 811
    .line 812
    move-result v4

    .line 813
    if-eqz v4, :cond_22

    .line 814
    .line 815
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 816
    .line 817
    .line 818
    move-result-object v3

    .line 819
    instance-of v4, v3, Ljava/lang/Integer;

    .line 820
    .line 821
    if-eqz v4, :cond_29

    .line 822
    .line 823
    check-cast v3, Ljava/lang/Integer;

    .line 824
    .line 825
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 826
    .line 827
    .line 828
    move-result v3

    .line 829
    iput v3, v2, Lcom/tom_roush/fontbox/cmap/CMap;->a:I

    .line 830
    .line 831
    goto/16 :goto_11

    .line 832
    .line 833
    :cond_22
    const-string v4, "CMapName"

    .line 834
    .line 835
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 836
    .line 837
    .line 838
    move-result v4

    .line 839
    if-eqz v4, :cond_23

    .line 840
    .line 841
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 842
    .line 843
    .line 844
    move-result-object v3

    .line 845
    instance-of v4, v3, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 846
    .line 847
    if-eqz v4, :cond_29

    .line 848
    .line 849
    check-cast v3, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 850
    .line 851
    iget-object v3, v3, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 852
    .line 853
    iput-object v3, v2, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 854
    .line 855
    goto :goto_11

    .line 856
    :cond_23
    const-string v4, "CMapVersion"

    .line 857
    .line 858
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 859
    .line 860
    .line 861
    move-result v4

    .line 862
    if-eqz v4, :cond_25

    .line 863
    .line 864
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 865
    .line 866
    .line 867
    move-result-object v3

    .line 868
    instance-of v4, v3, Ljava/lang/Number;

    .line 869
    .line 870
    if-eqz v4, :cond_24

    .line 871
    .line 872
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 873
    .line 874
    .line 875
    goto :goto_11

    .line 876
    :cond_24
    instance-of v3, v3, Ljava/lang/String;

    .line 877
    .line 878
    goto :goto_11

    .line 879
    :cond_25
    const-string v4, "CMapType"

    .line 880
    .line 881
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 882
    .line 883
    .line 884
    move-result v4

    .line 885
    if-eqz v4, :cond_26

    .line 886
    .line 887
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 888
    .line 889
    .line 890
    move-result-object v3

    .line 891
    instance-of v3, v3, Ljava/lang/Integer;

    .line 892
    .line 893
    goto :goto_11

    .line 894
    :cond_26
    const-string v4, "Registry"

    .line 895
    .line 896
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 897
    .line 898
    .line 899
    move-result v4

    .line 900
    if-eqz v4, :cond_27

    .line 901
    .line 902
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 903
    .line 904
    .line 905
    move-result-object v3

    .line 906
    instance-of v4, v3, Ljava/lang/String;

    .line 907
    .line 908
    if-eqz v4, :cond_29

    .line 909
    .line 910
    check-cast v3, Ljava/lang/String;

    .line 911
    .line 912
    iput-object v3, v2, Lcom/tom_roush/fontbox/cmap/CMap;->c:Ljava/lang/String;

    .line 913
    .line 914
    goto :goto_11

    .line 915
    :cond_27
    const-string v4, "Ordering"

    .line 916
    .line 917
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 918
    .line 919
    .line 920
    move-result v4

    .line 921
    if-eqz v4, :cond_28

    .line 922
    .line 923
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 924
    .line 925
    .line 926
    move-result-object v3

    .line 927
    instance-of v4, v3, Ljava/lang/String;

    .line 928
    .line 929
    if-eqz v4, :cond_29

    .line 930
    .line 931
    check-cast v3, Ljava/lang/String;

    .line 932
    .line 933
    iput-object v3, v2, Lcom/tom_roush/fontbox/cmap/CMap;->d:Ljava/lang/String;

    .line 934
    .line 935
    goto :goto_11

    .line 936
    :cond_28
    const-string v4, "Supplement"

    .line 937
    .line 938
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 939
    .line 940
    .line 941
    move-result v3

    .line 942
    if-eqz v3, :cond_29

    .line 943
    .line 944
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 945
    .line 946
    .line 947
    move-result-object v3

    .line 948
    instance-of v3, v3, Ljava/lang/Integer;

    .line 949
    .line 950
    :cond_29
    :goto_11
    move-object/from16 v3, p1

    .line 951
    .line 952
    move-object v4, v5

    .line 953
    goto/16 :goto_0

    .line 954
    .line 955
    :cond_2a
    :goto_12
    return-object v2
.end method

.method public final i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;
    .locals 10

    .line 1
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    :goto_0
    const/16 v1, 0x9

    .line 6
    .line 7
    if-eq v0, v1, :cond_1d

    .line 8
    .line 9
    const/16 v1, 0x20

    .line 10
    .line 11
    if-eq v0, v1, :cond_1d

    .line 12
    .line 13
    const/16 v1, 0xd

    .line 14
    .line 15
    if-eq v0, v1, :cond_1d

    .line 16
    .line 17
    const/16 v2, 0xa

    .line 18
    .line 19
    if-ne v0, v2, :cond_0

    .line 20
    .line 21
    goto/16 :goto_c

    .line 22
    .line 23
    :cond_0
    const/4 v3, -0x1

    .line 24
    const/4 v4, 0x0

    .line 25
    if-eq v0, v3, :cond_1c

    .line 26
    .line 27
    const/16 v5, 0x25

    .line 28
    .line 29
    if-eq v0, v5, :cond_1a

    .line 30
    .line 31
    const/16 v1, 0x28

    .line 32
    .line 33
    if-eq v0, v1, :cond_18

    .line 34
    .line 35
    const-string v1, ">>"

    .line 36
    .line 37
    const/16 v2, 0x3c

    .line 38
    .line 39
    const/16 v5, 0x3e

    .line 40
    .line 41
    if-eq v0, v2, :cond_e

    .line 42
    .line 43
    if-eq v0, v5, :cond_c

    .line 44
    .line 45
    const/16 v1, 0x5b

    .line 46
    .line 47
    const-string v2, "]"

    .line 48
    .line 49
    if-eq v0, v1, :cond_a

    .line 50
    .line 51
    const/16 p0, 0x5d

    .line 52
    .line 53
    if-eq v0, p0, :cond_9

    .line 54
    .line 55
    packed-switch v0, :pswitch_data_0

    .line 56
    .line 57
    .line 58
    new-instance p0, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    .line 62
    .line 63
    int-to-char v0, v0

    .line 64
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    :goto_1
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->g(I)Z

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    if-nez v1, :cond_1

    .line 76
    .line 77
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->f(I)Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    if-nez v1, :cond_1

    .line 82
    .line 83
    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    if-nez v1, :cond_1

    .line 88
    .line 89
    int-to-char v0, v0

    .line 90
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    goto :goto_1

    .line 98
    :cond_1
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->f(I)Z

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-nez v1, :cond_2

    .line 103
    .line 104
    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    if-eqz v1, :cond_3

    .line 109
    .line 110
    :cond_2
    invoke-virtual {p1, v0}, Ljava/io/PushbackInputStream;->unread(I)V

    .line 111
    .line 112
    .line 113
    :cond_3
    new-instance p1, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 120
    .line 121
    .line 122
    iput-object p0, p1, Lcom/tom_roush/fontbox/cmap/CMapParser$Operator;->a:Ljava/lang/String;

    .line 123
    .line 124
    return-object p1

    .line 125
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    .line 129
    .line 130
    int-to-char v0, v0

    .line 131
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    :goto_2
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->g(I)Z

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    const/16 v2, 0x2e

    .line 143
    .line 144
    if-nez v1, :cond_5

    .line 145
    .line 146
    int-to-char v1, v0

    .line 147
    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    .line 148
    .line 149
    .line 150
    move-result v3

    .line 151
    if-nez v3, :cond_4

    .line 152
    .line 153
    if-ne v0, v2, :cond_5

    .line 154
    .line 155
    :cond_4
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 159
    .line 160
    .line 161
    move-result v0

    .line 162
    goto :goto_2

    .line 163
    :cond_5
    invoke-virtual {p1, v0}, Ljava/io/PushbackInputStream;->unread(I)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    :try_start_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    .line 171
    .line 172
    .line 173
    move-result p1

    .line 174
    if-ltz p1, :cond_6

    .line 175
    .line 176
    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    return-object p0

    .line 181
    :catch_0
    move-exception p1

    .line 182
    goto :goto_3

    .line 183
    :cond_6
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 184
    .line 185
    .line 186
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    return-object p0

    .line 188
    :goto_3
    new-instance v0, Ljava/io/IOException;

    .line 189
    .line 190
    const-string v1, "Invalid number \'"

    .line 191
    .line 192
    const-string v2, "\'"

    .line 193
    .line 194
    invoke-static {v1, p0, v2}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    invoke-direct {v0, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 199
    .line 200
    .line 201
    throw v0

    .line 202
    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 203
    .line 204
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 205
    .line 206
    .line 207
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 208
    .line 209
    .line 210
    move-result v0

    .line 211
    :goto_4
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->g(I)Z

    .line 212
    .line 213
    .line 214
    move-result v1

    .line 215
    if-nez v1, :cond_7

    .line 216
    .line 217
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->f(I)Z

    .line 218
    .line 219
    .line 220
    move-result v1

    .line 221
    if-nez v1, :cond_7

    .line 222
    .line 223
    int-to-char v0, v0

    .line 224
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 228
    .line 229
    .line 230
    move-result v0

    .line 231
    goto :goto_4

    .line 232
    :cond_7
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->f(I)Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_8

    .line 237
    .line 238
    invoke-virtual {p1, v0}, Ljava/io/PushbackInputStream;->unread(I)V

    .line 239
    .line 240
    .line 241
    :cond_8
    new-instance p1, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 242
    .line 243
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object p0

    .line 247
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 248
    .line 249
    .line 250
    iput-object p0, p1, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 251
    .line 252
    return-object p1

    .line 253
    :cond_9
    return-object v2

    .line 254
    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    .line 255
    .line 256
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v1

    .line 263
    :goto_5
    if-eqz v1, :cond_b

    .line 264
    .line 265
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 266
    .line 267
    .line 268
    move-result v3

    .line 269
    if-nez v3, :cond_b

    .line 270
    .line 271
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    goto :goto_5

    .line 279
    :cond_b
    return-object v0

    .line 280
    :cond_c
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 281
    .line 282
    .line 283
    move-result p0

    .line 284
    if-ne p0, v5, :cond_d

    .line 285
    .line 286
    return-object v1

    .line 287
    :cond_d
    const-string p0, "Error: expected the end of a dictionary."

    .line 288
    .line 289
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 290
    .line 291
    .line 292
    return-object v4

    .line 293
    :cond_e
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 294
    .line 295
    .line 296
    move-result v0

    .line 297
    if-ne v0, v2, :cond_10

    .line 298
    .line 299
    new-instance v0, Ljava/util/HashMap;

    .line 300
    .line 301
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 302
    .line 303
    .line 304
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    move-result-object v2

    .line 308
    :goto_6
    instance-of v3, v2, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 309
    .line 310
    if-eqz v3, :cond_f

    .line 311
    .line 312
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v3

    .line 316
    if-nez v3, :cond_f

    .line 317
    .line 318
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    check-cast v2, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;

    .line 323
    .line 324
    iget-object v2, v2, Lcom/tom_roush/fontbox/cmap/CMapParser$LiteralName;->a:Ljava/lang/String;

    .line 325
    .line 326
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->i(Ljava/io/PushbackInputStream;)Ljava/lang/Object;

    .line 330
    .line 331
    .line 332
    move-result-object v2

    .line 333
    goto :goto_6

    .line 334
    :cond_f
    return-object v0

    .line 335
    :cond_10
    const/16 v1, 0x10

    .line 336
    .line 337
    move v4, v1

    .line 338
    move v2, v3

    .line 339
    :goto_7
    const/4 v6, 0x0

    .line 340
    const/4 v7, 0x1

    .line 341
    iget-object v8, p0, Lcom/tom_roush/fontbox/cmap/CMapParser;->a:[B

    .line 342
    .line 343
    if-eq v0, v3, :cond_17

    .line 344
    .line 345
    if-eq v0, v5, :cond_17

    .line 346
    .line 347
    const/16 v9, 0x30

    .line 348
    .line 349
    if-lt v0, v9, :cond_11

    .line 350
    .line 351
    const/16 v9, 0x39

    .line 352
    .line 353
    if-gt v0, v9, :cond_11

    .line 354
    .line 355
    add-int/lit8 v0, v0, -0x30

    .line 356
    .line 357
    goto :goto_8

    .line 358
    :cond_11
    const/16 v9, 0x41

    .line 359
    .line 360
    if-lt v0, v9, :cond_12

    .line 361
    .line 362
    const/16 v9, 0x46

    .line 363
    .line 364
    if-gt v0, v9, :cond_12

    .line 365
    .line 366
    add-int/lit8 v0, v0, -0x37

    .line 367
    .line 368
    goto :goto_8

    .line 369
    :cond_12
    const/16 v9, 0x61

    .line 370
    .line 371
    if-lt v0, v9, :cond_15

    .line 372
    .line 373
    const/16 v9, 0x66

    .line 374
    .line 375
    if-gt v0, v9, :cond_15

    .line 376
    .line 377
    add-int/lit8 v0, v0, -0x57

    .line 378
    .line 379
    :goto_8
    mul-int/2addr v0, v4

    .line 380
    if-ne v4, v1, :cond_14

    .line 381
    .line 382
    add-int/lit8 v2, v2, 0x1

    .line 383
    .line 384
    array-length v4, v8

    .line 385
    if-ge v2, v4, :cond_13

    .line 386
    .line 387
    aput-byte v6, v8, v2

    .line 388
    .line 389
    move v4, v7

    .line 390
    goto :goto_9

    .line 391
    :cond_13
    new-instance p0, Ljava/io/IOException;

    .line 392
    .line 393
    array-length p1, v8

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    .line 395
    .line 396
    const-string v1, "cmap token ist larger than buffer size "

    .line 397
    .line 398
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 399
    .line 400
    .line 401
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object p1

    .line 408
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    throw p0

    .line 412
    :cond_14
    move v4, v1

    .line 413
    :goto_9
    aget-byte v6, v8, v2

    .line 414
    .line 415
    add-int/2addr v6, v0

    .line 416
    int-to-byte v0, v6

    .line 417
    aput-byte v0, v8, v2

    .line 418
    .line 419
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 420
    .line 421
    .line 422
    move-result v0

    .line 423
    goto :goto_7

    .line 424
    :cond_15
    invoke-static {v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->g(I)Z

    .line 425
    .line 426
    .line 427
    move-result v6

    .line 428
    if-eqz v6, :cond_16

    .line 429
    .line 430
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 431
    .line 432
    .line 433
    move-result v0

    .line 434
    goto :goto_7

    .line 435
    :cond_16
    new-instance p0, Ljava/io/IOException;

    .line 436
    .line 437
    int-to-char p1, v0

    .line 438
    new-instance v1, Ljava/lang/StringBuilder;

    .line 439
    .line 440
    const-string v2, "Error: expected hex character and not "

    .line 441
    .line 442
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 446
    .line 447
    .line 448
    const-string p1, ":"

    .line 449
    .line 450
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    .line 452
    .line 453
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 454
    .line 455
    .line 456
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 457
    .line 458
    .line 459
    move-result-object p1

    .line 460
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 461
    .line 462
    .line 463
    throw p0

    .line 464
    :cond_17
    add-int/2addr v2, v7

    .line 465
    new-array p0, v2, [B

    .line 466
    .line 467
    invoke-static {v8, v6, p0, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 468
    .line 469
    .line 470
    return-object p0

    .line 471
    :cond_18
    new-instance p0, Ljava/lang/StringBuilder;

    .line 472
    .line 473
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 474
    .line 475
    .line 476
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 477
    .line 478
    .line 479
    move-result v0

    .line 480
    :goto_a
    if-eq v0, v3, :cond_19

    .line 481
    .line 482
    const/16 v1, 0x29

    .line 483
    .line 484
    if-eq v0, v1, :cond_19

    .line 485
    .line 486
    int-to-char v0, v0

    .line 487
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 488
    .line 489
    .line 490
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 491
    .line 492
    .line 493
    move-result v0

    .line 494
    goto :goto_a

    .line 495
    :cond_19
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object p0

    .line 499
    return-object p0

    .line 500
    :cond_1a
    new-instance p0, Ljava/lang/StringBuilder;

    .line 501
    .line 502
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 503
    .line 504
    .line 505
    int-to-char v0, v0

    .line 506
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 507
    .line 508
    .line 509
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    .line 510
    .line 511
    .line 512
    move-result v0

    .line 513
    :goto_b
    if-eq v0, v3, :cond_1b

    .line 514
    .line 515
    if-eq v0, v1, :cond_1b

    .line 516
    .line 517
    if-eq v0, v2, :cond_1b

    .line 518
    .line 519
    int-to-char v0, v0

    .line 520
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    .line 524
    .line 525
    .line 526
    move-result v0

    .line 527
    goto :goto_b

    .line 528
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 529
    .line 530
    .line 531
    move-result-object p0

    .line 532
    return-object p0

    .line 533
    :cond_1c
    return-object v4

    .line 534
    :cond_1d
    :goto_c
    invoke-virtual {p1}, Ljava/io/PushbackInputStream;->read()I

    .line 535
    .line 536
    .line 537
    move-result v0

    .line 538
    goto/16 :goto_0

    .line 539
    .line 540
    nop

    .line 541
    :pswitch_data_0
    .packed-switch 0x2f
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
