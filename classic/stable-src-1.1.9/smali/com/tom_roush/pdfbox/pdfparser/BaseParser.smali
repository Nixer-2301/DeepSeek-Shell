.class public abstract Lcom/tom_roush/pdfbox/pdfparser/BaseParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final d:I


# instance fields
.field public final a:Ljava/nio/charset/CharsetDecoder;

.field public final b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

.field public c:Lcom/tom_roush/pdfbox/cos/COSDocument;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, 0x7fffffffffffffffL

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    sput v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d:I

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/tom_roush/pdfbox/util/Charsets;->f:Ljava/nio/charset/Charset;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->a:Ljava/nio/charset/CharsetDecoder;

    .line 11
    .line 12
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 13
    .line 14
    return-void
.end method

.method public static d(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x30

    .line 2
    .line 3
    if-lt p0, v0, :cond_0

    .line 4
    .line 5
    const/16 v0, 0x39

    .line 6
    .line 7
    if-gt p0, v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public static e(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    if-eq p0, v0, :cond_1

    .line 4
    .line 5
    const/16 v0, 0xd

    .line 6
    .line 7
    if-eq p0, v0, :cond_1

    .line 8
    .line 9
    const/16 v0, 0xa

    .line 10
    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 v0, 0x9

    .line 14
    .line 15
    if-eq p0, v0, :cond_1

    .line 16
    .line 17
    const/16 v0, 0x3e

    .line 18
    .line 19
    if-eq p0, v0, :cond_1

    .line 20
    .line 21
    const/16 v0, 0x3c

    .line 22
    .line 23
    if-eq p0, v0, :cond_1

    .line 24
    .line 25
    const/16 v0, 0x5b

    .line 26
    .line 27
    if-eq p0, v0, :cond_1

    .line 28
    .line 29
    const/16 v0, 0x2f

    .line 30
    .line 31
    if-eq p0, v0, :cond_1

    .line 32
    .line 33
    const/16 v0, 0x5d

    .line 34
    .line 35
    if-eq p0, v0, :cond_1

    .line 36
    .line 37
    const/16 v0, 0x29

    .line 38
    .line 39
    if-eq p0, v0, :cond_1

    .line 40
    .line 41
    const/16 v0, 0x28

    .line 42
    .line 43
    if-eq p0, v0, :cond_1

    .line 44
    .line 45
    if-eqz p0, :cond_1

    .line 46
    .line 47
    const/16 v0, 0xc

    .line 48
    .line 49
    if-eq p0, v0, :cond_1

    .line 50
    .line 51
    const/16 v0, 0x25

    .line 52
    .line 53
    if-ne p0, v0, :cond_0

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    const/4 p0, 0x0

    .line 57
    return p0

    .line 58
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 59
    return p0
.end method

.method public static f(C)Z
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    const/16 v0, 0x61

    .line 8
    .line 9
    if-lt p0, v0, :cond_0

    .line 10
    .line 11
    const/16 v0, 0x66

    .line 12
    .line 13
    if-le p0, v0, :cond_2

    .line 14
    .line 15
    :cond_0
    const/16 v0, 0x41

    .line 16
    .line 17
    if-lt p0, v0, :cond_1

    .line 18
    .line 19
    const/16 v0, 0x46

    .line 20
    .line 21
    if-gt p0, v0, :cond_1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const/4 p0, 0x0

    .line 25
    return p0

    .line 26
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 27
    return p0
.end method

.method public static g(I)Z
    .locals 1

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    const/16 v0, 0x9

    .line 4
    .line 5
    if-eq p0, v0, :cond_1

    .line 6
    .line 7
    const/16 v0, 0xc

    .line 8
    .line 9
    if-eq p0, v0, :cond_1

    .line 10
    .line 11
    const/16 v0, 0xa

    .line 12
    .line 13
    if-eq p0, v0, :cond_1

    .line 14
    .line 15
    const/16 v0, 0xd

    .line 16
    .line 17
    if-eq p0, v0, :cond_1

    .line 18
    .line 19
    const/16 v0, 0x20

    .line 20
    .line 21
    if-ne p0, v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p0, 0x0

    .line 25
    return p0

    .line 26
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 27
    return p0
.end method


# virtual methods
.method public final a(I)I
    .locals 7

    .line 1
    const/4 v0, 0x3

    .line 2
    new-array v1, v0, [B

    .line 3
    .line 4
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 5
    .line 6
    invoke-interface {p0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read([B)I

    .line 7
    .line 8
    .line 9
    move-result v2

    .line 10
    if-ne v2, v0, :cond_2

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    aget-byte v3, v1, v0

    .line 14
    .line 15
    const/16 v4, 0xd

    .line 16
    .line 17
    if-ne v3, v4, :cond_2

    .line 18
    .line 19
    const/4 v3, 0x1

    .line 20
    aget-byte v3, v1, v3

    .line 21
    .line 22
    const/16 v4, 0xa

    .line 23
    .line 24
    const/16 v5, 0x2f

    .line 25
    .line 26
    const/4 v6, 0x2

    .line 27
    if-ne v3, v4, :cond_0

    .line 28
    .line 29
    aget-byte v4, v1, v6

    .line 30
    .line 31
    if-eq v4, v5, :cond_1

    .line 32
    .line 33
    :cond_0
    aget-byte v4, v1, v6

    .line 34
    .line 35
    const/16 v6, 0x3e

    .line 36
    .line 37
    if-eq v4, v6, :cond_1

    .line 38
    .line 39
    if-eq v3, v5, :cond_1

    .line 40
    .line 41
    if-ne v3, v6, :cond_2

    .line 42
    .line 43
    :cond_1
    move p1, v0

    .line 44
    :cond_2
    if-lez v2, :cond_3

    .line 45
    .line 46
    invoke-interface {p0, v2, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->i(I[B)V

    .line 47
    .line 48
    .line 49
    :cond_3
    return p1
.end method

.method public final b(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/cos/COSDocument;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 11
    .line 12
    new-instance v1, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string v2, "object reference "

    .line 15
    .line 16
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 23
    .line 24
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 25
    .line 26
    .line 27
    move-result-wide p0

    .line 28
    const-string v2, " at offset "

    .line 29
    .line 30
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string p0, " in content stream"

    .line 37
    .line 38
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw v0
.end method

.method public final c()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d(I)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final h()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 4
    .line 5
    .line 6
    move-result-wide v1

    .line 7
    const/16 v3, 0x5b

    .line 8
    .line 9
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 10
    .line 11
    .line 12
    new-instance v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 13
    .line 14
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 18
    .line 19
    .line 20
    :goto_0
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    if-lez v5, :cond_6

    .line 25
    .line 26
    int-to-char v5, v5

    .line 27
    const/16 v6, 0x5d

    .line 28
    .line 29
    if-eq v5, v6, :cond_6

    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->l()Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 36
    .line 37
    if-eqz v6, :cond_1

    .line 38
    .line 39
    iget-object v5, v4, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    const/4 v7, 0x0

    .line 46
    if-lez v6, :cond_0

    .line 47
    .line 48
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 49
    .line 50
    .line 51
    move-result v6

    .line 52
    add-int/lit8 v6, v6, -0x1

    .line 53
    .line 54
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    instance-of v6, v6, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 59
    .line 60
    if-eqz v6, :cond_0

    .line 61
    .line 62
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 63
    .line 64
    .line 65
    move-result v6

    .line 66
    add-int/lit8 v6, v6, -0x1

    .line 67
    .line 68
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->D(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 73
    .line 74
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 75
    .line 76
    .line 77
    move-result v8

    .line 78
    if-lez v8, :cond_0

    .line 79
    .line 80
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result v8

    .line 84
    add-int/lit8 v8, v8, -0x1

    .line 85
    .line 86
    invoke-virtual {v4, v8}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 87
    .line 88
    .line 89
    move-result-object v8

    .line 90
    instance-of v8, v8, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 91
    .line 92
    if-eqz v8, :cond_0

    .line 93
    .line 94
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    add-int/lit8 v5, v5, -0x1

    .line 99
    .line 100
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->D(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 105
    .line 106
    new-instance v7, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 107
    .line 108
    iget-wide v8, v5, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 109
    .line 110
    iget-wide v5, v6, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 111
    .line 112
    long-to-int v5, v5

    .line 113
    invoke-direct {v7, v8, v9, v5}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0, v7}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 117
    .line 118
    .line 119
    move-result-object v5

    .line 120
    goto :goto_1

    .line 121
    :cond_0
    move-object v5, v7

    .line 122
    :cond_1
    :goto_1
    if-eqz v5, :cond_2

    .line 123
    .line 124
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 125
    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    .line 129
    .line 130
    const-string v6, "Corrupt array element at offset "

    .line 131
    .line 132
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 136
    .line 137
    .line 138
    move-result-wide v6

    .line 139
    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    const-string v6, ", start offset: "

    .line 143
    .line 144
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    const-string v6, "PdfBox-Android"

    .line 155
    .line 156
    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    .line 158
    .line 159
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v5

    .line 163
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 164
    .line 165
    .line 166
    move-result v6

    .line 167
    if-eqz v6, :cond_3

    .line 168
    .line 169
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 170
    .line 171
    .line 172
    move-result v6

    .line 173
    if-ne v6, v3, :cond_3

    .line 174
    .line 175
    goto :goto_3

    .line 176
    :cond_3
    sget-object v6, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 177
    .line 178
    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 179
    .line 180
    .line 181
    move-result-object v6

    .line 182
    invoke-interface {v0, v6}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->s([B)V

    .line 183
    .line 184
    .line 185
    const-string v6, "endobj"

    .line 186
    .line 187
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v6

    .line 191
    if-nez v6, :cond_5

    .line 192
    .line 193
    const-string v6, "endstream"

    .line 194
    .line 195
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    move-result v5

    .line 199
    if-eqz v5, :cond_4

    .line 200
    .line 201
    goto :goto_3

    .line 202
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 203
    .line 204
    .line 205
    goto/16 :goto_0

    .line 206
    .line 207
    :cond_5
    :goto_3
    return-object v4

    .line 208
    :cond_6
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 209
    .line 210
    .line 211
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 212
    .line 213
    .line 214
    return-object v4
.end method

.method public final i()Lcom/tom_roush/pdfbox/cos/COSDictionary;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/16 v1, 0x3c

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 15
    .line 16
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 17
    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    :goto_0
    const/16 v4, 0x3e

    .line 21
    .line 22
    if-nez v3, :cond_12

    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 25
    .line 26
    .line 27
    iget-object v5, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 28
    .line 29
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    int-to-char v6, v6

    .line 34
    const/4 v7, 0x1

    .line 35
    if-ne v6, v4, :cond_0

    .line 36
    .line 37
    move v3, v7

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const-string v8, "PdfBox-Android"

    .line 40
    .line 41
    const/16 v9, 0x2f

    .line 42
    .line 43
    if-ne v6, v9, :cond_b

    .line 44
    .line 45
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->j()Lcom/tom_roush/pdfbox/cos/COSName;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    if-eqz v4, :cond_1

    .line 50
    .line 51
    iget-object v6, v4, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    if-eqz v6, :cond_2

    .line 58
    .line 59
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    const-string v7, "Empty COSName at offset "

    .line 62
    .line 63
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 67
    .line 68
    .line 69
    move-result-wide v9

    .line 70
    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    invoke-static {v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    :cond_2
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 81
    .line 82
    .line 83
    move-result-wide v6

    .line 84
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->l()Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 85
    .line 86
    .line 87
    move-result-object v9

    .line 88
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 89
    .line 90
    .line 91
    instance-of v10, v9, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 92
    .line 93
    if-eqz v10, :cond_8

    .line 94
    .line 95
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c()Z

    .line 96
    .line 97
    .line 98
    move-result v10

    .line 99
    if-nez v10, :cond_3

    .line 100
    .line 101
    goto/16 :goto_2

    .line 102
    .line 103
    :cond_3
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 104
    .line 105
    .line 106
    move-result-wide v10

    .line 107
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->l()Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 108
    .line 109
    .line 110
    move-result-object v12

    .line 111
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 112
    .line 113
    .line 114
    const/16 v13, 0x52

    .line 115
    .line 116
    invoke-virtual {v0, v13}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 117
    .line 118
    .line 119
    instance-of v13, v9, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 120
    .line 121
    const-string v14, "expected number, actual="

    .line 122
    .line 123
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 124
    .line 125
    const-string v2, " at offset "

    .line 126
    .line 127
    if-nez v13, :cond_4

    .line 128
    .line 129
    new-instance v10, Ljava/lang/StringBuilder;

    .line 130
    .line 131
    invoke-direct {v10, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    :goto_1
    move-object v9, v15

    .line 151
    goto :goto_2

    .line 152
    :cond_4
    instance-of v13, v12, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 153
    .line 154
    if-nez v13, :cond_5

    .line 155
    .line 156
    new-instance v6, Ljava/lang/StringBuilder;

    .line 157
    .line 158
    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v2

    .line 174
    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    .line 176
    .line 177
    goto :goto_1

    .line 178
    :cond_5
    check-cast v9, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 179
    .line 180
    iget-wide v9, v9, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 181
    .line 182
    const-wide/16 v13, 0x0

    .line 183
    .line 184
    cmp-long v11, v9, v13

    .line 185
    .line 186
    if-gtz v11, :cond_6

    .line 187
    .line 188
    new-instance v11, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    const-string v12, "invalid object number value ="

    .line 191
    .line 192
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v2

    .line 208
    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    goto :goto_1

    .line 212
    :cond_6
    check-cast v12, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 213
    .line 214
    iget-wide v11, v12, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 215
    .line 216
    long-to-int v11, v11

    .line 217
    if-gez v11, :cond_7

    .line 218
    .line 219
    new-instance v9, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    const-string v10, "invalid generation number value ="

    .line 222
    .line 223
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 233
    .line 234
    .line 235
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    .line 241
    .line 242
    goto :goto_1

    .line 243
    :cond_7
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 244
    .line 245
    invoke-direct {v2, v9, v10, v11}, Lcom/tom_roush/pdfbox/cos/COSObjectKey;-><init>(JI)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 249
    .line 250
    .line 251
    move-result-object v9

    .line 252
    :cond_8
    :goto_2
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 253
    .line 254
    .line 255
    if-nez v9, :cond_9

    .line 256
    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    .line 258
    .line 259
    const-string v2, "Bad dictionary declaration at offset "

    .line 260
    .line 261
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 265
    .line 266
    .line 267
    move-result-wide v2

    .line 268
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v0

    .line 275
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    .line 277
    .line 278
    return-object v1

    .line 279
    :cond_9
    instance-of v2, v9, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 280
    .line 281
    if-eqz v2, :cond_a

    .line 282
    .line 283
    move-object v2, v9

    .line 284
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 285
    .line 286
    iget-boolean v2, v2, Lcom/tom_roush/pdfbox/cos/COSInteger;->j:Z

    .line 287
    .line 288
    if-nez v2, :cond_a

    .line 289
    .line 290
    new-instance v2, Ljava/lang/StringBuilder;

    .line 291
    .line 292
    const-string v4, "Skipped out of range number value at offset "

    .line 293
    .line 294
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 298
    .line 299
    .line 300
    move-result-wide v4

    .line 301
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v2

    .line 308
    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    .line 310
    .line 311
    goto/16 :goto_0

    .line 312
    .line 313
    :cond_a
    invoke-virtual {v1, v4, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 314
    .line 315
    .line 316
    goto/16 :goto_0

    .line 317
    .line 318
    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    .line 319
    .line 320
    const-string v10, "Invalid dictionary, found: \'"

    .line 321
    .line 322
    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 326
    .line 327
    .line 328
    const-string v6, "\' but expected: \'/\' at offset "

    .line 329
    .line 330
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 334
    .line 335
    .line 336
    move-result-wide v10

    .line 337
    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v2

    .line 344
    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    .line 346
    .line 347
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 348
    .line 349
    .line 350
    move-result v2

    .line 351
    :goto_3
    const/4 v6, -0x1

    .line 352
    if-eq v2, v6, :cond_f

    .line 353
    .line 354
    if-eq v2, v9, :cond_f

    .line 355
    .line 356
    if-eq v2, v4, :cond_f

    .line 357
    .line 358
    const/16 v6, 0x65

    .line 359
    .line 360
    if-ne v2, v6, :cond_e

    .line 361
    .line 362
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    const/16 v8, 0x6e

    .line 367
    .line 368
    if-ne v2, v8, :cond_e

    .line 369
    .line 370
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 371
    .line 372
    .line 373
    move-result v2

    .line 374
    const/16 v8, 0x64

    .line 375
    .line 376
    if-ne v2, v8, :cond_e

    .line 377
    .line 378
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 379
    .line 380
    .line 381
    move-result v2

    .line 382
    const/16 v8, 0x73

    .line 383
    .line 384
    if-ne v2, v8, :cond_c

    .line 385
    .line 386
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 387
    .line 388
    .line 389
    move-result v8

    .line 390
    const/16 v10, 0x74

    .line 391
    .line 392
    if-ne v8, v10, :cond_c

    .line 393
    .line 394
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 395
    .line 396
    .line 397
    move-result v8

    .line 398
    const/16 v10, 0x72

    .line 399
    .line 400
    if-ne v8, v10, :cond_c

    .line 401
    .line 402
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 403
    .line 404
    .line 405
    move-result v8

    .line 406
    if-ne v8, v6, :cond_c

    .line 407
    .line 408
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 409
    .line 410
    .line 411
    move-result v6

    .line 412
    const/16 v8, 0x61

    .line 413
    .line 414
    if-ne v6, v8, :cond_c

    .line 415
    .line 416
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 417
    .line 418
    .line 419
    move-result v6

    .line 420
    const/16 v8, 0x6d

    .line 421
    .line 422
    if-ne v6, v8, :cond_c

    .line 423
    .line 424
    move v6, v7

    .line 425
    goto :goto_4

    .line 426
    :cond_c
    const/4 v6, 0x0

    .line 427
    :goto_4
    if-nez v6, :cond_d

    .line 428
    .line 429
    const/16 v8, 0x6f

    .line 430
    .line 431
    if-ne v2, v8, :cond_d

    .line 432
    .line 433
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 434
    .line 435
    .line 436
    move-result v2

    .line 437
    const/16 v8, 0x62

    .line 438
    .line 439
    if-ne v2, v8, :cond_d

    .line 440
    .line 441
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 442
    .line 443
    .line 444
    move-result v2

    .line 445
    const/16 v8, 0x6a

    .line 446
    .line 447
    if-ne v2, v8, :cond_d

    .line 448
    .line 449
    move v2, v7

    .line 450
    goto :goto_5

    .line 451
    :cond_d
    const/4 v2, 0x0

    .line 452
    :goto_5
    if-nez v6, :cond_10

    .line 453
    .line 454
    if-eqz v2, :cond_e

    .line 455
    .line 456
    goto :goto_6

    .line 457
    :cond_e
    invoke-interface {v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 458
    .line 459
    .line 460
    move-result v2

    .line 461
    goto :goto_3

    .line 462
    :cond_f
    if-ne v2, v6, :cond_11

    .line 463
    .line 464
    :cond_10
    :goto_6
    return-object v1

    .line 465
    :cond_11
    invoke-interface {v5, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 466
    .line 467
    .line 468
    goto/16 :goto_0

    .line 469
    .line 470
    :cond_12
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 474
    .line 475
    .line 476
    return-object v1
.end method

.method public final j()Lcom/tom_roush/pdfbox/cos/COSName;
    .locals 9

    .line 1
    const/16 v0, 0x2f

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->m(C)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 12
    .line 13
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    :goto_0
    const/4 v3, -0x1

    .line 18
    if-eq v2, v3, :cond_5

    .line 19
    .line 20
    const/16 v4, 0x23

    .line 21
    .line 22
    if-ne v2, v4, :cond_3

    .line 23
    .line 24
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    int-to-char v6, v4

    .line 33
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->f(C)Z

    .line 34
    .line 35
    .line 36
    move-result v7

    .line 37
    if-eqz v7, :cond_0

    .line 38
    .line 39
    int-to-char v7, v5

    .line 40
    invoke-static {v7}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->f(C)Z

    .line 41
    .line 42
    .line 43
    move-result v8

    .line 44
    if-eqz v8, :cond_0

    .line 45
    .line 46
    new-instance v2, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    invoke-static {v6}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    const/16 v3, 0x10

    .line 66
    .line 67
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    .line 73
    .line 74
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    goto :goto_1

    .line 79
    :catch_0
    move-exception p0

    .line 80
    new-instance v0, Ljava/io/IOException;

    .line 81
    .line 82
    const-string v1, "Error: expected hex digit, actual=\'"

    .line 83
    .line 84
    const-string v3, "\'"

    .line 85
    .line 86
    invoke-static {v1, v2, v3}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 91
    .line 92
    .line 93
    throw v0

    .line 94
    :cond_0
    if-eq v5, v3, :cond_2

    .line 95
    .line 96
    if-ne v4, v3, :cond_1

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_1
    invoke-interface {v1, v5}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 103
    .line 104
    .line 105
    :goto_1
    move v2, v4

    .line 106
    goto :goto_0

    .line 107
    :cond_2
    :goto_2
    const-string v2, "PdfBox-Android"

    .line 108
    .line 109
    const-string v4, "Premature EOF in BaseParser#parseCOSName"

    .line 110
    .line 111
    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    move v2, v3

    .line 115
    goto :goto_3

    .line 116
    :cond_3
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->e(I)Z

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    if-eqz v4, :cond_4

    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_4
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 124
    .line 125
    .line 126
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 127
    .line 128
    .line 129
    move-result v2

    .line 130
    goto :goto_0

    .line 131
    :cond_5
    :goto_3
    if-eq v2, v3, :cond_6

    .line 132
    .line 133
    invoke-interface {v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 134
    .line 135
    .line 136
    :cond_6
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    :try_start_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->a:Ljava/nio/charset/CharsetDecoder;

    .line 141
    .line 142
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    invoke-virtual {p0, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;
    :try_end_1
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_1 .. :try_end_1} :catch_1

    .line 147
    .line 148
    .line 149
    new-instance p0, Ljava/lang/String;

    .line 150
    .line 151
    sget-object v1, Lcom/tom_roush/pdfbox/util/Charsets;->f:Ljava/nio/charset/Charset;

    .line 152
    .line 153
    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 154
    .line 155
    .line 156
    goto :goto_4

    .line 157
    :catch_1
    new-instance p0, Ljava/lang/String;

    .line 158
    .line 159
    sget-object v1, Lcom/tom_roush/pdfbox/util/Charsets;->e:Ljava/nio/charset/Charset;

    .line 160
    .line 161
    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 162
    .line 163
    .line 164
    :goto_4
    invoke-static {p0}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 165
    .line 166
    .line 167
    move-result-object p0

    .line 168
    return-object p0
.end method

.method public final k()Lcom/tom_roush/pdfbox/cos/COSString;
    .locals 15

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    int-to-char v1, v1

    .line 8
    const/16 v2, 0x3c

    .line 9
    .line 10
    const/16 v3, 0xc

    .line 11
    .line 12
    const/16 v4, 0x9

    .line 13
    .line 14
    const/16 v5, 0x30

    .line 15
    .line 16
    const/4 v6, 0x1

    .line 17
    const/16 v7, 0x8

    .line 18
    .line 19
    const/16 v8, 0xd

    .line 20
    .line 21
    const/16 v9, 0xa

    .line 22
    .line 23
    if-ne v1, v2, :cond_b

    .line 24
    .line 25
    new-instance p0, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    .line 29
    .line 30
    :cond_0
    :goto_0
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    int-to-char v2, v1

    .line 35
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->f(C)Z

    .line 36
    .line 37
    .line 38
    move-result v10

    .line 39
    if-eqz v10, :cond_1

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    const/16 v2, 0x3e

    .line 46
    .line 47
    if-ne v1, v2, :cond_2

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_2
    const/4 v10, 0x0

    .line 51
    const-string v11, "Missing closing bracket for hex string. Reached EOS."

    .line 52
    .line 53
    if-ltz v1, :cond_a

    .line 54
    .line 55
    const/16 v12, 0x20

    .line 56
    .line 57
    if-eq v1, v12, :cond_0

    .line 58
    .line 59
    if-eq v1, v9, :cond_0

    .line 60
    .line 61
    if-eq v1, v4, :cond_0

    .line 62
    .line 63
    if-eq v1, v8, :cond_0

    .line 64
    .line 65
    if-eq v1, v7, :cond_0

    .line 66
    .line 67
    if-ne v1, v3, :cond_3

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    rem-int/lit8 v1, v1, 0x2

    .line 75
    .line 76
    if-eqz v1, :cond_4

    .line 77
    .line 78
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 79
    .line 80
    .line 81
    move-result v1

    .line 82
    sub-int/2addr v1, v6

    .line 83
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    :cond_4
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    if-eq v1, v2, :cond_5

    .line 91
    .line 92
    if-gez v1, :cond_4

    .line 93
    .line 94
    :cond_5
    if-ltz v1, :cond_9

    .line 95
    .line 96
    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    sget-boolean v0, Lcom/tom_roush/pdfbox/cos/COSString;->j:Z

    .line 101
    .line 102
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 103
    .line 104
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 105
    .line 106
    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 117
    .line 118
    .line 119
    move-result v2

    .line 120
    rem-int/lit8 v2, v2, 0x2

    .line 121
    .line 122
    if-eqz v2, :cond_6

    .line 123
    .line 124
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    const/4 v3, 0x0

    .line 132
    :goto_2
    if-ge v3, v2, :cond_8

    .line 133
    .line 134
    add-int/lit8 v4, v3, 0x2

    .line 135
    .line 136
    :try_start_0
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v3

    .line 140
    const/16 v5, 0x10

    .line 141
    .line 142
    invoke-static {v3, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    .line 148
    .line 149
    goto :goto_3

    .line 150
    :catch_0
    move-exception v3

    .line 151
    sget-boolean v5, Lcom/tom_roush/pdfbox/cos/COSString;->j:Z

    .line 152
    .line 153
    if-eqz v5, :cond_7

    .line 154
    .line 155
    const-string v3, "PdfBox-Android"

    .line 156
    .line 157
    const-string v5, "Encountered a malformed hex string"

    .line 158
    .line 159
    invoke-static {v3, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    .line 161
    .line 162
    const/16 v3, 0x3f

    .line 163
    .line 164
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 165
    .line 166
    .line 167
    :goto_3
    move v3, v4

    .line 168
    goto :goto_2

    .line 169
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 170
    .line 171
    const-string v1, "Invalid hex string: "

    .line 172
    .line 173
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p0

    .line 177
    invoke-direct {v0, p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    .line 179
    .line 180
    throw v0

    .line 181
    :cond_8
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 182
    .line 183
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSString;-><init>([B)V

    .line 188
    .line 189
    .line 190
    return-object p0

    .line 191
    :cond_9
    invoke-static {v11}, Lky0;->g(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    return-object v10

    .line 195
    :cond_a
    invoke-static {v11}, Lky0;->g(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    return-object v10

    .line 199
    :cond_b
    const/16 v2, 0x28

    .line 200
    .line 201
    if-ne v1, v2, :cond_1f

    .line 202
    .line 203
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 204
    .line 205
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 206
    .line 207
    .line 208
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 209
    .line 210
    .line 211
    move-result v10

    .line 212
    :goto_4
    const/4 v11, -0x1

    .line 213
    if-lez v6, :cond_1d

    .line 214
    .line 215
    if-eq v10, v11, :cond_1d

    .line 216
    .line 217
    int-to-char v10, v10

    .line 218
    const/16 v12, 0x29

    .line 219
    .line 220
    const/4 v13, -0x2

    .line 221
    if-ne v10, v12, :cond_d

    .line 222
    .line 223
    add-int/lit8 v6, v6, -0x1

    .line 224
    .line 225
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->a(I)I

    .line 226
    .line 227
    .line 228
    move-result v6

    .line 229
    if-eqz v6, :cond_c

    .line 230
    .line 231
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 232
    .line 233
    .line 234
    :cond_c
    :goto_5
    move v10, v13

    .line 235
    goto/16 :goto_8

    .line 236
    .line 237
    :cond_d
    if-ne v10, v2, :cond_e

    .line 238
    .line 239
    add-int/lit8 v6, v6, 0x1

    .line 240
    .line 241
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 242
    .line 243
    .line 244
    goto :goto_5

    .line 245
    :cond_e
    const/16 v14, 0x5c

    .line 246
    .line 247
    if-ne v10, v14, :cond_1a

    .line 248
    .line 249
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 250
    .line 251
    .line 252
    move-result v10

    .line 253
    int-to-char v10, v10

    .line 254
    if-eq v10, v9, :cond_18

    .line 255
    .line 256
    if-eq v10, v8, :cond_18

    .line 257
    .line 258
    if-eq v10, v14, :cond_17

    .line 259
    .line 260
    const/16 v11, 0x62

    .line 261
    .line 262
    if-eq v10, v11, :cond_16

    .line 263
    .line 264
    const/16 v11, 0x66

    .line 265
    .line 266
    if-eq v10, v11, :cond_15

    .line 267
    .line 268
    const/16 v11, 0x6e

    .line 269
    .line 270
    if-eq v10, v11, :cond_14

    .line 271
    .line 272
    const/16 v11, 0x72

    .line 273
    .line 274
    if-eq v10, v11, :cond_13

    .line 275
    .line 276
    const/16 v11, 0x74

    .line 277
    .line 278
    if-eq v10, v11, :cond_12

    .line 279
    .line 280
    if-eq v10, v2, :cond_17

    .line 281
    .line 282
    if-eq v10, v12, :cond_10

    .line 283
    .line 284
    packed-switch v10, :pswitch_data_0

    .line 285
    .line 286
    .line 287
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 288
    .line 289
    .line 290
    goto :goto_5

    .line 291
    :pswitch_0
    new-instance v11, Ljava/lang/StringBuilder;

    .line 292
    .line 293
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 297
    .line 298
    .line 299
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 300
    .line 301
    .line 302
    move-result v10

    .line 303
    int-to-char v12, v10

    .line 304
    if-lt v12, v5, :cond_f

    .line 305
    .line 306
    const/16 v14, 0x37

    .line 307
    .line 308
    if-gt v12, v14, :cond_f

    .line 309
    .line 310
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 311
    .line 312
    .line 313
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 314
    .line 315
    .line 316
    move-result v10

    .line 317
    int-to-char v12, v10

    .line 318
    if-lt v12, v5, :cond_f

    .line 319
    .line 320
    if-gt v12, v14, :cond_f

    .line 321
    .line 322
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    move v10, v13

    .line 326
    :cond_f
    :try_start_1
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v12

    .line 330
    invoke-static {v12, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 331
    .line 332
    .line 333
    move-result v11
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 334
    invoke-virtual {v1, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 335
    .line 336
    .line 337
    goto :goto_8

    .line 338
    :catch_1
    move-exception p0

    .line 339
    new-instance v0, Ljava/io/IOException;

    .line 340
    .line 341
    new-instance v1, Ljava/lang/StringBuilder;

    .line 342
    .line 343
    const-string v2, "Error: Expected octal character, actual=\'"

    .line 344
    .line 345
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 346
    .line 347
    .line 348
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 349
    .line 350
    .line 351
    const-string v2, "\'"

    .line 352
    .line 353
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 361
    .line 362
    .line 363
    throw v0

    .line 364
    :cond_10
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->a(I)I

    .line 365
    .line 366
    .line 367
    move-result v6

    .line 368
    if-eqz v6, :cond_11

    .line 369
    .line 370
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 371
    .line 372
    .line 373
    goto/16 :goto_5

    .line 374
    .line 375
    :cond_11
    invoke-virtual {v1, v14}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 376
    .line 377
    .line 378
    goto/16 :goto_5

    .line 379
    .line 380
    :cond_12
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 381
    .line 382
    .line 383
    goto/16 :goto_5

    .line 384
    .line 385
    :cond_13
    invoke-virtual {v1, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 386
    .line 387
    .line 388
    goto/16 :goto_5

    .line 389
    .line 390
    :cond_14
    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 391
    .line 392
    .line 393
    goto/16 :goto_5

    .line 394
    .line 395
    :cond_15
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 396
    .line 397
    .line 398
    goto/16 :goto_5

    .line 399
    .line 400
    :cond_16
    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 401
    .line 402
    .line 403
    goto/16 :goto_5

    .line 404
    .line 405
    :cond_17
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 406
    .line 407
    .line 408
    goto/16 :goto_5

    .line 409
    .line 410
    :cond_18
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 411
    .line 412
    .line 413
    move-result v10

    .line 414
    :goto_6
    if-ne v9, v10, :cond_19

    .line 415
    .line 416
    goto :goto_7

    .line 417
    :cond_19
    if-ne v8, v10, :cond_1b

    .line 418
    .line 419
    :goto_7
    if-eq v10, v11, :cond_1b

    .line 420
    .line 421
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 422
    .line 423
    .line 424
    move-result v10

    .line 425
    goto :goto_6

    .line 426
    :cond_1a
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 427
    .line 428
    .line 429
    goto/16 :goto_5

    .line 430
    .line 431
    :cond_1b
    :goto_8
    if-eq v10, v13, :cond_1c

    .line 432
    .line 433
    goto/16 :goto_4

    .line 434
    .line 435
    :cond_1c
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 436
    .line 437
    .line 438
    move-result v10

    .line 439
    goto/16 :goto_4

    .line 440
    .line 441
    :cond_1d
    if-eq v10, v11, :cond_1e

    .line 442
    .line 443
    invoke-interface {v0, v10}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 444
    .line 445
    .line 446
    :cond_1e
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 447
    .line 448
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 449
    .line 450
    .line 451
    move-result-object v0

    .line 452
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSString;-><init>([B)V

    .line 453
    .line 454
    .line 455
    return-object p0

    .line 456
    :cond_1f
    new-instance p0, Ljava/io/IOException;

    .line 457
    .line 458
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 459
    .line 460
    .line 461
    move-result-wide v2

    .line 462
    new-instance v0, Ljava/lang/StringBuilder;

    .line 463
    .line 464
    const-string v4, "parseCOSString string should start with \'(\' or \'<\' and not \'"

    .line 465
    .line 466
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 467
    .line 468
    .line 469
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 470
    .line 471
    .line 472
    const-string v1, "\' at offset "

    .line 473
    .line 474
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    .line 476
    .line 477
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 478
    .line 479
    .line 480
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 481
    .line 482
    .line 483
    move-result-object v0

    .line 484
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 485
    .line 486
    .line 487
    throw p0

    .line 488
    nop

    .line 489
    :pswitch_data_0
    .packed-switch 0x30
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

.method public final l()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 11

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 5
    .line 6
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    int-to-char v1, v1

    .line 11
    const/16 v2, 0x28

    .line 12
    .line 13
    if-eq v1, v2, :cond_13

    .line 14
    .line 15
    const/16 v2, 0x2f

    .line 16
    .line 17
    if-eq v1, v2, :cond_12

    .line 18
    .line 19
    const/16 v2, 0x3c

    .line 20
    .line 21
    if-eq v1, v2, :cond_10

    .line 22
    .line 23
    const/16 v2, 0x52

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    if-eq v1, v2, :cond_f

    .line 27
    .line 28
    const/16 v2, 0x5b

    .line 29
    .line 30
    if-eq v1, v2, :cond_e

    .line 31
    .line 32
    const/16 v2, 0x66

    .line 33
    .line 34
    const-string v4, "\' "

    .line 35
    .line 36
    const-string v5, "\' at offset "

    .line 37
    .line 38
    if-eq v1, v2, :cond_c

    .line 39
    .line 40
    const/16 v2, 0x6e

    .line 41
    .line 42
    if-eq v1, v2, :cond_b

    .line 43
    .line 44
    const/16 v2, 0x74

    .line 45
    .line 46
    if-eq v1, v2, :cond_9

    .line 47
    .line 48
    const v2, 0xffff

    .line 49
    .line 50
    .line 51
    if-eq v1, v2, :cond_8

    .line 52
    .line 53
    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    const/16 v4, 0x2e

    .line 58
    .line 59
    const/16 v6, 0x2b

    .line 60
    .line 61
    const/16 v7, 0x2d

    .line 62
    .line 63
    if-nez v2, :cond_4

    .line 64
    .line 65
    if-eq v1, v7, :cond_4

    .line 66
    .line 67
    if-eq v1, v6, :cond_4

    .line 68
    .line 69
    if-ne v1, v4, :cond_0

    .line 70
    .line 71
    goto/16 :goto_1

    .line 72
    .line 73
    :cond_0
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 74
    .line 75
    .line 76
    move-result-wide v6

    .line 77
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    const-string v4, ")"

    .line 86
    .line 87
    const-string v8, " (start offset: "

    .line 88
    .line 89
    if-nez v2, :cond_3

    .line 90
    .line 91
    const-string v1, "endobj"

    .line 92
    .line 93
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-nez v1, :cond_2

    .line 98
    .line 99
    const-string v1, "endstream"

    .line 100
    .line 101
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    if-eqz v1, :cond_1

    .line 106
    .line 107
    goto :goto_0

    .line 108
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    const-string v2, "Skipped unexpected dir object = \'"

    .line 111
    .line 112
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 122
    .line 123
    .line 124
    move-result-wide v9

    .line 125
    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    const-string v0, "PdfBox-Android"

    .line 142
    .line 143
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    .line 145
    .line 146
    return-object v3

    .line 147
    :cond_2
    :goto_0
    sget-object v1, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 148
    .line 149
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    invoke-interface {v0, p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->s([B)V

    .line 154
    .line 155
    .line 156
    return-object v3

    .line 157
    :cond_3
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 158
    .line 159
    .line 160
    move-result p0

    .line 161
    new-instance v2, Ljava/io/IOException;

    .line 162
    .line 163
    int-to-char v3, p0

    .line 164
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 165
    .line 166
    .line 167
    move-result-wide v9

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    const-string v5, "Unknown dir object c=\'"

    .line 171
    .line 172
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    const-string v5, "\' cInt="

    .line 179
    .line 180
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    const-string v1, " peek=\'"

    .line 187
    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    const-string v1, "\' peekInt="

    .line 195
    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    const-string p0, " at offset "

    .line 203
    .line 204
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    .line 207
    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 208
    .line 209
    .line 210
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    .line 218
    .line 219
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    invoke-direct {v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    throw v2

    .line 227
    :cond_4
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 228
    .line 229
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 230
    .line 231
    .line 232
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    :goto_2
    int-to-char v2, v1

    .line 237
    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    .line 238
    .line 239
    .line 240
    move-result v3

    .line 241
    if-nez v3, :cond_7

    .line 242
    .line 243
    if-eq v2, v7, :cond_7

    .line 244
    .line 245
    if-eq v2, v6, :cond_7

    .line 246
    .line 247
    if-eq v2, v4, :cond_7

    .line 248
    .line 249
    const/16 v3, 0x45

    .line 250
    .line 251
    if-eq v2, v3, :cond_7

    .line 252
    .line 253
    const/16 v3, 0x65

    .line 254
    .line 255
    if-ne v2, v3, :cond_5

    .line 256
    .line 257
    goto :goto_3

    .line 258
    :cond_5
    const/4 v2, -0x1

    .line 259
    if-eq v1, v2, :cond_6

    .line 260
    .line 261
    invoke-interface {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 262
    .line 263
    .line 264
    :cond_6
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object p0

    .line 268
    invoke-static {p0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->z(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 269
    .line 270
    .line 271
    move-result-object p0

    .line 272
    return-object p0

    .line 273
    :cond_7
    :goto_3
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 277
    .line 278
    .line 279
    move-result v1

    .line 280
    goto :goto_2

    .line 281
    :cond_8
    return-object v3

    .line 282
    :cond_9
    new-instance p0, Ljava/lang/String;

    .line 283
    .line 284
    const/4 v1, 0x4

    .line 285
    invoke-interface {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->k(I)[B

    .line 286
    .line 287
    .line 288
    move-result-object v1

    .line 289
    sget-object v2, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 290
    .line 291
    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 292
    .line 293
    .line 294
    const-string v1, "true"

    .line 295
    .line 296
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v1

    .line 300
    if-eqz v1, :cond_a

    .line 301
    .line 302
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->l:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 303
    .line 304
    return-object p0

    .line 305
    :cond_a
    new-instance v1, Ljava/io/IOException;

    .line 306
    .line 307
    new-instance v2, Ljava/lang/StringBuilder;

    .line 308
    .line 309
    const-string v3, "expected true actual=\'"

    .line 310
    .line 311
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .line 316
    .line 317
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 324
    .line 325
    .line 326
    move-result-wide v3

    .line 327
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    throw v1

    .line 341
    :cond_b
    const-string v0, "null"

    .line 342
    .line 343
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    .line 344
    .line 345
    .line 346
    move-result-object v0

    .line 347
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->n([C)V

    .line 348
    .line 349
    .line 350
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 351
    .line 352
    return-object p0

    .line 353
    :cond_c
    new-instance p0, Ljava/lang/String;

    .line 354
    .line 355
    const/4 v1, 0x5

    .line 356
    invoke-interface {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->k(I)[B

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    sget-object v2, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 361
    .line 362
    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 363
    .line 364
    .line 365
    const-string v1, "false"

    .line 366
    .line 367
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 368
    .line 369
    .line 370
    move-result v1

    .line 371
    if-eqz v1, :cond_d

    .line 372
    .line 373
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->m:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 374
    .line 375
    return-object p0

    .line 376
    :cond_d
    new-instance v1, Ljava/io/IOException;

    .line 377
    .line 378
    new-instance v2, Ljava/lang/StringBuilder;

    .line 379
    .line 380
    const-string v3, "expected false actual=\'"

    .line 381
    .line 382
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    .line 387
    .line 388
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 395
    .line 396
    .line 397
    move-result-wide v3

    .line 398
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object p0

    .line 408
    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    throw v1

    .line 412
    :cond_e
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->h()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 413
    .line 414
    .line 415
    move-result-object p0

    .line 416
    return-object p0

    .line 417
    :cond_f
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 418
    .line 419
    .line 420
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 421
    .line 422
    invoke-direct {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 423
    .line 424
    .line 425
    return-object p0

    .line 426
    :cond_10
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 427
    .line 428
    .line 429
    move-result v1

    .line 430
    invoke-interface {v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 431
    .line 432
    .line 433
    move-result v3

    .line 434
    int-to-char v3, v3

    .line 435
    invoke-interface {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 436
    .line 437
    .line 438
    if-ne v3, v2, :cond_11

    .line 439
    .line 440
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 441
    .line 442
    .line 443
    move-result-object p0

    .line 444
    return-object p0

    .line 445
    :cond_11
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->k()Lcom/tom_roush/pdfbox/cos/COSString;

    .line 446
    .line 447
    .line 448
    move-result-object p0

    .line 449
    return-object p0

    .line 450
    :cond_12
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->j()Lcom/tom_roush/pdfbox/cos/COSName;

    .line 451
    .line 452
    .line 453
    move-result-object p0

    .line 454
    return-object p0

    .line 455
    :cond_13
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->k()Lcom/tom_roush/pdfbox/cos/COSString;

    .line 456
    .line 457
    .line 458
    move-result-object p0

    .line 459
    return-object p0
.end method

.method public final m(C)V
    .locals 5

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    int-to-char v0, v0

    .line 8
    if-ne v0, p1, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    new-instance v1, Ljava/io/IOException;

    .line 12
    .line 13
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 14
    .line 15
    .line 16
    move-result-wide v2

    .line 17
    new-instance p0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v4, "expected=\'"

    .line 20
    .line 21
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p1, "\' actual=\'"

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p1, "\' at offset "

    .line 36
    .line 37
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw v1
.end method

.method public final n([C)V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_1

    .line 7
    .line 8
    aget-char v2, p1, v1

    .line 9
    .line 10
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 11
    .line 12
    invoke-interface {v3}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    if-ne v4, v2, :cond_0

    .line 17
    .line 18
    add-int/lit8 v1, v1, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 22
    .line 23
    new-instance v0, Ljava/lang/String;

    .line 24
    .line 25
    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V

    .line 26
    .line 27
    .line 28
    invoke-interface {v3}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    new-instance p1, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string v1, "Expected string \'"

    .line 35
    .line 36
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string v0, "\' but missed at character \'"

    .line 43
    .line 44
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    const-string v0, "\' at offset "

    .line 51
    .line 52
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 67
    .line 68
    .line 69
    return-void
.end method

.method public final o()I
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->t()Ljava/lang/StringBuilder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    if-ltz p0, :cond_0

    .line 17
    .line 18
    int-to-long v0, p0

    .line 19
    const-wide/32 v2, 0xffff

    .line 20
    .line 21
    .line 22
    cmp-long v0, v0, v2

    .line 23
    .line 24
    if-gtz v0, :cond_0

    .line 25
    .line 26
    return p0

    .line 27
    :cond_0
    const-string v0, "Generation Number \'"

    .line 28
    .line 29
    const-string v1, "\' has more than 5 digits"

    .line 30
    .line 31
    invoke-static {p0, v0, v1}, Lyh;->i(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    const/4 p0, 0x0

    .line 39
    return p0

    .line 40
    :catch_0
    move-exception v1

    .line 41
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    sget-object v3, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 46
    .line 47
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 52
    .line 53
    invoke-interface {p0, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->s([B)V

    .line 54
    .line 55
    .line 56
    new-instance v2, Ljava/io/IOException;

    .line 57
    .line 58
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 59
    .line 60
    .line 61
    move-result-wide v3

    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string v5, "Error: Expected an integer type at offset "

    .line 65
    .line 66
    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string v3, ", instead got \'"

    .line 73
    .line 74
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v0, "\'"

    .line 81
    .line 82
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-direct {v2, p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 90
    .line 91
    .line 92
    throw v2
.end method

.method public final p()Ljava/lang/String;
    .locals 5

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_4

    .line 8
    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const/16 v1, 0xb

    .line 12
    .line 13
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 14
    .line 15
    .line 16
    :goto_0
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    const/4 v2, -0x1

    .line 21
    const/16 v3, 0xd

    .line 22
    .line 23
    const/16 v4, 0xa

    .line 24
    .line 25
    if-eq v1, v2, :cond_2

    .line 26
    .line 27
    if-ne v4, v1, :cond_0

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_0
    if-ne v3, v1, :cond_1

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    int-to-char v1, v1

    .line 34
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    :goto_1
    if-ne v3, v1, :cond_3

    .line 39
    .line 40
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-ne v4, v1, :cond_3

    .line 45
    .line 46
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 47
    .line 48
    .line 49
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    return-object p0

    .line 54
    :cond_4
    const-string v0, "Error: End-of-File, expected line at offset "

    .line 55
    .line 56
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 57
    .line 58
    .line 59
    move-result-wide v1

    .line 60
    invoke-static {v1, v2, v0}, Lw9;->c(JLjava/lang/String;)V

    .line 61
    .line 62
    .line 63
    const/4 p0, 0x0

    .line 64
    return-object p0
.end method

.method public final q()J
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->t()Ljava/lang/StringBuilder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 13
    .line 14
    .line 15
    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    return-wide v0

    .line 17
    :catch_0
    move-exception v1

    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    sget-object v3, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 23
    .line 24
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 29
    .line 30
    invoke-interface {p0, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->s([B)V

    .line 31
    .line 32
    .line 33
    new-instance v2, Ljava/io/IOException;

    .line 34
    .line 35
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 36
    .line 37
    .line 38
    move-result-wide v3

    .line 39
    new-instance p0, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string v5, "Error: Expected a long type at offset "

    .line 42
    .line 43
    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v3, ", instead got \'"

    .line 50
    .line 51
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string v0, "\'"

    .line 58
    .line 59
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-direct {v2, p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 67
    .line 68
    .line 69
    throw v2
.end method

.method public final r()J
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->q()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long p0, v0, v2

    .line 8
    .line 9
    if-ltz p0, :cond_0

    .line 10
    .line 11
    const-wide v2, 0x2540be400L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmp-long p0, v0, v2

    .line 17
    .line 18
    if-gez p0, :cond_0

    .line 19
    .line 20
    return-wide v0

    .line 21
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 22
    .line 23
    new-instance v2, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v3, "Object Number \'"

    .line 26
    .line 27
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v0, "\' has more than 10 digits or is negative"

    .line 34
    .line 35
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    throw p0
.end method

.method public final s()Ljava/lang/String;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 10
    .line 11
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    :goto_0
    int-to-char v2, v1

    .line 16
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->e(I)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, -0x1

    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    if-eq v1, v4, :cond_0

    .line 24
    .line 25
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    if-eq v1, v4, :cond_1

    .line 34
    .line 35
    invoke-interface {p0, v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method

.method public final t()Ljava/lang/StringBuilder;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 7
    .line 8
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    const/16 v3, 0x30

    .line 13
    .line 14
    if-lt v2, v3, :cond_1

    .line 15
    .line 16
    const/16 v3, 0x39

    .line 17
    .line 18
    if-gt v2, v3, :cond_1

    .line 19
    .line 20
    int-to-char v2, v2

    .line 21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    sget v3, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->d:I

    .line 29
    .line 30
    if-gt v2, v3, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 34
    .line 35
    new-instance v2, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    const-string v3, "Number \'"

    .line 38
    .line 39
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 46
    .line 47
    .line 48
    move-result-wide v0

    .line 49
    const-string v3, "\' is getting too long, stop reading at offset "

    .line 50
    .line 51
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p0

    .line 65
    :cond_1
    const/4 p0, -0x1

    .line 66
    if-eq v2, p0, :cond_2

    .line 67
    .line 68
    invoke-interface {v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 69
    .line 70
    .line 71
    :cond_2
    return-object v0
.end method

.method public final u()V
    .locals 4

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    :cond_0
    :goto_0
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, -0x1

    .line 12
    const/16 v3, 0x25

    .line 13
    .line 14
    if-nez v1, :cond_3

    .line 15
    .line 16
    if-ne v0, v3, :cond_1

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_1
    if-eq v0, v2, :cond_2

    .line 20
    .line 21
    invoke-interface {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 22
    .line 23
    .line 24
    :cond_2
    return-void

    .line 25
    :cond_3
    :goto_1
    if-ne v0, v3, :cond_6

    .line 26
    .line 27
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    :goto_2
    const/16 v1, 0xa

    .line 32
    .line 33
    if-ne v1, v0, :cond_4

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_4
    const/16 v1, 0xd

    .line 37
    .line 38
    if-ne v1, v0, :cond_5

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_5
    if-eq v0, v2, :cond_0

    .line 42
    .line 43
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    goto :goto_2

    .line 48
    :cond_6
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    goto :goto_0
.end method

.method public final v()V
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    :goto_0
    const/16 v1, 0x20

    .line 8
    .line 9
    if-ne v1, v0, :cond_0

    .line 10
    .line 11
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/16 v1, 0xd

    .line 17
    .line 18
    const/16 v2, 0xa

    .line 19
    .line 20
    if-ne v1, v0, :cond_1

    .line 21
    .line 22
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eq v2, v0, :cond_2

    .line 27
    .line 28
    invoke-interface {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1
    if-eq v2, v0, :cond_2

    .line 33
    .line 34
    invoke-interface {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 35
    .line 36
    .line 37
    :cond_2
    return-void
.end method
