.class public Lcom/tom_roush/pdfbox/text/PDFTextStripper;
.super Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;,
        Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;,
        Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;
    }
.end annotation


# static fields
# The value of this static final field might be set in the static constructor
.field public static final M:F = 2.0f

# The value of this static final field might be set in the static constructor
.field public static final N:F = 2.5f

.field public static final O:[Ljava/lang/String;

.field public static final P:Ljava/util/HashMap;


# instance fields
.field public final A:Z

.field public B:Z

.field public final C:F

.field public final D:F

.field public final E:F

.field public final F:F

.field public G:Ljava/util/ArrayList;

.field public final H:Ljava/util/ArrayList;

.field public final I:Ljava/util/HashMap;

.field public J:Ljava/io/StringWriter;

.field public K:Z

.field public L:Ljava/util/ArrayList;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public final z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    const-string v1, "Could not close BidiMirroring.txt "

    .line 2
    .line 3
    const-string v2, "PdfBox-Android"

    .line 4
    .line 5
    const-string v3, "Could not parse BidiMirroring.txt, mirroring char map will be empty: "

    .line 6
    .line 7
    const/4 v4, 0x0

    .line 8
    :try_start_0
    const-string v0, "PDFTextStripper"

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    new-instance v5, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v6, ".indent"

    .line 23
    .line 24
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v5
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v0, ".drop"

    .line 44
    .line 45
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v0
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    .line 56
    goto :goto_0

    .line 57
    :catch_0
    move-object v5, v4

    .line 58
    :catch_1
    move-object v0, v4

    .line 59
    :goto_0
    if-eqz v5, :cond_0

    .line 60
    .line 61
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 62
    .line 63
    .line 64
    move-result v6

    .line 65
    if-lez v6, :cond_0

    .line 66
    .line 67
    :try_start_2
    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    sput v5, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->M:F
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 72
    .line 73
    :catch_2
    :cond_0
    if-eqz v0, :cond_1

    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    if-lez v5, :cond_1

    .line 80
    .line 81
    :try_start_3
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    sput v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->N:F
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 86
    .line 87
    :catch_3
    :cond_1
    const-string v13, "[IVXL]+\\."

    .line 88
    .line 89
    const-string v14, "[ivxl]+\\."

    .line 90
    .line 91
    const-string v5, "\\."

    .line 92
    .line 93
    const-string v6, "\\d+\\."

    .line 94
    .line 95
    const-string v7, "\\[\\d+\\]"

    .line 96
    .line 97
    const-string v8, "\\d+\\)"

    .line 98
    .line 99
    const-string v9, "[A-Z]\\."

    .line 100
    .line 101
    const-string v10, "[a-z]\\."

    .line 102
    .line 103
    const-string v11, "[A-Z]\\)"

    .line 104
    .line 105
    const-string v12, "[a-z]\\)"

    .line 106
    .line 107
    filled-new-array/range {v5 .. v14}, [Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sput-object v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->O:[Ljava/lang/String;

    .line 112
    .line 113
    new-instance v0, Ljava/util/HashMap;

    .line 114
    .line 115
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 116
    .line 117
    .line 118
    sput-object v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->P:Ljava/util/HashMap;

    .line 119
    .line 120
    const-string v0, "com/tom_roush/pdfbox/resources/text/BidiMirroring.txt"

    .line 121
    .line 122
    :try_start_4
    invoke-static {}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->b()Z

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    if-eqz v5, :cond_2

    .line 127
    .line 128
    new-instance v5, Ljava/io/BufferedInputStream;

    .line 129
    .line 130
    invoke-static {v0}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->a(Ljava/lang/String;)Ljava/io/InputStream;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    invoke-direct {v5, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 135
    .line 136
    .line 137
    move-object v4, v5

    .line 138
    goto :goto_1

    .line 139
    :catchall_0
    move-exception v0

    .line 140
    move-object v3, v0

    .line 141
    goto :goto_5

    .line 142
    :catch_4
    move-exception v0

    .line 143
    goto :goto_3

    .line 144
    :cond_2
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 145
    .line 146
    const-class v5, Lcom/tom_roush/pdfbox/text/PDFTextStripper;

    .line 147
    .line 148
    const-string v6, "/com/tom_roush/pdfbox/resources/text/BidiMirroring.txt"

    .line 149
    .line 150
    invoke-virtual {v5, v6}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-direct {v0, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 155
    .line 156
    .line 157
    move-object v4, v0

    .line 158
    :goto_1
    invoke-static {v4}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->C(Ljava/io/BufferedInputStream;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 159
    .line 160
    .line 161
    :goto_2
    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5

    .line 162
    .line 163
    .line 164
    goto :goto_4

    .line 165
    :catch_5
    move-exception v0

    .line 166
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    .line 168
    .line 169
    goto :goto_4

    .line 170
    :goto_3
    :try_start_6
    new-instance v5, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 187
    .line 188
    .line 189
    goto :goto_2

    .line 190
    :goto_4
    return-void

    .line 191
    :goto_5
    :try_start_7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    .line 192
    .line 193
    .line 194
    goto :goto_6

    .line 195
    :catch_6
    move-exception v0

    .line 196
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    .line 198
    .line 199
    :goto_6
    throw v3
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "line.separator"

    .line 5
    .line 6
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->m:Ljava/lang/String;

    .line 11
    .line 12
    const-string v1, " "

    .line 13
    .line 14
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->n:Ljava/lang/String;

    .line 15
    .line 16
    const-string v1, ""

    .line 17
    .line 18
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->o:Ljava/lang/String;

    .line 19
    .line 20
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->p:Ljava/lang/String;

    .line 21
    .line 22
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->q:Ljava/lang/String;

    .line 23
    .line 24
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->r:Ljava/lang/String;

    .line 25
    .line 26
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->s:Ljava/lang/String;

    .line 27
    .line 28
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->t:Ljava/lang/String;

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->u:I

    .line 32
    .line 33
    const/4 v1, 0x1

    .line 34
    iput v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->v:I

    .line 35
    .line 36
    const v2, 0x7fffffff

    .line 37
    .line 38
    .line 39
    iput v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->w:I

    .line 40
    .line 41
    const/4 v2, -0x1

    .line 42
    iput v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->x:I

    .line 43
    .line 44
    iput v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->y:I

    .line 45
    .line 46
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->z:Z

    .line 47
    .line 48
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->A:Z

    .line 49
    .line 50
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B:Z

    .line 51
    .line 52
    sget v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->M:F

    .line 53
    .line 54
    iput v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->C:F

    .line 55
    .line 56
    sget v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->N:F

    .line 57
    .line 58
    iput v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->D:F

    .line 59
    .line 60
    const/high16 v0, 0x3f000000    # 0.5f

    .line 61
    .line 62
    iput v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->E:F

    .line 63
    .line 64
    const v0, 0x3e99999a    # 0.3f

    .line 65
    .line 66
    .line 67
    iput v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F:F

    .line 68
    .line 69
    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 71
    .line 72
    new-instance v1, Ljava/util/ArrayList;

    .line 73
    .line 74
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 75
    .line 76
    .line 77
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->H:Ljava/util/ArrayList;

    .line 78
    .line 79
    new-instance v1, Ljava/util/HashMap;

    .line 80
    .line 81
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 82
    .line 83
    .line 84
    iput-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->I:Ljava/util/HashMap;

    .line 85
    .line 86
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->L:Ljava/util/ArrayList;

    .line 87
    .line 88
    return-void
.end method

.method public static B(Ljava/util/ArrayList;)Ljava/util/LinkedList;
    .locals 7

    .line 1
    new-instance v0, Ljava/util/LinkedList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v2, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, 0x0

    .line 21
    :goto_0
    if-ge v4, v3, :cond_1

    .line 22
    .line 23
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    add-int/lit8 v4, v4, 0x1

    .line 28
    .line 29
    check-cast v5, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;

    .line 30
    .line 31
    iget-object v5, v5, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;->a:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 32
    .line 33
    if-nez v5, :cond_0

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    new-instance v5, Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 42
    .line 43
    .line 44
    invoke-static {v5, v1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->x(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 57
    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_0
    iget-object v6, v5, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 61
    .line 62
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    if-lez p0, :cond_2

    .line 74
    .line 75
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-static {v2, p0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->x(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    :cond_2
    return-object v0
.end method

.method public static C(Ljava/io/BufferedInputStream;)V
    .locals 8

    .line 1
    new-instance v0, Ljava/io/LineNumberReader;

    .line 2
    .line 3
    new-instance v1, Ljava/io/InputStreamReader;

    .line 4
    .line 5
    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/io/LineNumberReader;-><init>(Ljava/io/Reader;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/LineNumberReader;->readLine()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-nez p0, :cond_1

    .line 16
    .line 17
    return-void

    .line 18
    :cond_1
    const/16 v1, 0x23

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    const/4 v2, -0x1

    .line 25
    const/4 v3, 0x0

    .line 26
    if-eq v1, v2, :cond_2

    .line 27
    .line 28
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const/4 v2, 0x2

    .line 37
    if-ge v1, v2, :cond_3

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_3
    new-instance v1, Ljava/util/StringTokenizer;

    .line 41
    .line 42
    const-string v4, ";"

    .line 43
    .line 44
    invoke-direct {v1, p0, v4}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->countTokens()I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    new-array v4, p0, [Ljava/lang/Character;

    .line 52
    .line 53
    move v5, v3

    .line 54
    :goto_1
    if-ge v5, p0, :cond_4

    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    const/16 v7, 0x10

    .line 65
    .line 66
    invoke-static {v6, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 67
    .line 68
    .line 69
    move-result v6

    .line 70
    int-to-char v6, v6

    .line 71
    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    aput-object v6, v4, v5

    .line 76
    .line 77
    add-int/lit8 v5, v5, 0x1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_4
    if-ne p0, v2, :cond_0

    .line 81
    .line 82
    aget-object p0, v4, v3

    .line 83
    .line 84
    const/4 v1, 0x1

    .line 85
    aget-object v1, v4, v1

    .line 86
    .line 87
    sget-object v2, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->P:Ljava/util/HashMap;

    .line 88
    .line 89
    invoke-virtual {v2, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    goto :goto_0
.end method

.method public static x(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;
    .locals 6

    .line 1
    new-instance p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    move v3, v2

    .line 10
    :goto_0
    if-ge v2, v0, :cond_6

    .line 11
    .line 12
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    const v5, 0xfb00

    .line 17
    .line 18
    .line 19
    if-gt v5, v4, :cond_0

    .line 20
    .line 21
    const v5, 0xfdff

    .line 22
    .line 23
    .line 24
    if-le v4, v5, :cond_1

    .line 25
    .line 26
    :cond_0
    const v5, 0xfe70

    .line 27
    .line 28
    .line 29
    if-gt v5, v4, :cond_5

    .line 30
    .line 31
    const v5, 0xfeff

    .line 32
    .line 33
    .line 34
    if-gt v4, v5, :cond_5

    .line 35
    .line 36
    :cond_1
    if-nez v1, :cond_2

    .line 37
    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    mul-int/lit8 v5, v0, 0x2

    .line 41
    .line 42
    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 43
    .line 44
    .line 45
    :cond_2
    invoke-virtual {v1, p1, v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const v3, 0xfdf2

    .line 49
    .line 50
    .line 51
    if-ne v4, v3, :cond_4

    .line 52
    .line 53
    if-lez v2, :cond_4

    .line 54
    .line 55
    add-int/lit8 v3, v2, -0x1

    .line 56
    .line 57
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    const/16 v5, 0x627

    .line 62
    .line 63
    if-eq v4, v5, :cond_3

    .line 64
    .line 65
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    const v4, 0xfe8d

    .line 70
    .line 71
    .line 72
    if-ne v3, v4, :cond_4

    .line 73
    .line 74
    :cond_3
    const-string v3, "\u0644\u0644\u0647"

    .line 75
    .line 76
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_4
    add-int/lit8 v3, v2, 0x1

    .line 81
    .line 82
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    sget-object v4, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    .line 87
    .line 88
    invoke-static {v3, v4}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    :goto_1
    add-int/lit8 v3, v2, 0x1

    .line 100
    .line 101
    :cond_5
    add-int/lit8 v2, v2, 0x1

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_6
    if-nez v1, :cond_7

    .line 105
    .line 106
    invoke-static {p1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->z(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    goto :goto_2

    .line 111
    :cond_7
    invoke-virtual {v1, p1, v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-static {p1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->z(Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    :goto_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    .line 124
    .line 125
    iput-object p1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;->a:Ljava/lang/String;

    .line 126
    .line 127
    return-object p0
.end method

.method public static z(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 1
    new-instance v0, Ljava/text/Bidi;

    .line 2
    .line 3
    const/4 v1, -0x2

    .line 4
    invoke-direct {v0, p0, v1}, Ljava/text/Bidi;-><init>(Ljava/lang/String;I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/text/Bidi;->isMixed()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/text/Bidi;->getBaseLevel()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_0
    invoke-virtual {v0}, Ljava/text/Bidi;->getRunCount()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    new-array v2, v1, [B

    .line 25
    .line 26
    new-array v3, v1, [Ljava/lang/Integer;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    move v5, v4

    .line 30
    :goto_0
    if-ge v5, v1, :cond_1

    .line 31
    .line 32
    invoke-virtual {v0, v5}, Ljava/text/Bidi;->getRunLevel(I)I

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    int-to-byte v6, v6

    .line 37
    aput-byte v6, v2, v5

    .line 38
    .line 39
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    aput-object v6, v3, v5

    .line 44
    .line 45
    add-int/lit8 v5, v5, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    invoke-static {v2, v4, v3, v4, v1}, Ljava/text/Bidi;->reorderVisually([BI[Ljava/lang/Object;II)V

    .line 49
    .line 50
    .line 51
    new-instance v5, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .line 55
    .line 56
    :goto_1
    if-ge v4, v1, :cond_6

    .line 57
    .line 58
    aget-object v6, v3, v4

    .line 59
    .line 60
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    invoke-virtual {v0, v6}, Ljava/text/Bidi;->getRunStart(I)I

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    invoke-virtual {v0, v6}, Ljava/text/Bidi;->getRunLimit(I)I

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    aget-byte v6, v2, v6

    .line 73
    .line 74
    and-int/lit8 v6, v6, 0x1

    .line 75
    .line 76
    if-eqz v6, :cond_4

    .line 77
    .line 78
    :goto_2
    add-int/lit8 v8, v8, -0x1

    .line 79
    .line 80
    if-lt v8, v7, :cond_5

    .line 81
    .line 82
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    .line 83
    .line 84
    .line 85
    move-result v6

    .line 86
    invoke-virtual {p0, v8}, Ljava/lang/String;->codePointAt(I)I

    .line 87
    .line 88
    .line 89
    move-result v9

    .line 90
    invoke-static {v9}, Ljava/lang/Character;->isMirrored(I)Z

    .line 91
    .line 92
    .line 93
    move-result v9

    .line 94
    if-eqz v9, :cond_3

    .line 95
    .line 96
    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 97
    .line 98
    .line 99
    move-result-object v9

    .line 100
    sget-object v10, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->P:Ljava/util/HashMap;

    .line 101
    .line 102
    invoke-virtual {v10, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v9

    .line 106
    if-eqz v9, :cond_2

    .line 107
    .line 108
    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 109
    .line 110
    .line 111
    move-result-object v6

    .line 112
    invoke-virtual {v10, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v6

    .line 116
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_2
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_3
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_4
    invoke-virtual {v5, p0, v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_6
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    return-object p0
.end method


# virtual methods
.method public final A(Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;)Ljava/util/regex/Pattern;
    .locals 6

    .line 1
    iget-object p1, p1, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->e:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 2
    .line 3
    iget-object p1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->L:Ljava/util/ArrayList;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->L:Ljava/util/ArrayList;

    .line 16
    .line 17
    sget-object v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->O:[Ljava/lang/String;

    .line 18
    .line 19
    array-length v2, v0

    .line 20
    move v3, v1

    .line 21
    :goto_0
    if-ge v3, v2, :cond_0

    .line 22
    .line 23
    aget-object v4, v0, v3

    .line 24
    .line 25
    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    iget-object v5, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->L:Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    add-int/lit8 v3, v3, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->L:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    :cond_1
    if-ge v1, v0, :cond_2

    .line 44
    .line 45
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    check-cast v2, Ljava/util/regex/Pattern;

    .line 52
    .line 53
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-eqz v3, :cond_1

    .line 62
    .line 63
    return-object v2

    .line 64
    :cond_2
    const/4 p0, 0x0

    .line 65
    return-object p0
.end method

.method public final D(Ljava/util/LinkedList;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    check-cast v2, Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;

    .line 13
    .line 14
    iget-object v2, v2, Lcom/tom_roush/pdfbox/text/PDFTextStripper$WordWithTextPositions;->a:Ljava/lang/String;

    .line 15
    .line 16
    iget-object v3, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 17
    .line 18
    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    add-int/lit8 v2, v0, -0x1

    .line 22
    .line 23
    if-ge v1, v2, :cond_0

    .line 24
    .line 25
    iget-object v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 26
    .line 27
    iget-object v3, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->n:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    return-void
.end method

.method public final E()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->K:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->p:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->K:Z

    .line 17
    .line 18
    return-void
.end method

.method public final F()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->K:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->E()V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->K:Z

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->o:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->K:Z

    .line 20
    .line 21
    return-void
.end method

.method public final i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V
    .locals 33

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->u:I

    .line 4
    .line 5
    iget v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->v:I

    .line 6
    .line 7
    if-lt v1, v2, :cond_3e

    .line 8
    .line 9
    iget v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->w:I

    .line 10
    .line 11
    if-gt v1, v2, :cond_3e

    .line 12
    .line 13
    iget v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->x:I

    .line 14
    .line 15
    const/4 v3, -0x1

    .line 16
    if-eq v2, v3, :cond_0

    .line 17
    .line 18
    if-lt v1, v2, :cond_3e

    .line 19
    .line 20
    :cond_0
    iget v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->y:I

    .line 21
    .line 22
    if-eq v2, v3, :cond_1

    .line 23
    .line 24
    if-gt v1, v2, :cond_3e

    .line 25
    .line 26
    :cond_1
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->A:Z

    .line 27
    .line 28
    const/4 v2, 0x2

    .line 29
    const/4 v3, 0x0

    .line 30
    const/4 v4, 0x0

    .line 31
    const/4 v6, 0x1

    .line 32
    if-eqz v1, :cond_c

    .line 33
    .line 34
    new-instance v1, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 40
    .line 41
    move-object/from16 v1, p1

    .line 42
    .line 43
    iget-object v7, v1, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 44
    .line 45
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->L:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 46
    .line 47
    invoke-virtual {v7, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 52
    .line 53
    if-nez v7, :cond_2

    .line 54
    .line 55
    new-instance v7, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 56
    .line 57
    invoke-direct {v7}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 58
    .line 59
    .line 60
    :cond_2
    iget-object v8, v7, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 61
    .line 62
    new-instance v9, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 65
    .line 66
    .line 67
    move-result v10

    .line 68
    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 69
    .line 70
    .line 71
    const/4 v10, 0x0

    .line 72
    :goto_0
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 73
    .line 74
    .line 75
    move-result v11

    .line 76
    if-ge v10, v11, :cond_4

    .line 77
    .line 78
    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 79
    .line 80
    .line 81
    move-result-object v11

    .line 82
    instance-of v12, v11, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 83
    .line 84
    if-eqz v12, :cond_3

    .line 85
    .line 86
    new-instance v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/pagenavigation/PDThreadBead;

    .line 87
    .line 88
    check-cast v11, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 89
    .line 90
    invoke-direct {v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/pagenavigation/PDThreadBead;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_3
    move-object v12, v3

    .line 95
    :goto_1
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    add-int/lit8 v10, v10, 0x1

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_4
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 102
    .line 103
    invoke-direct {v8, v9, v7}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;-><init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result v7

    .line 110
    const/4 v8, 0x0

    .line 111
    :goto_2
    if-ge v8, v7, :cond_b

    .line 112
    .line 113
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v10

    .line 117
    add-int/lit8 v8, v8, 0x1

    .line 118
    .line 119
    check-cast v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/pagenavigation/PDThreadBead;

    .line 120
    .line 121
    if-eqz v10, :cond_a

    .line 122
    .line 123
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/pagenavigation/PDThreadBead;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 124
    .line 125
    sget-object v11, Lcom/tom_roush/pdfbox/cos/COSName;->c4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 126
    .line 127
    invoke-virtual {v10, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 128
    .line 129
    .line 130
    move-result-object v12

    .line 131
    check-cast v12, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 132
    .line 133
    if-eqz v12, :cond_5

    .line 134
    .line 135
    new-instance v13, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 136
    .line 137
    invoke-direct {v13, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 138
    .line 139
    .line 140
    goto :goto_3

    .line 141
    :cond_5
    move-object v13, v3

    .line 142
    :goto_3
    if-nez v13, :cond_6

    .line 143
    .line 144
    goto/16 :goto_5

    .line 145
    .line 146
    :cond_6
    invoke-virtual {v10, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 147
    .line 148
    .line 149
    move-result-object v10

    .line 150
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 151
    .line 152
    if-eqz v10, :cond_7

    .line 153
    .line 154
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 155
    .line 156
    invoke-direct {v11, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 157
    .line 158
    .line 159
    goto :goto_4

    .line 160
    :cond_7
    move-object v11, v3

    .line 161
    :goto_4
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->j()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 162
    .line 163
    .line 164
    move-result-object v10

    .line 165
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 166
    .line 167
    .line 168
    move-result v12

    .line 169
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 170
    .line 171
    .line 172
    move-result v13

    .line 173
    sub-float/2addr v12, v13

    .line 174
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 175
    .line 176
    .line 177
    move-result v10

    .line 178
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 179
    .line 180
    .line 181
    move-result v13

    .line 182
    sub-float/2addr v10, v13

    .line 183
    invoke-virtual {v11, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->i()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 190
    .line 191
    .line 192
    move-result-object v10

    .line 193
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 194
    .line 195
    .line 196
    move-result v12

    .line 197
    cmpl-float v12, v12, v4

    .line 198
    .line 199
    if-nez v12, :cond_8

    .line 200
    .line 201
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 202
    .line 203
    .line 204
    move-result v12

    .line 205
    cmpl-float v12, v12, v4

    .line 206
    .line 207
    if-eqz v12, :cond_9

    .line 208
    .line 209
    :cond_8
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 210
    .line 211
    .line 212
    move-result v12

    .line 213
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 214
    .line 215
    .line 216
    move-result v13

    .line 217
    sub-float/2addr v12, v13

    .line 218
    invoke-virtual {v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 222
    .line 223
    .line 224
    move-result v12

    .line 225
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 226
    .line 227
    .line 228
    move-result v13

    .line 229
    sub-float/2addr v12, v13

    .line 230
    invoke-virtual {v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 234
    .line 235
    .line 236
    move-result v12

    .line 237
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 238
    .line 239
    .line 240
    move-result v13

    .line 241
    sub-float/2addr v12, v13

    .line 242
    invoke-virtual {v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 246
    .line 247
    .line 248
    move-result v12

    .line 249
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 250
    .line 251
    .line 252
    move-result v10

    .line 253
    sub-float/2addr v12, v10

    .line 254
    invoke-virtual {v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 255
    .line 256
    .line 257
    :cond_9
    iget-object v10, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 258
    .line 259
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    goto/16 :goto_2

    .line 263
    .line 264
    :cond_a
    :goto_5
    iget-object v10, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 265
    .line 266
    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    goto/16 :goto_2

    .line 270
    .line 271
    :cond_b
    iget-object v7, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 272
    .line 273
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 274
    .line 275
    .line 276
    move-result v7

    .line 277
    mul-int/2addr v7, v2

    .line 278
    add-int/2addr v7, v6

    .line 279
    goto :goto_6

    .line 280
    :cond_c
    move-object/from16 v1, p1

    .line 281
    .line 282
    move v7, v6

    .line 283
    :goto_6
    iget-object v8, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->H:Ljava/util/ArrayList;

    .line 284
    .line 285
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 286
    .line 287
    .line 288
    move-result v9

    .line 289
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 290
    .line 291
    .line 292
    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    .line 293
    .line 294
    .line 295
    move-result v10

    .line 296
    const/4 v11, 0x0

    .line 297
    :goto_7
    if-ge v11, v10, :cond_f

    .line 298
    .line 299
    if-ge v11, v9, :cond_d

    .line 300
    .line 301
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 302
    .line 303
    .line 304
    move-result-object v12

    .line 305
    check-cast v12, Ljava/util/List;

    .line 306
    .line 307
    invoke-interface {v12}, Ljava/util/List;->clear()V

    .line 308
    .line 309
    .line 310
    goto :goto_8

    .line 311
    :cond_d
    if-ge v7, v9, :cond_e

    .line 312
    .line 313
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    goto :goto_8

    .line 317
    :cond_e
    new-instance v12, Ljava/util/ArrayList;

    .line 318
    .line 319
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    .line 324
    .line 325
    :goto_8
    add-int/lit8 v11, v11, 0x1

    .line 326
    .line 327
    goto :goto_7

    .line 328
    :cond_f
    iget-object v7, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->I:Ljava/util/HashMap;

    .line 329
    .line 330
    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    .line 331
    .line 332
    .line 333
    invoke-super/range {p0 .. p1}, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    if-lez v1, :cond_10

    .line 341
    .line 342
    iget-object v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 343
    .line 344
    iget-object v7, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->q:Ljava/lang/String;

    .line 345
    .line 346
    invoke-virtual {v1, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    :cond_10
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 350
    .line 351
    .line 352
    move-result v1

    .line 353
    move-object v11, v3

    .line 354
    move/from16 v18, v4

    .line 355
    .line 356
    move/from16 v17, v6

    .line 357
    .line 358
    const/4 v4, 0x0

    .line 359
    const v12, -0x800001

    .line 360
    .line 361
    .line 362
    const/high16 v13, -0x40800000    # -1.0f

    .line 363
    .line 364
    const/high16 v14, -0x40800000    # -1.0f

    .line 365
    .line 366
    const/high16 v15, -0x40800000    # -1.0f

    .line 367
    .line 368
    const v16, 0x7f7fffff    # Float.MAX_VALUE

    .line 369
    .line 370
    .line 371
    :goto_9
    if-ge v4, v1, :cond_3d

    .line 372
    .line 373
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    move-result-object v19

    .line 377
    add-int/lit8 v4, v4, 0x1

    .line 378
    .line 379
    const p1, -0x800001

    .line 380
    .line 381
    .line 382
    move-object/from16 v7, v19

    .line 383
    .line 384
    check-cast v7, Ljava/util/List;

    .line 385
    .line 386
    iget-boolean v9, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B:Z

    .line 387
    .line 388
    if-eqz v9, :cond_11

    .line 389
    .line 390
    new-instance v9, Lcom/tom_roush/pdfbox/text/TextPositionComparator;

    .line 391
    .line 392
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 393
    .line 394
    .line 395
    :try_start_0
    invoke-static {v7, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 396
    .line 397
    .line 398
    :cond_11
    move/from16 v22, v1

    .line 399
    .line 400
    move-object/from16 v24, v3

    .line 401
    .line 402
    move/from16 v23, v4

    .line 403
    .line 404
    move-object/from16 v27, v7

    .line 405
    .line 406
    const/high16 v20, -0x40800000    # -1.0f

    .line 407
    .line 408
    goto/16 :goto_12

    .line 409
    .line 410
    :catch_0
    const/high16 v20, -0x40800000    # -1.0f

    .line 411
    .line 412
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 413
    .line 414
    .line 415
    move-result v10

    .line 416
    if-ge v10, v2, :cond_12

    .line 417
    .line 418
    move/from16 v22, v1

    .line 419
    .line 420
    move-object/from16 v24, v3

    .line 421
    .line 422
    move/from16 v23, v4

    .line 423
    .line 424
    move-object/from16 v27, v7

    .line 425
    .line 426
    goto/16 :goto_12

    .line 427
    .line 428
    :cond_12
    invoke-interface {v7}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v10

    .line 432
    invoke-virtual {v10}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 433
    .line 434
    .line 435
    move-result-object v21

    .line 436
    move-object/from16 v2, v21

    .line 437
    .line 438
    check-cast v2, [Ljava/lang/Object;

    .line 439
    .line 440
    :goto_a
    array-length v5, v10

    .line 441
    if-ge v6, v5, :cond_1a

    .line 442
    .line 443
    move/from16 v22, v1

    .line 444
    .line 445
    const/4 v5, 0x0

    .line 446
    :goto_b
    array-length v1, v10

    .line 447
    if-ge v5, v1, :cond_19

    .line 448
    .line 449
    add-int v1, v5, v6

    .line 450
    .line 451
    shl-int/lit8 v23, v6, 0x1

    .line 452
    .line 453
    move-object/from16 v24, v3

    .line 454
    .line 455
    add-int v3, v5, v23

    .line 456
    .line 457
    move/from16 v23, v4

    .line 458
    .line 459
    array-length v4, v10

    .line 460
    if-lt v1, v4, :cond_13

    .line 461
    .line 462
    move/from16 v25, v3

    .line 463
    .line 464
    move/from16 v26, v6

    .line 465
    .line 466
    move-object/from16 v27, v7

    .line 467
    .line 468
    goto :goto_10

    .line 469
    :cond_13
    array-length v4, v10

    .line 470
    if-le v3, v4, :cond_14

    .line 471
    .line 472
    array-length v4, v10

    .line 473
    goto :goto_c

    .line 474
    :cond_14
    move v4, v3

    .line 475
    :goto_c
    move/from16 v25, v3

    .line 476
    .line 477
    move v3, v5

    .line 478
    move/from16 v26, v6

    .line 479
    .line 480
    move-object/from16 v27, v7

    .line 481
    .line 482
    move v7, v1

    .line 483
    move v6, v3

    .line 484
    :goto_d
    if-ge v3, v4, :cond_18

    .line 485
    .line 486
    if-ne v6, v1, :cond_15

    .line 487
    .line 488
    add-int/lit8 v28, v7, 0x1

    .line 489
    .line 490
    aget-object v7, v10, v7

    .line 491
    .line 492
    aput-object v7, v2, v3

    .line 493
    .line 494
    move/from16 v29, v3

    .line 495
    .line 496
    move/from16 v7, v28

    .line 497
    .line 498
    :goto_e
    move/from16 v28, v1

    .line 499
    .line 500
    goto :goto_f

    .line 501
    :cond_15
    if-ne v7, v4, :cond_16

    .line 502
    .line 503
    add-int/lit8 v28, v6, 0x1

    .line 504
    .line 505
    aget-object v6, v10, v6

    .line 506
    .line 507
    aput-object v6, v2, v3

    .line 508
    .line 509
    move/from16 v29, v3

    .line 510
    .line 511
    move/from16 v6, v28

    .line 512
    .line 513
    goto :goto_e

    .line 514
    :cond_16
    move/from16 v28, v1

    .line 515
    .line 516
    aget-object v1, v10, v7

    .line 517
    .line 518
    move/from16 v29, v3

    .line 519
    .line 520
    aget-object v3, v10, v6

    .line 521
    .line 522
    invoke-virtual {v9, v1, v3}, Lcom/tom_roush/pdfbox/text/TextPositionComparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    .line 523
    .line 524
    .line 525
    move-result v1

    .line 526
    if-gez v1, :cond_17

    .line 527
    .line 528
    add-int/lit8 v1, v7, 0x1

    .line 529
    .line 530
    aget-object v3, v10, v7

    .line 531
    .line 532
    aput-object v3, v2, v29

    .line 533
    .line 534
    move v7, v1

    .line 535
    goto :goto_f

    .line 536
    :cond_17
    add-int/lit8 v1, v6, 0x1

    .line 537
    .line 538
    aget-object v3, v10, v6

    .line 539
    .line 540
    aput-object v3, v2, v29

    .line 541
    .line 542
    move v6, v1

    .line 543
    :goto_f
    add-int/lit8 v3, v29, 0x1

    .line 544
    .line 545
    move/from16 v1, v28

    .line 546
    .line 547
    goto :goto_d

    .line 548
    :cond_18
    sub-int/2addr v4, v5

    .line 549
    invoke-static {v2, v5, v10, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 550
    .line 551
    .line 552
    :goto_10
    move/from16 v4, v23

    .line 553
    .line 554
    move-object/from16 v3, v24

    .line 555
    .line 556
    move/from16 v5, v25

    .line 557
    .line 558
    move/from16 v6, v26

    .line 559
    .line 560
    move-object/from16 v7, v27

    .line 561
    .line 562
    goto :goto_b

    .line 563
    :cond_19
    move-object/from16 v24, v3

    .line 564
    .line 565
    move/from16 v23, v4

    .line 566
    .line 567
    move/from16 v26, v6

    .line 568
    .line 569
    move-object/from16 v27, v7

    .line 570
    .line 571
    shl-int/lit8 v6, v26, 0x1

    .line 572
    .line 573
    move/from16 v1, v22

    .line 574
    .line 575
    goto/16 :goto_a

    .line 576
    .line 577
    :cond_1a
    move/from16 v22, v1

    .line 578
    .line 579
    move-object/from16 v24, v3

    .line 580
    .line 581
    move/from16 v23, v4

    .line 582
    .line 583
    move-object/from16 v27, v7

    .line 584
    .line 585
    invoke-interface/range {v27 .. v27}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    .line 586
    .line 587
    .line 588
    move-result-object v1

    .line 589
    array-length v2, v10

    .line 590
    const/4 v3, 0x0

    .line 591
    :goto_11
    if-ge v3, v2, :cond_1b

    .line 592
    .line 593
    aget-object v4, v10, v3

    .line 594
    .line 595
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 596
    .line 597
    .line 598
    invoke-interface {v1, v4}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 599
    .line 600
    .line 601
    add-int/lit8 v3, v3, 0x1

    .line 602
    .line 603
    goto :goto_11

    .line 604
    :cond_1b
    :goto_12
    iget-object v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 605
    .line 606
    iget-object v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->s:Ljava/lang/String;

    .line 607
    .line 608
    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 609
    .line 610
    .line 611
    new-instance v1, Ljava/util/ArrayList;

    .line 612
    .line 613
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 614
    .line 615
    .line 616
    invoke-interface/range {v27 .. v27}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 617
    .line 618
    .line 619
    move-result-object v2

    .line 620
    move/from16 v4, v20

    .line 621
    .line 622
    move-object/from16 v3, v24

    .line 623
    .line 624
    const/4 v5, 0x1

    .line 625
    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 626
    .line 627
    .line 628
    move-result v6

    .line 629
    if-eqz v6, :cond_3b

    .line 630
    .line 631
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 632
    .line 633
    .line 634
    move-result-object v6

    .line 635
    check-cast v6, Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 636
    .line 637
    new-instance v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;

    .line 638
    .line 639
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 640
    .line 641
    .line 642
    const/4 v9, 0x0

    .line 643
    iput-boolean v9, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->a:Z

    .line 644
    .line 645
    iput-boolean v9, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 646
    .line 647
    iput-boolean v9, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->c:Z

    .line 648
    .line 649
    iput-boolean v9, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->d:Z

    .line 650
    .line 651
    iput-object v6, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->e:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 652
    .line 653
    iget-object v10, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 654
    .line 655
    iget v10, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->e:I

    .line 656
    .line 657
    iget v9, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->j:F

    .line 658
    .line 659
    move-object/from16 v24, v2

    .line 660
    .line 661
    iget v2, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 662
    .line 663
    move/from16 v25, v2

    .line 664
    .line 665
    iget v2, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 666
    .line 667
    move/from16 v26, v4

    .line 668
    .line 669
    if-eqz v3, :cond_1d

    .line 670
    .line 671
    iget-object v4, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 672
    .line 673
    move/from16 v27, v5

    .line 674
    .line 675
    iget-object v5, v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->e:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 676
    .line 677
    move-object/from16 v28, v8

    .line 678
    .line 679
    iget-object v8, v5, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 680
    .line 681
    if-ne v4, v8, :cond_1c

    .line 682
    .line 683
    iget v4, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 684
    .line 685
    iget v5, v5, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 686
    .line 687
    cmpl-float v4, v4, v5

    .line 688
    .line 689
    if-eqz v4, :cond_1e

    .line 690
    .line 691
    :cond_1c
    move/from16 v4, v20

    .line 692
    .line 693
    goto :goto_14

    .line 694
    :cond_1d
    move/from16 v27, v5

    .line 695
    .line 696
    move-object/from16 v28, v8

    .line 697
    .line 698
    :cond_1e
    move/from16 v4, v26

    .line 699
    .line 700
    :goto_14
    iget-boolean v5, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B:Z

    .line 701
    .line 702
    if-eqz v5, :cond_1f

    .line 703
    .line 704
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 705
    .line 706
    .line 707
    move-result v5

    .line 708
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/text/TextPosition;->f()F

    .line 709
    .line 710
    .line 711
    move-result v8

    .line 712
    move/from16 v26, v4

    .line 713
    .line 714
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/text/TextPosition;->b()F

    .line 715
    .line 716
    .line 717
    move-result v4

    .line 718
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 719
    .line 720
    .line 721
    move-result v4

    .line 722
    :goto_15
    move/from16 v29, v4

    .line 723
    .line 724
    goto :goto_16

    .line 725
    :cond_1f
    move/from16 v26, v4

    .line 726
    .line 727
    iget v8, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 728
    .line 729
    int-to-float v4, v10

    .line 730
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 731
    .line 732
    .line 733
    move-result v4

    .line 734
    move/from16 v5, v25

    .line 735
    .line 736
    goto :goto_15

    .line 737
    :goto_16
    iget-object v4, v6, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 738
    .line 739
    array-length v4, v4

    .line 740
    cmpl-float v30, v9, v18

    .line 741
    .line 742
    const/high16 v31, 0x40000000    # 2.0f

    .line 743
    .line 744
    if-eqz v30, :cond_20

    .line 745
    .line 746
    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    .line 747
    .line 748
    .line 749
    move-result v30

    .line 750
    if-eqz v30, :cond_21

    .line 751
    .line 752
    :cond_20
    move/from16 v32, v5

    .line 753
    .line 754
    goto :goto_17

    .line 755
    :cond_21
    cmpg-float v30, v14, v18

    .line 756
    .line 757
    move/from16 v32, v5

    .line 758
    .line 759
    iget v5, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->E:F

    .line 760
    .line 761
    if-gez v30, :cond_22

    .line 762
    .line 763
    mul-float/2addr v5, v9

    .line 764
    goto :goto_18

    .line 765
    :cond_22
    add-float/2addr v14, v9

    .line 766
    div-float v14, v14, v31

    .line 767
    .line 768
    mul-float/2addr v5, v14

    .line 769
    goto :goto_18

    .line 770
    :goto_17
    const v5, 0x7f7fffff    # Float.MAX_VALUE

    .line 771
    .line 772
    .line 773
    :goto_18
    cmpg-float v14, v26, v18

    .line 774
    .line 775
    if-gez v14, :cond_23

    .line 776
    .line 777
    int-to-float v4, v4

    .line 778
    div-float v4, v29, v4

    .line 779
    .line 780
    goto :goto_19

    .line 781
    :cond_23
    int-to-float v4, v4

    .line 782
    div-float v4, v29, v4

    .line 783
    .line 784
    add-float v4, v4, v26

    .line 785
    .line 786
    div-float v4, v4, v31

    .line 787
    .line 788
    :goto_19
    iget v14, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F:F

    .line 789
    .line 790
    mul-float/2addr v14, v4

    .line 791
    cmpl-float v26, v13, v20

    .line 792
    .line 793
    if-eqz v26, :cond_24

    .line 794
    .line 795
    invoke-static {v5, v14}, Ljava/lang/Math;->min(FF)F

    .line 796
    .line 797
    .line 798
    move-result v14

    .line 799
    add-float/2addr v14, v13

    .line 800
    goto :goto_1a

    .line 801
    :cond_24
    move/from16 v14, p1

    .line 802
    .line 803
    :goto_1a
    if-eqz v3, :cond_37

    .line 804
    .line 805
    iget-object v13, v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->e:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 806
    .line 807
    move/from16 v26, v4

    .line 808
    .line 809
    if-eqz v27, :cond_25

    .line 810
    .line 811
    const/4 v4, 0x1

    .line 812
    iput-boolean v4, v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->d:Z

    .line 813
    .line 814
    const/16 v27, 0x0

    .line 815
    .line 816
    :cond_25
    const v4, 0x3dcccccd    # 0.1f

    .line 817
    .line 818
    .line 819
    add-float v30, v8, v4

    .line 820
    .line 821
    cmpg-float v30, v12, v30

    .line 822
    .line 823
    if-gez v30, :cond_26

    .line 824
    .line 825
    sub-float v4, v8, v4

    .line 826
    .line 827
    cmpl-float v4, v12, v4

    .line 828
    .line 829
    if-lez v4, :cond_26

    .line 830
    .line 831
    goto/16 :goto_1f

    .line 832
    .line 833
    :cond_26
    cmpg-float v4, v12, v8

    .line 834
    .line 835
    if-gtz v4, :cond_27

    .line 836
    .line 837
    sub-float v4, v8, v2

    .line 838
    .line 839
    cmpl-float v4, v12, v4

    .line 840
    .line 841
    if-gez v4, :cond_33

    .line 842
    .line 843
    :cond_27
    cmpg-float v4, v8, v12

    .line 844
    .line 845
    if-gtz v4, :cond_28

    .line 846
    .line 847
    sub-float v4, v12, v15

    .line 848
    .line 849
    cmpl-float v4, v8, v4

    .line 850
    .line 851
    if-ltz v4, :cond_28

    .line 852
    .line 853
    goto/16 :goto_1f

    .line 854
    .line 855
    :cond_28
    invoke-static {v1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B(Ljava/util/ArrayList;)Ljava/util/LinkedList;

    .line 856
    .line 857
    .line 858
    move-result-object v4

    .line 859
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->D(Ljava/util/LinkedList;)V

    .line 860
    .line 861
    .line 862
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 863
    .line 864
    .line 865
    const/4 v4, 0x1

    .line 866
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->a:Z

    .line 867
    .line 868
    if-nez v11, :cond_29

    .line 869
    .line 870
    :goto_1b
    const/4 v4, 0x1

    .line 871
    goto/16 :goto_1c

    .line 872
    .line 873
    :cond_29
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/text/TextPosition;->f()F

    .line 874
    .line 875
    .line 876
    move-result v4

    .line 877
    invoke-virtual {v13}, Lcom/tom_roush/pdfbox/text/TextPosition;->f()F

    .line 878
    .line 879
    .line 880
    move-result v12

    .line 881
    sub-float/2addr v4, v12

    .line 882
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 883
    .line 884
    .line 885
    move-result v4

    .line 886
    iget v12, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->D:F

    .line 887
    .line 888
    mul-float/2addr v12, v15

    .line 889
    const/high16 v14, 0x447a0000    # 1000.0f

    .line 890
    .line 891
    mul-float/2addr v12, v14

    .line 892
    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    .line 893
    .line 894
    .line 895
    move-result v12

    .line 896
    int-to-float v12, v12

    .line 897
    div-float/2addr v12, v14

    .line 898
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 899
    .line 900
    .line 901
    move-result v15

    .line 902
    move/from16 v16, v14

    .line 903
    .line 904
    iget-object v14, v11, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->e:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 905
    .line 906
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 907
    .line 908
    .line 909
    move-result v14

    .line 910
    sub-float/2addr v15, v14

    .line 911
    iget v14, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->C:F

    .line 912
    .line 913
    mul-float/2addr v14, v9

    .line 914
    mul-float v14, v14, v16

    .line 915
    .line 916
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    .line 917
    .line 918
    .line 919
    move-result v14

    .line 920
    int-to-float v14, v14

    .line 921
    div-float v14, v14, v16

    .line 922
    .line 923
    int-to-float v10, v10

    .line 924
    invoke-virtual {v6, v10}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 925
    .line 926
    .line 927
    move-result v10

    .line 928
    const/high16 v30, 0x3e800000    # 0.25f

    .line 929
    .line 930
    mul-float v10, v10, v30

    .line 931
    .line 932
    mul-float v10, v10, v16

    .line 933
    .line 934
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    .line 935
    .line 936
    .line 937
    move-result v10

    .line 938
    int-to-float v10, v10

    .line 939
    div-float v10, v10, v16

    .line 940
    .line 941
    cmpl-float v4, v4, v12

    .line 942
    .line 943
    if-lez v4, :cond_2a

    .line 944
    .line 945
    goto :goto_1b

    .line 946
    :cond_2a
    cmpl-float v4, v15, v14

    .line 947
    .line 948
    if-lez v4, :cond_2c

    .line 949
    .line 950
    iget-boolean v4, v11, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 951
    .line 952
    if-nez v4, :cond_2b

    .line 953
    .line 954
    goto :goto_1b

    .line 955
    :cond_2b
    const/4 v4, 0x1

    .line 956
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->c:Z

    .line 957
    .line 958
    goto :goto_1d

    .line 959
    :cond_2c
    neg-float v4, v9

    .line 960
    cmpg-float v4, v15, v4

    .line 961
    .line 962
    if-gez v4, :cond_2d

    .line 963
    .line 964
    iget-boolean v4, v11, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 965
    .line 966
    if-nez v4, :cond_2f

    .line 967
    .line 968
    goto :goto_1b

    .line 969
    :cond_2d
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    .line 970
    .line 971
    .line 972
    move-result v4

    .line 973
    cmpg-float v4, v4, v10

    .line 974
    .line 975
    if-gez v4, :cond_2f

    .line 976
    .line 977
    iget-boolean v4, v11, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->c:Z

    .line 978
    .line 979
    if-eqz v4, :cond_2e

    .line 980
    .line 981
    const/4 v4, 0x1

    .line 982
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->c:Z

    .line 983
    .line 984
    goto :goto_1d

    .line 985
    :cond_2e
    const/4 v4, 0x1

    .line 986
    iget-boolean v10, v11, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 987
    .line 988
    if-eqz v10, :cond_2f

    .line 989
    .line 990
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->A(Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;)Ljava/util/regex/Pattern;

    .line 991
    .line 992
    .line 993
    move-result-object v10

    .line 994
    if-eqz v10, :cond_2f

    .line 995
    .line 996
    invoke-virtual {v0, v7}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->A(Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;)Ljava/util/regex/Pattern;

    .line 997
    .line 998
    .line 999
    move-result-object v11

    .line 1000
    if-ne v10, v11, :cond_2f

    .line 1001
    .line 1002
    :goto_1c
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 1003
    .line 1004
    :cond_2f
    :goto_1d
    iget-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 1005
    .line 1006
    iget-object v10, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->m:Ljava/lang/String;

    .line 1007
    .line 1008
    if-eqz v4, :cond_32

    .line 1009
    .line 1010
    iget-boolean v4, v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->d:Z

    .line 1011
    .line 1012
    if-eqz v4, :cond_31

    .line 1013
    .line 1014
    iget-boolean v4, v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->a:Z

    .line 1015
    .line 1016
    if-eqz v4, :cond_30

    .line 1017
    .line 1018
    iget-object v4, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 1019
    .line 1020
    invoke-virtual {v4, v10}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1021
    .line 1022
    .line 1023
    :cond_30
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F()V

    .line 1024
    .line 1025
    .line 1026
    goto :goto_1e

    .line 1027
    :cond_31
    iget-object v4, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 1028
    .line 1029
    invoke-virtual {v4, v10}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1030
    .line 1031
    .line 1032
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->E()V

    .line 1033
    .line 1034
    .line 1035
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F()V

    .line 1036
    .line 1037
    .line 1038
    goto :goto_1e

    .line 1039
    :cond_32
    iget-object v4, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 1040
    .line 1041
    invoke-virtual {v4, v10}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1042
    .line 1043
    .line 1044
    :goto_1e
    move/from16 v12, p1

    .line 1045
    .line 1046
    move v14, v12

    .line 1047
    move-object v11, v7

    .line 1048
    move/from16 v15, v20

    .line 1049
    .line 1050
    const v16, 0x7f7fffff    # Float.MAX_VALUE

    .line 1051
    .line 1052
    .line 1053
    :cond_33
    :goto_1f
    cmpl-float v4, v14, p1

    .line 1054
    .line 1055
    if-eqz v4, :cond_35

    .line 1056
    .line 1057
    cmpg-float v4, v14, v32

    .line 1058
    .line 1059
    if-gez v4, :cond_35

    .line 1060
    .line 1061
    iget-object v4, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->n:Ljava/lang/String;

    .line 1062
    .line 1063
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 1064
    .line 1065
    .line 1066
    move-result v10

    .line 1067
    if-nez v10, :cond_34

    .line 1068
    .line 1069
    iget-object v10, v13, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 1070
    .line 1071
    invoke-virtual {v10, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 1072
    .line 1073
    .line 1074
    move-result v4

    .line 1075
    if-nez v4, :cond_35

    .line 1076
    .line 1077
    :cond_34
    sget-object v4, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;->b:Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;

    .line 1078
    .line 1079
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1080
    .line 1081
    .line 1082
    :cond_35
    iget v4, v13, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 1083
    .line 1084
    sub-float v4, v25, v4

    .line 1085
    .line 1086
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 1087
    .line 1088
    .line 1089
    move-result v4

    .line 1090
    add-float/2addr v5, v9

    .line 1091
    cmpl-float v4, v4, v5

    .line 1092
    .line 1093
    if-lez v4, :cond_36

    .line 1094
    .line 1095
    move/from16 v12, p1

    .line 1096
    .line 1097
    move/from16 v15, v20

    .line 1098
    .line 1099
    move/from16 v5, v27

    .line 1100
    .line 1101
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    .line 1102
    .line 1103
    .line 1104
    goto :goto_21

    .line 1105
    :cond_36
    :goto_20
    move/from16 v4, v16

    .line 1106
    .line 1107
    move/from16 v5, v27

    .line 1108
    .line 1109
    goto :goto_21

    .line 1110
    :cond_37
    move/from16 v26, v4

    .line 1111
    .line 1112
    goto :goto_20

    .line 1113
    :goto_21
    cmpl-float v10, v8, v12

    .line 1114
    .line 1115
    if-ltz v10, :cond_38

    .line 1116
    .line 1117
    move v12, v8

    .line 1118
    :cond_38
    add-float v13, v32, v29

    .line 1119
    .line 1120
    if-eqz v17, :cond_39

    .line 1121
    .line 1122
    if-nez v3, :cond_39

    .line 1123
    .line 1124
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->F()V

    .line 1125
    .line 1126
    .line 1127
    :cond_39
    new-instance v3, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;

    .line 1128
    .line 1129
    invoke-direct {v3, v6}, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;-><init>(Lcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 1130
    .line 1131
    .line 1132
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1133
    .line 1134
    .line 1135
    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    .line 1136
    .line 1137
    .line 1138
    move-result v15

    .line 1139
    sub-float/2addr v8, v2

    .line 1140
    invoke-static {v4, v8}, Ljava/lang/Math;->min(FF)F

    .line 1141
    .line 1142
    .line 1143
    move-result v16

    .line 1144
    const/4 v4, 0x1

    .line 1145
    if-eqz v17, :cond_3a

    .line 1146
    .line 1147
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->b:Z

    .line 1148
    .line 1149
    iput-boolean v4, v7, Lcom/tom_roush/pdfbox/text/PDFTextStripper$PositionWrapper;->a:Z

    .line 1150
    .line 1151
    move-object v11, v7

    .line 1152
    const/16 v17, 0x0

    .line 1153
    .line 1154
    :cond_3a
    move-object v3, v7

    .line 1155
    move v14, v9

    .line 1156
    move-object/from16 v2, v24

    .line 1157
    .line 1158
    move/from16 v4, v26

    .line 1159
    .line 1160
    move-object/from16 v8, v28

    .line 1161
    .line 1162
    goto/16 :goto_13

    .line 1163
    .line 1164
    :cond_3b
    move-object/from16 v28, v8

    .line 1165
    .line 1166
    const/4 v4, 0x1

    .line 1167
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1168
    .line 1169
    .line 1170
    move-result v2

    .line 1171
    if-lez v2, :cond_3c

    .line 1172
    .line 1173
    invoke-static {v1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B(Ljava/util/ArrayList;)Ljava/util/LinkedList;

    .line 1174
    .line 1175
    .line 1176
    move-result-object v1

    .line 1177
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->D(Ljava/util/LinkedList;)V

    .line 1178
    .line 1179
    .line 1180
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->E()V

    .line 1181
    .line 1182
    .line 1183
    :cond_3c
    iget-object v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 1184
    .line 1185
    iget-object v2, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->t:Ljava/lang/String;

    .line 1186
    .line 1187
    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1188
    .line 1189
    .line 1190
    move v6, v4

    .line 1191
    move/from16 v1, v22

    .line 1192
    .line 1193
    move/from16 v4, v23

    .line 1194
    .line 1195
    move-object/from16 v8, v28

    .line 1196
    .line 1197
    const/4 v2, 0x2

    .line 1198
    goto/16 :goto_9

    .line 1199
    .line 1200
    :cond_3d
    iget-object v1, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 1201
    .line 1202
    iget-object v0, v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->r:Ljava/lang/String;

    .line 1203
    .line 1204
    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1205
    .line 1206
    .line 1207
    :cond_3e
    return-void
.end method

.method public final y(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/io/StringWriter;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->u:I

    .line 8
    .line 9
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->H:Ljava/util/ArrayList;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->I:Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->J:Ljava/io/StringWriter;

    .line 22
    .line 23
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const/4 v1, -0x1

    .line 32
    iput v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->x:I

    .line 33
    .line 34
    iput v1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->y:I

    .line 35
    .line 36
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_2

    .line 45
    .line 46
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 51
    .line 52
    iget v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->u:I

    .line 53
    .line 54
    add-int/lit8 v2, v2, 0x1

    .line 55
    .line 56
    iput v2, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->u:I

    .line 57
    .line 58
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->l()Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_1

    .line 63
    .line 64
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 65
    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_2
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method
