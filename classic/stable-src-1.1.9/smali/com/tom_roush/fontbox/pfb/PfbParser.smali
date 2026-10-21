.class public Lcom/tom_roush/fontbox/pfb/PfbParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:[I


# instance fields
.field public a:[B

.field public b:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x2

    .line 3
    filled-new-array {v0, v1, v0}, [I

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->c:[I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final a([B)V
    .locals 6

    .line 1
    array-length v0, p1

    .line 2
    const/16 v1, 0x12

    .line 3
    .line 4
    if-lt v0, v1, :cond_7

    .line 5
    .line 6
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 7
    .line 8
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 9
    .line 10
    .line 11
    array-length p1, p1

    .line 12
    sub-int/2addr p1, v1

    .line 13
    new-array p1, p1, [B

    .line 14
    .line 15
    iput-object p1, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 16
    .line 17
    const/4 p1, 0x3

    .line 18
    new-array v1, p1, [I

    .line 19
    .line 20
    iput-object v1, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    move v2, v1

    .line 24
    :goto_0
    if-ge v1, p1, :cond_6

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    const/16 v4, 0x80

    .line 31
    .line 32
    if-ne v3, v4, :cond_5

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    sget-object v4, Lcom/tom_roush/fontbox/pfb/PfbParser;->c:[I

    .line 39
    .line 40
    aget v4, v4, v1

    .line 41
    .line 42
    if-ne v3, v4, :cond_4

    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    shl-int/lit8 v4, v4, 0x8

    .line 53
    .line 54
    add-int/2addr v3, v4

    .line 55
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    shl-int/lit8 v4, v4, 0x10

    .line 60
    .line 61
    add-int/2addr v3, v4

    .line 62
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    shl-int/lit8 v4, v4, 0x18

    .line 67
    .line 68
    add-int/2addr v3, v4

    .line 69
    if-ltz v3, :cond_3

    .line 70
    .line 71
    iget-object v4, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 72
    .line 73
    aput v3, v4, v1

    .line 74
    .line 75
    iget-object v4, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 76
    .line 77
    array-length v5, v4

    .line 78
    if-ge v2, v5, :cond_2

    .line 79
    .line 80
    array-length v5, v4

    .line 81
    sub-int/2addr v5, v2

    .line 82
    if-gt v3, v5, :cond_1

    .line 83
    .line 84
    invoke-virtual {v0, v4, v2, v3}, Ljava/io/ByteArrayInputStream;->read([BII)I

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    if-ltz v3, :cond_0

    .line 89
    .line 90
    add-int/2addr v2, v3

    .line 91
    add-int/lit8 v1, v1, 0x1

    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_0
    invoke-static {}, Lw9;->a()V

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    :cond_1
    new-instance p1, Ljava/io/EOFException;

    .line 99
    .line 100
    const-string v0, " bytes at position "

    .line 101
    .line 102
    const-string v1, " into array of size "

    .line 103
    .line 104
    const-string v4, "attempted to read "

    .line 105
    .line 106
    invoke-static {v3, v4, v0, v1, v2}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    iget-object v1, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 111
    .line 112
    array-length v1, v1

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string v1, ", but only space for "

    .line 117
    .line 118
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    iget-object p0, p0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 122
    .line 123
    array-length p0, p0

    .line 124
    sub-int/2addr p0, v2

    .line 125
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    const-string p0, " bytes left"

    .line 129
    .line 130
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    invoke-direct {p1, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    throw p1

    .line 141
    :cond_2
    new-instance p0, Ljava/io/EOFException;

    .line 142
    .line 143
    const-string p1, "attempted to read past EOF"

    .line 144
    .line 145
    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    throw p0

    .line 149
    :cond_3
    const-string p0, "PFB record size is negative: "

    .line 150
    .line 151
    invoke-static {v3, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :cond_4
    const-string p0, "Incorrect record type"

    .line 160
    .line 161
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    return-void

    .line 165
    :cond_5
    const-string p0, "Start marker missing"

    .line 166
    .line 167
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    :cond_6
    return-void

    .line 171
    :cond_7
    const-string p0, "PFB header missing"

    .line 172
    .line 173
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    return-void
.end method
