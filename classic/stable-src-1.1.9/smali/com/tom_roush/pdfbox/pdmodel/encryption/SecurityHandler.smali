.class public abstract Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final j:[B


# instance fields
.field public a:S

.field public b:[B

.field public final c:Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;

.field public d:Z

.field public final e:Ljava/util/Set;

.field public f:Z

.field public g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

.field public h:Lcom/tom_roush/pdfbox/cos/COSName;

.field public i:Lcom/tom_roush/pdfbox/cos/COSName;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v0, v0, [B

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->j:[B

    .line 8
    .line 9
    return-void

    .line 10
    nop

    .line 11
    :array_0
    .array-data 1
        0x73t
        0x41t
        0x6ct
        0x54t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x28

    .line 5
    .line 6
    iput-short v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a:S

    .line 7
    .line 8
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;

    .line 9
    .line 10
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c:Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;

    .line 14
    .line 15
    new-instance v0, Ljava/util/IdentityHashMap;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->e:Ljava/util/Set;

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 28
    .line 29
    return-void
.end method

.method public static g([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)Z
    .locals 2

    .line 1
    invoke-static {p1, p0}, Lcom/tom_roush/pdfbox/io/IOUtils;->d(Ljava/io/InputStream;[B)J

    .line 2
    .line 3
    .line 4
    move-result-wide p1

    .line 5
    long-to-int p1, p1

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return p0

    .line 10
    :cond_0
    array-length p2, p0

    .line 11
    if-ne p1, p2, :cond_1

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_1
    new-instance p2, Ljava/io/IOException;

    .line 16
    .line 17
    const-string v0, "AES initialization vector not fully read: only "

    .line 18
    .line 19
    const-string v1, " bytes read instead of "

    .line 20
    .line 21
    invoke-static {p1, v0, v1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    array-length p0, p0

    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p2
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/cos/COSBase;JJ)V
    .locals 8

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->e:Ljava/util/Set;

    .line 4
    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_1

    .line 14
    .line 15
    :cond_0
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 19
    .line 20
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->i:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    goto/16 :goto_1

    .line 31
    .line 32
    :cond_1
    new-instance v6, Ljava/io/ByteArrayInputStream;

    .line 33
    .line 34
    iget-object v0, p1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 35
    .line 36
    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 37
    .line 38
    .line 39
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    .line 40
    .line 41
    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 42
    .line 43
    .line 44
    move-object v1, p0

    .line 45
    move-wide v2, p2

    .line 46
    move-wide v4, p4

    .line 47
    :try_start_0
    invoke-virtual/range {v1 .. v7}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d(JJLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, [B

    .line 59
    .line 60
    iput-object p0, p1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .line 62
    return-void

    .line 63
    :catch_0
    move-exception v0

    .line 64
    move-object p0, v0

    .line 65
    new-instance p2, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string p3, "Failed to decrypt COSString of length "

    .line 68
    .line 69
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 73
    .line 74
    array-length p1, p1

    .line 75
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string p1, " in object "

    .line 79
    .line 80
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string p1, ": "

    .line 87
    .line 88
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    const-string p1, "PdfBox-Android"

    .line 103
    .line 104
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :cond_2
    move-object v0, p0

    .line 109
    move-wide v2, p2

    .line 110
    move-wide v4, p4

    .line 111
    instance-of p0, p1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 112
    .line 113
    if-eqz p0, :cond_4

    .line 114
    .line 115
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-eqz p0, :cond_3

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_3
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-object v1, p1

    .line 126
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 127
    .line 128
    invoke-virtual/range {v0 .. v5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c(Lcom/tom_roush/pdfbox/cos/COSStream;JJ)V

    .line 129
    .line 130
    .line 131
    return-void

    .line 132
    :cond_4
    instance-of p0, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 133
    .line 134
    if-eqz p0, :cond_5

    .line 135
    .line 136
    move-object v1, p1

    .line 137
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 138
    .line 139
    invoke-virtual/range {v0 .. v5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b(Lcom/tom_roush/pdfbox/cos/COSDictionary;JJ)V

    .line 140
    .line 141
    .line 142
    return-void

    .line 143
    :cond_5
    instance-of p0, p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 144
    .line 145
    if-eqz p0, :cond_6

    .line 146
    .line 147
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 148
    .line 149
    const/4 p0, 0x0

    .line 150
    :goto_0
    iget-object p2, p1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 151
    .line 152
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 153
    .line 154
    .line 155
    move-result p2

    .line 156
    if-ge p0, p2, :cond_6

    .line 157
    .line 158
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    invoke-virtual/range {v0 .. v5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a(Lcom/tom_roush/pdfbox/cos/COSBase;JJ)V

    .line 163
    .line 164
    .line 165
    add-int/lit8 p0, p0, 0x1

    .line 166
    .line 167
    goto :goto_0

    .line 168
    :cond_6
    :goto_1
    return-void
.end method

.method public final b(Lcom/tom_roush/pdfbox/cos/COSDictionary;JJ)V
    .locals 8

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->q0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto/16 :goto_5

    .line 10
    .line 11
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->y4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 18
    .line 19
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_2

    .line 24
    .line 25
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->k1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_2

    .line 32
    .line 33
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->I0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    instance-of v0, v0, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 40
    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->d0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 44
    .line 45
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    instance-of v0, v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 50
    .line 51
    if-eqz v0, :cond_1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    const/4 v0, 0x0

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 57
    :goto_1
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 58
    .line 59
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_6

    .line 72
    .line 73
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    check-cast v1, Ljava/util/Map$Entry;

    .line 78
    .line 79
    if-eqz v0, :cond_3

    .line 80
    .line 81
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->I0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 82
    .line 83
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    if-eqz v2, :cond_3

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    move-object v3, v1

    .line 99
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 100
    .line 101
    instance-of v1, v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 102
    .line 103
    if-nez v1, :cond_4

    .line 104
    .line 105
    instance-of v1, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 106
    .line 107
    if-nez v1, :cond_4

    .line 108
    .line 109
    instance-of v1, v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 110
    .line 111
    if-eqz v1, :cond_5

    .line 112
    .line 113
    :cond_4
    move-object v2, p0

    .line 114
    move-wide v4, p2

    .line 115
    move-wide v6, p4

    .line 116
    goto :goto_3

    .line 117
    :cond_5
    move-object v2, p0

    .line 118
    move-wide v4, p2

    .line 119
    move-wide v6, p4

    .line 120
    goto :goto_4

    .line 121
    :goto_3
    invoke-virtual/range {v2 .. v7}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a(Lcom/tom_roush/pdfbox/cos/COSBase;JJ)V

    .line 122
    .line 123
    .line 124
    :goto_4
    move-object p0, v2

    .line 125
    move-wide p2, v4

    .line 126
    move-wide p4, v6

    .line 127
    goto :goto_2

    .line 128
    :cond_6
    :goto_5
    return-void
.end method

.method public final c(Lcom/tom_roush/pdfbox/cos/COSStream;JJ)V
    .locals 9

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->h:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iget-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d:Z

    .line 19
    .line 20
    if-nez v1, :cond_1

    .line 21
    .line 22
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 23
    .line 24
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->q5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_2

    .line 38
    .line 39
    :goto_0
    return-void

    .line 40
    :cond_2
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 41
    .line 42
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    const-string v1, "PdfBox-Android"

    .line 47
    .line 48
    if-eqz v0, :cond_3

    .line 49
    .line 50
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSStream;->b0()Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    const/16 v2, 0xa

    .line 55
    .line 56
    new-array v2, v2, [B

    .line 57
    .line 58
    invoke-static {v0, v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->d(Ljava/io/InputStream;[B)J

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 62
    .line 63
    .line 64
    const-string v0, "<?xpacket "

    .line 65
    .line 66
    sget-object v3, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 67
    .line 68
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-eqz v0, :cond_3

    .line 77
    .line 78
    const-string p0, "Metadata is not encrypted, but was expected to be"

    .line 79
    .line 80
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    const-string p0, "Read PDF specification about EncryptMetadata (default value: true)"

    .line 84
    .line 85
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_3
    move-object v2, p0

    .line 90
    move-object v3, p1

    .line 91
    move-wide v4, p2

    .line 92
    move-wide v6, p4

    .line 93
    invoke-virtual/range {v2 .. v7}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b(Lcom/tom_roush/pdfbox/cos/COSDictionary;JJ)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSStream;->b0()Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-static {p0}, Lcom/tom_roush/pdfbox/io/IOUtils;->e(Ljava/io/InputStream;)[B

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    move-object p1, v3

    .line 105
    move-wide v3, v4

    .line 106
    move-wide v5, v6

    .line 107
    new-instance v7, Ljava/io/ByteArrayInputStream;

    .line 108
    .line 109
    invoke-direct {v7, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSStream;->c0()Ljava/io/OutputStream;

    .line 113
    .line 114
    .line 115
    move-result-object v8

    .line 116
    :try_start_0
    invoke-virtual/range {v2 .. v8}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d(JJLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    .line 118
    .line 119
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :catchall_0
    move-exception v0

    .line 124
    move-object p0, v0

    .line 125
    goto :goto_1

    .line 126
    :catch_0
    move-exception v0

    .line 127
    move-object p0, v0

    .line 128
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 129
    .line 130
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    move-result-object p2

    .line 137
    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    const-string p2, " thrown when decrypting object "

    .line 145
    .line 146
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string p2, " "

    .line 153
    .line 154
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    const-string p2, " obj"

    .line 161
    .line 162
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    .line 171
    .line 172
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    :goto_1
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 174
    .line 175
    .line 176
    throw p0
.end method

.method public final d(JJLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p5

    .line 4
    .line 5
    move-object/from16 v2, p6

    .line 6
    .line 7
    iget-boolean v3, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 8
    .line 9
    const-string v4, "AES"

    .line 10
    .line 11
    const-string v5, "AES/CBC/PKCS5Padding"

    .line 12
    .line 13
    const/4 v6, 0x2

    .line 14
    const/16 v7, 0x10

    .line 15
    .line 16
    if-eqz v3, :cond_2

    .line 17
    .line 18
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 19
    .line 20
    array-length v3, v3

    .line 21
    const/16 v8, 0x20

    .line 22
    .line 23
    if-ne v3, v8, :cond_2

    .line 24
    .line 25
    new-array v3, v7, [B

    .line 26
    .line 27
    invoke-static {v3, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)Z

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    if-nez v7, :cond_0

    .line 32
    .line 33
    goto/16 :goto_3

    .line 34
    .line 35
    :cond_0
    :try_start_0
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 36
    .line 37
    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 38
    .line 39
    .line 40
    move-result-object v5

    .line 41
    new-instance v7, Ljavax/crypto/spec/SecretKeySpec;

    .line 42
    .line 43
    invoke-direct {v7, v0, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 44
    .line 45
    .line 46
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    .line 47
    .line 48
    invoke-direct {v0, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v5, v6, v7, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1

    .line 52
    .line 53
    .line 54
    new-instance v3, Ljavax/crypto/CipherInputStream;

    .line 55
    .line 56
    invoke-direct {v3, v1, v5}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V

    .line 57
    .line 58
    .line 59
    :try_start_1
    invoke-static {v3, v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    .line 61
    .line 62
    :goto_0
    invoke-virtual {v3}, Ljavax/crypto/CipherInputStream;->close()V

    .line 63
    .line 64
    .line 65
    goto/16 :goto_3

    .line 66
    .line 67
    :catchall_0
    move-exception v0

    .line 68
    goto :goto_1

    .line 69
    :catch_0
    move-exception v0

    .line 70
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    instance-of v1, v1, Ljava/security/GeneralSecurityException;

    .line 75
    .line 76
    if-eqz v1, :cond_1

    .line 77
    .line 78
    const-string v1, "PdfBox-Android"

    .line 79
    .line 80
    const-string v4, "A GeneralSecurityException occurred when decrypting some stream data"

    .line 81
    .line 82
    invoke-static {v1, v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_1
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    :goto_1
    invoke-virtual {v3}, Ljavax/crypto/CipherInputStream;->close()V

    .line 88
    .line 89
    .line 90
    throw v0

    .line 91
    :catch_1
    move-exception v0

    .line 92
    new-instance v1, Ljava/io/IOException;

    .line 93
    .line 94
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 95
    .line 96
    .line 97
    throw v1

    .line 98
    :cond_2
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 99
    .line 100
    array-length v8, v3

    .line 101
    add-int/lit8 v9, v8, 0x5

    .line 102
    .line 103
    new-array v10, v9, [B

    .line 104
    .line 105
    array-length v11, v3

    .line 106
    const/4 v12, 0x0

    .line 107
    invoke-static {v3, v12, v10, v12, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    .line 109
    .line 110
    const-wide/16 v15, 0xff

    .line 111
    .line 112
    and-long v13, p1, v15

    .line 113
    .line 114
    long-to-int v3, v13

    .line 115
    int-to-byte v3, v3

    .line 116
    aput-byte v3, v10, v8

    .line 117
    .line 118
    add-int/lit8 v3, v8, 0x1

    .line 119
    .line 120
    const/16 v11, 0x8

    .line 121
    .line 122
    shr-long v13, p1, v11

    .line 123
    .line 124
    and-long/2addr v13, v15

    .line 125
    long-to-int v13, v13

    .line 126
    int-to-byte v13, v13

    .line 127
    aput-byte v13, v10, v3

    .line 128
    .line 129
    add-int/lit8 v3, v8, 0x2

    .line 130
    .line 131
    shr-long v13, p1, v7

    .line 132
    .line 133
    and-long/2addr v13, v15

    .line 134
    long-to-int v13, v13

    .line 135
    int-to-byte v13, v13

    .line 136
    aput-byte v13, v10, v3

    .line 137
    .line 138
    add-int/lit8 v3, v8, 0x3

    .line 139
    .line 140
    and-long v13, p3, v15

    .line 141
    .line 142
    long-to-int v13, v13

    .line 143
    int-to-byte v13, v13

    .line 144
    aput-byte v13, v10, v3

    .line 145
    .line 146
    add-int/lit8 v8, v8, 0x4

    .line 147
    .line 148
    shr-long v13, p3, v11

    .line 149
    .line 150
    and-long/2addr v13, v15

    .line 151
    long-to-int v3, v13

    .line 152
    int-to-byte v3, v3

    .line 153
    aput-byte v3, v10, v8

    .line 154
    .line 155
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/MessageDigests;->a()Ljava/security/MessageDigest;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    invoke-virtual {v3, v10}, Ljava/security/MessageDigest;->update([B)V

    .line 160
    .line 161
    .line 162
    iget-boolean v8, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 163
    .line 164
    if-eqz v8, :cond_3

    .line 165
    .line 166
    sget-object v8, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->j:[B

    .line 167
    .line 168
    invoke-virtual {v3, v8}, Ljava/security/MessageDigest;->update([B)V

    .line 169
    .line 170
    .line 171
    :cond_3
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    .line 172
    .line 173
    .line 174
    move-result-object v3

    .line 175
    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    .line 176
    .line 177
    .line 178
    move-result v8

    .line 179
    new-array v9, v8, [B

    .line 180
    .line 181
    invoke-static {v3, v12, v9, v12, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 182
    .line 183
    .line 184
    iget-boolean v3, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 185
    .line 186
    if-eqz v3, :cond_7

    .line 187
    .line 188
    new-array v0, v7, [B

    .line 189
    .line 190
    invoke-static {v0, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)Z

    .line 191
    .line 192
    .line 193
    move-result v3

    .line 194
    if-nez v3, :cond_4

    .line 195
    .line 196
    goto :goto_3

    .line 197
    :cond_4
    :try_start_3
    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 198
    .line 199
    .line 200
    move-result-object v3

    .line 201
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    .line 202
    .line 203
    invoke-direct {v5, v9, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 204
    .line 205
    .line 206
    new-instance v4, Ljavax/crypto/spec/IvParameterSpec;

    .line 207
    .line 208
    invoke-direct {v4, v0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v3, v6, v5, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 212
    .line 213
    .line 214
    const/16 v0, 0x100

    .line 215
    .line 216
    new-array v0, v0, [B

    .line 217
    .line 218
    :cond_5
    :goto_2
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    .line 219
    .line 220
    .line 221
    move-result v4

    .line 222
    const/4 v5, -0x1

    .line 223
    if-eq v4, v5, :cond_6

    .line 224
    .line 225
    invoke-virtual {v3, v0, v12, v4}, Ljavax/crypto/Cipher;->update([BII)[B

    .line 226
    .line 227
    .line 228
    move-result-object v4

    .line 229
    if-eqz v4, :cond_5

    .line 230
    .line 231
    invoke-virtual {v2, v4}, Ljava/io/OutputStream;->write([B)V

    .line 232
    .line 233
    .line 234
    goto :goto_2

    .line 235
    :cond_6
    invoke-virtual {v3}, Ljavax/crypto/Cipher;->doFinal()[B

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catch Ljava/security/GeneralSecurityException; {:try_start_3 .. :try_end_3} :catch_2

    .line 240
    .line 241
    .line 242
    goto :goto_3

    .line 243
    :catch_2
    move-exception v0

    .line 244
    new-instance v1, Ljava/io/IOException;

    .line 245
    .line 246
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 247
    .line 248
    .line 249
    throw v1

    .line 250
    :cond_7
    invoke-virtual {v0, v9, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->e([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V

    .line 251
    .line 252
    .line 253
    :goto_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 254
    .line 255
    .line 256
    return-void
.end method

.method public final e([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c:Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;->a([B)V

    .line 4
    .line 5
    .line 6
    const/16 p1, 0x400

    .line 7
    .line 8
    new-array p1, p1, [B

    .line 9
    .line 10
    :cond_0
    invoke-virtual {p2, p1}, Ljava/io/InputStream;->read([B)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, -0x1

    .line 15
    if-eq v0, v1, :cond_1

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    :goto_0
    if-ge v1, v0, :cond_0

    .line 19
    .line 20
    aget-byte v2, p1, v1

    .line 21
    .line 22
    invoke-virtual {p0, v2, p3}, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;->b(BLjava/io/OutputStream;)V

    .line 23
    .line 24
    .line 25
    add-int/lit8 v1, v1, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    return-void
.end method

.method public final f([B[BLjava/io/ByteArrayOutputStream;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->c:Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;->a([B)V

    .line 4
    .line 5
    .line 6
    array-length p1, p2

    .line 7
    const/4 v0, 0x0

    .line 8
    :goto_0
    if-ge v0, p1, :cond_0

    .line 9
    .line 10
    aget-byte v1, p2, v0

    .line 11
    .line 12
    invoke-virtual {p0, v1, p3}, Lcom/tom_roush/pdfbox/pdmodel/encryption/RC4Cipher;->b(BLjava/io/OutputStream;)V

    .line 13
    .line 14
    .line 15
    add-int/lit8 v0, v0, 0x1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    return-void
.end method

.method public abstract h(Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/encryption/DecryptionMaterial;)V
.end method
