.class public final Lu12;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:Lu12;


# instance fields
.field public final a:Lh12;

.field public final b:Lr02;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lu12;

    .line 2
    .line 3
    sget-object v1, Lh12;->b:Lh12;

    .line 4
    .line 5
    invoke-static {}, Lr02;->z()Lr02;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-direct {v0, v1, v2}, Lu12;-><init>(Lh12;Lr02;)V

    .line 10
    .line 11
    .line 12
    sput-object v0, Lu12;->c:Lu12;

    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>(Lh12;Lr02;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lu12;->a:Lh12;

    .line 8
    .line 9
    iput-object p2, p0, Lu12;->b:Lr02;

    .line 10
    .line 11
    return-void
.end method

.method public static a(Lpq1;Z)Lu12;
    .locals 6

    .line 1
    invoke-virtual {p0}, Lpq1;->C()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-gt v0, v1, :cond_2

    .line 7
    .line 8
    invoke-virtual {p0}, Lpq1;->C()I

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lpq1;->A()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    invoke-virtual {p0, v0}, Lpq1;->a(I)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    sget-object v1, Ltq1;->b:Ltq1;

    .line 20
    .line 21
    sget v1, Lt23;->a:I

    .line 22
    .line 23
    sget-object v1, Ltq1;->c:Ltq1;

    .line 24
    .line 25
    invoke-static {p0, v1}, Lr02;->y(Lpq1;Ltq1;)Lr02;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {p0, v0}, Lpq1;->b(I)V

    .line 30
    .line 31
    .line 32
    new-instance v0, Lb12;

    .line 33
    .line 34
    invoke-direct {v0}, Lb12;-><init>()V

    .line 35
    .line 36
    .line 37
    iget-object v2, v0, Lb12;->c:Ljava/util/zip/Inflater;

    .line 38
    .line 39
    if-eqz p1, :cond_1

    .line 40
    .line 41
    :try_start_0
    invoke-virtual {p0}, Lpq1;->A()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {p0, p1}, Lpq1;->a(I)I

    .line 46
    .line 47
    .line 48
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :try_start_1
    new-instance v3, Ljava/util/zip/InflaterInputStream;

    .line 50
    .line 51
    new-instance v4, Lu02;

    .line 52
    .line 53
    invoke-direct {v4, v0, p0}, Lu02;-><init>(Lb12;Lpq1;)V

    .line 54
    .line 55
    .line 56
    const/16 v5, 0x1000

    .line 57
    .line 58
    invoke-direct {v3, v4, v2, v5}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    .line 59
    .line 60
    .line 61
    invoke-static {v3}, Lpq1;->h(Ljava/io/InputStream;)Lpq1;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-static {v3}, Lh12;->a(Lpq1;)Lh12;

    .line 66
    .line 67
    .line 68
    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 69
    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->reset()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0}, Lpq1;->c()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-nez v2, :cond_0

    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lpq1;->b(I)V

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :catchall_0
    move-exception p0

    .line 83
    goto :goto_1

    .line 84
    :cond_0
    new-instance p0, Llr1;

    .line 85
    .line 86
    const-string p1, "Unexpected bytes remaining after FlagsBlob parsing."

    .line 87
    .line 88
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    throw p0

    .line 92
    :catchall_1
    move-exception p0

    .line 93
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->reset()V

    .line 94
    .line 95
    .line 96
    throw p0

    .line 97
    :cond_1
    invoke-virtual {p0}, Lpq1;->z()[B

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-virtual {v2, p0}, Ljava/util/zip/Inflater;->setInput([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 102
    .line 103
    .line 104
    :try_start_3
    new-instance p0, Lu02;

    .line 105
    .line 106
    invoke-direct {p0, v0}, Lu02;-><init>(Lb12;)V

    .line 107
    .line 108
    .line 109
    invoke-static {p0}, Lpq1;->h(Ljava/io/InputStream;)Lpq1;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-static {p0}, Lh12;->a(Lpq1;)Lh12;

    .line 114
    .line 115
    .line 116
    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 117
    :try_start_4
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->reset()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 118
    .line 119
    .line 120
    :goto_0
    invoke-virtual {v0}, Lb12;->close()V

    .line 121
    .line 122
    .line 123
    new-instance p0, Lu12;

    .line 124
    .line 125
    invoke-direct {p0, v3, v1}, Lu12;-><init>(Lh12;Lr02;)V

    .line 126
    .line 127
    .line 128
    return-object p0

    .line 129
    :catchall_2
    move-exception p0

    .line 130
    :try_start_5
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->reset()V

    .line 131
    .line 132
    .line 133
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 134
    :goto_1
    :try_start_6
    invoke-virtual {v0}, Lb12;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :catchall_3
    move-exception p1

    .line 139
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 140
    .line 141
    .line 142
    :goto_2
    throw p0

    .line 143
    :cond_2
    new-instance p0, Llr1;

    .line 144
    .line 145
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p1

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    add-int/lit8 p1, p1, 0x2c

    .line 154
    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    .line 156
    .line 157
    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 158
    .line 159
    .line 160
    const-string p1, "Unsupported version: "

    .line 161
    .line 162
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    const-string p1, ". Current version is: 1"

    .line 169
    .line 170
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    throw p0
.end method
