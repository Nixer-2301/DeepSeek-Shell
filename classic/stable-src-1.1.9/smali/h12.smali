.class public final Lh12;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final b:Lh12;


# instance fields
.field public final a:Lds2;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lh12;

    .line 2
    .line 3
    sget v1, Lds2;->n:I

    .line 4
    .line 5
    sget-object v1, Llt2;->p:Llt2;

    .line 6
    .line 7
    invoke-direct {v0, v1}, Lh12;-><init>(Lds2;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lh12;->b:Lh12;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lds2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh12;->a:Lds2;

    .line 5
    .line 6
    return-void
.end method

.method public static a(Lpq1;)Lh12;
    .locals 21

    .line 1
    invoke-virtual/range {p0 .. p0}, Lpq1;->G()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-ltz v0, :cond_9

    .line 7
    .line 8
    new-instance v2, Lbc;

    .line 9
    .line 10
    const/4 v3, 0x3

    .line 11
    const/4 v4, 0x0

    .line 12
    invoke-direct {v2, v3, v4}, Lbc;-><init>(IB)V

    .line 13
    .line 14
    .line 15
    const-wide/16 v5, 0x0

    .line 16
    .line 17
    move-wide v7, v5

    .line 18
    :goto_0
    if-ge v4, v0, :cond_8

    .line 19
    .line 20
    invoke-virtual/range {p0 .. p0}, Lpq1;->H()J

    .line 21
    .line 22
    .line 23
    move-result-wide v9

    .line 24
    long-to-int v11, v9

    .line 25
    ushr-long/2addr v9, v3

    .line 26
    cmp-long v12, v9, v5

    .line 27
    .line 28
    if-nez v12, :cond_0

    .line 29
    .line 30
    invoke-virtual/range {p0 .. p0}, Lpq1;->w()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v9

    .line 34
    move-wide v14, v5

    .line 35
    move-object/from16 v16, v9

    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_0
    add-long/2addr v9, v7

    .line 39
    const-wide v12, 0x1fffffffffffffffL

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    cmp-long v12, v9, v12

    .line 45
    .line 46
    if-gtz v12, :cond_7

    .line 47
    .line 48
    move-object/from16 v16, v1

    .line 49
    .line 50
    move-wide v14, v9

    .line 51
    :goto_1
    and-int/lit8 v9, v11, 0x7

    .line 52
    .line 53
    if-eqz v9, :cond_5

    .line 54
    .line 55
    const/4 v10, 0x1

    .line 56
    if-eq v9, v10, :cond_5

    .line 57
    .line 58
    const/4 v10, 0x2

    .line 59
    if-eq v9, v10, :cond_4

    .line 60
    .line 61
    if-eq v9, v3, :cond_3

    .line 62
    .line 63
    const/4 v10, 0x4

    .line 64
    if-eq v9, v10, :cond_2

    .line 65
    .line 66
    const/4 v10, 0x5

    .line 67
    if-ne v9, v10, :cond_1

    .line 68
    .line 69
    new-instance v13, Le12;

    .line 70
    .line 71
    const-wide/16 v18, 0x0

    .line 72
    .line 73
    invoke-virtual/range {p0 .. p0}, Lpq1;->z()[B

    .line 74
    .line 75
    .line 76
    move-result-object v20

    .line 77
    move/from16 v17, v9

    .line 78
    .line 79
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_1
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    .line 92
    .line 93
    add-int/lit8 v0, v0, 0x17

    .line 94
    .line 95
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 96
    .line 97
    .line 98
    const-string v0, "Unrecognized flag type "

    .line 99
    .line 100
    invoke-static {v2, v0, v9}, Lyh;->l(Ljava/lang/StringBuilder;Ljava/lang/String;I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-static {v0}, Ls31;->j(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    return-object v1

    .line 108
    :cond_2
    new-instance v13, Le12;

    .line 109
    .line 110
    const-wide/16 v18, 0x0

    .line 111
    .line 112
    invoke-virtual/range {p0 .. p0}, Lpq1;->w()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v20

    .line 116
    move/from16 v17, v9

    .line 117
    .line 118
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    goto :goto_2

    .line 122
    :cond_3
    move/from16 v17, v9

    .line 123
    .line 124
    new-instance v13, Le12;

    .line 125
    .line 126
    invoke-virtual/range {p0 .. p0}, Lpq1;->o()D

    .line 127
    .line 128
    .line 129
    move-result-wide v9

    .line 130
    invoke-static {v9, v10}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 131
    .line 132
    .line 133
    move-result-wide v18

    .line 134
    const/16 v20, 0x0

    .line 135
    .line 136
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 137
    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_4
    move/from16 v17, v9

    .line 141
    .line 142
    new-instance v13, Le12;

    .line 143
    .line 144
    invoke-virtual/range {p0 .. p0}, Lpq1;->H()J

    .line 145
    .line 146
    .line 147
    move-result-wide v18

    .line 148
    const/16 v20, 0x0

    .line 149
    .line 150
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    goto :goto_2

    .line 154
    :cond_5
    move/from16 v17, v9

    .line 155
    .line 156
    new-instance v13, Le12;

    .line 157
    .line 158
    const-wide/16 v18, 0x0

    .line 159
    .line 160
    const/16 v20, 0x0

    .line 161
    .line 162
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 163
    .line 164
    .line 165
    :goto_2
    iget-wide v9, v13, Le12;->c:J

    .line 166
    .line 167
    cmp-long v11, v9, v5

    .line 168
    .line 169
    if-eqz v11, :cond_6

    .line 170
    .line 171
    move-wide v7, v9

    .line 172
    :cond_6
    invoke-virtual {v2, v13}, Lbc;->c(Ljava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    add-int/lit8 v4, v4, 0x1

    .line 176
    .line 177
    goto/16 :goto_0

    .line 178
    .line 179
    :cond_7
    const-string v0, "Flag name larger than max size"

    .line 180
    .line 181
    invoke-static {v0}, Ls31;->j(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    return-object v1

    .line 185
    :cond_8
    new-instance v0, Lh12;

    .line 186
    .line 187
    invoke-virtual {v2}, Lbc;->e()Llt2;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    invoke-direct {v0, v1}, Lh12;-><init>(Lds2;)V

    .line 192
    .line 193
    .line 194
    return-object v0

    .line 195
    :cond_9
    const-string v0, "Negative number of flags"

    .line 196
    .line 197
    invoke-static {v0}, Ls31;->j(Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    return-object v1
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lh12;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lh12;

    .line 6
    .line 7
    iget-object p1, p1, Lh12;->a:Lds2;

    .line 8
    .line 9
    iget-object p0, p0, Lh12;->a:Lds2;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lor2;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lh12;->a:Lds2;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p0}, Ldj2;->b(Ljava/util/Set;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0
.end method
