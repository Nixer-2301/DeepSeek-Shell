.class public final Lur1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Les1;


# static fields
.field public static final k:[I

.field public static final l:Lsun/misc/Unsafe;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public final c:I

.field public final d:I

.field public final e:Lr23;

.field public final f:Z

.field public final g:[I

.field public final h:I

.field public final i:I

.field public final j:Ly62;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [I

    .line 3
    .line 4
    sput-object v0, Lur1;->k:[I

    .line 5
    .line 6
    invoke-static {}, Lns1;->l()Lsun/misc/Unsafe;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Lur1;->l:Lsun/misc/Unsafe;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;IILr23;[IIILy62;Loy2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lur1;->a:[I

    .line 5
    .line 6
    iput-object p2, p0, Lur1;->b:[Ljava/lang/Object;

    .line 7
    .line 8
    iput p3, p0, Lur1;->c:I

    .line 9
    .line 10
    iput p4, p0, Lur1;->d:I

    .line 11
    .line 12
    instance-of p1, p5, Lcr1;

    .line 13
    .line 14
    iput-boolean p1, p0, Lur1;->f:Z

    .line 15
    .line 16
    iput-object p6, p0, Lur1;->g:[I

    .line 17
    .line 18
    iput p7, p0, Lur1;->h:I

    .line 19
    .line 20
    iput p8, p0, Lur1;->i:I

    .line 21
    .line 22
    iput-object p9, p0, Lur1;->j:Ly62;

    .line 23
    .line 24
    iput-object p5, p0, Lur1;->e:Lr23;

    .line 25
    .line 26
    return-void
.end method

.method public static k(I)I
    .locals 0

    .line 1
    ushr-int/lit8 p0, p0, 0x14

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0xff

    .line 4
    .line 5
    return p0
.end method

.method public static l(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_0
    instance-of v0, p0, Lcr1;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    check-cast p0, Lcr1;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcr1;->q()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_1
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static m(Ljava/lang/Object;)V
    .locals 1

    .line 1
    invoke-static {p0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const-string v0, "Mutating immutable message: "

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static n(JLjava/lang/Object;)I
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public static o(JLjava/lang/Object;)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Long;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 8
    .line 9
    .line 10
    move-result-wide p0

    .line 11
    return-wide p0
.end method

.method public static final w([BIILts1;Ljava/lang/Class;Lh61;)I
    .locals 6

    .line 1
    sget-object v0, Lts1;->k:Lts1;

    .line 2
    .line 3
    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p3

    .line 7
    const/4 v0, 0x0

    .line 8
    packed-switch p3, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    :pswitch_0
    const-string p0, "unsupported field type."

    .line 12
    .line 13
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return v0

    .line 17
    :pswitch_1
    invoke-static {p0, p1, p5}, Lsm2;->c([BILh61;)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    iget-wide p1, p5, Lh61;->b:J

    .line 22
    .line 23
    invoke-static {p1, p2}, Lpq1;->k(J)J

    .line 24
    .line 25
    .line 26
    move-result-wide p1

    .line 27
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p5, Lh61;->d:Ljava/lang/Object;

    .line 32
    .line 33
    return p0

    .line 34
    :pswitch_2
    invoke-static {p0, p1, p5}, Lsm2;->a([BILh61;)I

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    iget p1, p5, Lh61;->a:I

    .line 39
    .line 40
    invoke-static {p1}, Lpq1;->j(I)I

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iput-object p1, p5, Lh61;->d:Ljava/lang/Object;

    .line 49
    .line 50
    return p0

    .line 51
    :pswitch_3
    invoke-static {p0, p1, p5}, Lsm2;->g([BILh61;)I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    return p0

    .line 56
    :pswitch_4
    sget-object p3, Lbs1;->c:Lbs1;

    .line 57
    .line 58
    invoke-virtual {p3, p4}, Lbs1;->a(Ljava/lang/Class;)Les1;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-interface {v1}, Les1;->zza()Lcr1;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    move-object v2, p0

    .line 67
    move v3, p1

    .line 68
    move v4, p2

    .line 69
    move-object v5, p5

    .line 70
    invoke-static/range {v0 .. v5}, Lsm2;->h(Ljava/lang/Object;Les1;[BIILh61;)I

    .line 71
    .line 72
    .line 73
    move-result p0

    .line 74
    invoke-interface {v1, v0}, Les1;->i(Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    iput-object v0, v5, Lh61;->d:Ljava/lang/Object;

    .line 78
    .line 79
    return p0

    .line 80
    :pswitch_5
    move-object v2, p0

    .line 81
    move v3, p1

    .line 82
    move-object v5, p5

    .line 83
    invoke-static {v2, v3, v5}, Lsm2;->f([BILh61;)I

    .line 84
    .line 85
    .line 86
    move-result p0

    .line 87
    return p0

    .line 88
    :pswitch_6
    move-object v2, p0

    .line 89
    move v3, p1

    .line 90
    move-object v5, p5

    .line 91
    invoke-static {v2, v3, v5}, Lsm2;->c([BILh61;)I

    .line 92
    .line 93
    .line 94
    move-result p0

    .line 95
    iget-wide p1, v5, Lh61;->b:J

    .line 96
    .line 97
    const-wide/16 p3, 0x0

    .line 98
    .line 99
    cmp-long p1, p1, p3

    .line 100
    .line 101
    if-eqz p1, :cond_0

    .line 102
    .line 103
    const/4 v0, 0x1

    .line 104
    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    iput-object p1, v5, Lh61;->d:Ljava/lang/Object;

    .line 109
    .line 110
    return p0

    .line 111
    :pswitch_7
    move-object v2, p0

    .line 112
    move v3, p1

    .line 113
    move-object v5, p5

    .line 114
    add-int/lit8 p1, v3, 0x4

    .line 115
    .line 116
    invoke-static {v3, v2}, Lsm2;->d(I[B)I

    .line 117
    .line 118
    .line 119
    move-result p0

    .line 120
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    iput-object p0, v5, Lh61;->d:Ljava/lang/Object;

    .line 125
    .line 126
    return p1

    .line 127
    :pswitch_8
    move-object v2, p0

    .line 128
    move v3, p1

    .line 129
    move-object v5, p5

    .line 130
    add-int/lit8 p1, v3, 0x8

    .line 131
    .line 132
    invoke-static {v3, v2}, Lsm2;->e(I[B)J

    .line 133
    .line 134
    .line 135
    move-result-wide p2

    .line 136
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    iput-object p0, v5, Lh61;->d:Ljava/lang/Object;

    .line 141
    .line 142
    return p1

    .line 143
    :pswitch_9
    move-object v2, p0

    .line 144
    move v3, p1

    .line 145
    move-object v5, p5

    .line 146
    invoke-static {v2, v3, v5}, Lsm2;->a([BILh61;)I

    .line 147
    .line 148
    .line 149
    move-result p0

    .line 150
    iget p1, v5, Lh61;->a:I

    .line 151
    .line 152
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    iput-object p1, v5, Lh61;->d:Ljava/lang/Object;

    .line 157
    .line 158
    return p0

    .line 159
    :pswitch_a
    move-object v2, p0

    .line 160
    move v3, p1

    .line 161
    move-object v5, p5

    .line 162
    invoke-static {v2, v3, v5}, Lsm2;->c([BILh61;)I

    .line 163
    .line 164
    .line 165
    move-result p0

    .line 166
    iget-wide p1, v5, Lh61;->b:J

    .line 167
    .line 168
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    iput-object p1, v5, Lh61;->d:Ljava/lang/Object;

    .line 173
    .line 174
    return p0

    .line 175
    :pswitch_b
    move-object v2, p0

    .line 176
    move v3, p1

    .line 177
    move-object v5, p5

    .line 178
    add-int/lit8 p1, v3, 0x4

    .line 179
    .line 180
    invoke-static {v3, v2}, Lsm2;->d(I[B)I

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 185
    .line 186
    .line 187
    move-result p0

    .line 188
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 189
    .line 190
    .line 191
    move-result-object p0

    .line 192
    iput-object p0, v5, Lh61;->d:Ljava/lang/Object;

    .line 193
    .line 194
    return p1

    .line 195
    :pswitch_c
    move-object v2, p0

    .line 196
    move v3, p1

    .line 197
    move-object v5, p5

    .line 198
    add-int/lit8 p1, v3, 0x8

    .line 199
    .line 200
    invoke-static {v3, v2}, Lsm2;->e(I[B)J

    .line 201
    .line 202
    .line 203
    move-result-wide p2

    .line 204
    invoke-static {p2, p3}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 205
    .line 206
    .line 207
    move-result-wide p2

    .line 208
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    iput-object p0, v5, Lh61;->d:Ljava/lang/Object;

    .line 213
    .line 214
    return p1

    .line 215
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static y(Lds1;Ly62;Loy2;)Lur1;
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    instance-of v1, v0, Lds1;

    .line 4
    .line 5
    if-eqz v1, :cond_36

    .line 6
    .line 7
    iget-object v1, v0, Lds1;->b:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    const/4 v3, 0x0

    .line 14
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    const v5, 0xd800

    .line 19
    .line 20
    .line 21
    if-lt v4, v5, :cond_0

    .line 22
    .line 23
    const/4 v4, 0x1

    .line 24
    :goto_0
    add-int/lit8 v7, v4, 0x1

    .line 25
    .line 26
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    if-lt v4, v5, :cond_1

    .line 31
    .line 32
    move v4, v7

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    const/4 v7, 0x1

    .line 35
    :cond_1
    add-int/lit8 v4, v7, 0x1

    .line 36
    .line 37
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 38
    .line 39
    .line 40
    move-result v7

    .line 41
    if-lt v7, v5, :cond_3

    .line 42
    .line 43
    and-int/lit16 v7, v7, 0x1fff

    .line 44
    .line 45
    const/16 v9, 0xd

    .line 46
    .line 47
    :goto_1
    add-int/lit8 v10, v4, 0x1

    .line 48
    .line 49
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    if-lt v4, v5, :cond_2

    .line 54
    .line 55
    and-int/lit16 v4, v4, 0x1fff

    .line 56
    .line 57
    shl-int/2addr v4, v9

    .line 58
    or-int/2addr v7, v4

    .line 59
    add-int/lit8 v9, v9, 0xd

    .line 60
    .line 61
    move v4, v10

    .line 62
    goto :goto_1

    .line 63
    :cond_2
    shl-int/2addr v4, v9

    .line 64
    or-int/2addr v7, v4

    .line 65
    move v4, v10

    .line 66
    :cond_3
    if-nez v7, :cond_4

    .line 67
    .line 68
    sget-object v7, Lur1;->k:[I

    .line 69
    .line 70
    move v9, v3

    .line 71
    move v10, v9

    .line 72
    move v11, v10

    .line 73
    move v12, v11

    .line 74
    move v13, v12

    .line 75
    move/from16 v16, v13

    .line 76
    .line 77
    move-object v15, v7

    .line 78
    move/from16 v7, v16

    .line 79
    .line 80
    goto/16 :goto_a

    .line 81
    .line 82
    :cond_4
    add-int/lit8 v7, v4, 0x1

    .line 83
    .line 84
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-lt v4, v5, :cond_6

    .line 89
    .line 90
    and-int/lit16 v4, v4, 0x1fff

    .line 91
    .line 92
    const/16 v9, 0xd

    .line 93
    .line 94
    :goto_2
    add-int/lit8 v10, v7, 0x1

    .line 95
    .line 96
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    if-lt v7, v5, :cond_5

    .line 101
    .line 102
    and-int/lit16 v7, v7, 0x1fff

    .line 103
    .line 104
    shl-int/2addr v7, v9

    .line 105
    or-int/2addr v4, v7

    .line 106
    add-int/lit8 v9, v9, 0xd

    .line 107
    .line 108
    move v7, v10

    .line 109
    goto :goto_2

    .line 110
    :cond_5
    shl-int/2addr v7, v9

    .line 111
    or-int/2addr v4, v7

    .line 112
    move v7, v10

    .line 113
    :cond_6
    add-int/lit8 v9, v7, 0x1

    .line 114
    .line 115
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    if-lt v7, v5, :cond_8

    .line 120
    .line 121
    and-int/lit16 v7, v7, 0x1fff

    .line 122
    .line 123
    const/16 v10, 0xd

    .line 124
    .line 125
    :goto_3
    add-int/lit8 v11, v9, 0x1

    .line 126
    .line 127
    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    .line 128
    .line 129
    .line 130
    move-result v9

    .line 131
    if-lt v9, v5, :cond_7

    .line 132
    .line 133
    and-int/lit16 v9, v9, 0x1fff

    .line 134
    .line 135
    shl-int/2addr v9, v10

    .line 136
    or-int/2addr v7, v9

    .line 137
    add-int/lit8 v10, v10, 0xd

    .line 138
    .line 139
    move v9, v11

    .line 140
    goto :goto_3

    .line 141
    :cond_7
    shl-int/2addr v9, v10

    .line 142
    or-int/2addr v7, v9

    .line 143
    move v9, v11

    .line 144
    :cond_8
    add-int/lit8 v10, v9, 0x1

    .line 145
    .line 146
    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    .line 147
    .line 148
    .line 149
    move-result v9

    .line 150
    if-lt v9, v5, :cond_a

    .line 151
    .line 152
    and-int/lit16 v9, v9, 0x1fff

    .line 153
    .line 154
    const/16 v11, 0xd

    .line 155
    .line 156
    :goto_4
    add-int/lit8 v12, v10, 0x1

    .line 157
    .line 158
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    .line 159
    .line 160
    .line 161
    move-result v10

    .line 162
    if-lt v10, v5, :cond_9

    .line 163
    .line 164
    and-int/lit16 v10, v10, 0x1fff

    .line 165
    .line 166
    shl-int/2addr v10, v11

    .line 167
    or-int/2addr v9, v10

    .line 168
    add-int/lit8 v11, v11, 0xd

    .line 169
    .line 170
    move v10, v12

    .line 171
    goto :goto_4

    .line 172
    :cond_9
    shl-int/2addr v10, v11

    .line 173
    or-int/2addr v9, v10

    .line 174
    move v10, v12

    .line 175
    :cond_a
    add-int/lit8 v11, v10, 0x1

    .line 176
    .line 177
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    .line 178
    .line 179
    .line 180
    move-result v10

    .line 181
    if-lt v10, v5, :cond_c

    .line 182
    .line 183
    and-int/lit16 v10, v10, 0x1fff

    .line 184
    .line 185
    const/16 v12, 0xd

    .line 186
    .line 187
    :goto_5
    add-int/lit8 v13, v11, 0x1

    .line 188
    .line 189
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    .line 190
    .line 191
    .line 192
    move-result v11

    .line 193
    if-lt v11, v5, :cond_b

    .line 194
    .line 195
    and-int/lit16 v11, v11, 0x1fff

    .line 196
    .line 197
    shl-int/2addr v11, v12

    .line 198
    or-int/2addr v10, v11

    .line 199
    add-int/lit8 v12, v12, 0xd

    .line 200
    .line 201
    move v11, v13

    .line 202
    goto :goto_5

    .line 203
    :cond_b
    shl-int/2addr v11, v12

    .line 204
    or-int/2addr v10, v11

    .line 205
    move v11, v13

    .line 206
    :cond_c
    add-int/lit8 v12, v11, 0x1

    .line 207
    .line 208
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    .line 209
    .line 210
    .line 211
    move-result v11

    .line 212
    if-lt v11, v5, :cond_e

    .line 213
    .line 214
    and-int/lit16 v11, v11, 0x1fff

    .line 215
    .line 216
    const/16 v13, 0xd

    .line 217
    .line 218
    :goto_6
    add-int/lit8 v14, v12, 0x1

    .line 219
    .line 220
    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    .line 221
    .line 222
    .line 223
    move-result v12

    .line 224
    if-lt v12, v5, :cond_d

    .line 225
    .line 226
    and-int/lit16 v12, v12, 0x1fff

    .line 227
    .line 228
    shl-int/2addr v12, v13

    .line 229
    or-int/2addr v11, v12

    .line 230
    add-int/lit8 v13, v13, 0xd

    .line 231
    .line 232
    move v12, v14

    .line 233
    goto :goto_6

    .line 234
    :cond_d
    shl-int/2addr v12, v13

    .line 235
    or-int/2addr v11, v12

    .line 236
    move v12, v14

    .line 237
    :cond_e
    add-int/lit8 v13, v12, 0x1

    .line 238
    .line 239
    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    .line 240
    .line 241
    .line 242
    move-result v12

    .line 243
    if-lt v12, v5, :cond_10

    .line 244
    .line 245
    and-int/lit16 v12, v12, 0x1fff

    .line 246
    .line 247
    const/16 v14, 0xd

    .line 248
    .line 249
    :goto_7
    add-int/lit8 v15, v13, 0x1

    .line 250
    .line 251
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 252
    .line 253
    .line 254
    move-result v13

    .line 255
    if-lt v13, v5, :cond_f

    .line 256
    .line 257
    and-int/lit16 v13, v13, 0x1fff

    .line 258
    .line 259
    shl-int/2addr v13, v14

    .line 260
    or-int/2addr v12, v13

    .line 261
    add-int/lit8 v14, v14, 0xd

    .line 262
    .line 263
    move v13, v15

    .line 264
    goto :goto_7

    .line 265
    :cond_f
    shl-int/2addr v13, v14

    .line 266
    or-int/2addr v12, v13

    .line 267
    move v13, v15

    .line 268
    :cond_10
    add-int/lit8 v14, v13, 0x1

    .line 269
    .line 270
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 271
    .line 272
    .line 273
    move-result v13

    .line 274
    if-lt v13, v5, :cond_12

    .line 275
    .line 276
    :goto_8
    add-int/lit8 v13, v14, 0x1

    .line 277
    .line 278
    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    .line 279
    .line 280
    .line 281
    move-result v14

    .line 282
    if-lt v14, v5, :cond_11

    .line 283
    .line 284
    move v14, v13

    .line 285
    goto :goto_8

    .line 286
    :cond_11
    move v14, v13

    .line 287
    :cond_12
    add-int/lit8 v13, v14, 0x1

    .line 288
    .line 289
    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    .line 290
    .line 291
    .line 292
    move-result v14

    .line 293
    if-lt v14, v5, :cond_14

    .line 294
    .line 295
    and-int/lit16 v14, v14, 0x1fff

    .line 296
    .line 297
    const/16 v15, 0xd

    .line 298
    .line 299
    :goto_9
    add-int/lit8 v16, v13, 0x1

    .line 300
    .line 301
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 302
    .line 303
    .line 304
    move-result v13

    .line 305
    if-lt v13, v5, :cond_13

    .line 306
    .line 307
    and-int/lit16 v13, v13, 0x1fff

    .line 308
    .line 309
    shl-int/2addr v13, v15

    .line 310
    or-int/2addr v14, v13

    .line 311
    add-int/lit8 v15, v15, 0xd

    .line 312
    .line 313
    move/from16 v13, v16

    .line 314
    .line 315
    goto :goto_9

    .line 316
    :cond_13
    shl-int/2addr v13, v15

    .line 317
    or-int/2addr v14, v13

    .line 318
    move/from16 v13, v16

    .line 319
    .line 320
    :cond_14
    add-int v15, v14, v12

    .line 321
    .line 322
    add-int/2addr v15, v4

    .line 323
    add-int v16, v4, v4

    .line 324
    .line 325
    add-int v16, v16, v7

    .line 326
    .line 327
    new-array v7, v15, [I

    .line 328
    .line 329
    move v15, v12

    .line 330
    move v12, v9

    .line 331
    move v9, v15

    .line 332
    move-object v15, v7

    .line 333
    move v7, v4

    .line 334
    move v4, v13

    .line 335
    move v13, v10

    .line 336
    move/from16 v10, v16

    .line 337
    .line 338
    move/from16 v16, v14

    .line 339
    .line 340
    :goto_a
    sget-object v14, Lur1;->l:Lsun/misc/Unsafe;

    .line 341
    .line 342
    iget-object v3, v0, Lds1;->c:[Ljava/lang/Object;

    .line 343
    .line 344
    iget-object v8, v0, Lds1;->a:Lr23;

    .line 345
    .line 346
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 347
    .line 348
    .line 349
    move-result-object v8

    .line 350
    add-int v9, v16, v9

    .line 351
    .line 352
    add-int v6, v11, v11

    .line 353
    .line 354
    mul-int/lit8 v11, v11, 0x3

    .line 355
    .line 356
    new-array v11, v11, [I

    .line 357
    .line 358
    new-array v6, v6, [Ljava/lang/Object;

    .line 359
    .line 360
    move/from16 v22, v9

    .line 361
    .line 362
    move/from16 v23, v16

    .line 363
    .line 364
    const/16 v20, 0x0

    .line 365
    .line 366
    const/16 v21, 0x0

    .line 367
    .line 368
    :goto_b
    if-ge v4, v2, :cond_35

    .line 369
    .line 370
    add-int/lit8 v24, v4, 0x1

    .line 371
    .line 372
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 373
    .line 374
    .line 375
    move-result v4

    .line 376
    if-lt v4, v5, :cond_16

    .line 377
    .line 378
    and-int/lit16 v4, v4, 0x1fff

    .line 379
    .line 380
    move/from16 v5, v24

    .line 381
    .line 382
    const/16 v24, 0xd

    .line 383
    .line 384
    :goto_c
    add-int/lit8 v26, v5, 0x1

    .line 385
    .line 386
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 387
    .line 388
    .line 389
    move-result v5

    .line 390
    move/from16 v27, v2

    .line 391
    .line 392
    const v2, 0xd800

    .line 393
    .line 394
    .line 395
    if-lt v5, v2, :cond_15

    .line 396
    .line 397
    and-int/lit16 v2, v5, 0x1fff

    .line 398
    .line 399
    shl-int v2, v2, v24

    .line 400
    .line 401
    or-int/2addr v4, v2

    .line 402
    add-int/lit8 v24, v24, 0xd

    .line 403
    .line 404
    move/from16 v5, v26

    .line 405
    .line 406
    move/from16 v2, v27

    .line 407
    .line 408
    goto :goto_c

    .line 409
    :cond_15
    shl-int v2, v5, v24

    .line 410
    .line 411
    or-int/2addr v4, v2

    .line 412
    move/from16 v2, v26

    .line 413
    .line 414
    goto :goto_d

    .line 415
    :cond_16
    move/from16 v27, v2

    .line 416
    .line 417
    move/from16 v2, v24

    .line 418
    .line 419
    :goto_d
    add-int/lit8 v5, v2, 0x1

    .line 420
    .line 421
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    .line 422
    .line 423
    .line 424
    move-result v2

    .line 425
    move-object/from16 v24, v3

    .line 426
    .line 427
    const v3, 0xd800

    .line 428
    .line 429
    .line 430
    if-lt v2, v3, :cond_18

    .line 431
    .line 432
    and-int/lit16 v2, v2, 0x1fff

    .line 433
    .line 434
    const/16 v26, 0xd

    .line 435
    .line 436
    :goto_e
    add-int/lit8 v28, v5, 0x1

    .line 437
    .line 438
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 439
    .line 440
    .line 441
    move-result v5

    .line 442
    if-lt v5, v3, :cond_17

    .line 443
    .line 444
    and-int/lit16 v3, v5, 0x1fff

    .line 445
    .line 446
    shl-int v3, v3, v26

    .line 447
    .line 448
    or-int/2addr v2, v3

    .line 449
    add-int/lit8 v26, v26, 0xd

    .line 450
    .line 451
    move/from16 v5, v28

    .line 452
    .line 453
    const v3, 0xd800

    .line 454
    .line 455
    .line 456
    goto :goto_e

    .line 457
    :cond_17
    shl-int v3, v5, v26

    .line 458
    .line 459
    or-int/2addr v2, v3

    .line 460
    move/from16 v5, v28

    .line 461
    .line 462
    :cond_18
    and-int/lit16 v3, v2, 0x400

    .line 463
    .line 464
    if-eqz v3, :cond_19

    .line 465
    .line 466
    add-int/lit8 v3, v20, 0x1

    .line 467
    .line 468
    aput v21, v15, v20

    .line 469
    .line 470
    move/from16 v20, v3

    .line 471
    .line 472
    :cond_19
    and-int/lit16 v3, v2, 0xff

    .line 473
    .line 474
    move/from16 v26, v4

    .line 475
    .line 476
    and-int/lit16 v4, v2, 0x800

    .line 477
    .line 478
    move/from16 v28, v4

    .line 479
    .line 480
    const/16 v4, 0x33

    .line 481
    .line 482
    if-lt v3, v4, :cond_23

    .line 483
    .line 484
    add-int/lit8 v4, v5, 0x1

    .line 485
    .line 486
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    move/from16 v29, v4

    .line 491
    .line 492
    const v4, 0xd800

    .line 493
    .line 494
    .line 495
    if-lt v5, v4, :cond_1b

    .line 496
    .line 497
    and-int/lit16 v5, v5, 0x1fff

    .line 498
    .line 499
    move/from16 v33, v29

    .line 500
    .line 501
    move/from16 v29, v5

    .line 502
    .line 503
    move/from16 v5, v33

    .line 504
    .line 505
    const/16 v33, 0xd

    .line 506
    .line 507
    :goto_f
    add-int/lit8 v34, v5, 0x1

    .line 508
    .line 509
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 510
    .line 511
    .line 512
    move-result v5

    .line 513
    if-lt v5, v4, :cond_1a

    .line 514
    .line 515
    and-int/lit16 v4, v5, 0x1fff

    .line 516
    .line 517
    shl-int v4, v4, v33

    .line 518
    .line 519
    or-int v29, v29, v4

    .line 520
    .line 521
    add-int/lit8 v33, v33, 0xd

    .line 522
    .line 523
    move/from16 v5, v34

    .line 524
    .line 525
    const v4, 0xd800

    .line 526
    .line 527
    .line 528
    goto :goto_f

    .line 529
    :cond_1a
    shl-int v4, v5, v33

    .line 530
    .line 531
    or-int v5, v29, v4

    .line 532
    .line 533
    move/from16 v4, v34

    .line 534
    .line 535
    goto :goto_10

    .line 536
    :cond_1b
    move/from16 v4, v29

    .line 537
    .line 538
    :goto_10
    move/from16 v29, v4

    .line 539
    .line 540
    add-int/lit8 v4, v3, -0x33

    .line 541
    .line 542
    move/from16 v33, v5

    .line 543
    .line 544
    const/16 v5, 0x9

    .line 545
    .line 546
    if-eq v4, v5, :cond_1c

    .line 547
    .line 548
    const/16 v5, 0x11

    .line 549
    .line 550
    if-ne v4, v5, :cond_1d

    .line 551
    .line 552
    :cond_1c
    const/4 v5, 0x1

    .line 553
    goto :goto_13

    .line 554
    :cond_1d
    const/16 v5, 0xc

    .line 555
    .line 556
    if-ne v4, v5, :cond_20

    .line 557
    .line 558
    invoke-virtual {v0}, Lds1;->a()I

    .line 559
    .line 560
    .line 561
    move-result v4

    .line 562
    const/4 v5, 0x1

    .line 563
    if-eq v4, v5, :cond_1f

    .line 564
    .line 565
    if-eqz v28, :cond_1e

    .line 566
    .line 567
    goto :goto_11

    .line 568
    :cond_1e
    const/4 v4, 0x0

    .line 569
    goto :goto_14

    .line 570
    :cond_1f
    :goto_11
    add-int/lit8 v4, v10, 0x1

    .line 571
    .line 572
    div-int/lit8 v19, v21, 0x3

    .line 573
    .line 574
    add-int v19, v19, v19

    .line 575
    .line 576
    add-int/lit8 v19, v19, 0x1

    .line 577
    .line 578
    aget-object v10, v24, v10

    .line 579
    .line 580
    aput-object v10, v6, v19

    .line 581
    .line 582
    :goto_12
    move v10, v4

    .line 583
    :cond_20
    move/from16 v4, v28

    .line 584
    .line 585
    goto :goto_14

    .line 586
    :goto_13
    add-int/lit8 v4, v10, 0x1

    .line 587
    .line 588
    div-int/lit8 v19, v21, 0x3

    .line 589
    .line 590
    add-int v19, v19, v19

    .line 591
    .line 592
    add-int/lit8 v30, v19, 0x1

    .line 593
    .line 594
    aget-object v5, v24, v10

    .line 595
    .line 596
    aput-object v5, v6, v30

    .line 597
    .line 598
    goto :goto_12

    .line 599
    :goto_14
    add-int v5, v33, v33

    .line 600
    .line 601
    move/from16 v28, v4

    .line 602
    .line 603
    aget-object v4, v24, v5

    .line 604
    .line 605
    move/from16 v30, v5

    .line 606
    .line 607
    instance-of v5, v4, Ljava/lang/reflect/Field;

    .line 608
    .line 609
    if-eqz v5, :cond_21

    .line 610
    .line 611
    check-cast v4, Ljava/lang/reflect/Field;

    .line 612
    .line 613
    goto :goto_15

    .line 614
    :cond_21
    check-cast v4, Ljava/lang/String;

    .line 615
    .line 616
    invoke-static {v8, v4}, Lur1;->z(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 617
    .line 618
    .line 619
    move-result-object v4

    .line 620
    aput-object v4, v24, v30

    .line 621
    .line 622
    add-int/lit8 v5, v22, 0x1

    .line 623
    .line 624
    aput v21, v15, v22

    .line 625
    .line 626
    move/from16 v22, v5

    .line 627
    .line 628
    :goto_15
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 629
    .line 630
    .line 631
    move-result-wide v4

    .line 632
    long-to-int v4, v4

    .line 633
    add-int/lit8 v5, v30, 0x1

    .line 634
    .line 635
    move/from16 v30, v4

    .line 636
    .line 637
    aget-object v4, v24, v5

    .line 638
    .line 639
    move/from16 v31, v5

    .line 640
    .line 641
    instance-of v5, v4, Ljava/lang/reflect/Field;

    .line 642
    .line 643
    if-eqz v5, :cond_22

    .line 644
    .line 645
    check-cast v4, Ljava/lang/reflect/Field;

    .line 646
    .line 647
    goto :goto_16

    .line 648
    :cond_22
    check-cast v4, Ljava/lang/String;

    .line 649
    .line 650
    invoke-static {v8, v4}, Lur1;->z(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 651
    .line 652
    .line 653
    move-result-object v4

    .line 654
    aput-object v4, v24, v31

    .line 655
    .line 656
    :goto_16
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 657
    .line 658
    .line 659
    move-result-wide v4

    .line 660
    long-to-int v4, v4

    .line 661
    move-object/from16 v32, v1

    .line 662
    .line 663
    move v1, v3

    .line 664
    move/from16 v5, v29

    .line 665
    .line 666
    move/from16 v31, v30

    .line 667
    .line 668
    const/4 v3, 0x0

    .line 669
    const v25, 0xd800

    .line 670
    .line 671
    .line 672
    move-object/from16 v29, v6

    .line 673
    .line 674
    move/from16 v30, v7

    .line 675
    .line 676
    move-object v6, v8

    .line 677
    move v8, v4

    .line 678
    move/from16 v4, v28

    .line 679
    .line 680
    goto/16 :goto_22

    .line 681
    .line 682
    :cond_23
    add-int/lit8 v4, v10, 0x1

    .line 683
    .line 684
    aget-object v29, v24, v10

    .line 685
    .line 686
    move/from16 v33, v4

    .line 687
    .line 688
    move-object/from16 v4, v29

    .line 689
    .line 690
    check-cast v4, Ljava/lang/String;

    .line 691
    .line 692
    invoke-static {v8, v4}, Lur1;->z(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 693
    .line 694
    .line 695
    move-result-object v4

    .line 696
    move-object/from16 v29, v6

    .line 697
    .line 698
    const/16 v6, 0x9

    .line 699
    .line 700
    if-eq v3, v6, :cond_24

    .line 701
    .line 702
    const/16 v6, 0x11

    .line 703
    .line 704
    if-ne v3, v6, :cond_25

    .line 705
    .line 706
    :cond_24
    move/from16 v30, v7

    .line 707
    .line 708
    const/4 v7, 0x1

    .line 709
    goto/16 :goto_1c

    .line 710
    .line 711
    :cond_25
    const/16 v6, 0x1b

    .line 712
    .line 713
    if-eq v3, v6, :cond_2d

    .line 714
    .line 715
    const/16 v6, 0x31

    .line 716
    .line 717
    if-ne v3, v6, :cond_26

    .line 718
    .line 719
    add-int/lit8 v10, v10, 0x2

    .line 720
    .line 721
    move/from16 v30, v7

    .line 722
    .line 723
    const/4 v7, 0x1

    .line 724
    goto/16 :goto_1b

    .line 725
    .line 726
    :cond_26
    const/16 v6, 0xc

    .line 727
    .line 728
    if-eq v3, v6, :cond_2a

    .line 729
    .line 730
    const/16 v6, 0x1e

    .line 731
    .line 732
    if-eq v3, v6, :cond_2a

    .line 733
    .line 734
    const/16 v6, 0x2c

    .line 735
    .line 736
    if-ne v3, v6, :cond_27

    .line 737
    .line 738
    goto :goto_18

    .line 739
    :cond_27
    const/16 v6, 0x32

    .line 740
    .line 741
    if-ne v3, v6, :cond_29

    .line 742
    .line 743
    add-int/lit8 v6, v10, 0x2

    .line 744
    .line 745
    add-int/lit8 v30, v23, 0x1

    .line 746
    .line 747
    aput v21, v15, v23

    .line 748
    .line 749
    div-int/lit8 v23, v21, 0x3

    .line 750
    .line 751
    aget-object v31, v24, v33

    .line 752
    .line 753
    add-int v23, v23, v23

    .line 754
    .line 755
    aput-object v31, v29, v23

    .line 756
    .line 757
    if-eqz v28, :cond_28

    .line 758
    .line 759
    add-int/lit8 v23, v23, 0x1

    .line 760
    .line 761
    add-int/lit8 v10, v10, 0x3

    .line 762
    .line 763
    aget-object v6, v24, v6

    .line 764
    .line 765
    aput-object v6, v29, v23

    .line 766
    .line 767
    move-object v6, v8

    .line 768
    move/from16 v23, v30

    .line 769
    .line 770
    :goto_17
    move/from16 v30, v7

    .line 771
    .line 772
    goto :goto_1e

    .line 773
    :cond_28
    move v10, v6

    .line 774
    move-object v6, v8

    .line 775
    move/from16 v23, v30

    .line 776
    .line 777
    const/16 v28, 0x0

    .line 778
    .line 779
    goto :goto_17

    .line 780
    :cond_29
    move/from16 v30, v7

    .line 781
    .line 782
    const/4 v7, 0x1

    .line 783
    goto :goto_1d

    .line 784
    :cond_2a
    :goto_18
    invoke-virtual {v0}, Lds1;->a()I

    .line 785
    .line 786
    .line 787
    move-result v6

    .line 788
    move/from16 v30, v7

    .line 789
    .line 790
    const/4 v7, 0x1

    .line 791
    if-eq v6, v7, :cond_2c

    .line 792
    .line 793
    if-eqz v28, :cond_2b

    .line 794
    .line 795
    goto :goto_19

    .line 796
    :cond_2b
    move-object v6, v8

    .line 797
    move/from16 v10, v33

    .line 798
    .line 799
    const/16 v28, 0x0

    .line 800
    .line 801
    goto :goto_1e

    .line 802
    :cond_2c
    :goto_19
    add-int/lit8 v10, v10, 0x2

    .line 803
    .line 804
    div-int/lit8 v6, v21, 0x3

    .line 805
    .line 806
    add-int/2addr v6, v6

    .line 807
    add-int/2addr v6, v7

    .line 808
    aget-object v19, v24, v33

    .line 809
    .line 810
    aput-object v19, v29, v6

    .line 811
    .line 812
    :goto_1a
    move-object v6, v8

    .line 813
    goto :goto_1e

    .line 814
    :cond_2d
    move/from16 v30, v7

    .line 815
    .line 816
    const/4 v7, 0x1

    .line 817
    add-int/lit8 v10, v10, 0x2

    .line 818
    .line 819
    :goto_1b
    div-int/lit8 v6, v21, 0x3

    .line 820
    .line 821
    add-int/2addr v6, v6

    .line 822
    add-int/2addr v6, v7

    .line 823
    aget-object v19, v24, v33

    .line 824
    .line 825
    aput-object v19, v29, v6

    .line 826
    .line 827
    goto :goto_1a

    .line 828
    :goto_1c
    div-int/lit8 v6, v21, 0x3

    .line 829
    .line 830
    add-int/2addr v6, v6

    .line 831
    add-int/2addr v6, v7

    .line 832
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    .line 833
    .line 834
    .line 835
    move-result-object v10

    .line 836
    aput-object v10, v29, v6

    .line 837
    .line 838
    :goto_1d
    move-object v6, v8

    .line 839
    move/from16 v10, v33

    .line 840
    .line 841
    :goto_1e
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 842
    .line 843
    .line 844
    move-result-wide v7

    .line 845
    long-to-int v4, v7

    .line 846
    and-int/lit16 v7, v2, 0x1000

    .line 847
    .line 848
    const v8, 0xfffff

    .line 849
    .line 850
    .line 851
    if-eqz v7, :cond_31

    .line 852
    .line 853
    const/16 v7, 0x11

    .line 854
    .line 855
    if-gt v3, v7, :cond_31

    .line 856
    .line 857
    add-int/lit8 v7, v5, 0x1

    .line 858
    .line 859
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 860
    .line 861
    .line 862
    move-result v5

    .line 863
    const v8, 0xd800

    .line 864
    .line 865
    .line 866
    if-lt v5, v8, :cond_2f

    .line 867
    .line 868
    and-int/lit16 v5, v5, 0x1fff

    .line 869
    .line 870
    const/16 v25, 0xd

    .line 871
    .line 872
    :goto_1f
    add-int/lit8 v31, v7, 0x1

    .line 873
    .line 874
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 875
    .line 876
    .line 877
    move-result v7

    .line 878
    if-lt v7, v8, :cond_2e

    .line 879
    .line 880
    and-int/lit16 v7, v7, 0x1fff

    .line 881
    .line 882
    shl-int v7, v7, v25

    .line 883
    .line 884
    or-int/2addr v5, v7

    .line 885
    add-int/lit8 v25, v25, 0xd

    .line 886
    .line 887
    move/from16 v7, v31

    .line 888
    .line 889
    goto :goto_1f

    .line 890
    :cond_2e
    shl-int v7, v7, v25

    .line 891
    .line 892
    or-int/2addr v5, v7

    .line 893
    move/from16 v7, v31

    .line 894
    .line 895
    :cond_2f
    add-int v25, v30, v30

    .line 896
    .line 897
    div-int/lit8 v31, v5, 0x20

    .line 898
    .line 899
    add-int v31, v31, v25

    .line 900
    .line 901
    aget-object v8, v24, v31

    .line 902
    .line 903
    move-object/from16 v32, v1

    .line 904
    .line 905
    instance-of v1, v8, Ljava/lang/reflect/Field;

    .line 906
    .line 907
    if-eqz v1, :cond_30

    .line 908
    .line 909
    check-cast v8, Ljava/lang/reflect/Field;

    .line 910
    .line 911
    :goto_20
    move v1, v3

    .line 912
    move/from16 v31, v4

    .line 913
    .line 914
    goto :goto_21

    .line 915
    :cond_30
    check-cast v8, Ljava/lang/String;

    .line 916
    .line 917
    invoke-static {v6, v8}, Lur1;->z(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 918
    .line 919
    .line 920
    move-result-object v8

    .line 921
    aput-object v8, v24, v31

    .line 922
    .line 923
    goto :goto_20

    .line 924
    :goto_21
    invoke-virtual {v14, v8}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 925
    .line 926
    .line 927
    move-result-wide v3

    .line 928
    long-to-int v4, v3

    .line 929
    rem-int/lit8 v5, v5, 0x20

    .line 930
    .line 931
    move v8, v4

    .line 932
    move v3, v5

    .line 933
    move v5, v7

    .line 934
    move/from16 v4, v28

    .line 935
    .line 936
    const v25, 0xd800

    .line 937
    .line 938
    .line 939
    goto :goto_22

    .line 940
    :cond_31
    move-object/from16 v32, v1

    .line 941
    .line 942
    move v1, v3

    .line 943
    move/from16 v31, v4

    .line 944
    .line 945
    const v25, 0xd800

    .line 946
    .line 947
    .line 948
    move/from16 v4, v28

    .line 949
    .line 950
    const/4 v3, 0x0

    .line 951
    :goto_22
    add-int/lit8 v7, v21, 0x1

    .line 952
    .line 953
    aput v26, v11, v21

    .line 954
    .line 955
    add-int/lit8 v26, v21, 0x2

    .line 956
    .line 957
    move/from16 v28, v1

    .line 958
    .line 959
    and-int/lit16 v1, v2, 0x200

    .line 960
    .line 961
    if-eqz v1, :cond_32

    .line 962
    .line 963
    const/high16 v1, 0x20000000

    .line 964
    .line 965
    goto :goto_23

    .line 966
    :cond_32
    const/4 v1, 0x0

    .line 967
    :goto_23
    and-int/lit16 v2, v2, 0x100

    .line 968
    .line 969
    if-eqz v2, :cond_33

    .line 970
    .line 971
    const/high16 v2, 0x10000000

    .line 972
    .line 973
    goto :goto_24

    .line 974
    :cond_33
    const/4 v2, 0x0

    .line 975
    :goto_24
    if-eqz v4, :cond_34

    .line 976
    .line 977
    const/high16 v4, -0x80000000

    .line 978
    .line 979
    goto :goto_25

    .line 980
    :cond_34
    const/4 v4, 0x0

    .line 981
    :goto_25
    shl-int/lit8 v28, v28, 0x14

    .line 982
    .line 983
    or-int/2addr v1, v2

    .line 984
    or-int/2addr v1, v4

    .line 985
    or-int v1, v1, v28

    .line 986
    .line 987
    or-int v1, v1, v31

    .line 988
    .line 989
    aput v1, v11, v7

    .line 990
    .line 991
    add-int/lit8 v21, v21, 0x3

    .line 992
    .line 993
    shl-int/lit8 v1, v3, 0x14

    .line 994
    .line 995
    or-int/2addr v1, v8

    .line 996
    aput v1, v11, v26

    .line 997
    .line 998
    move v4, v5

    .line 999
    move-object v8, v6

    .line 1000
    move-object/from16 v3, v24

    .line 1001
    .line 1002
    move/from16 v5, v25

    .line 1003
    .line 1004
    move/from16 v2, v27

    .line 1005
    .line 1006
    move-object/from16 v6, v29

    .line 1007
    .line 1008
    move/from16 v7, v30

    .line 1009
    .line 1010
    move-object/from16 v1, v32

    .line 1011
    .line 1012
    goto/16 :goto_b

    .line 1013
    .line 1014
    :cond_35
    move-object/from16 v29, v6

    .line 1015
    .line 1016
    new-instance v1, Lur1;

    .line 1017
    .line 1018
    iget-object v14, v0, Lds1;->a:Lr23;

    .line 1019
    .line 1020
    move-object/from16 v18, p1

    .line 1021
    .line 1022
    move-object/from16 v19, p2

    .line 1023
    .line 1024
    move/from16 v17, v9

    .line 1025
    .line 1026
    move-object v10, v11

    .line 1027
    move-object/from16 v11, v29

    .line 1028
    .line 1029
    move-object v9, v1

    .line 1030
    invoke-direct/range {v9 .. v19}, Lur1;-><init>([I[Ljava/lang/Object;IILr23;[IIILy62;Loy2;)V

    .line 1031
    .line 1032
    .line 1033
    return-object v9

    .line 1034
    :cond_36
    invoke-static {}, Lky0;->a()V

    .line 1035
    .line 1036
    .line 1037
    const/4 v0, 0x0

    .line 1038
    return-object v0
.end method

.method public static z(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    return-object p0

    .line 6
    :catch_0
    move-exception v0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    array-length v2, v1

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_0
    if-ge v3, v2, :cond_1

    .line 14
    .line 15
    aget-object v4, v1, v3

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eqz v5, :cond_0

    .line 26
    .line 27
    return-object v4

    .line 28
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    add-int/lit8 v2, v2, 0xb

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    add-int/2addr v2, v3

    .line 58
    add-int/lit8 v2, v2, 0x1d

    .line 59
    .line 60
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    new-instance v4, Ljava/lang/StringBuilder;

    .line 65
    .line 66
    add-int/2addr v2, v3

    .line 67
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 68
    .line 69
    .line 70
    const-string v2, "Field "

    .line 71
    .line 72
    const-string v3, " for "

    .line 73
    .line 74
    invoke-static {v4, v2, p1, v3, p0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string p0, " not found. Known fields are "

    .line 78
    .line 79
    invoke-static {v4, p0, v1}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-static {p0, v0}, Ls31;->g(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    .line 85
    .line 86
    const/4 p0, 0x0

    .line 87
    return-object p0
.end method


# virtual methods
.method public final A(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 1
    invoke-virtual {p0, p1, p3}, Lur1;->r(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p0, p1}, Lur1;->j(I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const v1, 0xfffff

    .line 13
    .line 14
    .line 15
    and-int/2addr v0, v1

    .line 16
    sget-object v1, Lur1;->l:Lsun/misc/Unsafe;

    .line 17
    .line 18
    int-to-long v2, v0

    .line 19
    invoke-virtual {v1, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    if-eqz v0, :cond_4

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lur1;->C(I)Les1;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    invoke-virtual {p0, p1, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-nez v4, :cond_2

    .line 34
    .line 35
    invoke-static {v0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-nez v4, :cond_1

    .line 40
    .line 41
    invoke-virtual {v1, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    invoke-interface {p3}, Les1;->zza()Lcr1;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    invoke-interface {p3, v4, v0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1, p2, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    invoke-virtual {p0, p1, p2}, Lur1;->s(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_2
    invoke-virtual {v1, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {p0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-nez p1, :cond_3

    .line 68
    .line 69
    invoke-interface {p3}, Les1;->zza()Lcr1;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p3, p1, p0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, p2, v2, v3, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    move-object p0, p1

    .line 80
    :cond_3
    invoke-interface {p3, p0, v0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :cond_4
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 85
    .line 86
    iget-object p0, p0, Lur1;->a:[I

    .line 87
    .line 88
    aget p0, p0, p1

    .line 89
    .line 90
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 99
    .line 100
    .line 101
    move-result p3

    .line 102
    add-int/lit8 p3, p3, 0x26

    .line 103
    .line 104
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    add-int/2addr p3, v0

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 112
    .line 113
    .line 114
    const-string p3, "Source subfield "

    .line 115
    .line 116
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string p0, " is present but null: "

    .line 123
    .line 124
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    throw p2
.end method

.method public final B(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lur1;->a:[I

    .line 2
    .line 3
    aget v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {p0, v1, p1, p3}, Lur1;->t(IILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p0, p1}, Lur1;->j(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const v3, 0xfffff

    .line 17
    .line 18
    .line 19
    and-int/2addr v2, v3

    .line 20
    sget-object v3, Lur1;->l:Lsun/misc/Unsafe;

    .line 21
    .line 22
    int-to-long v4, v2

    .line 23
    invoke-virtual {v3, p3, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-eqz v2, :cond_4

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lur1;->C(I)Les1;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    invoke-virtual {p0, v1, p1, p2}, Lur1;->t(IILjava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_2

    .line 38
    .line 39
    invoke-static {v2}, Lur1;->l(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    invoke-virtual {v3, p2, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    invoke-interface {p3}, Les1;->zza()Lcr1;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {p3, v0, v2}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v3, p2, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    :goto_0
    invoke-virtual {p0, v1, p1, p2}, Lur1;->u(IILjava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_2
    invoke-virtual {v3, p2, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    if-nez p1, :cond_3

    .line 72
    .line 73
    invoke-interface {p3}, Les1;->zza()Lcr1;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-interface {p3, p1, p0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, p2, v4, v5, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    move-object p0, p1

    .line 84
    :cond_3
    invoke-interface {p3, p0, v2}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 89
    .line 90
    aget p1, v0, p1

    .line 91
    .line 92
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p2

    .line 96
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p3

    .line 100
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 101
    .line 102
    .line 103
    move-result p3

    .line 104
    add-int/lit8 p3, p3, 0x26

    .line 105
    .line 106
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    add-int/2addr p3, v0

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    .line 112
    .line 113
    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 114
    .line 115
    .line 116
    const-string p3, "Source subfield "

    .line 117
    .line 118
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const-string p1, " is present but null: "

    .line 125
    .line 126
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    throw p0
.end method

.method public final C(I)Les1;
    .locals 2

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    add-int/2addr p1, p1

    .line 4
    iget-object p0, p0, Lur1;->b:[Ljava/lang/Object;

    .line 5
    .line 6
    aget-object v0, p0, p1

    .line 7
    .line 8
    check-cast v0, Les1;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return-object v0

    .line 13
    :cond_0
    add-int/lit8 v0, p1, 0x1

    .line 14
    .line 15
    sget-object v1, Lbs1;->c:Lbs1;

    .line 16
    .line 17
    aget-object v0, p0, v0

    .line 18
    .line 19
    check-cast v0, Ljava/lang/Class;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Lbs1;->a(Ljava/lang/Class;)Les1;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    aput-object v0, p0, p1

    .line 26
    .line 27
    return-object v0
.end method

.method public final D(I)Ljava/lang/Object;
    .locals 0

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    iget-object p0, p0, Lur1;->b:[Ljava/lang/Object;

    .line 4
    .line 5
    add-int/2addr p1, p1

    .line 6
    aget-object p0, p0, p1

    .line 7
    .line 8
    return-object p0
.end method

.method public final E(I)Lp23;
    .locals 0

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    add-int/2addr p1, p1

    .line 4
    add-int/lit8 p1, p1, 0x1

    .line 5
    .line 6
    iget-object p0, p0, Lur1;->b:[Ljava/lang/Object;

    .line 7
    .line 8
    aget-object p0, p0, p1

    .line 9
    .line 10
    check-cast p0, Lp23;

    .line 11
    .line 12
    return-object p0
.end method

.method public final F(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lur1;->C(I)Les1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1}, Lur1;->j(I)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const v2, 0xfffff

    .line 10
    .line 11
    .line 12
    and-int/2addr v1, v2

    .line 13
    invoke-virtual {p0, p1, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    invoke-interface {v0}, Les1;->zza()Lcr1;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    int-to-long p0, v1

    .line 25
    sget-object v1, Lur1;->l:Lsun/misc/Unsafe;

    .line 26
    .line 27
    invoke-virtual {v1, p2, p0, p1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-interface {v0}, Les1;->zza()Lcr1;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    return-object p1
.end method

.method public final G(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lur1;->l:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lur1;->j(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p2, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2}, Lur1;->s(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final H(IILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p0, p2}, Lur1;->C(I)Les1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lur1;->t(IILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    invoke-interface {v0}, Les1;->zza()Lcr1;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    sget-object p1, Lur1;->l:Lsun/misc/Unsafe;

    .line 17
    .line 18
    invoke-virtual {p0, p2}, Lur1;->j(I)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    const p2, 0xfffff

    .line 23
    .line 24
    .line 25
    and-int/2addr p0, p2

    .line 26
    int-to-long v1, p0

    .line 27
    invoke-virtual {p1, p3, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lur1;->l(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-interface {v0}, Les1;->zza()Lcr1;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Les1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    return-object p1
.end method

.method public final I(IILjava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lur1;->l:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lur1;->j(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p3, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lur1;->u(IILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v0, Lur1;->a:[I

    .line 6
    .line 7
    aget v2, v2, v1

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lur1;->j(I)I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const v4, 0xfffff

    .line 14
    .line 15
    .line 16
    and-int/2addr v3, v4

    .line 17
    int-to-long v3, v3

    .line 18
    move-object/from16 v5, p1

    .line 19
    .line 20
    invoke-static {v3, v4, v5}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    if-nez v3, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v0, v1}, Lur1;->E(I)Lp23;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    if-nez v4, :cond_1

    .line 32
    .line 33
    :goto_0
    return-object p3

    .line 34
    :cond_1
    check-cast v3, Lqr1;

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lur1;->D(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lpr1;

    .line 41
    .line 42
    iget-object v0, v0, Lpr1;->a:Lv6;

    .line 43
    .line 44
    invoke-virtual {v3}, Lqr1;->entrySet()Ljava/util/Set;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    move-object/from16 v3, p3

    .line 53
    .line 54
    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    if-eqz v4, :cond_e

    .line 59
    .line 60
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    check-cast v4, Ljava/util/Map$Entry;

    .line 65
    .line 66
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v5

    .line 70
    check-cast v5, Ljava/lang/Integer;

    .line 71
    .line 72
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    invoke-static {v5}, Lp23;->a(I)Z

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    if-nez v5, :cond_2

    .line 81
    .line 82
    if-nez v3, :cond_3

    .line 83
    .line 84
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    invoke-static/range {p5 .. p5}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    :cond_3
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v5

    .line 95
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    iget-object v7, v0, Lv6;->j:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v7, Lts1;

    .line 102
    .line 103
    iget-object v8, v0, Lv6;->k:Ljava/lang/Object;

    .line 104
    .line 105
    check-cast v8, Lts1;

    .line 106
    .line 107
    sget v9, Lxq1;->c:I

    .line 108
    .line 109
    const/16 v9, 0x8

    .line 110
    .line 111
    invoke-static {v9}, Lsq1;->a(I)I

    .line 112
    .line 113
    .line 114
    move-result v10

    .line 115
    sget-object v11, Lts1;->l:Lts1;

    .line 116
    .line 117
    if-ne v7, v11, :cond_4

    .line 118
    .line 119
    add-int/2addr v10, v10

    .line 120
    :cond_4
    sget-object v12, Lus1;->c:Lus1;

    .line 121
    .line 122
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 123
    .line 124
    .line 125
    move-result v7

    .line 126
    const/4 v12, 0x0

    .line 127
    const/4 v13, 0x1

    .line 128
    const/16 v14, 0x3f

    .line 129
    .line 130
    const-string v15, "There is no way to get here, but the compiler thinks otherwise."

    .line 131
    .line 132
    const/16 v16, 0x4

    .line 133
    .line 134
    packed-switch v7, :pswitch_data_0

    .line 135
    .line 136
    .line 137
    invoke-static {v15}, Loy;->h(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    return-object v12

    .line 141
    :pswitch_0
    check-cast v5, Ljava/lang/Long;

    .line 142
    .line 143
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 144
    .line 145
    .line 146
    move-result-wide v17

    .line 147
    add-long v19, v17, v17

    .line 148
    .line 149
    shr-long v17, v17, v14

    .line 150
    .line 151
    xor-long v17, v19, v17

    .line 152
    .line 153
    invoke-static/range {v17 .. v18}, Lsq1;->b(J)I

    .line 154
    .line 155
    .line 156
    move-result v5

    .line 157
    :goto_2
    move/from16 p1, v10

    .line 158
    .line 159
    goto/16 :goto_6

    .line 160
    .line 161
    :pswitch_1
    check-cast v5, Ljava/lang/Integer;

    .line 162
    .line 163
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 164
    .line 165
    .line 166
    move-result v5

    .line 167
    add-int v7, v5, v5

    .line 168
    .line 169
    shr-int/lit8 v5, v5, 0x1f

    .line 170
    .line 171
    xor-int/2addr v5, v7

    .line 172
    invoke-static {v5}, Lsq1;->a(I)I

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    goto :goto_2

    .line 177
    :pswitch_2
    check-cast v5, Ljava/lang/Long;

    .line 178
    .line 179
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    move v5, v9

    .line 183
    goto :goto_2

    .line 184
    :pswitch_3
    check-cast v5, Ljava/lang/Integer;

    .line 185
    .line 186
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 187
    .line 188
    .line 189
    move/from16 p1, v10

    .line 190
    .line 191
    :goto_3
    move/from16 v5, v16

    .line 192
    .line 193
    goto/16 :goto_6

    .line 194
    .line 195
    :pswitch_4
    instance-of v7, v5, Lq23;

    .line 196
    .line 197
    if-eqz v7, :cond_5

    .line 198
    .line 199
    check-cast v5, Lq23;

    .line 200
    .line 201
    iget v5, v5, Lq23;->c:I

    .line 202
    .line 203
    move/from16 p1, v10

    .line 204
    .line 205
    int-to-long v9, v5

    .line 206
    invoke-static {v9, v10}, Lsq1;->b(J)I

    .line 207
    .line 208
    .line 209
    move-result v5

    .line 210
    goto/16 :goto_6

    .line 211
    .line 212
    :cond_5
    move/from16 p1, v10

    .line 213
    .line 214
    check-cast v5, Ljava/lang/Integer;

    .line 215
    .line 216
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 217
    .line 218
    .line 219
    move-result v5

    .line 220
    int-to-long v9, v5

    .line 221
    invoke-static {v9, v10}, Lsq1;->b(J)I

    .line 222
    .line 223
    .line 224
    move-result v5

    .line 225
    goto/16 :goto_6

    .line 226
    .line 227
    :pswitch_5
    move/from16 p1, v10

    .line 228
    .line 229
    check-cast v5, Ljava/lang/Integer;

    .line 230
    .line 231
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 232
    .line 233
    .line 234
    move-result v5

    .line 235
    invoke-static {v5}, Lsq1;->a(I)I

    .line 236
    .line 237
    .line 238
    move-result v5

    .line 239
    goto/16 :goto_6

    .line 240
    .line 241
    :pswitch_6
    move/from16 p1, v10

    .line 242
    .line 243
    instance-of v7, v5, Lmq1;

    .line 244
    .line 245
    if-eqz v7, :cond_6

    .line 246
    .line 247
    check-cast v5, Lmq1;

    .line 248
    .line 249
    invoke-virtual {v5}, Lmq1;->b()I

    .line 250
    .line 251
    .line 252
    move-result v5

    .line 253
    invoke-static {v5}, Lsq1;->a(I)I

    .line 254
    .line 255
    .line 256
    move-result v7

    .line 257
    :goto_4
    add-int/2addr v5, v7

    .line 258
    goto/16 :goto_6

    .line 259
    .line 260
    :cond_6
    check-cast v5, [B

    .line 261
    .line 262
    array-length v5, v5

    .line 263
    invoke-static {v5}, Lsq1;->a(I)I

    .line 264
    .line 265
    .line 266
    move-result v7

    .line 267
    goto :goto_4

    .line 268
    :pswitch_7
    move/from16 p1, v10

    .line 269
    .line 270
    instance-of v7, v5, Ljr1;

    .line 271
    .line 272
    if-nez v7, :cond_7

    .line 273
    .line 274
    check-cast v5, Lr23;

    .line 275
    .line 276
    check-cast v5, Lcr1;

    .line 277
    .line 278
    invoke-virtual {v5}, Lcr1;->g()I

    .line 279
    .line 280
    .line 281
    move-result v5

    .line 282
    invoke-static {v5}, Lsq1;->a(I)I

    .line 283
    .line 284
    .line 285
    move-result v7

    .line 286
    goto :goto_4

    .line 287
    :cond_7
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 288
    .line 289
    .line 290
    throw v12

    .line 291
    :pswitch_8
    move/from16 p1, v10

    .line 292
    .line 293
    check-cast v5, Lr23;

    .line 294
    .line 295
    check-cast v5, Lcr1;

    .line 296
    .line 297
    invoke-virtual {v5}, Lcr1;->g()I

    .line 298
    .line 299
    .line 300
    move-result v5

    .line 301
    goto/16 :goto_6

    .line 302
    .line 303
    :pswitch_9
    move/from16 p1, v10

    .line 304
    .line 305
    instance-of v7, v5, Lmq1;

    .line 306
    .line 307
    if-eqz v7, :cond_8

    .line 308
    .line 309
    check-cast v5, Lmq1;

    .line 310
    .line 311
    invoke-virtual {v5}, Lmq1;->b()I

    .line 312
    .line 313
    .line 314
    move-result v5

    .line 315
    invoke-static {v5}, Lsq1;->a(I)I

    .line 316
    .line 317
    .line 318
    move-result v7

    .line 319
    goto :goto_4

    .line 320
    :cond_8
    check-cast v5, Ljava/lang/String;

    .line 321
    .line 322
    invoke-static {v5}, Lss1;->b(Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    move-result v5

    .line 326
    invoke-static {v5}, Lsq1;->a(I)I

    .line 327
    .line 328
    .line 329
    move-result v7

    .line 330
    goto :goto_4

    .line 331
    :pswitch_a
    move/from16 p1, v10

    .line 332
    .line 333
    check-cast v5, Ljava/lang/Boolean;

    .line 334
    .line 335
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 336
    .line 337
    .line 338
    move v5, v13

    .line 339
    goto :goto_6

    .line 340
    :pswitch_b
    move/from16 p1, v10

    .line 341
    .line 342
    check-cast v5, Ljava/lang/Integer;

    .line 343
    .line 344
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 345
    .line 346
    .line 347
    goto/16 :goto_3

    .line 348
    .line 349
    :pswitch_c
    move/from16 p1, v10

    .line 350
    .line 351
    check-cast v5, Ljava/lang/Long;

    .line 352
    .line 353
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 354
    .line 355
    .line 356
    :goto_5
    const/16 v5, 0x8

    .line 357
    .line 358
    goto :goto_6

    .line 359
    :pswitch_d
    move/from16 p1, v10

    .line 360
    .line 361
    check-cast v5, Ljava/lang/Integer;

    .line 362
    .line 363
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 364
    .line 365
    .line 366
    move-result v5

    .line 367
    int-to-long v9, v5

    .line 368
    invoke-static {v9, v10}, Lsq1;->b(J)I

    .line 369
    .line 370
    .line 371
    move-result v5

    .line 372
    goto :goto_6

    .line 373
    :pswitch_e
    move/from16 p1, v10

    .line 374
    .line 375
    check-cast v5, Ljava/lang/Long;

    .line 376
    .line 377
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 378
    .line 379
    .line 380
    move-result-wide v9

    .line 381
    invoke-static {v9, v10}, Lsq1;->b(J)I

    .line 382
    .line 383
    .line 384
    move-result v5

    .line 385
    goto :goto_6

    .line 386
    :pswitch_f
    move/from16 p1, v10

    .line 387
    .line 388
    check-cast v5, Ljava/lang/Long;

    .line 389
    .line 390
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 391
    .line 392
    .line 393
    move-result-wide v9

    .line 394
    invoke-static {v9, v10}, Lsq1;->b(J)I

    .line 395
    .line 396
    .line 397
    move-result v5

    .line 398
    goto :goto_6

    .line 399
    :pswitch_10
    move/from16 p1, v10

    .line 400
    .line 401
    check-cast v5, Ljava/lang/Float;

    .line 402
    .line 403
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 404
    .line 405
    .line 406
    goto/16 :goto_3

    .line 407
    .line 408
    :pswitch_11
    move/from16 p1, v10

    .line 409
    .line 410
    check-cast v5, Ljava/lang/Double;

    .line 411
    .line 412
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 413
    .line 414
    .line 415
    goto :goto_5

    .line 416
    :goto_6
    add-int v5, v5, p1

    .line 417
    .line 418
    const/16 v7, 0x10

    .line 419
    .line 420
    invoke-static {v7}, Lsq1;->a(I)I

    .line 421
    .line 422
    .line 423
    move-result v7

    .line 424
    if-ne v8, v11, :cond_9

    .line 425
    .line 426
    add-int/2addr v7, v7

    .line 427
    :cond_9
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 428
    .line 429
    .line 430
    move-result v8

    .line 431
    packed-switch v8, :pswitch_data_1

    .line 432
    .line 433
    .line 434
    invoke-static {v15}, Loy;->h(Ljava/lang/String;)V

    .line 435
    .line 436
    .line 437
    return-object v12

    .line 438
    :pswitch_12
    check-cast v6, Ljava/lang/Long;

    .line 439
    .line 440
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 441
    .line 442
    .line 443
    move-result-wide v8

    .line 444
    add-long v10, v8, v8

    .line 445
    .line 446
    shr-long/2addr v8, v14

    .line 447
    xor-long/2addr v8, v10

    .line 448
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 449
    .line 450
    .line 451
    move-result v9

    .line 452
    goto/16 :goto_a

    .line 453
    .line 454
    :pswitch_13
    check-cast v6, Ljava/lang/Integer;

    .line 455
    .line 456
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 457
    .line 458
    .line 459
    move-result v6

    .line 460
    add-int v8, v6, v6

    .line 461
    .line 462
    shr-int/lit8 v6, v6, 0x1f

    .line 463
    .line 464
    xor-int/2addr v6, v8

    .line 465
    invoke-static {v6}, Lsq1;->a(I)I

    .line 466
    .line 467
    .line 468
    move-result v9

    .line 469
    goto/16 :goto_a

    .line 470
    .line 471
    :pswitch_14
    check-cast v6, Ljava/lang/Long;

    .line 472
    .line 473
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 474
    .line 475
    .line 476
    :goto_7
    const/16 v9, 0x8

    .line 477
    .line 478
    goto/16 :goto_a

    .line 479
    .line 480
    :pswitch_15
    check-cast v6, Ljava/lang/Integer;

    .line 481
    .line 482
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 483
    .line 484
    .line 485
    :goto_8
    move/from16 v9, v16

    .line 486
    .line 487
    goto/16 :goto_a

    .line 488
    .line 489
    :pswitch_16
    instance-of v8, v6, Lq23;

    .line 490
    .line 491
    if-eqz v8, :cond_a

    .line 492
    .line 493
    check-cast v6, Lq23;

    .line 494
    .line 495
    iget v6, v6, Lq23;->c:I

    .line 496
    .line 497
    int-to-long v8, v6

    .line 498
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 499
    .line 500
    .line 501
    move-result v9

    .line 502
    goto/16 :goto_a

    .line 503
    .line 504
    :cond_a
    check-cast v6, Ljava/lang/Integer;

    .line 505
    .line 506
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 507
    .line 508
    .line 509
    move-result v6

    .line 510
    int-to-long v8, v6

    .line 511
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 512
    .line 513
    .line 514
    move-result v9

    .line 515
    goto/16 :goto_a

    .line 516
    .line 517
    :pswitch_17
    check-cast v6, Ljava/lang/Integer;

    .line 518
    .line 519
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 520
    .line 521
    .line 522
    move-result v6

    .line 523
    invoke-static {v6}, Lsq1;->a(I)I

    .line 524
    .line 525
    .line 526
    move-result v9

    .line 527
    goto/16 :goto_a

    .line 528
    .line 529
    :pswitch_18
    instance-of v8, v6, Lmq1;

    .line 530
    .line 531
    if-eqz v8, :cond_b

    .line 532
    .line 533
    check-cast v6, Lmq1;

    .line 534
    .line 535
    invoke-virtual {v6}, Lmq1;->b()I

    .line 536
    .line 537
    .line 538
    move-result v6

    .line 539
    invoke-static {v6}, Lsq1;->a(I)I

    .line 540
    .line 541
    .line 542
    move-result v8

    .line 543
    :goto_9
    add-int v9, v8, v6

    .line 544
    .line 545
    goto/16 :goto_a

    .line 546
    .line 547
    :cond_b
    check-cast v6, [B

    .line 548
    .line 549
    array-length v6, v6

    .line 550
    invoke-static {v6}, Lsq1;->a(I)I

    .line 551
    .line 552
    .line 553
    move-result v8

    .line 554
    goto :goto_9

    .line 555
    :pswitch_19
    instance-of v8, v6, Ljr1;

    .line 556
    .line 557
    if-nez v8, :cond_c

    .line 558
    .line 559
    check-cast v6, Lr23;

    .line 560
    .line 561
    check-cast v6, Lcr1;

    .line 562
    .line 563
    invoke-virtual {v6}, Lcr1;->g()I

    .line 564
    .line 565
    .line 566
    move-result v6

    .line 567
    invoke-static {v6}, Lsq1;->a(I)I

    .line 568
    .line 569
    .line 570
    move-result v8

    .line 571
    goto :goto_9

    .line 572
    :cond_c
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 573
    .line 574
    .line 575
    throw v12

    .line 576
    :pswitch_1a
    check-cast v6, Lr23;

    .line 577
    .line 578
    check-cast v6, Lcr1;

    .line 579
    .line 580
    invoke-virtual {v6}, Lcr1;->g()I

    .line 581
    .line 582
    .line 583
    move-result v9

    .line 584
    goto :goto_a

    .line 585
    :pswitch_1b
    instance-of v8, v6, Lmq1;

    .line 586
    .line 587
    if-eqz v8, :cond_d

    .line 588
    .line 589
    check-cast v6, Lmq1;

    .line 590
    .line 591
    invoke-virtual {v6}, Lmq1;->b()I

    .line 592
    .line 593
    .line 594
    move-result v6

    .line 595
    invoke-static {v6}, Lsq1;->a(I)I

    .line 596
    .line 597
    .line 598
    move-result v8

    .line 599
    goto :goto_9

    .line 600
    :cond_d
    check-cast v6, Ljava/lang/String;

    .line 601
    .line 602
    invoke-static {v6}, Lss1;->b(Ljava/lang/String;)I

    .line 603
    .line 604
    .line 605
    move-result v6

    .line 606
    invoke-static {v6}, Lsq1;->a(I)I

    .line 607
    .line 608
    .line 609
    move-result v8

    .line 610
    goto :goto_9

    .line 611
    :pswitch_1c
    check-cast v6, Ljava/lang/Boolean;

    .line 612
    .line 613
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 614
    .line 615
    .line 616
    move v9, v13

    .line 617
    goto :goto_a

    .line 618
    :pswitch_1d
    check-cast v6, Ljava/lang/Integer;

    .line 619
    .line 620
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 621
    .line 622
    .line 623
    goto/16 :goto_8

    .line 624
    .line 625
    :pswitch_1e
    check-cast v6, Ljava/lang/Long;

    .line 626
    .line 627
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 628
    .line 629
    .line 630
    goto/16 :goto_7

    .line 631
    .line 632
    :pswitch_1f
    check-cast v6, Ljava/lang/Integer;

    .line 633
    .line 634
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 635
    .line 636
    .line 637
    move-result v6

    .line 638
    int-to-long v8, v6

    .line 639
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 640
    .line 641
    .line 642
    move-result v9

    .line 643
    goto :goto_a

    .line 644
    :pswitch_20
    check-cast v6, Ljava/lang/Long;

    .line 645
    .line 646
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 647
    .line 648
    .line 649
    move-result-wide v8

    .line 650
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 651
    .line 652
    .line 653
    move-result v9

    .line 654
    goto :goto_a

    .line 655
    :pswitch_21
    check-cast v6, Ljava/lang/Long;

    .line 656
    .line 657
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 658
    .line 659
    .line 660
    move-result-wide v8

    .line 661
    invoke-static {v8, v9}, Lsq1;->b(J)I

    .line 662
    .line 663
    .line 664
    move-result v9

    .line 665
    goto :goto_a

    .line 666
    :pswitch_22
    check-cast v6, Ljava/lang/Float;

    .line 667
    .line 668
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 669
    .line 670
    .line 671
    goto/16 :goto_8

    .line 672
    .line 673
    :pswitch_23
    check-cast v6, Ljava/lang/Double;

    .line 674
    .line 675
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 676
    .line 677
    .line 678
    goto/16 :goto_7

    .line 679
    .line 680
    :goto_a
    add-int/2addr v9, v7

    .line 681
    add-int/2addr v9, v5

    .line 682
    sget-object v5, Lmq1;->j:Llq1;

    .line 683
    .line 684
    new-array v5, v9, [B

    .line 685
    .line 686
    new-instance v6, Lqq1;

    .line 687
    .line 688
    invoke-direct {v6, v5, v9}, Lqq1;-><init>([BI)V

    .line 689
    .line 690
    .line 691
    :try_start_0
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 692
    .line 693
    .line 694
    move-result-object v7

    .line 695
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 696
    .line 697
    .line 698
    move-result-object v4

    .line 699
    iget-object v8, v0, Lv6;->j:Ljava/lang/Object;

    .line 700
    .line 701
    check-cast v8, Lts1;

    .line 702
    .line 703
    invoke-static {v6, v8, v13, v7}, Lxq1;->b(Lsq1;Lts1;ILjava/lang/Object;)V

    .line 704
    .line 705
    .line 706
    iget-object v7, v0, Lv6;->k:Ljava/lang/Object;

    .line 707
    .line 708
    check-cast v7, Lts1;

    .line 709
    .line 710
    const/4 v8, 0x2

    .line 711
    invoke-static {v6, v7, v8, v4}, Lxq1;->b(Lsq1;Lts1;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 712
    .line 713
    .line 714
    invoke-virtual {v6}, Lsq1;->c()V

    .line 715
    .line 716
    .line 717
    new-instance v4, Llq1;

    .line 718
    .line 719
    invoke-direct {v4, v5}, Llq1;-><init>([B)V

    .line 720
    .line 721
    .line 722
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 723
    .line 724
    .line 725
    shl-int/lit8 v5, v2, 0x3

    .line 726
    .line 727
    move-object v6, v3

    .line 728
    check-cast v6, Ljs1;

    .line 729
    .line 730
    or-int/2addr v5, v8

    .line 731
    invoke-virtual {v6, v5, v4}, Ljs1;->d(ILjava/lang/Object;)V

    .line 732
    .line 733
    .line 734
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 735
    .line 736
    .line 737
    goto/16 :goto_1

    .line 738
    .line 739
    :catch_0
    move-exception v0

    .line 740
    invoke-static {v0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 741
    .line 742
    .line 743
    return-object v12

    .line 744
    :cond_e
    return-object v3

    .line 745
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public final K(ILrg;Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget-object v0, p2, Lrg;->d:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lpq1;

    .line 4
    .line 5
    const/high16 v1, 0x20000000

    .line 6
    .line 7
    and-int/2addr v1, p1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v1, 0x0

    .line 13
    :goto_0
    const v2, 0xfffff

    .line 14
    .line 15
    .line 16
    and-int/2addr p1, v2

    .line 17
    int-to-long v2, p1

    .line 18
    const/4 p1, 0x2

    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {p2, p1}, Lrg;->r(I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Lpq1;->x()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {p3, v2, v3, p0}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1
    iget-boolean p0, p0, Lur1;->f:Z

    .line 33
    .line 34
    if-eqz p0, :cond_2

    .line 35
    .line 36
    invoke-virtual {p2, p1}, Lrg;->r(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lpq1;->w()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-static {p3, v2, v3, p0}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_2
    invoke-virtual {p2}, Lrg;->y()Lmq1;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-static {p3, v2, v3, p0}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public final a(Ljava/lang/Object;[BIILh61;)V
    .locals 7

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move-object v2, p2

    .line 5
    move v3, p3

    .line 6
    move v4, p4

    .line 7
    move-object v6, p5

    .line 8
    invoke-virtual/range {v0 .. v6}, Lur1;->x(Ljava/lang/Object;[BIIILh61;)I

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final b(Ljava/lang/Object;Lrg;Ltq1;)V
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v7, p2

    .line 4
    .line 5
    move-object/from16 v8, p3

    .line 6
    .line 7
    iget-object v0, v7, Lrg;->d:Ljava/lang/Object;

    .line 8
    .line 9
    move-object v9, v0

    .line 10
    check-cast v9, Lpq1;

    .line 11
    .line 12
    iget-object v10, v1, Lur1;->g:[I

    .line 13
    .line 14
    iget v11, v1, Lur1;->i:I

    .line 15
    .line 16
    iget v12, v1, Lur1;->h:I

    .line 17
    .line 18
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-static/range {p1 .. p1}, Lur1;->m(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iget-object v5, v1, Lur1;->j:Ly62;

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    move-object v2, v0

    .line 28
    :goto_0
    :try_start_0
    invoke-virtual {v7}, Lrg;->x()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    iget v3, v1, Lur1;->c:I

    .line 33
    .line 34
    const/4 v13, 0x0

    .line 35
    if-lt v0, v3, :cond_0

    .line 36
    .line 37
    iget v3, v1, Lur1;->d:I

    .line 38
    .line 39
    if-gt v0, v3, :cond_0

    .line 40
    .line 41
    invoke-virtual {v1, v0, v13}, Lur1;->v(II)I

    .line 42
    .line 43
    .line 44
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 45
    :goto_1
    move v6, v3

    .line 46
    goto :goto_2

    .line 47
    :cond_0
    const/4 v3, -0x1

    .line 48
    goto :goto_1

    .line 49
    :goto_2
    if-gez v6, :cond_4

    .line 50
    .line 51
    const v3, 0x7fffffff

    .line 52
    .line 53
    .line 54
    if-ne v0, v3, :cond_1

    .line 55
    .line 56
    move-object v4, v2

    .line 57
    :goto_3
    if-ge v12, v11, :cond_14

    .line 58
    .line 59
    aget v3, v10, v12

    .line 60
    .line 61
    move-object/from16 v6, p1

    .line 62
    .line 63
    move-object/from16 v2, p1

    .line 64
    .line 65
    invoke-virtual/range {v1 .. v6}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    add-int/lit8 v12, v12, 0x1

    .line 70
    .line 71
    move-object/from16 v1, p0

    .line 72
    .line 73
    goto :goto_3

    .line 74
    :cond_1
    if-nez v2, :cond_2

    .line 75
    .line 76
    :try_start_1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    invoke-static/range {p1 .. p1}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 80
    .line 81
    .line 82
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 83
    move-object v2, v0

    .line 84
    goto :goto_5

    .line 85
    :goto_4
    move-object/from16 v18, v2

    .line 86
    .line 87
    goto/16 :goto_1c

    .line 88
    .line 89
    :cond_2
    :goto_5
    :try_start_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    invoke-static {v13, v7, v2}, Ly62;->k(ILrg;Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 96
    if-nez v0, :cond_3

    .line 97
    .line 98
    move-object v4, v2

    .line 99
    :goto_6
    if-ge v12, v11, :cond_14

    .line 100
    .line 101
    aget v3, v10, v12

    .line 102
    .line 103
    move-object/from16 v6, p1

    .line 104
    .line 105
    move-object/from16 v1, p0

    .line 106
    .line 107
    move-object/from16 v2, p1

    .line 108
    .line 109
    invoke-virtual/range {v1 .. v6}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    add-int/lit8 v12, v12, 0x1

    .line 114
    .line 115
    goto :goto_6

    .line 116
    :cond_3
    move-object/from16 v1, p0

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :catchall_0
    move-exception v0

    .line 120
    move-object/from16 v1, p0

    .line 121
    .line 122
    goto/16 :goto_1d

    .line 123
    .line 124
    :cond_4
    :try_start_3
    invoke-virtual {v1, v6}, Lur1;->j(I)I

    .line 125
    .line 126
    .line 127
    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 128
    :try_start_4
    invoke-static {v3}, Lur1;->k(I)I

    .line 129
    .line 130
    .line 131
    move-result v4
    :try_end_4
    .catch Lkr1; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    .line 132
    const/4 v15, 0x3

    .line 133
    const/4 v14, 0x1

    .line 134
    const v16, 0xfffff

    .line 135
    .line 136
    .line 137
    packed-switch v4, :pswitch_data_0

    .line 138
    .line 139
    .line 140
    if-nez v2, :cond_5

    .line 141
    .line 142
    :try_start_5
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 143
    .line 144
    .line 145
    invoke-static/range {p1 .. p1}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 146
    .line 147
    .line 148
    move-result-object v0
    :try_end_5
    .catch Lkr1; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 149
    move-object v2, v0

    .line 150
    goto :goto_7

    .line 151
    :catch_0
    move-object v15, v1

    .line 152
    move-object/from16 v18, v2

    .line 153
    .line 154
    move-object/from16 v17, v5

    .line 155
    .line 156
    move-object/from16 v1, p1

    .line 157
    .line 158
    goto/16 :goto_18

    .line 159
    .line 160
    :cond_5
    :goto_7
    :try_start_6
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    invoke-static {v13, v7, v2}, Ly62;->k(ILrg;Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v0
    :try_end_6
    .catch Lkr1; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 167
    if-nez v0, :cond_8

    .line 168
    .line 169
    move-object v4, v2

    .line 170
    :goto_8
    if-ge v12, v11, :cond_6

    .line 171
    .line 172
    aget v3, v10, v12

    .line 173
    .line 174
    move-object/from16 v6, p1

    .line 175
    .line 176
    move-object/from16 v2, p1

    .line 177
    .line 178
    invoke-virtual/range {v1 .. v6}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v4

    .line 182
    move-object/from16 v17, v5

    .line 183
    .line 184
    move-object v5, v2

    .line 185
    add-int/lit8 v12, v12, 0x1

    .line 186
    .line 187
    move-object/from16 v5, v17

    .line 188
    .line 189
    goto :goto_8

    .line 190
    :cond_6
    move-object/from16 v17, v5

    .line 191
    .line 192
    move-object/from16 v5, p1

    .line 193
    .line 194
    :cond_7
    move-object/from16 v5, v17

    .line 195
    .line 196
    goto/16 :goto_1b

    .line 197
    .line 198
    :cond_8
    move-object/from16 v17, v5

    .line 199
    .line 200
    move-object/from16 v5, p1

    .line 201
    .line 202
    :goto_9
    move-object/from16 v5, v17

    .line 203
    .line 204
    goto/16 :goto_0

    .line 205
    .line 206
    :catchall_1
    move-exception v0

    .line 207
    move-object/from16 v17, v5

    .line 208
    .line 209
    move-object/from16 v5, p1

    .line 210
    .line 211
    goto :goto_a

    .line 212
    :catch_1
    move-object/from16 v17, v5

    .line 213
    .line 214
    move-object/from16 v5, p1

    .line 215
    .line 216
    goto :goto_b

    .line 217
    :goto_a
    move-object/from16 v5, v17

    .line 218
    .line 219
    goto/16 :goto_1d

    .line 220
    .line 221
    :goto_b
    move-object v15, v1

    .line 222
    move-object v1, v5

    .line 223
    goto/16 :goto_19

    .line 224
    .line 225
    :pswitch_0
    move-object/from16 v17, v5

    .line 226
    .line 227
    move-object/from16 v5, p1

    .line 228
    .line 229
    :try_start_7
    invoke-virtual {v1, v0, v6, v5}, Lur1;->H(IILjava/lang/Object;)Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v3

    .line 233
    check-cast v3, Lr23;

    .line 234
    .line 235
    invoke-virtual {v1, v6}, Lur1;->C(I)Les1;

    .line 236
    .line 237
    .line 238
    move-result-object v4

    .line 239
    invoke-virtual {v7, v15}, Lrg;->r(I)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {v7, v3, v4, v8}, Lrg;->t(Ljava/lang/Object;Les1;Ltq1;)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1, v0, v6, v5, v3}, Lur1;->I(IILjava/lang/Object;Ljava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    :goto_c
    move-object v15, v1

    .line 249
    move-object/from16 v18, v2

    .line 250
    .line 251
    move-object v1, v5

    .line 252
    goto/16 :goto_17

    .line 253
    .line 254
    :catchall_2
    move-exception v0

    .line 255
    move-object/from16 v18, v2

    .line 256
    .line 257
    :goto_d
    move-object/from16 v5, v17

    .line 258
    .line 259
    goto/16 :goto_1c

    .line 260
    .line 261
    :catch_2
    move-object v15, v1

    .line 262
    move-object/from16 v18, v2

    .line 263
    .line 264
    move-object v1, v5

    .line 265
    goto/16 :goto_18

    .line 266
    .line 267
    :pswitch_1
    move-object/from16 v17, v5

    .line 268
    .line 269
    move-object/from16 v5, p1

    .line 270
    .line 271
    and-int v3, v3, v16

    .line 272
    .line 273
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v9}, Lpq1;->F()J

    .line 277
    .line 278
    .line 279
    move-result-wide v14

    .line 280
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 281
    .line 282
    .line 283
    move-result-object v4

    .line 284
    int-to-long v14, v3

    .line 285
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 289
    .line 290
    .line 291
    goto :goto_c

    .line 292
    :pswitch_2
    move-object/from16 v17, v5

    .line 293
    .line 294
    move-object/from16 v5, p1

    .line 295
    .line 296
    and-int v3, v3, v16

    .line 297
    .line 298
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {v9}, Lpq1;->E()I

    .line 302
    .line 303
    .line 304
    move-result v4

    .line 305
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 306
    .line 307
    .line 308
    move-result-object v4

    .line 309
    int-to-long v14, v3

    .line 310
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    goto :goto_c

    .line 317
    :pswitch_3
    move-object/from16 v17, v5

    .line 318
    .line 319
    move-object/from16 v5, p1

    .line 320
    .line 321
    and-int v3, v3, v16

    .line 322
    .line 323
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v9}, Lpq1;->D()J

    .line 327
    .line 328
    .line 329
    move-result-wide v14

    .line 330
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 331
    .line 332
    .line 333
    move-result-object v4

    .line 334
    int-to-long v14, v3

    .line 335
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 336
    .line 337
    .line 338
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 339
    .line 340
    .line 341
    goto :goto_c

    .line 342
    :pswitch_4
    move-object/from16 v17, v5

    .line 343
    .line 344
    move-object/from16 v5, p1

    .line 345
    .line 346
    and-int v3, v3, v16

    .line 347
    .line 348
    const/4 v4, 0x5

    .line 349
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v9}, Lpq1;->C()I

    .line 353
    .line 354
    .line 355
    move-result v4

    .line 356
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 357
    .line 358
    .line 359
    move-result-object v4

    .line 360
    int-to-long v14, v3

    .line 361
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 362
    .line 363
    .line 364
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 365
    .line 366
    .line 367
    goto :goto_c

    .line 368
    :pswitch_5
    move-object/from16 v17, v5

    .line 369
    .line 370
    move-object/from16 v5, p1

    .line 371
    .line 372
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 373
    .line 374
    .line 375
    invoke-virtual {v9}, Lpq1;->B()I

    .line 376
    .line 377
    .line 378
    move-result v4

    .line 379
    invoke-virtual {v1, v6}, Lur1;->E(I)Lp23;

    .line 380
    .line 381
    .line 382
    move-result-object v14

    .line 383
    if-eqz v14, :cond_b

    .line 384
    .line 385
    invoke-static {v4}, Lp23;->a(I)Z

    .line 386
    .line 387
    .line 388
    move-result v14

    .line 389
    if-eqz v14, :cond_9

    .line 390
    .line 391
    goto :goto_10

    .line 392
    :cond_9
    sget-object v3, Lfs1;->a:Ly62;

    .line 393
    .line 394
    if-nez v2, :cond_a

    .line 395
    .line 396
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 397
    .line 398
    .line 399
    invoke-static {v5}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 400
    .line 401
    .line 402
    move-result-object v3

    .line 403
    goto :goto_e

    .line 404
    :cond_a
    move-object v3, v2

    .line 405
    :goto_e
    int-to-long v14, v4

    .line 406
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 407
    .line 408
    .line 409
    move-object v4, v3

    .line 410
    check-cast v4, Ljs1;

    .line 411
    .line 412
    shl-int/lit8 v0, v0, 0x3

    .line 413
    .line 414
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 415
    .line 416
    .line 417
    move-result-object v6

    .line 418
    invoke-virtual {v4, v0, v6}, Ljs1;->d(ILjava/lang/Object;)V

    .line 419
    .line 420
    .line 421
    :goto_f
    move-object v2, v3

    .line 422
    goto/16 :goto_9

    .line 423
    .line 424
    :cond_b
    :goto_10
    and-int v3, v3, v16

    .line 425
    .line 426
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 427
    .line 428
    .line 429
    move-result-object v4

    .line 430
    int-to-long v14, v3

    .line 431
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 435
    .line 436
    .line 437
    goto/16 :goto_c

    .line 438
    .line 439
    :pswitch_6
    move-object/from16 v17, v5

    .line 440
    .line 441
    move-object/from16 v5, p1

    .line 442
    .line 443
    and-int v3, v3, v16

    .line 444
    .line 445
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v9}, Lpq1;->A()I

    .line 449
    .line 450
    .line 451
    move-result v4

    .line 452
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 453
    .line 454
    .line 455
    move-result-object v4

    .line 456
    int-to-long v14, v3

    .line 457
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 461
    .line 462
    .line 463
    goto/16 :goto_c

    .line 464
    .line 465
    :pswitch_7
    move-object/from16 v17, v5

    .line 466
    .line 467
    move-object/from16 v5, p1

    .line 468
    .line 469
    and-int v3, v3, v16

    .line 470
    .line 471
    invoke-virtual {v7}, Lrg;->y()Lmq1;

    .line 472
    .line 473
    .line 474
    move-result-object v4

    .line 475
    int-to-long v14, v3

    .line 476
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 480
    .line 481
    .line 482
    goto/16 :goto_c

    .line 483
    .line 484
    :pswitch_8
    move-object/from16 v17, v5

    .line 485
    .line 486
    move-object/from16 v5, p1

    .line 487
    .line 488
    invoke-virtual {v1, v0, v6, v5}, Lur1;->H(IILjava/lang/Object;)Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v3

    .line 492
    check-cast v3, Lr23;

    .line 493
    .line 494
    invoke-virtual {v1, v6}, Lur1;->C(I)Les1;

    .line 495
    .line 496
    .line 497
    move-result-object v4

    .line 498
    const/4 v14, 0x2

    .line 499
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 500
    .line 501
    .line 502
    invoke-virtual {v7, v3, v4, v8}, Lrg;->s(Ljava/lang/Object;Les1;Ltq1;)V

    .line 503
    .line 504
    .line 505
    invoke-virtual {v1, v0, v6, v5, v3}, Lur1;->I(IILjava/lang/Object;Ljava/lang/Object;)V

    .line 506
    .line 507
    .line 508
    goto/16 :goto_c

    .line 509
    .line 510
    :pswitch_9
    move-object/from16 v17, v5

    .line 511
    .line 512
    move-object/from16 v5, p1

    .line 513
    .line 514
    invoke-virtual {v1, v3, v7, v5}, Lur1;->K(ILrg;Ljava/lang/Object;)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 518
    .line 519
    .line 520
    goto/16 :goto_c

    .line 521
    .line 522
    :pswitch_a
    move-object/from16 v17, v5

    .line 523
    .line 524
    move-object/from16 v5, p1

    .line 525
    .line 526
    and-int v3, v3, v16

    .line 527
    .line 528
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 529
    .line 530
    .line 531
    invoke-virtual {v9}, Lpq1;->v()Z

    .line 532
    .line 533
    .line 534
    move-result v4

    .line 535
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 536
    .line 537
    .line 538
    move-result-object v4

    .line 539
    int-to-long v14, v3

    .line 540
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 541
    .line 542
    .line 543
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 544
    .line 545
    .line 546
    goto/16 :goto_c

    .line 547
    .line 548
    :pswitch_b
    move-object/from16 v17, v5

    .line 549
    .line 550
    move-object/from16 v5, p1

    .line 551
    .line 552
    and-int v3, v3, v16

    .line 553
    .line 554
    const/4 v4, 0x5

    .line 555
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 556
    .line 557
    .line 558
    invoke-virtual {v9}, Lpq1;->u()I

    .line 559
    .line 560
    .line 561
    move-result v4

    .line 562
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 563
    .line 564
    .line 565
    move-result-object v4

    .line 566
    int-to-long v14, v3

    .line 567
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 568
    .line 569
    .line 570
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 571
    .line 572
    .line 573
    goto/16 :goto_c

    .line 574
    .line 575
    :pswitch_c
    move-object/from16 v17, v5

    .line 576
    .line 577
    move-object/from16 v5, p1

    .line 578
    .line 579
    and-int v3, v3, v16

    .line 580
    .line 581
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 582
    .line 583
    .line 584
    invoke-virtual {v9}, Lpq1;->t()J

    .line 585
    .line 586
    .line 587
    move-result-wide v14

    .line 588
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 589
    .line 590
    .line 591
    move-result-object v4

    .line 592
    int-to-long v14, v3

    .line 593
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 594
    .line 595
    .line 596
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 597
    .line 598
    .line 599
    goto/16 :goto_c

    .line 600
    .line 601
    :pswitch_d
    move-object/from16 v17, v5

    .line 602
    .line 603
    move-object/from16 v5, p1

    .line 604
    .line 605
    and-int v3, v3, v16

    .line 606
    .line 607
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 608
    .line 609
    .line 610
    invoke-virtual {v9}, Lpq1;->s()I

    .line 611
    .line 612
    .line 613
    move-result v4

    .line 614
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 615
    .line 616
    .line 617
    move-result-object v4

    .line 618
    int-to-long v14, v3

    .line 619
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 623
    .line 624
    .line 625
    goto/16 :goto_c

    .line 626
    .line 627
    :pswitch_e
    move-object/from16 v17, v5

    .line 628
    .line 629
    move-object/from16 v5, p1

    .line 630
    .line 631
    and-int v3, v3, v16

    .line 632
    .line 633
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 634
    .line 635
    .line 636
    invoke-virtual {v9}, Lpq1;->q()J

    .line 637
    .line 638
    .line 639
    move-result-wide v14

    .line 640
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 641
    .line 642
    .line 643
    move-result-object v4

    .line 644
    int-to-long v14, v3

    .line 645
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 646
    .line 647
    .line 648
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 649
    .line 650
    .line 651
    goto/16 :goto_c

    .line 652
    .line 653
    :pswitch_f
    move-object/from16 v17, v5

    .line 654
    .line 655
    move-object/from16 v5, p1

    .line 656
    .line 657
    and-int v3, v3, v16

    .line 658
    .line 659
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 660
    .line 661
    .line 662
    invoke-virtual {v9}, Lpq1;->r()J

    .line 663
    .line 664
    .line 665
    move-result-wide v14

    .line 666
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 667
    .line 668
    .line 669
    move-result-object v4

    .line 670
    int-to-long v14, v3

    .line 671
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 672
    .line 673
    .line 674
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 675
    .line 676
    .line 677
    goto/16 :goto_c

    .line 678
    .line 679
    :pswitch_10
    move-object/from16 v17, v5

    .line 680
    .line 681
    move-object/from16 v5, p1

    .line 682
    .line 683
    and-int v3, v3, v16

    .line 684
    .line 685
    const/4 v4, 0x5

    .line 686
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 687
    .line 688
    .line 689
    invoke-virtual {v9}, Lpq1;->p()F

    .line 690
    .line 691
    .line 692
    move-result v4

    .line 693
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 694
    .line 695
    .line 696
    move-result-object v4

    .line 697
    int-to-long v14, v3

    .line 698
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 699
    .line 700
    .line 701
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 702
    .line 703
    .line 704
    goto/16 :goto_c

    .line 705
    .line 706
    :pswitch_11
    move-object/from16 v17, v5

    .line 707
    .line 708
    move-object/from16 v5, p1

    .line 709
    .line 710
    and-int v3, v3, v16

    .line 711
    .line 712
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 713
    .line 714
    .line 715
    invoke-virtual {v9}, Lpq1;->o()D

    .line 716
    .line 717
    .line 718
    move-result-wide v14

    .line 719
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 720
    .line 721
    .line 722
    move-result-object v4

    .line 723
    int-to-long v14, v3

    .line 724
    invoke-static {v5, v14, v15, v4}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 725
    .line 726
    .line 727
    invoke-virtual {v1, v0, v6, v5}, Lur1;->u(IILjava/lang/Object;)V

    .line 728
    .line 729
    .line 730
    goto/16 :goto_c

    .line 731
    .line 732
    :pswitch_12
    move-object/from16 v17, v5

    .line 733
    .line 734
    move-object/from16 v5, p1

    .line 735
    .line 736
    invoke-virtual {v1, v6}, Lur1;->D(I)Ljava/lang/Object;

    .line 737
    .line 738
    .line 739
    move-result-object v0

    .line 740
    invoke-virtual {v1, v6}, Lur1;->j(I)I

    .line 741
    .line 742
    .line 743
    move-result v3

    .line 744
    and-int v3, v3, v16

    .line 745
    .line 746
    int-to-long v3, v3

    .line 747
    invoke-static {v3, v4, v5}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 748
    .line 749
    .line 750
    move-result-object v6

    .line 751
    if-nez v6, :cond_c

    .line 752
    .line 753
    sget-object v6, Lqr1;->j:Lqr1;

    .line 754
    .line 755
    invoke-virtual {v6}, Lqr1;->a()Lqr1;

    .line 756
    .line 757
    .line 758
    move-result-object v6

    .line 759
    invoke-static {v5, v3, v4, v6}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 760
    .line 761
    .line 762
    goto :goto_11

    .line 763
    :cond_c
    move-object v14, v6

    .line 764
    check-cast v14, Lqr1;

    .line 765
    .line 766
    iget-boolean v14, v14, Lqr1;->c:Z

    .line 767
    .line 768
    if-nez v14, :cond_d

    .line 769
    .line 770
    sget-object v14, Lqr1;->j:Lqr1;

    .line 771
    .line 772
    invoke-virtual {v14}, Lqr1;->a()Lqr1;

    .line 773
    .line 774
    .line 775
    move-result-object v14

    .line 776
    invoke-static {v14, v6}, Llg0;->j(Ljava/lang/Object;Ljava/lang/Object;)Lqr1;

    .line 777
    .line 778
    .line 779
    invoke-static {v5, v3, v4, v14}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 780
    .line 781
    .line 782
    move-object v6, v14

    .line 783
    :cond_d
    :goto_11
    check-cast v6, Lqr1;

    .line 784
    .line 785
    check-cast v0, Lpr1;

    .line 786
    .line 787
    invoke-virtual {v0}, Lpr1;->a()Lv6;

    .line 788
    .line 789
    .line 790
    move-result-object v0

    .line 791
    invoke-virtual {v7, v6, v0, v8}, Lrg;->q(Lqr1;Lv6;Ltq1;)V

    .line 792
    .line 793
    .line 794
    goto/16 :goto_c

    .line 795
    .line 796
    :pswitch_13
    move-object/from16 v17, v5

    .line 797
    .line 798
    move-object/from16 v5, p1

    .line 799
    .line 800
    and-int v0, v3, v16

    .line 801
    .line 802
    invoke-virtual {v1, v6}, Lur1;->C(I)Les1;

    .line 803
    .line 804
    .line 805
    move-result-object v3

    .line 806
    int-to-long v14, v0

    .line 807
    invoke-static {v14, v15, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 808
    .line 809
    .line 810
    move-result-object v0

    .line 811
    invoke-virtual {v7, v0, v3, v8}, Lrg;->i(Lhr1;Les1;Ltq1;)V

    .line 812
    .line 813
    .line 814
    goto/16 :goto_c

    .line 815
    .line 816
    :pswitch_14
    move-object/from16 v17, v5

    .line 817
    .line 818
    move-object/from16 v5, p1

    .line 819
    .line 820
    and-int v0, v3, v16

    .line 821
    .line 822
    int-to-long v3, v0

    .line 823
    invoke-static {v3, v4, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 824
    .line 825
    .line 826
    move-result-object v0

    .line 827
    invoke-virtual {v7, v0}, Lrg;->p(Lhr1;)V

    .line 828
    .line 829
    .line 830
    goto/16 :goto_c

    .line 831
    .line 832
    :pswitch_15
    move-object/from16 v17, v5

    .line 833
    .line 834
    move-object/from16 v5, p1

    .line 835
    .line 836
    and-int v0, v3, v16

    .line 837
    .line 838
    int-to-long v3, v0

    .line 839
    invoke-static {v3, v4, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 840
    .line 841
    .line 842
    move-result-object v0

    .line 843
    invoke-virtual {v7, v0}, Lrg;->o(Lhr1;)V

    .line 844
    .line 845
    .line 846
    goto/16 :goto_c

    .line 847
    .line 848
    :pswitch_16
    move-object/from16 v17, v5

    .line 849
    .line 850
    move-object/from16 v5, p1

    .line 851
    .line 852
    and-int v0, v3, v16

    .line 853
    .line 854
    int-to-long v3, v0

    .line 855
    invoke-static {v3, v4, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 856
    .line 857
    .line 858
    move-result-object v0

    .line 859
    invoke-virtual {v7, v0}, Lrg;->n(Lhr1;)V

    .line 860
    .line 861
    .line 862
    goto/16 :goto_c

    .line 863
    .line 864
    :pswitch_17
    move-object/from16 v17, v5

    .line 865
    .line 866
    move-object/from16 v5, p1

    .line 867
    .line 868
    and-int v0, v3, v16

    .line 869
    .line 870
    int-to-long v3, v0

    .line 871
    invoke-static {v3, v4, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 872
    .line 873
    .line 874
    move-result-object v0

    .line 875
    invoke-virtual {v7, v0}, Lrg;->m(Lhr1;)V
    :try_end_7
    .catch Lkr1; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 876
    .line 877
    .line 878
    goto/16 :goto_c

    .line 879
    .line 880
    :pswitch_18
    move-object/from16 v17, v5

    .line 881
    .line 882
    move-object/from16 v5, p1

    .line 883
    .line 884
    and-int v3, v3, v16

    .line 885
    .line 886
    int-to-long v3, v3

    .line 887
    :try_start_8
    invoke-static {v3, v4, v5}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 888
    .line 889
    .line 890
    move-result-object v3

    .line 891
    invoke-virtual {v7, v3}, Lrg;->l(Lhr1;)V

    .line 892
    .line 893
    .line 894
    invoke-virtual {v1, v6}, Lur1;->E(I)Lp23;

    .line 895
    .line 896
    .line 897
    move-result-object v4
    :try_end_8
    .catch Lkr1; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 898
    move-object v15, v1

    .line 899
    move-object v1, v5

    .line 900
    move-object/from16 v6, v17

    .line 901
    .line 902
    move-object v5, v2

    .line 903
    move v2, v0

    .line 904
    :try_start_9
    invoke-static/range {v1 .. v6}, Lfs1;->c(Ljava/lang/Object;ILhr1;Lp23;Ljava/lang/Object;Ly62;)Ljava/lang/Object;

    .line 905
    .line 906
    .line 907
    move-result-object v2
    :try_end_9
    .catch Lkr1; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 908
    move-object v5, v6

    .line 909
    move-object v1, v15

    .line 910
    goto/16 :goto_0

    .line 911
    .line 912
    :catchall_3
    move-exception v0

    .line 913
    move-object v2, v5

    .line 914
    move-object v5, v6

    .line 915
    goto/16 :goto_4

    .line 916
    .line 917
    :catch_3
    move-object/from16 v18, v5

    .line 918
    .line 919
    move-object/from16 v17, v6

    .line 920
    .line 921
    goto/16 :goto_18

    .line 922
    .line 923
    :catchall_4
    move-exception v0

    .line 924
    move-object v15, v1

    .line 925
    move-object v1, v5

    .line 926
    move-object/from16 v5, v17

    .line 927
    .line 928
    goto/16 :goto_4

    .line 929
    .line 930
    :catch_4
    move-object v15, v1

    .line 931
    move-object v1, v5

    .line 932
    move-object/from16 v18, v2

    .line 933
    .line 934
    goto/16 :goto_18

    .line 935
    .line 936
    :pswitch_19
    move-object v15, v1

    .line 937
    move-object/from16 v1, p1

    .line 938
    .line 939
    and-int v0, v3, v16

    .line 940
    .line 941
    int-to-long v3, v0

    .line 942
    :try_start_a
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 943
    .line 944
    .line 945
    move-result-object v0

    .line 946
    invoke-virtual {v7, v0}, Lrg;->k(Lhr1;)V

    .line 947
    .line 948
    .line 949
    :goto_12
    move-object/from16 v18, v2

    .line 950
    .line 951
    move-object/from16 v17, v5

    .line 952
    .line 953
    goto/16 :goto_17

    .line 954
    .line 955
    :catchall_5
    move-exception v0

    .line 956
    goto/16 :goto_4

    .line 957
    .line 958
    :catch_5
    move-object/from16 v18, v2

    .line 959
    .line 960
    move-object/from16 v17, v5

    .line 961
    .line 962
    goto/16 :goto_18

    .line 963
    .line 964
    :pswitch_1a
    move-object v15, v1

    .line 965
    move-object/from16 v1, p1

    .line 966
    .line 967
    and-int v0, v3, v16

    .line 968
    .line 969
    int-to-long v3, v0

    .line 970
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 971
    .line 972
    .line 973
    move-result-object v0

    .line 974
    invoke-virtual {v7, v0}, Lrg;->f(Lhr1;)V

    .line 975
    .line 976
    .line 977
    goto :goto_12

    .line 978
    :pswitch_1b
    move-object v15, v1

    .line 979
    move-object/from16 v1, p1

    .line 980
    .line 981
    and-int v0, v3, v16

    .line 982
    .line 983
    int-to-long v3, v0

    .line 984
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 985
    .line 986
    .line 987
    move-result-object v0

    .line 988
    invoke-virtual {v7, v0}, Lrg;->e(Lhr1;)V

    .line 989
    .line 990
    .line 991
    goto :goto_12

    .line 992
    :pswitch_1c
    move-object v15, v1

    .line 993
    move-object/from16 v1, p1

    .line 994
    .line 995
    and-int v0, v3, v16

    .line 996
    .line 997
    int-to-long v3, v0

    .line 998
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 999
    .line 1000
    .line 1001
    move-result-object v0

    .line 1002
    invoke-virtual {v7, v0}, Lrg;->d(Lhr1;)V

    .line 1003
    .line 1004
    .line 1005
    goto :goto_12

    .line 1006
    :pswitch_1d
    move-object v15, v1

    .line 1007
    move-object/from16 v1, p1

    .line 1008
    .line 1009
    and-int v0, v3, v16

    .line 1010
    .line 1011
    int-to-long v3, v0

    .line 1012
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v0

    .line 1016
    invoke-virtual {v7, v0}, Lrg;->c(Lhr1;)V

    .line 1017
    .line 1018
    .line 1019
    goto :goto_12

    .line 1020
    :pswitch_1e
    move-object v15, v1

    .line 1021
    move-object/from16 v1, p1

    .line 1022
    .line 1023
    and-int v0, v3, v16

    .line 1024
    .line 1025
    int-to-long v3, v0

    .line 1026
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v0

    .line 1030
    invoke-virtual {v7, v0}, Lrg;->B(Lhr1;)V

    .line 1031
    .line 1032
    .line 1033
    goto :goto_12

    .line 1034
    :pswitch_1f
    move-object v15, v1

    .line 1035
    move-object/from16 v1, p1

    .line 1036
    .line 1037
    and-int v0, v3, v16

    .line 1038
    .line 1039
    int-to-long v3, v0

    .line 1040
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v0

    .line 1044
    invoke-virtual {v7, v0}, Lrg;->b(Lhr1;)V

    .line 1045
    .line 1046
    .line 1047
    goto :goto_12

    .line 1048
    :pswitch_20
    move-object v15, v1

    .line 1049
    move-object/from16 v1, p1

    .line 1050
    .line 1051
    and-int v0, v3, v16

    .line 1052
    .line 1053
    int-to-long v3, v0

    .line 1054
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1055
    .line 1056
    .line 1057
    move-result-object v0

    .line 1058
    invoke-virtual {v7, v0}, Lrg;->A(Lhr1;)V

    .line 1059
    .line 1060
    .line 1061
    goto :goto_12

    .line 1062
    :pswitch_21
    move-object v15, v1

    .line 1063
    move-object/from16 v1, p1

    .line 1064
    .line 1065
    and-int v0, v3, v16

    .line 1066
    .line 1067
    int-to-long v3, v0

    .line 1068
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v0

    .line 1072
    invoke-virtual {v7, v0}, Lrg;->z(Lhr1;)V

    .line 1073
    .line 1074
    .line 1075
    goto :goto_12

    .line 1076
    :pswitch_22
    move-object v15, v1

    .line 1077
    move-object/from16 v1, p1

    .line 1078
    .line 1079
    and-int v0, v3, v16

    .line 1080
    .line 1081
    int-to-long v3, v0

    .line 1082
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v0

    .line 1086
    invoke-virtual {v7, v0}, Lrg;->p(Lhr1;)V

    .line 1087
    .line 1088
    .line 1089
    goto/16 :goto_12

    .line 1090
    .line 1091
    :pswitch_23
    move-object v15, v1

    .line 1092
    move-object/from16 v1, p1

    .line 1093
    .line 1094
    and-int v0, v3, v16

    .line 1095
    .line 1096
    int-to-long v3, v0

    .line 1097
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1098
    .line 1099
    .line 1100
    move-result-object v0

    .line 1101
    invoke-virtual {v7, v0}, Lrg;->o(Lhr1;)V

    .line 1102
    .line 1103
    .line 1104
    goto/16 :goto_12

    .line 1105
    .line 1106
    :pswitch_24
    move-object v15, v1

    .line 1107
    move-object/from16 v1, p1

    .line 1108
    .line 1109
    and-int v0, v3, v16

    .line 1110
    .line 1111
    int-to-long v3, v0

    .line 1112
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v0

    .line 1116
    invoke-virtual {v7, v0}, Lrg;->n(Lhr1;)V

    .line 1117
    .line 1118
    .line 1119
    goto/16 :goto_12

    .line 1120
    .line 1121
    :pswitch_25
    move-object v15, v1

    .line 1122
    move-object/from16 v1, p1

    .line 1123
    .line 1124
    and-int v0, v3, v16

    .line 1125
    .line 1126
    int-to-long v3, v0

    .line 1127
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1128
    .line 1129
    .line 1130
    move-result-object v0

    .line 1131
    invoke-virtual {v7, v0}, Lrg;->m(Lhr1;)V
    :try_end_a
    .catch Lkr1; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 1132
    .line 1133
    .line 1134
    goto/16 :goto_12

    .line 1135
    .line 1136
    :pswitch_26
    move-object v15, v1

    .line 1137
    move-object/from16 v17, v5

    .line 1138
    .line 1139
    move-object/from16 v1, p1

    .line 1140
    .line 1141
    move-object v5, v2

    .line 1142
    move v2, v0

    .line 1143
    and-int v0, v3, v16

    .line 1144
    .line 1145
    int-to-long v3, v0

    .line 1146
    :try_start_b
    invoke-static {v3, v4, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v3

    .line 1150
    invoke-virtual {v7, v3}, Lrg;->l(Lhr1;)V

    .line 1151
    .line 1152
    .line 1153
    invoke-virtual {v15, v6}, Lur1;->E(I)Lp23;

    .line 1154
    .line 1155
    .line 1156
    move-result-object v4
    :try_end_b
    .catch Lkr1; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 1157
    move-object/from16 v6, v17

    .line 1158
    .line 1159
    :try_start_c
    invoke-static/range {v1 .. v6}, Lfs1;->c(Ljava/lang/Object;ILhr1;Lp23;Ljava/lang/Object;Ly62;)Ljava/lang/Object;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v2
    :try_end_c
    .catch Lkr1; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 1163
    move-object/from16 v17, v6

    .line 1164
    .line 1165
    move-object v1, v15

    .line 1166
    goto/16 :goto_9

    .line 1167
    .line 1168
    :catchall_6
    move-exception v0

    .line 1169
    move-object/from16 v18, v5

    .line 1170
    .line 1171
    move-object/from16 v17, v6

    .line 1172
    .line 1173
    goto/16 :goto_d

    .line 1174
    .line 1175
    :catchall_7
    move-exception v0

    .line 1176
    move-object/from16 v18, v5

    .line 1177
    .line 1178
    goto/16 :goto_d

    .line 1179
    .line 1180
    :catch_6
    move-object/from16 v18, v5

    .line 1181
    .line 1182
    goto/16 :goto_18

    .line 1183
    .line 1184
    :pswitch_27
    move-object v15, v1

    .line 1185
    move-object/from16 v18, v2

    .line 1186
    .line 1187
    move-object/from16 v17, v5

    .line 1188
    .line 1189
    move-object/from16 v1, p1

    .line 1190
    .line 1191
    and-int v0, v3, v16

    .line 1192
    .line 1193
    int-to-long v2, v0

    .line 1194
    :try_start_d
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1195
    .line 1196
    .line 1197
    move-result-object v0

    .line 1198
    invoke-virtual {v7, v0}, Lrg;->k(Lhr1;)V

    .line 1199
    .line 1200
    .line 1201
    goto/16 :goto_17

    .line 1202
    .line 1203
    :catchall_8
    move-exception v0

    .line 1204
    goto/16 :goto_d

    .line 1205
    .line 1206
    :pswitch_28
    move-object v15, v1

    .line 1207
    move-object/from16 v18, v2

    .line 1208
    .line 1209
    move-object/from16 v17, v5

    .line 1210
    .line 1211
    move-object/from16 v1, p1

    .line 1212
    .line 1213
    and-int v0, v3, v16

    .line 1214
    .line 1215
    int-to-long v2, v0

    .line 1216
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v0

    .line 1220
    invoke-virtual {v7, v0}, Lrg;->j(Lhr1;)V

    .line 1221
    .line 1222
    .line 1223
    goto/16 :goto_17

    .line 1224
    .line 1225
    :pswitch_29
    move-object v15, v1

    .line 1226
    move-object/from16 v18, v2

    .line 1227
    .line 1228
    move-object/from16 v17, v5

    .line 1229
    .line 1230
    move-object/from16 v1, p1

    .line 1231
    .line 1232
    invoke-virtual {v15, v6}, Lur1;->C(I)Les1;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v0

    .line 1236
    and-int v2, v3, v16

    .line 1237
    .line 1238
    int-to-long v2, v2

    .line 1239
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1240
    .line 1241
    .line 1242
    move-result-object v2

    .line 1243
    invoke-virtual {v7, v2, v0, v8}, Lrg;->h(Lhr1;Les1;Ltq1;)V

    .line 1244
    .line 1245
    .line 1246
    goto/16 :goto_17

    .line 1247
    .line 1248
    :pswitch_2a
    move-object v15, v1

    .line 1249
    move-object/from16 v18, v2

    .line 1250
    .line 1251
    move-object/from16 v17, v5

    .line 1252
    .line 1253
    move-object/from16 v1, p1

    .line 1254
    .line 1255
    const/high16 v0, 0x20000000

    .line 1256
    .line 1257
    and-int/2addr v0, v3

    .line 1258
    if-eqz v0, :cond_e

    .line 1259
    .line 1260
    move v0, v14

    .line 1261
    goto :goto_13

    .line 1262
    :cond_e
    move v0, v13

    .line 1263
    :goto_13
    if-eqz v0, :cond_f

    .line 1264
    .line 1265
    and-int v0, v3, v16

    .line 1266
    .line 1267
    int-to-long v2, v0

    .line 1268
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1269
    .line 1270
    .line 1271
    move-result-object v0

    .line 1272
    invoke-virtual {v7, v0, v14}, Lrg;->g(Lhr1;Z)V

    .line 1273
    .line 1274
    .line 1275
    goto/16 :goto_17

    .line 1276
    .line 1277
    :cond_f
    and-int v0, v3, v16

    .line 1278
    .line 1279
    int-to-long v2, v0

    .line 1280
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v0

    .line 1284
    invoke-virtual {v7, v0, v13}, Lrg;->g(Lhr1;Z)V

    .line 1285
    .line 1286
    .line 1287
    goto/16 :goto_17

    .line 1288
    .line 1289
    :pswitch_2b
    move-object v15, v1

    .line 1290
    move-object/from16 v18, v2

    .line 1291
    .line 1292
    move-object/from16 v17, v5

    .line 1293
    .line 1294
    move-object/from16 v1, p1

    .line 1295
    .line 1296
    and-int v0, v3, v16

    .line 1297
    .line 1298
    int-to-long v2, v0

    .line 1299
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1300
    .line 1301
    .line 1302
    move-result-object v0

    .line 1303
    invoke-virtual {v7, v0}, Lrg;->f(Lhr1;)V

    .line 1304
    .line 1305
    .line 1306
    goto/16 :goto_17

    .line 1307
    .line 1308
    :pswitch_2c
    move-object v15, v1

    .line 1309
    move-object/from16 v18, v2

    .line 1310
    .line 1311
    move-object/from16 v17, v5

    .line 1312
    .line 1313
    move-object/from16 v1, p1

    .line 1314
    .line 1315
    and-int v0, v3, v16

    .line 1316
    .line 1317
    int-to-long v2, v0

    .line 1318
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1319
    .line 1320
    .line 1321
    move-result-object v0

    .line 1322
    invoke-virtual {v7, v0}, Lrg;->e(Lhr1;)V

    .line 1323
    .line 1324
    .line 1325
    goto/16 :goto_17

    .line 1326
    .line 1327
    :pswitch_2d
    move-object v15, v1

    .line 1328
    move-object/from16 v18, v2

    .line 1329
    .line 1330
    move-object/from16 v17, v5

    .line 1331
    .line 1332
    move-object/from16 v1, p1

    .line 1333
    .line 1334
    and-int v0, v3, v16

    .line 1335
    .line 1336
    int-to-long v2, v0

    .line 1337
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1338
    .line 1339
    .line 1340
    move-result-object v0

    .line 1341
    invoke-virtual {v7, v0}, Lrg;->d(Lhr1;)V

    .line 1342
    .line 1343
    .line 1344
    goto/16 :goto_17

    .line 1345
    .line 1346
    :pswitch_2e
    move-object v15, v1

    .line 1347
    move-object/from16 v18, v2

    .line 1348
    .line 1349
    move-object/from16 v17, v5

    .line 1350
    .line 1351
    move-object/from16 v1, p1

    .line 1352
    .line 1353
    and-int v0, v3, v16

    .line 1354
    .line 1355
    int-to-long v2, v0

    .line 1356
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1357
    .line 1358
    .line 1359
    move-result-object v0

    .line 1360
    invoke-virtual {v7, v0}, Lrg;->c(Lhr1;)V

    .line 1361
    .line 1362
    .line 1363
    goto/16 :goto_17

    .line 1364
    .line 1365
    :pswitch_2f
    move-object v15, v1

    .line 1366
    move-object/from16 v18, v2

    .line 1367
    .line 1368
    move-object/from16 v17, v5

    .line 1369
    .line 1370
    move-object/from16 v1, p1

    .line 1371
    .line 1372
    and-int v0, v3, v16

    .line 1373
    .line 1374
    int-to-long v2, v0

    .line 1375
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1376
    .line 1377
    .line 1378
    move-result-object v0

    .line 1379
    invoke-virtual {v7, v0}, Lrg;->B(Lhr1;)V

    .line 1380
    .line 1381
    .line 1382
    goto/16 :goto_17

    .line 1383
    .line 1384
    :pswitch_30
    move-object v15, v1

    .line 1385
    move-object/from16 v18, v2

    .line 1386
    .line 1387
    move-object/from16 v17, v5

    .line 1388
    .line 1389
    move-object/from16 v1, p1

    .line 1390
    .line 1391
    and-int v0, v3, v16

    .line 1392
    .line 1393
    int-to-long v2, v0

    .line 1394
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1395
    .line 1396
    .line 1397
    move-result-object v0

    .line 1398
    invoke-virtual {v7, v0}, Lrg;->b(Lhr1;)V

    .line 1399
    .line 1400
    .line 1401
    goto/16 :goto_17

    .line 1402
    .line 1403
    :pswitch_31
    move-object v15, v1

    .line 1404
    move-object/from16 v18, v2

    .line 1405
    .line 1406
    move-object/from16 v17, v5

    .line 1407
    .line 1408
    move-object/from16 v1, p1

    .line 1409
    .line 1410
    and-int v0, v3, v16

    .line 1411
    .line 1412
    int-to-long v2, v0

    .line 1413
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1414
    .line 1415
    .line 1416
    move-result-object v0

    .line 1417
    invoke-virtual {v7, v0}, Lrg;->A(Lhr1;)V

    .line 1418
    .line 1419
    .line 1420
    goto/16 :goto_17

    .line 1421
    .line 1422
    :pswitch_32
    move-object v15, v1

    .line 1423
    move-object/from16 v18, v2

    .line 1424
    .line 1425
    move-object/from16 v17, v5

    .line 1426
    .line 1427
    move-object/from16 v1, p1

    .line 1428
    .line 1429
    and-int v0, v3, v16

    .line 1430
    .line 1431
    int-to-long v2, v0

    .line 1432
    invoke-static {v2, v3, v1}, Lbh;->i(JLjava/lang/Object;)Lhr1;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v0

    .line 1436
    invoke-virtual {v7, v0}, Lrg;->z(Lhr1;)V
    :try_end_d
    .catch Lkr1; {:try_start_d .. :try_end_d} :catch_8
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 1437
    .line 1438
    .line 1439
    goto/16 :goto_17

    .line 1440
    .line 1441
    :pswitch_33
    move-object/from16 v18, v2

    .line 1442
    .line 1443
    move-object/from16 v17, v5

    .line 1444
    .line 1445
    move-object v2, v1

    .line 1446
    move-object/from16 v1, p1

    .line 1447
    .line 1448
    :try_start_e
    invoke-virtual {v2, v6, v1}, Lur1;->F(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1449
    .line 1450
    .line 1451
    move-result-object v0

    .line 1452
    check-cast v0, Lr23;

    .line 1453
    .line 1454
    invoke-virtual {v2, v6}, Lur1;->C(I)Les1;

    .line 1455
    .line 1456
    .line 1457
    move-result-object v3

    .line 1458
    invoke-virtual {v7, v15}, Lrg;->r(I)V

    .line 1459
    .line 1460
    .line 1461
    invoke-virtual {v7, v0, v3, v8}, Lrg;->t(Ljava/lang/Object;Les1;Ltq1;)V

    .line 1462
    .line 1463
    .line 1464
    invoke-virtual {v2, v6, v1, v0}, Lur1;->G(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1465
    .line 1466
    .line 1467
    :goto_14
    move-object v15, v2

    .line 1468
    goto/16 :goto_17

    .line 1469
    .line 1470
    :catch_7
    move-object v15, v2

    .line 1471
    goto/16 :goto_18

    .line 1472
    .line 1473
    :pswitch_34
    move-object/from16 v18, v2

    .line 1474
    .line 1475
    move-object/from16 v17, v5

    .line 1476
    .line 1477
    move-object v2, v1

    .line 1478
    move-object/from16 v1, p1

    .line 1479
    .line 1480
    and-int v0, v3, v16

    .line 1481
    .line 1482
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1483
    .line 1484
    .line 1485
    invoke-virtual {v9}, Lpq1;->F()J

    .line 1486
    .line 1487
    .line 1488
    move-result-wide v3

    .line 1489
    int-to-long v14, v0

    .line 1490
    invoke-static {v1, v14, v15, v3, v4}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 1491
    .line 1492
    .line 1493
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1494
    .line 1495
    .line 1496
    goto :goto_14

    .line 1497
    :pswitch_35
    move-object/from16 v18, v2

    .line 1498
    .line 1499
    move-object/from16 v17, v5

    .line 1500
    .line 1501
    move-object v2, v1

    .line 1502
    move-object/from16 v1, p1

    .line 1503
    .line 1504
    and-int v0, v3, v16

    .line 1505
    .line 1506
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1507
    .line 1508
    .line 1509
    invoke-virtual {v9}, Lpq1;->E()I

    .line 1510
    .line 1511
    .line 1512
    move-result v3

    .line 1513
    int-to-long v4, v0

    .line 1514
    invoke-static {v3, v4, v5, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1515
    .line 1516
    .line 1517
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1518
    .line 1519
    .line 1520
    goto :goto_14

    .line 1521
    :pswitch_36
    move-object/from16 v18, v2

    .line 1522
    .line 1523
    move-object/from16 v17, v5

    .line 1524
    .line 1525
    move-object v2, v1

    .line 1526
    move-object/from16 v1, p1

    .line 1527
    .line 1528
    and-int v0, v3, v16

    .line 1529
    .line 1530
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 1531
    .line 1532
    .line 1533
    invoke-virtual {v9}, Lpq1;->D()J

    .line 1534
    .line 1535
    .line 1536
    move-result-wide v3

    .line 1537
    int-to-long v14, v0

    .line 1538
    invoke-static {v1, v14, v15, v3, v4}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 1539
    .line 1540
    .line 1541
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1542
    .line 1543
    .line 1544
    goto :goto_14

    .line 1545
    :pswitch_37
    move-object/from16 v18, v2

    .line 1546
    .line 1547
    move-object/from16 v17, v5

    .line 1548
    .line 1549
    move-object v2, v1

    .line 1550
    move-object/from16 v1, p1

    .line 1551
    .line 1552
    and-int v0, v3, v16

    .line 1553
    .line 1554
    const/4 v4, 0x5

    .line 1555
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 1556
    .line 1557
    .line 1558
    invoke-virtual {v9}, Lpq1;->C()I

    .line 1559
    .line 1560
    .line 1561
    move-result v3

    .line 1562
    int-to-long v4, v0

    .line 1563
    invoke-static {v3, v4, v5, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1564
    .line 1565
    .line 1566
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1567
    .line 1568
    .line 1569
    goto :goto_14

    .line 1570
    :pswitch_38
    move-object/from16 v18, v2

    .line 1571
    .line 1572
    move-object/from16 v17, v5

    .line 1573
    .line 1574
    move-object v2, v1

    .line 1575
    move-object/from16 v1, p1

    .line 1576
    .line 1577
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1578
    .line 1579
    .line 1580
    invoke-virtual {v9}, Lpq1;->B()I

    .line 1581
    .line 1582
    .line 1583
    move-result v4

    .line 1584
    invoke-virtual {v2, v6}, Lur1;->E(I)Lp23;

    .line 1585
    .line 1586
    .line 1587
    move-result-object v5

    .line 1588
    if-eqz v5, :cond_12

    .line 1589
    .line 1590
    invoke-static {v4}, Lp23;->a(I)Z

    .line 1591
    .line 1592
    .line 1593
    move-result v5

    .line 1594
    if-eqz v5, :cond_10

    .line 1595
    .line 1596
    goto :goto_16

    .line 1597
    :cond_10
    sget-object v3, Lfs1;->a:Ly62;

    .line 1598
    .line 1599
    if-nez v18, :cond_11

    .line 1600
    .line 1601
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1602
    .line 1603
    .line 1604
    invoke-static {v1}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v3

    .line 1608
    goto :goto_15

    .line 1609
    :cond_11
    move-object/from16 v3, v18

    .line 1610
    .line 1611
    :goto_15
    int-to-long v4, v4

    .line 1612
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1613
    .line 1614
    .line 1615
    move-object v6, v3

    .line 1616
    check-cast v6, Ljs1;

    .line 1617
    .line 1618
    shl-int/lit8 v0, v0, 0x3

    .line 1619
    .line 1620
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1621
    .line 1622
    .line 1623
    move-result-object v4

    .line 1624
    invoke-virtual {v6, v0, v4}, Ljs1;->d(ILjava/lang/Object;)V

    .line 1625
    .line 1626
    .line 1627
    move-object v1, v2

    .line 1628
    goto/16 :goto_f

    .line 1629
    .line 1630
    :cond_12
    :goto_16
    and-int v0, v3, v16

    .line 1631
    .line 1632
    int-to-long v14, v0

    .line 1633
    invoke-static {v4, v14, v15, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1634
    .line 1635
    .line 1636
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1637
    .line 1638
    .line 1639
    goto/16 :goto_14

    .line 1640
    .line 1641
    :pswitch_39
    move-object/from16 v18, v2

    .line 1642
    .line 1643
    move-object/from16 v17, v5

    .line 1644
    .line 1645
    move-object v2, v1

    .line 1646
    move-object/from16 v1, p1

    .line 1647
    .line 1648
    and-int v0, v3, v16

    .line 1649
    .line 1650
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1651
    .line 1652
    .line 1653
    invoke-virtual {v9}, Lpq1;->A()I

    .line 1654
    .line 1655
    .line 1656
    move-result v3

    .line 1657
    int-to-long v4, v0

    .line 1658
    invoke-static {v3, v4, v5, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1659
    .line 1660
    .line 1661
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1662
    .line 1663
    .line 1664
    goto/16 :goto_14

    .line 1665
    .line 1666
    :pswitch_3a
    move-object/from16 v18, v2

    .line 1667
    .line 1668
    move-object/from16 v17, v5

    .line 1669
    .line 1670
    move-object v2, v1

    .line 1671
    move-object/from16 v1, p1

    .line 1672
    .line 1673
    and-int v0, v3, v16

    .line 1674
    .line 1675
    invoke-virtual {v7}, Lrg;->y()Lmq1;

    .line 1676
    .line 1677
    .line 1678
    move-result-object v3

    .line 1679
    int-to-long v4, v0

    .line 1680
    invoke-static {v1, v4, v5, v3}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1681
    .line 1682
    .line 1683
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1684
    .line 1685
    .line 1686
    goto/16 :goto_14

    .line 1687
    .line 1688
    :pswitch_3b
    move-object/from16 v18, v2

    .line 1689
    .line 1690
    move-object/from16 v17, v5

    .line 1691
    .line 1692
    move-object v2, v1

    .line 1693
    move-object/from16 v1, p1

    .line 1694
    .line 1695
    invoke-virtual {v2, v6, v1}, Lur1;->F(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1696
    .line 1697
    .line 1698
    move-result-object v0

    .line 1699
    check-cast v0, Lr23;

    .line 1700
    .line 1701
    invoke-virtual {v2, v6}, Lur1;->C(I)Les1;

    .line 1702
    .line 1703
    .line 1704
    move-result-object v3

    .line 1705
    const/4 v14, 0x2

    .line 1706
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 1707
    .line 1708
    .line 1709
    invoke-virtual {v7, v0, v3, v8}, Lrg;->s(Ljava/lang/Object;Les1;Ltq1;)V

    .line 1710
    .line 1711
    .line 1712
    invoke-virtual {v2, v6, v1, v0}, Lur1;->G(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1713
    .line 1714
    .line 1715
    goto/16 :goto_14

    .line 1716
    .line 1717
    :pswitch_3c
    move-object/from16 v18, v2

    .line 1718
    .line 1719
    move-object/from16 v17, v5

    .line 1720
    .line 1721
    move-object v2, v1

    .line 1722
    move-object/from16 v1, p1

    .line 1723
    .line 1724
    invoke-virtual {v2, v3, v7, v1}, Lur1;->K(ILrg;Ljava/lang/Object;)V

    .line 1725
    .line 1726
    .line 1727
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1728
    .line 1729
    .line 1730
    goto/16 :goto_14

    .line 1731
    .line 1732
    :pswitch_3d
    move-object/from16 v18, v2

    .line 1733
    .line 1734
    move-object/from16 v17, v5

    .line 1735
    .line 1736
    move-object v2, v1

    .line 1737
    move-object/from16 v1, p1

    .line 1738
    .line 1739
    and-int v0, v3, v16

    .line 1740
    .line 1741
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1742
    .line 1743
    .line 1744
    invoke-virtual {v9}, Lpq1;->v()Z

    .line 1745
    .line 1746
    .line 1747
    move-result v3

    .line 1748
    int-to-long v4, v0

    .line 1749
    sget-object v0, Lns1;->c:Lso1;

    .line 1750
    .line 1751
    invoke-virtual {v0, v1, v4, v5, v3}, Lso1;->j(Ljava/lang/Object;JZ)V

    .line 1752
    .line 1753
    .line 1754
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1755
    .line 1756
    .line 1757
    goto/16 :goto_14

    .line 1758
    .line 1759
    :pswitch_3e
    move-object/from16 v18, v2

    .line 1760
    .line 1761
    move-object/from16 v17, v5

    .line 1762
    .line 1763
    move-object v2, v1

    .line 1764
    move-object/from16 v1, p1

    .line 1765
    .line 1766
    and-int v0, v3, v16

    .line 1767
    .line 1768
    const/4 v4, 0x5

    .line 1769
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 1770
    .line 1771
    .line 1772
    invoke-virtual {v9}, Lpq1;->u()I

    .line 1773
    .line 1774
    .line 1775
    move-result v3

    .line 1776
    int-to-long v4, v0

    .line 1777
    invoke-static {v3, v4, v5, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1778
    .line 1779
    .line 1780
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1781
    .line 1782
    .line 1783
    goto/16 :goto_14

    .line 1784
    .line 1785
    :pswitch_3f
    move-object/from16 v18, v2

    .line 1786
    .line 1787
    move-object/from16 v17, v5

    .line 1788
    .line 1789
    move-object v2, v1

    .line 1790
    move-object/from16 v1, p1

    .line 1791
    .line 1792
    and-int v0, v3, v16

    .line 1793
    .line 1794
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 1795
    .line 1796
    .line 1797
    invoke-virtual {v9}, Lpq1;->t()J

    .line 1798
    .line 1799
    .line 1800
    move-result-wide v3

    .line 1801
    int-to-long v14, v0

    .line 1802
    invoke-static {v1, v14, v15, v3, v4}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 1803
    .line 1804
    .line 1805
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1806
    .line 1807
    .line 1808
    goto/16 :goto_14

    .line 1809
    .line 1810
    :pswitch_40
    move-object/from16 v18, v2

    .line 1811
    .line 1812
    move-object/from16 v17, v5

    .line 1813
    .line 1814
    move-object v2, v1

    .line 1815
    move-object/from16 v1, p1

    .line 1816
    .line 1817
    and-int v0, v3, v16

    .line 1818
    .line 1819
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1820
    .line 1821
    .line 1822
    invoke-virtual {v9}, Lpq1;->s()I

    .line 1823
    .line 1824
    .line 1825
    move-result v3

    .line 1826
    int-to-long v4, v0

    .line 1827
    invoke-static {v3, v4, v5, v1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 1828
    .line 1829
    .line 1830
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1831
    .line 1832
    .line 1833
    goto/16 :goto_14

    .line 1834
    .line 1835
    :pswitch_41
    move-object/from16 v18, v2

    .line 1836
    .line 1837
    move-object/from16 v17, v5

    .line 1838
    .line 1839
    move-object v2, v1

    .line 1840
    move-object/from16 v1, p1

    .line 1841
    .line 1842
    and-int v0, v3, v16

    .line 1843
    .line 1844
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1845
    .line 1846
    .line 1847
    invoke-virtual {v9}, Lpq1;->q()J

    .line 1848
    .line 1849
    .line 1850
    move-result-wide v3

    .line 1851
    int-to-long v14, v0

    .line 1852
    invoke-static {v1, v14, v15, v3, v4}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 1853
    .line 1854
    .line 1855
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1856
    .line 1857
    .line 1858
    goto/16 :goto_14

    .line 1859
    .line 1860
    :pswitch_42
    move-object/from16 v18, v2

    .line 1861
    .line 1862
    move-object/from16 v17, v5

    .line 1863
    .line 1864
    move-object v2, v1

    .line 1865
    move-object/from16 v1, p1

    .line 1866
    .line 1867
    and-int v0, v3, v16

    .line 1868
    .line 1869
    invoke-virtual {v7, v13}, Lrg;->r(I)V

    .line 1870
    .line 1871
    .line 1872
    invoke-virtual {v9}, Lpq1;->r()J

    .line 1873
    .line 1874
    .line 1875
    move-result-wide v3

    .line 1876
    int-to-long v14, v0

    .line 1877
    invoke-static {v1, v14, v15, v3, v4}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 1878
    .line 1879
    .line 1880
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V

    .line 1881
    .line 1882
    .line 1883
    goto/16 :goto_14

    .line 1884
    .line 1885
    :pswitch_43
    move-object/from16 v18, v2

    .line 1886
    .line 1887
    move-object/from16 v17, v5

    .line 1888
    .line 1889
    move-object v2, v1

    .line 1890
    move-object/from16 v1, p1

    .line 1891
    .line 1892
    and-int v0, v3, v16

    .line 1893
    .line 1894
    const/4 v4, 0x5

    .line 1895
    invoke-virtual {v7, v4}, Lrg;->r(I)V

    .line 1896
    .line 1897
    .line 1898
    invoke-virtual {v9}, Lpq1;->p()F

    .line 1899
    .line 1900
    .line 1901
    move-result v3

    .line 1902
    int-to-long v4, v0

    .line 1903
    sget-object v0, Lns1;->c:Lso1;

    .line 1904
    .line 1905
    invoke-virtual {v0, v1, v4, v5, v3}, Lso1;->l(Ljava/lang/Object;JF)V

    .line 1906
    .line 1907
    .line 1908
    invoke-virtual {v2, v6, v1}, Lur1;->s(ILjava/lang/Object;)V
    :try_end_e
    .catch Lkr1; {:try_start_e .. :try_end_e} :catch_7
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 1909
    .line 1910
    .line 1911
    goto/16 :goto_14

    .line 1912
    .line 1913
    :pswitch_44
    move-object/from16 v18, v2

    .line 1914
    .line 1915
    move-object/from16 v17, v5

    .line 1916
    .line 1917
    move-object v2, v1

    .line 1918
    move-object/from16 v1, p1

    .line 1919
    .line 1920
    and-int v0, v3, v16

    .line 1921
    .line 1922
    :try_start_f
    invoke-virtual {v7, v14}, Lrg;->r(I)V

    .line 1923
    .line 1924
    .line 1925
    invoke-virtual {v9}, Lpq1;->o()D

    .line 1926
    .line 1927
    .line 1928
    move-result-wide v4

    .line 1929
    int-to-long v14, v0

    .line 1930
    sget-object v0, Lns1;->c:Lso1;
    :try_end_f
    .catch Lkr1; {:try_start_f .. :try_end_f} :catch_7
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 1931
    .line 1932
    move-wide/from16 v19, v14

    .line 1933
    .line 1934
    move-object v15, v2

    .line 1935
    move-wide/from16 v2, v19

    .line 1936
    .line 1937
    :try_start_10
    invoke-virtual/range {v0 .. v5}, Lso1;->n(Ljava/lang/Object;JD)V

    .line 1938
    .line 1939
    .line 1940
    invoke-virtual {v15, v6, v1}, Lur1;->s(ILjava/lang/Object;)V
    :try_end_10
    .catch Lkr1; {:try_start_10 .. :try_end_10} :catch_8
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 1941
    .line 1942
    .line 1943
    :goto_17
    move-object v1, v15

    .line 1944
    move-object/from16 v5, v17

    .line 1945
    .line 1946
    move-object/from16 v2, v18

    .line 1947
    .line 1948
    goto/16 :goto_0

    .line 1949
    .line 1950
    :catchall_9
    move-exception v0

    .line 1951
    move-object v15, v2

    .line 1952
    goto/16 :goto_d

    .line 1953
    .line 1954
    :catchall_a
    move-exception v0

    .line 1955
    move-object v15, v1

    .line 1956
    move-object/from16 v18, v2

    .line 1957
    .line 1958
    move-object/from16 v17, v5

    .line 1959
    .line 1960
    move-object/from16 v1, p1

    .line 1961
    .line 1962
    goto :goto_1c

    .line 1963
    :catch_8
    :goto_18
    move-object/from16 v2, v18

    .line 1964
    .line 1965
    :goto_19
    if-nez v2, :cond_13

    .line 1966
    .line 1967
    :try_start_11
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1968
    .line 1969
    .line 1970
    invoke-static {v1}, Ly62;->j(Ljava/lang/Object;)Ljs1;

    .line 1971
    .line 1972
    .line 1973
    move-result-object v0

    .line 1974
    move-object v2, v0

    .line 1975
    :cond_13
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1976
    .line 1977
    .line 1978
    invoke-static {v13, v7, v2}, Ly62;->k(ILrg;Ljava/lang/Object;)Z

    .line 1979
    .line 1980
    .line 1981
    move-result v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    .line 1982
    if-nez v0, :cond_16

    .line 1983
    .line 1984
    move-object v4, v2

    .line 1985
    :goto_1a
    if-ge v12, v11, :cond_7

    .line 1986
    .line 1987
    aget v3, v10, v12

    .line 1988
    .line 1989
    move-object/from16 v6, p1

    .line 1990
    .line 1991
    move-object v2, v1

    .line 1992
    move-object v1, v15

    .line 1993
    move-object/from16 v5, v17

    .line 1994
    .line 1995
    invoke-virtual/range {v1 .. v6}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1996
    .line 1997
    .line 1998
    move-result-object v4

    .line 1999
    add-int/lit8 v12, v12, 0x1

    .line 2000
    .line 2001
    move-object/from16 v15, p0

    .line 2002
    .line 2003
    move-object/from16 v1, p1

    .line 2004
    .line 2005
    goto :goto_1a

    .line 2006
    :cond_14
    :goto_1b
    if-eqz v4, :cond_15

    .line 2007
    .line 2008
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2009
    .line 2010
    .line 2011
    check-cast v4, Ljs1;

    .line 2012
    .line 2013
    move-object/from16 v0, p1

    .line 2014
    .line 2015
    check-cast v0, Lcr1;

    .line 2016
    .line 2017
    iput-object v4, v0, Lcr1;->zzc:Ljs1;

    .line 2018
    .line 2019
    :cond_15
    return-void

    .line 2020
    :cond_16
    move-object/from16 v1, p0

    .line 2021
    .line 2022
    goto/16 :goto_9

    .line 2023
    .line 2024
    :catchall_b
    move-exception v0

    .line 2025
    goto/16 :goto_a

    .line 2026
    .line 2027
    :goto_1c
    move-object/from16 v2, v18

    .line 2028
    .line 2029
    :goto_1d
    move-object v4, v2

    .line 2030
    :goto_1e
    if-ge v12, v11, :cond_17

    .line 2031
    .line 2032
    aget v3, v10, v12

    .line 2033
    .line 2034
    move-object/from16 v6, p1

    .line 2035
    .line 2036
    move-object/from16 v1, p0

    .line 2037
    .line 2038
    move-object/from16 v2, p1

    .line 2039
    .line 2040
    invoke-virtual/range {v1 .. v6}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2041
    .line 2042
    .line 2043
    move-result-object v4

    .line 2044
    add-int/lit8 v12, v12, 0x1

    .line 2045
    .line 2046
    goto :goto_1e

    .line 2047
    :cond_17
    if-eqz v4, :cond_18

    .line 2048
    .line 2049
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2050
    .line 2051
    .line 2052
    check-cast v4, Ljs1;

    .line 2053
    .line 2054
    move-object/from16 v1, p1

    .line 2055
    .line 2056
    check-cast v1, Lcr1;

    .line 2057
    .line 2058
    iput-object v4, v1, Lcr1;->zzc:Ljs1;

    .line 2059
    .line 2060
    :cond_18
    throw v0

    .line 2061
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 10

    .line 1
    invoke-static {p1}, Lur1;->m(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    :goto_0
    iget-object v1, p0, Lur1;->a:[I

    .line 9
    .line 10
    array-length v2, v1

    .line 11
    if-ge v0, v2, :cond_4

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Lur1;->j(I)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    const v3, 0xfffff

    .line 18
    .line 19
    .line 20
    and-int/2addr v3, v2

    .line 21
    invoke-static {v2}, Lur1;->k(I)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    aget v1, v1, v0

    .line 26
    .line 27
    int-to-long v6, v3

    .line 28
    packed-switch v2, :pswitch_data_0

    .line 29
    .line 30
    .line 31
    :cond_0
    :goto_1
    move-object v5, p1

    .line 32
    goto/16 :goto_3

    .line 33
    .line 34
    :pswitch_0
    invoke-virtual {p0, v0, p1, p2}, Lur1;->B(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    goto :goto_1

    .line 38
    :pswitch_1
    invoke-virtual {p0, v1, v0, p2}, Lur1;->t(IILjava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_0

    .line 43
    .line 44
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-static {p1, v6, v7, v2}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v1, v0, p1}, Lur1;->u(IILjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :pswitch_2
    invoke-virtual {p0, v0, p1, p2}, Lur1;->B(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto :goto_1

    .line 59
    :pswitch_3
    invoke-virtual {p0, v1, v0, p2}, Lur1;->t(IILjava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    if-eqz v2, :cond_0

    .line 64
    .line 65
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-static {p1, v6, v7, v2}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v1, v0, p1}, Lur1;->u(IILjava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    goto :goto_1

    .line 76
    :pswitch_4
    sget-object v1, Lfs1;->a:Ly62;

    .line 77
    .line 78
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-static {v1, v2}, Llg0;->j(Ljava/lang/Object;Ljava/lang/Object;)Lqr1;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-static {p1, v6, v7, v1}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :pswitch_5
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Lhr1;

    .line 99
    .line 100
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    check-cast v2, Lhr1;

    .line 105
    .line 106
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 111
    .line 112
    .line 113
    move-result v4

    .line 114
    if-lez v3, :cond_2

    .line 115
    .line 116
    if-lez v4, :cond_2

    .line 117
    .line 118
    move-object v5, v1

    .line 119
    check-cast v5, Ls23;

    .line 120
    .line 121
    iget-boolean v5, v5, Ls23;->c:Z

    .line 122
    .line 123
    if-nez v5, :cond_1

    .line 124
    .line 125
    add-int/2addr v4, v3

    .line 126
    invoke-interface {v1, v4}, Lhr1;->t(I)Lhr1;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 131
    .line 132
    .line 133
    :cond_2
    if-gtz v3, :cond_3

    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_3
    move-object v2, v1

    .line 137
    :goto_2
    invoke-static {p1, v6, v7, v2}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    goto :goto_1

    .line 141
    :pswitch_6
    invoke-virtual {p0, v0, p1, p2}, Lur1;->A(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    goto :goto_1

    .line 145
    :pswitch_7
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v1

    .line 149
    if-eqz v1, :cond_0

    .line 150
    .line 151
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 152
    .line 153
    .line 154
    move-result-wide v1

    .line 155
    invoke-static {p1, v6, v7, v1, v2}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    goto/16 :goto_1

    .line 162
    .line 163
    :pswitch_8
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v1

    .line 167
    if-eqz v1, :cond_0

    .line 168
    .line 169
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 170
    .line 171
    .line 172
    move-result v1

    .line 173
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    goto/16 :goto_1

    .line 180
    .line 181
    :pswitch_9
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    if-eqz v1, :cond_0

    .line 186
    .line 187
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 188
    .line 189
    .line 190
    move-result-wide v1

    .line 191
    invoke-static {p1, v6, v7, v1, v2}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    goto/16 :goto_1

    .line 198
    .line 199
    :pswitch_a
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v1

    .line 203
    if-eqz v1, :cond_0

    .line 204
    .line 205
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    goto/16 :goto_1

    .line 216
    .line 217
    :pswitch_b
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v1

    .line 221
    if-eqz v1, :cond_0

    .line 222
    .line 223
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 224
    .line 225
    .line 226
    move-result v1

    .line 227
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    goto/16 :goto_1

    .line 234
    .line 235
    :pswitch_c
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-result v1

    .line 239
    if-eqz v1, :cond_0

    .line 240
    .line 241
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 242
    .line 243
    .line 244
    move-result v1

    .line 245
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 249
    .line 250
    .line 251
    goto/16 :goto_1

    .line 252
    .line 253
    :pswitch_d
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    move-result v1

    .line 257
    if-eqz v1, :cond_0

    .line 258
    .line 259
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v1

    .line 263
    invoke-static {p1, v6, v7, v1}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 267
    .line 268
    .line 269
    goto/16 :goto_1

    .line 270
    .line 271
    :pswitch_e
    invoke-virtual {p0, v0, p1, p2}, Lur1;->A(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    goto/16 :goto_1

    .line 275
    .line 276
    :pswitch_f
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v1

    .line 280
    if-eqz v1, :cond_0

    .line 281
    .line 282
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-static {p1, v6, v7, v1}, Lns1;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 287
    .line 288
    .line 289
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    goto/16 :goto_1

    .line 293
    .line 294
    :pswitch_10
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 295
    .line 296
    .line 297
    move-result v1

    .line 298
    if-eqz v1, :cond_0

    .line 299
    .line 300
    sget-object v1, Lns1;->c:Lso1;

    .line 301
    .line 302
    invoke-virtual {v1, v6, v7, p2}, Lso1;->i(JLjava/lang/Object;)Z

    .line 303
    .line 304
    .line 305
    move-result v2

    .line 306
    invoke-virtual {v1, p1, v6, v7, v2}, Lso1;->j(Ljava/lang/Object;JZ)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 310
    .line 311
    .line 312
    goto/16 :goto_1

    .line 313
    .line 314
    :pswitch_11
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 315
    .line 316
    .line 317
    move-result v1

    .line 318
    if-eqz v1, :cond_0

    .line 319
    .line 320
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 321
    .line 322
    .line 323
    move-result v1

    .line 324
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    goto/16 :goto_1

    .line 331
    .line 332
    :pswitch_12
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 333
    .line 334
    .line 335
    move-result v1

    .line 336
    if-eqz v1, :cond_0

    .line 337
    .line 338
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 339
    .line 340
    .line 341
    move-result-wide v1

    .line 342
    invoke-static {p1, v6, v7, v1, v2}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 343
    .line 344
    .line 345
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 346
    .line 347
    .line 348
    goto/16 :goto_1

    .line 349
    .line 350
    :pswitch_13
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    move-result v1

    .line 354
    if-eqz v1, :cond_0

    .line 355
    .line 356
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 357
    .line 358
    .line 359
    move-result v1

    .line 360
    invoke-static {v1, v6, v7, p1}, Lns1;->f(IJLjava/lang/Object;)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 364
    .line 365
    .line 366
    goto/16 :goto_1

    .line 367
    .line 368
    :pswitch_14
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v1

    .line 372
    if-eqz v1, :cond_0

    .line 373
    .line 374
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 375
    .line 376
    .line 377
    move-result-wide v1

    .line 378
    invoke-static {p1, v6, v7, v1, v2}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 382
    .line 383
    .line 384
    goto/16 :goto_1

    .line 385
    .line 386
    :pswitch_15
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 387
    .line 388
    .line 389
    move-result v1

    .line 390
    if-eqz v1, :cond_0

    .line 391
    .line 392
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 393
    .line 394
    .line 395
    move-result-wide v1

    .line 396
    invoke-static {p1, v6, v7, v1, v2}, Lns1;->h(Ljava/lang/Object;JJ)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 400
    .line 401
    .line 402
    goto/16 :goto_1

    .line 403
    .line 404
    :pswitch_16
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 405
    .line 406
    .line 407
    move-result v1

    .line 408
    if-eqz v1, :cond_0

    .line 409
    .line 410
    sget-object v1, Lns1;->c:Lso1;

    .line 411
    .line 412
    invoke-virtual {v1, v6, v7, p2}, Lso1;->k(JLjava/lang/Object;)F

    .line 413
    .line 414
    .line 415
    move-result v2

    .line 416
    invoke-virtual {v1, p1, v6, v7, v2}, Lso1;->l(Ljava/lang/Object;JF)V

    .line 417
    .line 418
    .line 419
    invoke-virtual {p0, v0, p1}, Lur1;->s(ILjava/lang/Object;)V

    .line 420
    .line 421
    .line 422
    goto/16 :goto_1

    .line 423
    .line 424
    :pswitch_17
    invoke-virtual {p0, v0, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 425
    .line 426
    .line 427
    move-result v1

    .line 428
    if-eqz v1, :cond_0

    .line 429
    .line 430
    sget-object v4, Lns1;->c:Lso1;

    .line 431
    .line 432
    invoke-virtual {v4, v6, v7, p2}, Lso1;->m(JLjava/lang/Object;)D

    .line 433
    .line 434
    .line 435
    move-result-wide v8

    .line 436
    move-object v5, p1

    .line 437
    invoke-virtual/range {v4 .. v9}, Lso1;->n(Ljava/lang/Object;JD)V

    .line 438
    .line 439
    .line 440
    invoke-virtual {p0, v0, v5}, Lur1;->s(ILjava/lang/Object;)V

    .line 441
    .line 442
    .line 443
    :goto_3
    add-int/lit8 v0, v0, 0x3

    .line 444
    .line 445
    move-object p1, v5

    .line 446
    goto/16 :goto_0

    .line 447
    .line 448
    :cond_4
    move-object v5, p1

    .line 449
    invoke-static {v5, p2}, Lfs1;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 450
    .line 451
    .line 452
    return-void

    .line 453
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Lcr1;Lcr1;)Z
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lur1;->a:[I

    .line 4
    .line 5
    array-length v3, v2

    .line 6
    const v4, 0xfffff

    .line 7
    .line 8
    .line 9
    if-ge v1, v3, :cond_3

    .line 10
    .line 11
    invoke-virtual {p0, v1}, Lur1;->j(I)I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    invoke-static {v3}, Lur1;->k(I)I

    .line 16
    .line 17
    .line 18
    move-result v5

    .line 19
    const/16 v6, 0x32

    .line 20
    .line 21
    if-le v5, v6, :cond_0

    .line 22
    .line 23
    const/16 v6, 0x45

    .line 24
    .line 25
    if-ge v5, v6, :cond_0

    .line 26
    .line 27
    goto/16 :goto_2

    .line 28
    .line 29
    :cond_0
    and-int/2addr v3, v4

    .line 30
    int-to-long v6, v3

    .line 31
    packed-switch v5, :pswitch_data_0

    .line 32
    .line 33
    .line 34
    goto/16 :goto_2

    .line 35
    .line 36
    :pswitch_0
    add-int/lit8 v3, v1, 0x2

    .line 37
    .line 38
    aget v2, v2, v3

    .line 39
    .line 40
    and-int/2addr v2, v4

    .line 41
    int-to-long v2, v2

    .line 42
    invoke-static {v2, v3, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    invoke-static {v2, v3, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-ne v4, v2, :cond_1

    .line 51
    .line 52
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    if-eqz v2, :cond_9

    .line 65
    .line 66
    goto/16 :goto_2

    .line 67
    .line 68
    :cond_1
    return v0

    .line 69
    :pswitch_1
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    goto :goto_1

    .line 82
    :pswitch_2
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    :goto_1
    if-nez v2, :cond_2

    .line 95
    .line 96
    goto/16 :goto_6

    .line 97
    .line 98
    :pswitch_3
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    if-eqz v2, :cond_9

    .line 103
    .line 104
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-eqz v2, :cond_9

    .line 117
    .line 118
    goto/16 :goto_2

    .line 119
    .line 120
    :pswitch_4
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    if-eqz v2, :cond_9

    .line 125
    .line 126
    invoke-static {v6, v7, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 127
    .line 128
    .line 129
    move-result-wide v2

    .line 130
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 131
    .line 132
    .line 133
    move-result-wide v4

    .line 134
    cmp-long v2, v2, v4

    .line 135
    .line 136
    if-nez v2, :cond_9

    .line 137
    .line 138
    goto/16 :goto_2

    .line 139
    .line 140
    :pswitch_5
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    if-eqz v2, :cond_9

    .line 145
    .line 146
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 147
    .line 148
    .line 149
    move-result v2

    .line 150
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 151
    .line 152
    .line 153
    move-result v3

    .line 154
    if-ne v2, v3, :cond_9

    .line 155
    .line 156
    goto/16 :goto_2

    .line 157
    .line 158
    :pswitch_6
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 159
    .line 160
    .line 161
    move-result v2

    .line 162
    if-eqz v2, :cond_9

    .line 163
    .line 164
    invoke-static {v6, v7, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 165
    .line 166
    .line 167
    move-result-wide v2

    .line 168
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 169
    .line 170
    .line 171
    move-result-wide v4

    .line 172
    cmp-long v2, v2, v4

    .line 173
    .line 174
    if-nez v2, :cond_9

    .line 175
    .line 176
    goto/16 :goto_2

    .line 177
    .line 178
    :pswitch_7
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 179
    .line 180
    .line 181
    move-result v2

    .line 182
    if-eqz v2, :cond_9

    .line 183
    .line 184
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 189
    .line 190
    .line 191
    move-result v3

    .line 192
    if-ne v2, v3, :cond_9

    .line 193
    .line 194
    goto/16 :goto_2

    .line 195
    .line 196
    :pswitch_8
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 197
    .line 198
    .line 199
    move-result v2

    .line 200
    if-eqz v2, :cond_9

    .line 201
    .line 202
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 203
    .line 204
    .line 205
    move-result v2

    .line 206
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 207
    .line 208
    .line 209
    move-result v3

    .line 210
    if-ne v2, v3, :cond_9

    .line 211
    .line 212
    goto/16 :goto_2

    .line 213
    .line 214
    :pswitch_9
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 215
    .line 216
    .line 217
    move-result v2

    .line 218
    if-eqz v2, :cond_9

    .line 219
    .line 220
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 221
    .line 222
    .line 223
    move-result v2

    .line 224
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 225
    .line 226
    .line 227
    move-result v3

    .line 228
    if-ne v2, v3, :cond_9

    .line 229
    .line 230
    goto/16 :goto_2

    .line 231
    .line 232
    :pswitch_a
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 233
    .line 234
    .line 235
    move-result v2

    .line 236
    if-eqz v2, :cond_9

    .line 237
    .line 238
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object v3

    .line 246
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v2

    .line 250
    if-eqz v2, :cond_9

    .line 251
    .line 252
    goto/16 :goto_2

    .line 253
    .line 254
    :pswitch_b
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 255
    .line 256
    .line 257
    move-result v2

    .line 258
    if-eqz v2, :cond_9

    .line 259
    .line 260
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v2

    .line 264
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v3

    .line 268
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v2

    .line 272
    if-eqz v2, :cond_9

    .line 273
    .line 274
    goto/16 :goto_2

    .line 275
    .line 276
    :pswitch_c
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 277
    .line 278
    .line 279
    move-result v2

    .line 280
    if-eqz v2, :cond_9

    .line 281
    .line 282
    invoke-static {v6, v7, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v2

    .line 286
    invoke-static {v6, v7, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v3

    .line 290
    invoke-static {v2, v3}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 291
    .line 292
    .line 293
    move-result v2

    .line 294
    if-eqz v2, :cond_9

    .line 295
    .line 296
    goto/16 :goto_2

    .line 297
    .line 298
    :pswitch_d
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 299
    .line 300
    .line 301
    move-result v2

    .line 302
    if-eqz v2, :cond_9

    .line 303
    .line 304
    sget-object v2, Lns1;->c:Lso1;

    .line 305
    .line 306
    invoke-virtual {v2, v6, v7, p1}, Lso1;->i(JLjava/lang/Object;)Z

    .line 307
    .line 308
    .line 309
    move-result v3

    .line 310
    invoke-virtual {v2, v6, v7, p2}, Lso1;->i(JLjava/lang/Object;)Z

    .line 311
    .line 312
    .line 313
    move-result v2

    .line 314
    if-ne v3, v2, :cond_9

    .line 315
    .line 316
    goto/16 :goto_2

    .line 317
    .line 318
    :pswitch_e
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 319
    .line 320
    .line 321
    move-result v2

    .line 322
    if-eqz v2, :cond_9

    .line 323
    .line 324
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 329
    .line 330
    .line 331
    move-result v3

    .line 332
    if-ne v2, v3, :cond_9

    .line 333
    .line 334
    goto/16 :goto_2

    .line 335
    .line 336
    :pswitch_f
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 337
    .line 338
    .line 339
    move-result v2

    .line 340
    if-eqz v2, :cond_9

    .line 341
    .line 342
    invoke-static {v6, v7, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 343
    .line 344
    .line 345
    move-result-wide v2

    .line 346
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 347
    .line 348
    .line 349
    move-result-wide v4

    .line 350
    cmp-long v2, v2, v4

    .line 351
    .line 352
    if-nez v2, :cond_9

    .line 353
    .line 354
    goto/16 :goto_2

    .line 355
    .line 356
    :pswitch_10
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 357
    .line 358
    .line 359
    move-result v2

    .line 360
    if-eqz v2, :cond_9

    .line 361
    .line 362
    invoke-static {v6, v7, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    invoke-static {v6, v7, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 367
    .line 368
    .line 369
    move-result v3

    .line 370
    if-ne v2, v3, :cond_9

    .line 371
    .line 372
    goto :goto_2

    .line 373
    :pswitch_11
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 374
    .line 375
    .line 376
    move-result v2

    .line 377
    if-eqz v2, :cond_9

    .line 378
    .line 379
    invoke-static {v6, v7, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 380
    .line 381
    .line 382
    move-result-wide v2

    .line 383
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 384
    .line 385
    .line 386
    move-result-wide v4

    .line 387
    cmp-long v2, v2, v4

    .line 388
    .line 389
    if-nez v2, :cond_9

    .line 390
    .line 391
    goto :goto_2

    .line 392
    :pswitch_12
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 393
    .line 394
    .line 395
    move-result v2

    .line 396
    if-eqz v2, :cond_9

    .line 397
    .line 398
    invoke-static {v6, v7, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 399
    .line 400
    .line 401
    move-result-wide v2

    .line 402
    invoke-static {v6, v7, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 403
    .line 404
    .line 405
    move-result-wide v4

    .line 406
    cmp-long v2, v2, v4

    .line 407
    .line 408
    if-nez v2, :cond_9

    .line 409
    .line 410
    goto :goto_2

    .line 411
    :pswitch_13
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 412
    .line 413
    .line 414
    move-result v2

    .line 415
    if-eqz v2, :cond_9

    .line 416
    .line 417
    sget-object v2, Lns1;->c:Lso1;

    .line 418
    .line 419
    invoke-virtual {v2, v6, v7, p1}, Lso1;->k(JLjava/lang/Object;)F

    .line 420
    .line 421
    .line 422
    move-result v3

    .line 423
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 424
    .line 425
    .line 426
    move-result v3

    .line 427
    invoke-virtual {v2, v6, v7, p2}, Lso1;->k(JLjava/lang/Object;)F

    .line 428
    .line 429
    .line 430
    move-result v2

    .line 431
    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 432
    .line 433
    .line 434
    move-result v2

    .line 435
    if-ne v3, v2, :cond_9

    .line 436
    .line 437
    goto :goto_2

    .line 438
    :pswitch_14
    invoke-virtual {p0, p1, p2, v1}, Lur1;->p(Lcr1;Lcr1;I)Z

    .line 439
    .line 440
    .line 441
    move-result v2

    .line 442
    if-eqz v2, :cond_9

    .line 443
    .line 444
    sget-object v2, Lns1;->c:Lso1;

    .line 445
    .line 446
    invoke-virtual {v2, v6, v7, p1}, Lso1;->m(JLjava/lang/Object;)D

    .line 447
    .line 448
    .line 449
    move-result-wide v3

    .line 450
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 451
    .line 452
    .line 453
    move-result-wide v3

    .line 454
    invoke-virtual {v2, v6, v7, p2}, Lso1;->m(JLjava/lang/Object;)D

    .line 455
    .line 456
    .line 457
    move-result-wide v5

    .line 458
    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 459
    .line 460
    .line 461
    move-result-wide v5

    .line 462
    cmp-long v2, v3, v5

    .line 463
    .line 464
    if-nez v2, :cond_9

    .line 465
    .line 466
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x3

    .line 467
    .line 468
    goto/16 :goto_0

    .line 469
    .line 470
    :cond_3
    iget v1, p0, Lur1;->i:I

    .line 471
    .line 472
    :goto_3
    iget-object v3, p0, Lur1;->g:[I

    .line 473
    .line 474
    array-length v5, v3

    .line 475
    const/4 v6, 0x1

    .line 476
    if-ge v1, v5, :cond_8

    .line 477
    .line 478
    aget v3, v3, v1

    .line 479
    .line 480
    add-int/lit8 v5, v3, 0x2

    .line 481
    .line 482
    aget v5, v2, v5

    .line 483
    .line 484
    and-int/2addr v5, v4

    .line 485
    int-to-long v7, v5

    .line 486
    invoke-static {v7, v8, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    invoke-static {v7, v8, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 491
    .line 492
    .line 493
    move-result v7

    .line 494
    if-ne v5, v7, :cond_4

    .line 495
    .line 496
    goto :goto_4

    .line 497
    :cond_4
    move v6, v0

    .line 498
    :goto_4
    if-nez v6, :cond_5

    .line 499
    .line 500
    goto :goto_6

    .line 501
    :cond_5
    invoke-virtual {p0, v0, v3, p1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 502
    .line 503
    .line 504
    move-result v5

    .line 505
    if-eqz v5, :cond_6

    .line 506
    .line 507
    goto :goto_5

    .line 508
    :cond_6
    invoke-virtual {p0, v3}, Lur1;->j(I)I

    .line 509
    .line 510
    .line 511
    move-result v3

    .line 512
    and-int/2addr v3, v4

    .line 513
    int-to-long v5, v3

    .line 514
    invoke-static {v5, v6, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    move-result-object v3

    .line 518
    invoke-static {v5, v6, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v5

    .line 522
    invoke-static {v3, v5}, Lfs1;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 523
    .line 524
    .line 525
    move-result v3

    .line 526
    if-nez v3, :cond_7

    .line 527
    .line 528
    goto :goto_6

    .line 529
    :cond_7
    :goto_5
    add-int/lit8 v1, v1, 0x1

    .line 530
    .line 531
    goto :goto_3

    .line 532
    :cond_8
    iget-object p0, p1, Lcr1;->zzc:Ljs1;

    .line 533
    .line 534
    iget-object p1, p2, Lcr1;->zzc:Ljs1;

    .line 535
    .line 536
    invoke-virtual {p0, p1}, Ljs1;->equals(Ljava/lang/Object;)Z

    .line 537
    .line 538
    .line 539
    move-result p0

    .line 540
    if-nez p0, :cond_a

    .line 541
    .line 542
    :cond_9
    :goto_6
    return v0

    .line 543
    :cond_a
    return v6

    .line 544
    nop

    .line 545
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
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

.method public final e(Lcr1;)I
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    iget-object v3, p0, Lur1;->a:[I

    .line 5
    .line 6
    array-length v3, v3

    .line 7
    const v4, 0xfffff

    .line 8
    .line 9
    .line 10
    if-ge v1, v3, :cond_4

    .line 11
    .line 12
    invoke-virtual {p0, v1}, Lur1;->j(I)I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    invoke-static {v3}, Lur1;->k(I)I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    const/16 v6, 0x32

    .line 21
    .line 22
    if-le v5, v6, :cond_0

    .line 23
    .line 24
    const/16 v6, 0x45

    .line 25
    .line 26
    if-lt v5, v6, :cond_3

    .line 27
    .line 28
    :cond_0
    and-int/2addr v3, v4

    .line 29
    int-to-long v3, v3

    .line 30
    const/16 v6, 0x25

    .line 31
    .line 32
    const/16 v7, 0x20

    .line 33
    .line 34
    packed-switch v5, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    goto/16 :goto_5

    .line 38
    .line 39
    :pswitch_0
    mul-int/lit8 v2, v2, 0x35

    .line 40
    .line 41
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :goto_1
    add-int/2addr v2, v3

    .line 50
    goto/16 :goto_5

    .line 51
    .line 52
    :pswitch_1
    mul-int/lit8 v2, v2, 0x35

    .line 53
    .line 54
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    goto :goto_1

    .line 63
    :pswitch_2
    mul-int/lit8 v2, v2, 0x35

    .line 64
    .line 65
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    if-eqz v3, :cond_1

    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    :cond_1
    :goto_2
    add-int/2addr v2, v6

    .line 76
    goto/16 :goto_5

    .line 77
    .line 78
    :pswitch_3
    mul-int/lit8 v2, v2, 0x35

    .line 79
    .line 80
    invoke-static {v3, v4, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 81
    .line 82
    .line 83
    move-result-wide v3

    .line 84
    sget-object v5, Lir1;->a:[B

    .line 85
    .line 86
    :goto_3
    ushr-long v5, v3, v7

    .line 87
    .line 88
    xor-long/2addr v3, v5

    .line 89
    long-to-int v3, v3

    .line 90
    :goto_4
    add-int/2addr v2, v3

    .line 91
    goto/16 :goto_5

    .line 92
    .line 93
    :pswitch_4
    mul-int/lit8 v2, v2, 0x35

    .line 94
    .line 95
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 96
    .line 97
    .line 98
    move-result v3

    .line 99
    goto :goto_1

    .line 100
    :pswitch_5
    mul-int/lit8 v2, v2, 0x35

    .line 101
    .line 102
    invoke-static {v3, v4, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 103
    .line 104
    .line 105
    move-result-wide v3

    .line 106
    sget-object v5, Lir1;->a:[B

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :pswitch_6
    mul-int/lit8 v2, v2, 0x35

    .line 110
    .line 111
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    goto :goto_1

    .line 116
    :pswitch_7
    mul-int/lit8 v2, v2, 0x35

    .line 117
    .line 118
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 119
    .line 120
    .line 121
    move-result v3

    .line 122
    goto :goto_1

    .line 123
    :pswitch_8
    mul-int/lit8 v2, v2, 0x35

    .line 124
    .line 125
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 126
    .line 127
    .line 128
    move-result v3

    .line 129
    goto :goto_1

    .line 130
    :pswitch_9
    mul-int/lit8 v2, v2, 0x35

    .line 131
    .line 132
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 137
    .line 138
    .line 139
    move-result v3

    .line 140
    goto :goto_1

    .line 141
    :pswitch_a
    mul-int/lit8 v2, v2, 0x35

    .line 142
    .line 143
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    if-eqz v3, :cond_1

    .line 148
    .line 149
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 150
    .line 151
    .line 152
    move-result v6

    .line 153
    goto :goto_2

    .line 154
    :pswitch_b
    mul-int/lit8 v2, v2, 0x35

    .line 155
    .line 156
    invoke-static {v3, v4, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    check-cast v3, Ljava/lang/String;

    .line 161
    .line 162
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 163
    .line 164
    .line 165
    move-result v3

    .line 166
    goto :goto_1

    .line 167
    :pswitch_c
    mul-int/lit8 v2, v2, 0x35

    .line 168
    .line 169
    sget-object v5, Lns1;->c:Lso1;

    .line 170
    .line 171
    invoke-virtual {v5, v3, v4, p1}, Lso1;->i(JLjava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    move-result v3

    .line 175
    sget-object v4, Lir1;->a:[B

    .line 176
    .line 177
    if-eqz v3, :cond_2

    .line 178
    .line 179
    const/16 v3, 0x4cf

    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_2
    const/16 v3, 0x4d5

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :pswitch_d
    mul-int/lit8 v2, v2, 0x35

    .line 186
    .line 187
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    goto/16 :goto_1

    .line 192
    .line 193
    :pswitch_e
    mul-int/lit8 v2, v2, 0x35

    .line 194
    .line 195
    invoke-static {v3, v4, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 196
    .line 197
    .line 198
    move-result-wide v3

    .line 199
    sget-object v5, Lir1;->a:[B

    .line 200
    .line 201
    goto :goto_3

    .line 202
    :pswitch_f
    mul-int/lit8 v2, v2, 0x35

    .line 203
    .line 204
    invoke-static {v3, v4, p1}, Lns1;->e(JLjava/lang/Object;)I

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    goto/16 :goto_1

    .line 209
    .line 210
    :pswitch_10
    mul-int/lit8 v2, v2, 0x35

    .line 211
    .line 212
    invoke-static {v3, v4, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 213
    .line 214
    .line 215
    move-result-wide v3

    .line 216
    sget-object v5, Lir1;->a:[B

    .line 217
    .line 218
    goto/16 :goto_3

    .line 219
    .line 220
    :pswitch_11
    mul-int/lit8 v2, v2, 0x35

    .line 221
    .line 222
    invoke-static {v3, v4, p1}, Lns1;->g(JLjava/lang/Object;)J

    .line 223
    .line 224
    .line 225
    move-result-wide v3

    .line 226
    sget-object v5, Lir1;->a:[B

    .line 227
    .line 228
    goto/16 :goto_3

    .line 229
    .line 230
    :pswitch_12
    mul-int/lit8 v2, v2, 0x35

    .line 231
    .line 232
    sget-object v5, Lns1;->c:Lso1;

    .line 233
    .line 234
    invoke-virtual {v5, v3, v4, p1}, Lso1;->k(JLjava/lang/Object;)F

    .line 235
    .line 236
    .line 237
    move-result v3

    .line 238
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 239
    .line 240
    .line 241
    move-result v3

    .line 242
    goto/16 :goto_1

    .line 243
    .line 244
    :pswitch_13
    mul-int/lit8 v2, v2, 0x35

    .line 245
    .line 246
    sget-object v5, Lns1;->c:Lso1;

    .line 247
    .line 248
    invoke-virtual {v5, v3, v4, p1}, Lso1;->m(JLjava/lang/Object;)D

    .line 249
    .line 250
    .line 251
    move-result-wide v3

    .line 252
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 253
    .line 254
    .line 255
    move-result-wide v3

    .line 256
    sget-object v5, Lir1;->a:[B

    .line 257
    .line 258
    goto/16 :goto_3

    .line 259
    .line 260
    :cond_3
    :goto_5
    add-int/lit8 v1, v1, 0x3

    .line 261
    .line 262
    goto/16 :goto_0

    .line 263
    .line 264
    :cond_4
    iget v1, p0, Lur1;->i:I

    .line 265
    .line 266
    :goto_6
    iget-object v3, p0, Lur1;->g:[I

    .line 267
    .line 268
    array-length v5, v3

    .line 269
    if-ge v1, v5, :cond_6

    .line 270
    .line 271
    aget v3, v3, v1

    .line 272
    .line 273
    invoke-virtual {p0, v0, v3, p1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 274
    .line 275
    .line 276
    move-result v5

    .line 277
    if-nez v5, :cond_5

    .line 278
    .line 279
    mul-int/lit8 v2, v2, 0x35

    .line 280
    .line 281
    invoke-virtual {p0, v3}, Lur1;->j(I)I

    .line 282
    .line 283
    .line 284
    move-result v3

    .line 285
    and-int/2addr v3, v4

    .line 286
    int-to-long v5, v3

    .line 287
    invoke-static {v5, v6, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 292
    .line 293
    .line 294
    move-result v3

    .line 295
    add-int/2addr v3, v2

    .line 296
    move v2, v3

    .line 297
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 298
    .line 299
    goto :goto_6

    .line 300
    :cond_6
    mul-int/lit8 v2, v2, 0x35

    .line 301
    .line 302
    iget-object p0, p1, Lcr1;->zzc:Ljs1;

    .line 303
    .line 304
    invoke-virtual {p0}, Ljs1;->hashCode()I

    .line 305
    .line 306
    .line 307
    move-result p0

    .line 308
    add-int/2addr p0, v2

    .line 309
    return p0

    .line 310
    nop

    .line 311
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Lr23;)I
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    sget-object v6, Lur1;->l:Lsun/misc/Unsafe;

    .line 6
    .line 7
    const v8, 0xfffff

    .line 8
    .line 9
    .line 10
    move v3, v8

    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v4, 0x0

    .line 13
    const/4 v9, 0x0

    .line 14
    :goto_0
    iget-object v5, v0, Lur1;->a:[I

    .line 15
    .line 16
    array-length v10, v5

    .line 17
    if-ge v2, v10, :cond_24

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Lur1;->j(I)I

    .line 20
    .line 21
    .line 22
    move-result v10

    .line 23
    invoke-static {v10}, Lur1;->k(I)I

    .line 24
    .line 25
    .line 26
    move-result v11

    .line 27
    aget v12, v5, v2

    .line 28
    .line 29
    add-int/lit8 v13, v2, 0x2

    .line 30
    .line 31
    aget v5, v5, v13

    .line 32
    .line 33
    and-int v13, v5, v8

    .line 34
    .line 35
    const/16 v14, 0x11

    .line 36
    .line 37
    const/4 v15, 0x1

    .line 38
    if-gt v11, v14, :cond_2

    .line 39
    .line 40
    if-eq v13, v3, :cond_1

    .line 41
    .line 42
    if-ne v13, v8, :cond_0

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    int-to-long v3, v13

    .line 47
    invoke-virtual {v6, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    move v4, v3

    .line 52
    :goto_1
    move v3, v13

    .line 53
    :cond_1
    ushr-int/lit8 v5, v5, 0x14

    .line 54
    .line 55
    shl-int v5, v15, v5

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_2
    const/4 v5, 0x0

    .line 59
    :goto_2
    and-int/2addr v10, v8

    .line 60
    sget-object v13, Lyq1;->j:Lyq1;

    .line 61
    .line 62
    iget v13, v13, Lyq1;->c:I

    .line 63
    .line 64
    if-lt v11, v13, :cond_3

    .line 65
    .line 66
    sget-object v13, Lyq1;->k:Lyq1;

    .line 67
    .line 68
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    :cond_3
    int-to-long v13, v10

    .line 72
    const/16 v10, 0x3f

    .line 73
    .line 74
    const/16 v16, 0x0

    .line 75
    .line 76
    const/4 v7, 0x4

    .line 77
    const/16 v8, 0x8

    .line 78
    .line 79
    packed-switch v11, :pswitch_data_0

    .line 80
    .line 81
    .line 82
    goto/16 :goto_2b

    .line 83
    .line 84
    :pswitch_0
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v5

    .line 88
    if-eqz v5, :cond_23

    .line 89
    .line 90
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    check-cast v5, Lr23;

    .line 95
    .line 96
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 97
    .line 98
    .line 99
    move-result-object v7

    .line 100
    sget-object v8, Lfs1;->a:Ly62;

    .line 101
    .line 102
    shl-int/lit8 v8, v12, 0x3

    .line 103
    .line 104
    invoke-static {v8}, Lsq1;->a(I)I

    .line 105
    .line 106
    .line 107
    move-result v8

    .line 108
    add-int/2addr v8, v8

    .line 109
    invoke-virtual {v5, v7}, Lr23;->b(Les1;)I

    .line 110
    .line 111
    .line 112
    move-result v5

    .line 113
    :goto_3
    add-int/2addr v5, v8

    .line 114
    :goto_4
    add-int/2addr v9, v5

    .line 115
    goto/16 :goto_2b

    .line 116
    .line 117
    :pswitch_1
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result v5

    .line 121
    if-eqz v5, :cond_23

    .line 122
    .line 123
    shl-int/lit8 v5, v12, 0x3

    .line 124
    .line 125
    invoke-static {v13, v14, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 126
    .line 127
    .line 128
    move-result-wide v7

    .line 129
    add-long v11, v7, v7

    .line 130
    .line 131
    shr-long/2addr v7, v10

    .line 132
    invoke-static {v5}, Lsq1;->a(I)I

    .line 133
    .line 134
    .line 135
    move-result v5

    .line 136
    xor-long/2addr v7, v11

    .line 137
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 138
    .line 139
    .line 140
    move-result v7

    .line 141
    :goto_5
    add-int/2addr v7, v5

    .line 142
    add-int/2addr v9, v7

    .line 143
    goto/16 :goto_2b

    .line 144
    .line 145
    :pswitch_2
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v5

    .line 149
    if-eqz v5, :cond_23

    .line 150
    .line 151
    shl-int/lit8 v5, v12, 0x3

    .line 152
    .line 153
    invoke-static {v13, v14, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 154
    .line 155
    .line 156
    move-result v7

    .line 157
    add-int v8, v7, v7

    .line 158
    .line 159
    shr-int/lit8 v7, v7, 0x1f

    .line 160
    .line 161
    invoke-static {v5}, Lsq1;->a(I)I

    .line 162
    .line 163
    .line 164
    move-result v5

    .line 165
    xor-int/2addr v7, v8

    .line 166
    :goto_6
    invoke-static {v7, v5, v9}, Lj01;->t(III)I

    .line 167
    .line 168
    .line 169
    move-result v9

    .line 170
    goto/16 :goto_2b

    .line 171
    .line 172
    :pswitch_3
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    if-eqz v5, :cond_23

    .line 177
    .line 178
    :goto_7
    shl-int/lit8 v5, v12, 0x3

    .line 179
    .line 180
    invoke-static {v5, v8, v9}, Lj01;->t(III)I

    .line 181
    .line 182
    .line 183
    move-result v9

    .line 184
    goto/16 :goto_2b

    .line 185
    .line 186
    :pswitch_4
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v5

    .line 190
    if-eqz v5, :cond_23

    .line 191
    .line 192
    :goto_8
    shl-int/lit8 v5, v12, 0x3

    .line 193
    .line 194
    invoke-static {v5, v7, v9}, Lj01;->t(III)I

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    goto/16 :goto_2b

    .line 199
    .line 200
    :pswitch_5
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v5

    .line 204
    if-eqz v5, :cond_23

    .line 205
    .line 206
    shl-int/lit8 v5, v12, 0x3

    .line 207
    .line 208
    invoke-static {v13, v14, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 209
    .line 210
    .line 211
    move-result v7

    .line 212
    int-to-long v7, v7

    .line 213
    invoke-static {v5}, Lsq1;->a(I)I

    .line 214
    .line 215
    .line 216
    move-result v5

    .line 217
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 218
    .line 219
    .line 220
    move-result v7

    .line 221
    goto :goto_5

    .line 222
    :pswitch_6
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    move-result v5

    .line 226
    if-eqz v5, :cond_23

    .line 227
    .line 228
    shl-int/lit8 v5, v12, 0x3

    .line 229
    .line 230
    invoke-static {v13, v14, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 231
    .line 232
    .line 233
    move-result v7

    .line 234
    invoke-static {v5}, Lsq1;->a(I)I

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    goto :goto_6

    .line 239
    :pswitch_7
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    if-eqz v5, :cond_23

    .line 244
    .line 245
    shl-int/lit8 v5, v12, 0x3

    .line 246
    .line 247
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v7

    .line 251
    check-cast v7, Lmq1;

    .line 252
    .line 253
    invoke-static {v5}, Lsq1;->a(I)I

    .line 254
    .line 255
    .line 256
    move-result v5

    .line 257
    invoke-virtual {v7}, Lmq1;->b()I

    .line 258
    .line 259
    .line 260
    move-result v7

    .line 261
    :goto_9
    invoke-static {v7, v7, v5, v9}, Lj01;->u(IIII)I

    .line 262
    .line 263
    .line 264
    move-result v9

    .line 265
    goto/16 :goto_2b

    .line 266
    .line 267
    :pswitch_8
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    move-result v5

    .line 271
    if-eqz v5, :cond_23

    .line 272
    .line 273
    shl-int/lit8 v5, v12, 0x3

    .line 274
    .line 275
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v7

    .line 279
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 280
    .line 281
    .line 282
    move-result-object v8

    .line 283
    sget-object v10, Lfs1;->a:Ly62;

    .line 284
    .line 285
    check-cast v7, Lr23;

    .line 286
    .line 287
    invoke-static {v5}, Lsq1;->a(I)I

    .line 288
    .line 289
    .line 290
    move-result v5

    .line 291
    invoke-virtual {v7, v8}, Lr23;->b(Les1;)I

    .line 292
    .line 293
    .line 294
    move-result v7

    .line 295
    goto :goto_9

    .line 296
    :pswitch_9
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v5

    .line 300
    if-eqz v5, :cond_23

    .line 301
    .line 302
    shl-int/lit8 v5, v12, 0x3

    .line 303
    .line 304
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    move-result-object v7

    .line 308
    instance-of v8, v7, Lmq1;

    .line 309
    .line 310
    if-eqz v8, :cond_4

    .line 311
    .line 312
    check-cast v7, Lmq1;

    .line 313
    .line 314
    invoke-static {v5}, Lsq1;->a(I)I

    .line 315
    .line 316
    .line 317
    move-result v5

    .line 318
    invoke-virtual {v7}, Lmq1;->b()I

    .line 319
    .line 320
    .line 321
    move-result v7

    .line 322
    goto :goto_9

    .line 323
    :cond_4
    check-cast v7, Ljava/lang/String;

    .line 324
    .line 325
    invoke-static {v5}, Lsq1;->a(I)I

    .line 326
    .line 327
    .line 328
    move-result v5

    .line 329
    invoke-static {v7}, Lss1;->b(Ljava/lang/String;)I

    .line 330
    .line 331
    .line 332
    move-result v7

    .line 333
    goto :goto_9

    .line 334
    :pswitch_a
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 335
    .line 336
    .line 337
    move-result v5

    .line 338
    if-eqz v5, :cond_23

    .line 339
    .line 340
    shl-int/lit8 v5, v12, 0x3

    .line 341
    .line 342
    invoke-static {v5, v15, v9}, Lj01;->t(III)I

    .line 343
    .line 344
    .line 345
    move-result v9

    .line 346
    goto/16 :goto_2b

    .line 347
    .line 348
    :pswitch_b
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 349
    .line 350
    .line 351
    move-result v5

    .line 352
    if-eqz v5, :cond_23

    .line 353
    .line 354
    goto/16 :goto_8

    .line 355
    .line 356
    :pswitch_c
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 357
    .line 358
    .line 359
    move-result v5

    .line 360
    if-eqz v5, :cond_23

    .line 361
    .line 362
    goto/16 :goto_7

    .line 363
    .line 364
    :pswitch_d
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 365
    .line 366
    .line 367
    move-result v5

    .line 368
    if-eqz v5, :cond_23

    .line 369
    .line 370
    shl-int/lit8 v5, v12, 0x3

    .line 371
    .line 372
    invoke-static {v13, v14, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 373
    .line 374
    .line 375
    move-result v7

    .line 376
    int-to-long v7, v7

    .line 377
    invoke-static {v5}, Lsq1;->a(I)I

    .line 378
    .line 379
    .line 380
    move-result v5

    .line 381
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 382
    .line 383
    .line 384
    move-result v7

    .line 385
    goto/16 :goto_5

    .line 386
    .line 387
    :pswitch_e
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result v5

    .line 391
    if-eqz v5, :cond_23

    .line 392
    .line 393
    shl-int/lit8 v5, v12, 0x3

    .line 394
    .line 395
    invoke-static {v13, v14, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 396
    .line 397
    .line 398
    move-result-wide v7

    .line 399
    invoke-static {v5}, Lsq1;->a(I)I

    .line 400
    .line 401
    .line 402
    move-result v5

    .line 403
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 404
    .line 405
    .line 406
    move-result v7

    .line 407
    goto/16 :goto_5

    .line 408
    .line 409
    :pswitch_f
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 410
    .line 411
    .line 412
    move-result v5

    .line 413
    if-eqz v5, :cond_23

    .line 414
    .line 415
    shl-int/lit8 v5, v12, 0x3

    .line 416
    .line 417
    invoke-static {v13, v14, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 418
    .line 419
    .line 420
    move-result-wide v7

    .line 421
    invoke-static {v5}, Lsq1;->a(I)I

    .line 422
    .line 423
    .line 424
    move-result v5

    .line 425
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 426
    .line 427
    .line 428
    move-result v7

    .line 429
    goto/16 :goto_5

    .line 430
    .line 431
    :pswitch_10
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 432
    .line 433
    .line 434
    move-result v5

    .line 435
    if-eqz v5, :cond_23

    .line 436
    .line 437
    goto/16 :goto_8

    .line 438
    .line 439
    :pswitch_11
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 440
    .line 441
    .line 442
    move-result v5

    .line 443
    if-eqz v5, :cond_23

    .line 444
    .line 445
    goto/16 :goto_7

    .line 446
    .line 447
    :pswitch_12
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 448
    .line 449
    .line 450
    move-result-object v5

    .line 451
    invoke-virtual {v0, v2}, Lur1;->D(I)Ljava/lang/Object;

    .line 452
    .line 453
    .line 454
    move-result-object v11

    .line 455
    check-cast v5, Lqr1;

    .line 456
    .line 457
    check-cast v11, Lpr1;

    .line 458
    .line 459
    invoke-virtual {v5}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 460
    .line 461
    .line 462
    move-result v13

    .line 463
    if-eqz v13, :cond_6

    .line 464
    .line 465
    move/from16 v13, v16

    .line 466
    .line 467
    :cond_5
    move/from16 v22, v3

    .line 468
    .line 469
    move/from16 v25, v4

    .line 470
    .line 471
    goto/16 :goto_14

    .line 472
    .line 473
    :cond_6
    invoke-virtual {v5}, Lqr1;->entrySet()Ljava/util/Set;

    .line 474
    .line 475
    .line 476
    move-result-object v5

    .line 477
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 478
    .line 479
    .line 480
    move-result-object v5

    .line 481
    move/from16 v13, v16

    .line 482
    .line 483
    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 484
    .line 485
    .line 486
    move-result v14

    .line 487
    if-eqz v14, :cond_5

    .line 488
    .line 489
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 490
    .line 491
    .line 492
    move-result-object v14

    .line 493
    check-cast v14, Ljava/util/Map$Entry;

    .line 494
    .line 495
    move/from16 v17, v10

    .line 496
    .line 497
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 498
    .line 499
    .line 500
    move-result-object v10

    .line 501
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    move-result-object v14

    .line 505
    move/from16 v18, v15

    .line 506
    .line 507
    iget-object v15, v11, Lpr1;->a:Lv6;

    .line 508
    .line 509
    shl-int/lit8 v19, v12, 0x3

    .line 510
    .line 511
    move/from16 v20, v7

    .line 512
    .line 513
    invoke-static/range {v19 .. v19}, Lsq1;->a(I)I

    .line 514
    .line 515
    .line 516
    move-result v7

    .line 517
    move/from16 v19, v8

    .line 518
    .line 519
    iget-object v8, v15, Lv6;->j:Ljava/lang/Object;

    .line 520
    .line 521
    check-cast v8, Lts1;

    .line 522
    .line 523
    iget-object v15, v15, Lv6;->k:Ljava/lang/Object;

    .line 524
    .line 525
    check-cast v15, Lts1;

    .line 526
    .line 527
    sget v21, Lxq1;->c:I

    .line 528
    .line 529
    invoke-static/range {v19 .. v19}, Lsq1;->a(I)I

    .line 530
    .line 531
    .line 532
    move-result v21

    .line 533
    move/from16 v22, v3

    .line 534
    .line 535
    sget-object v3, Lts1;->l:Lts1;

    .line 536
    .line 537
    if-ne v8, v3, :cond_7

    .line 538
    .line 539
    add-int v21, v21, v21

    .line 540
    .line 541
    :cond_7
    sget-object v23, Lus1;->c:Lus1;

    .line 542
    .line 543
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 544
    .line 545
    .line 546
    move-result v8

    .line 547
    const/16 v23, 0x0

    .line 548
    .line 549
    const-string v24, "There is no way to get here, but the compiler thinks otherwise."

    .line 550
    .line 551
    packed-switch v8, :pswitch_data_1

    .line 552
    .line 553
    .line 554
    invoke-static/range {v24 .. v24}, Loy;->h(Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    return v16

    .line 558
    :pswitch_13
    check-cast v10, Ljava/lang/Long;

    .line 559
    .line 560
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    .line 561
    .line 562
    .line 563
    move-result-wide v25

    .line 564
    add-long v27, v25, v25

    .line 565
    .line 566
    shr-long v25, v25, v17

    .line 567
    .line 568
    xor-long v25, v27, v25

    .line 569
    .line 570
    invoke-static/range {v25 .. v26}, Lsq1;->b(J)I

    .line 571
    .line 572
    .line 573
    move-result v8

    .line 574
    :goto_b
    move/from16 v25, v4

    .line 575
    .line 576
    move-object/from16 v26, v5

    .line 577
    .line 578
    move v4, v8

    .line 579
    goto/16 :goto_f

    .line 580
    .line 581
    :pswitch_14
    check-cast v10, Ljava/lang/Integer;

    .line 582
    .line 583
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 584
    .line 585
    .line 586
    move-result v8

    .line 587
    add-int v10, v8, v8

    .line 588
    .line 589
    shr-int/lit8 v8, v8, 0x1f

    .line 590
    .line 591
    xor-int/2addr v8, v10

    .line 592
    invoke-static {v8}, Lsq1;->a(I)I

    .line 593
    .line 594
    .line 595
    move-result v8

    .line 596
    goto :goto_b

    .line 597
    :pswitch_15
    check-cast v10, Ljava/lang/Long;

    .line 598
    .line 599
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 600
    .line 601
    .line 602
    move/from16 v25, v4

    .line 603
    .line 604
    move-object/from16 v26, v5

    .line 605
    .line 606
    :goto_c
    move/from16 v4, v19

    .line 607
    .line 608
    goto/16 :goto_f

    .line 609
    .line 610
    :pswitch_16
    check-cast v10, Ljava/lang/Integer;

    .line 611
    .line 612
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 613
    .line 614
    .line 615
    move/from16 v25, v4

    .line 616
    .line 617
    move-object/from16 v26, v5

    .line 618
    .line 619
    :goto_d
    move/from16 v4, v20

    .line 620
    .line 621
    goto/16 :goto_f

    .line 622
    .line 623
    :pswitch_17
    instance-of v8, v10, Lq23;

    .line 624
    .line 625
    if-eqz v8, :cond_8

    .line 626
    .line 627
    check-cast v10, Lq23;

    .line 628
    .line 629
    iget v8, v10, Lq23;->c:I

    .line 630
    .line 631
    move/from16 v25, v4

    .line 632
    .line 633
    move-object/from16 v26, v5

    .line 634
    .line 635
    int-to-long v4, v8

    .line 636
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 637
    .line 638
    .line 639
    move-result v4

    .line 640
    goto/16 :goto_f

    .line 641
    .line 642
    :cond_8
    move/from16 v25, v4

    .line 643
    .line 644
    move-object/from16 v26, v5

    .line 645
    .line 646
    check-cast v10, Ljava/lang/Integer;

    .line 647
    .line 648
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 649
    .line 650
    .line 651
    move-result v4

    .line 652
    int-to-long v4, v4

    .line 653
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 654
    .line 655
    .line 656
    move-result v4

    .line 657
    goto/16 :goto_f

    .line 658
    .line 659
    :pswitch_18
    move/from16 v25, v4

    .line 660
    .line 661
    move-object/from16 v26, v5

    .line 662
    .line 663
    check-cast v10, Ljava/lang/Integer;

    .line 664
    .line 665
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 666
    .line 667
    .line 668
    move-result v4

    .line 669
    invoke-static {v4}, Lsq1;->a(I)I

    .line 670
    .line 671
    .line 672
    move-result v4

    .line 673
    goto/16 :goto_f

    .line 674
    .line 675
    :pswitch_19
    move/from16 v25, v4

    .line 676
    .line 677
    move-object/from16 v26, v5

    .line 678
    .line 679
    instance-of v4, v10, Lmq1;

    .line 680
    .line 681
    if-eqz v4, :cond_9

    .line 682
    .line 683
    check-cast v10, Lmq1;

    .line 684
    .line 685
    invoke-virtual {v10}, Lmq1;->b()I

    .line 686
    .line 687
    .line 688
    move-result v4

    .line 689
    invoke-static {v4}, Lsq1;->a(I)I

    .line 690
    .line 691
    .line 692
    move-result v5

    .line 693
    :goto_e
    add-int/2addr v4, v5

    .line 694
    goto/16 :goto_f

    .line 695
    .line 696
    :cond_9
    check-cast v10, [B

    .line 697
    .line 698
    array-length v4, v10

    .line 699
    invoke-static {v4}, Lsq1;->a(I)I

    .line 700
    .line 701
    .line 702
    move-result v5

    .line 703
    goto :goto_e

    .line 704
    :pswitch_1a
    move/from16 v25, v4

    .line 705
    .line 706
    move-object/from16 v26, v5

    .line 707
    .line 708
    instance-of v4, v10, Ljr1;

    .line 709
    .line 710
    if-nez v4, :cond_a

    .line 711
    .line 712
    check-cast v10, Lr23;

    .line 713
    .line 714
    check-cast v10, Lcr1;

    .line 715
    .line 716
    invoke-virtual {v10}, Lcr1;->g()I

    .line 717
    .line 718
    .line 719
    move-result v4

    .line 720
    invoke-static {v4}, Lsq1;->a(I)I

    .line 721
    .line 722
    .line 723
    move-result v5

    .line 724
    goto :goto_e

    .line 725
    :cond_a
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 726
    .line 727
    .line 728
    throw v23

    .line 729
    :pswitch_1b
    move/from16 v25, v4

    .line 730
    .line 731
    move-object/from16 v26, v5

    .line 732
    .line 733
    check-cast v10, Lr23;

    .line 734
    .line 735
    check-cast v10, Lcr1;

    .line 736
    .line 737
    invoke-virtual {v10}, Lcr1;->g()I

    .line 738
    .line 739
    .line 740
    move-result v4

    .line 741
    goto/16 :goto_f

    .line 742
    .line 743
    :pswitch_1c
    move/from16 v25, v4

    .line 744
    .line 745
    move-object/from16 v26, v5

    .line 746
    .line 747
    instance-of v4, v10, Lmq1;

    .line 748
    .line 749
    if-eqz v4, :cond_b

    .line 750
    .line 751
    check-cast v10, Lmq1;

    .line 752
    .line 753
    invoke-virtual {v10}, Lmq1;->b()I

    .line 754
    .line 755
    .line 756
    move-result v4

    .line 757
    invoke-static {v4}, Lsq1;->a(I)I

    .line 758
    .line 759
    .line 760
    move-result v5

    .line 761
    goto :goto_e

    .line 762
    :cond_b
    check-cast v10, Ljava/lang/String;

    .line 763
    .line 764
    invoke-static {v10}, Lss1;->b(Ljava/lang/String;)I

    .line 765
    .line 766
    .line 767
    move-result v4

    .line 768
    invoke-static {v4}, Lsq1;->a(I)I

    .line 769
    .line 770
    .line 771
    move-result v5

    .line 772
    goto :goto_e

    .line 773
    :pswitch_1d
    move/from16 v25, v4

    .line 774
    .line 775
    move-object/from16 v26, v5

    .line 776
    .line 777
    check-cast v10, Ljava/lang/Boolean;

    .line 778
    .line 779
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 780
    .line 781
    .line 782
    move/from16 v4, v18

    .line 783
    .line 784
    goto :goto_f

    .line 785
    :pswitch_1e
    move/from16 v25, v4

    .line 786
    .line 787
    move-object/from16 v26, v5

    .line 788
    .line 789
    check-cast v10, Ljava/lang/Integer;

    .line 790
    .line 791
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 792
    .line 793
    .line 794
    goto/16 :goto_d

    .line 795
    .line 796
    :pswitch_1f
    move/from16 v25, v4

    .line 797
    .line 798
    move-object/from16 v26, v5

    .line 799
    .line 800
    check-cast v10, Ljava/lang/Long;

    .line 801
    .line 802
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 803
    .line 804
    .line 805
    goto/16 :goto_c

    .line 806
    .line 807
    :pswitch_20
    move/from16 v25, v4

    .line 808
    .line 809
    move-object/from16 v26, v5

    .line 810
    .line 811
    check-cast v10, Ljava/lang/Integer;

    .line 812
    .line 813
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 814
    .line 815
    .line 816
    move-result v4

    .line 817
    int-to-long v4, v4

    .line 818
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 819
    .line 820
    .line 821
    move-result v4

    .line 822
    goto :goto_f

    .line 823
    :pswitch_21
    move/from16 v25, v4

    .line 824
    .line 825
    move-object/from16 v26, v5

    .line 826
    .line 827
    check-cast v10, Ljava/lang/Long;

    .line 828
    .line 829
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    .line 830
    .line 831
    .line 832
    move-result-wide v4

    .line 833
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 834
    .line 835
    .line 836
    move-result v4

    .line 837
    goto :goto_f

    .line 838
    :pswitch_22
    move/from16 v25, v4

    .line 839
    .line 840
    move-object/from16 v26, v5

    .line 841
    .line 842
    check-cast v10, Ljava/lang/Long;

    .line 843
    .line 844
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    .line 845
    .line 846
    .line 847
    move-result-wide v4

    .line 848
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 849
    .line 850
    .line 851
    move-result v4

    .line 852
    goto :goto_f

    .line 853
    :pswitch_23
    move/from16 v25, v4

    .line 854
    .line 855
    move-object/from16 v26, v5

    .line 856
    .line 857
    check-cast v10, Ljava/lang/Float;

    .line 858
    .line 859
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 860
    .line 861
    .line 862
    goto/16 :goto_d

    .line 863
    .line 864
    :pswitch_24
    move/from16 v25, v4

    .line 865
    .line 866
    move-object/from16 v26, v5

    .line 867
    .line 868
    check-cast v10, Ljava/lang/Double;

    .line 869
    .line 870
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 871
    .line 872
    .line 873
    goto/16 :goto_c

    .line 874
    .line 875
    :goto_f
    add-int v4, v4, v21

    .line 876
    .line 877
    const/16 v5, 0x10

    .line 878
    .line 879
    invoke-static {v5}, Lsq1;->a(I)I

    .line 880
    .line 881
    .line 882
    move-result v5

    .line 883
    if-ne v15, v3, :cond_c

    .line 884
    .line 885
    add-int/2addr v5, v5

    .line 886
    :cond_c
    invoke-virtual {v15}, Ljava/lang/Enum;->ordinal()I

    .line 887
    .line 888
    .line 889
    move-result v3

    .line 890
    packed-switch v3, :pswitch_data_2

    .line 891
    .line 892
    .line 893
    invoke-static/range {v24 .. v24}, Loy;->h(Ljava/lang/String;)V

    .line 894
    .line 895
    .line 896
    return v16

    .line 897
    :pswitch_25
    check-cast v14, Ljava/lang/Long;

    .line 898
    .line 899
    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    .line 900
    .line 901
    .line 902
    move-result-wide v14

    .line 903
    add-long v23, v14, v14

    .line 904
    .line 905
    shr-long v14, v14, v17

    .line 906
    .line 907
    xor-long v14, v23, v14

    .line 908
    .line 909
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 910
    .line 911
    .line 912
    move-result v3

    .line 913
    goto/16 :goto_13

    .line 914
    .line 915
    :pswitch_26
    check-cast v14, Ljava/lang/Integer;

    .line 916
    .line 917
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 918
    .line 919
    .line 920
    move-result v3

    .line 921
    add-int v8, v3, v3

    .line 922
    .line 923
    shr-int/lit8 v3, v3, 0x1f

    .line 924
    .line 925
    xor-int/2addr v3, v8

    .line 926
    invoke-static {v3}, Lsq1;->a(I)I

    .line 927
    .line 928
    .line 929
    move-result v3

    .line 930
    goto/16 :goto_13

    .line 931
    .line 932
    :pswitch_27
    check-cast v14, Ljava/lang/Long;

    .line 933
    .line 934
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 935
    .line 936
    .line 937
    :goto_10
    move/from16 v3, v19

    .line 938
    .line 939
    goto/16 :goto_13

    .line 940
    .line 941
    :pswitch_28
    check-cast v14, Ljava/lang/Integer;

    .line 942
    .line 943
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 944
    .line 945
    .line 946
    :goto_11
    move/from16 v3, v20

    .line 947
    .line 948
    goto/16 :goto_13

    .line 949
    .line 950
    :pswitch_29
    instance-of v3, v14, Lq23;

    .line 951
    .line 952
    if-eqz v3, :cond_d

    .line 953
    .line 954
    check-cast v14, Lq23;

    .line 955
    .line 956
    iget v3, v14, Lq23;->c:I

    .line 957
    .line 958
    int-to-long v14, v3

    .line 959
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 960
    .line 961
    .line 962
    move-result v3

    .line 963
    goto/16 :goto_13

    .line 964
    .line 965
    :cond_d
    check-cast v14, Ljava/lang/Integer;

    .line 966
    .line 967
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 968
    .line 969
    .line 970
    move-result v3

    .line 971
    int-to-long v14, v3

    .line 972
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 973
    .line 974
    .line 975
    move-result v3

    .line 976
    goto/16 :goto_13

    .line 977
    .line 978
    :pswitch_2a
    check-cast v14, Ljava/lang/Integer;

    .line 979
    .line 980
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 981
    .line 982
    .line 983
    move-result v3

    .line 984
    invoke-static {v3}, Lsq1;->a(I)I

    .line 985
    .line 986
    .line 987
    move-result v3

    .line 988
    goto/16 :goto_13

    .line 989
    .line 990
    :pswitch_2b
    instance-of v3, v14, Lmq1;

    .line 991
    .line 992
    if-eqz v3, :cond_e

    .line 993
    .line 994
    check-cast v14, Lmq1;

    .line 995
    .line 996
    invoke-virtual {v14}, Lmq1;->b()I

    .line 997
    .line 998
    .line 999
    move-result v3

    .line 1000
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1001
    .line 1002
    .line 1003
    move-result v8

    .line 1004
    :goto_12
    add-int/2addr v3, v8

    .line 1005
    goto/16 :goto_13

    .line 1006
    .line 1007
    :cond_e
    check-cast v14, [B

    .line 1008
    .line 1009
    array-length v3, v14

    .line 1010
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1011
    .line 1012
    .line 1013
    move-result v8

    .line 1014
    goto :goto_12

    .line 1015
    :pswitch_2c
    instance-of v3, v14, Ljr1;

    .line 1016
    .line 1017
    if-nez v3, :cond_f

    .line 1018
    .line 1019
    check-cast v14, Lr23;

    .line 1020
    .line 1021
    check-cast v14, Lcr1;

    .line 1022
    .line 1023
    invoke-virtual {v14}, Lcr1;->g()I

    .line 1024
    .line 1025
    .line 1026
    move-result v3

    .line 1027
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1028
    .line 1029
    .line 1030
    move-result v8

    .line 1031
    goto :goto_12

    .line 1032
    :cond_f
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1033
    .line 1034
    .line 1035
    throw v23

    .line 1036
    :pswitch_2d
    check-cast v14, Lr23;

    .line 1037
    .line 1038
    check-cast v14, Lcr1;

    .line 1039
    .line 1040
    invoke-virtual {v14}, Lcr1;->g()I

    .line 1041
    .line 1042
    .line 1043
    move-result v3

    .line 1044
    goto :goto_13

    .line 1045
    :pswitch_2e
    instance-of v3, v14, Lmq1;

    .line 1046
    .line 1047
    if-eqz v3, :cond_10

    .line 1048
    .line 1049
    check-cast v14, Lmq1;

    .line 1050
    .line 1051
    invoke-virtual {v14}, Lmq1;->b()I

    .line 1052
    .line 1053
    .line 1054
    move-result v3

    .line 1055
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1056
    .line 1057
    .line 1058
    move-result v8

    .line 1059
    goto :goto_12

    .line 1060
    :cond_10
    check-cast v14, Ljava/lang/String;

    .line 1061
    .line 1062
    invoke-static {v14}, Lss1;->b(Ljava/lang/String;)I

    .line 1063
    .line 1064
    .line 1065
    move-result v3

    .line 1066
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1067
    .line 1068
    .line 1069
    move-result v8

    .line 1070
    goto :goto_12

    .line 1071
    :pswitch_2f
    check-cast v14, Ljava/lang/Boolean;

    .line 1072
    .line 1073
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1074
    .line 1075
    .line 1076
    move/from16 v3, v18

    .line 1077
    .line 1078
    goto :goto_13

    .line 1079
    :pswitch_30
    check-cast v14, Ljava/lang/Integer;

    .line 1080
    .line 1081
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1082
    .line 1083
    .line 1084
    goto/16 :goto_11

    .line 1085
    .line 1086
    :pswitch_31
    check-cast v14, Ljava/lang/Long;

    .line 1087
    .line 1088
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1089
    .line 1090
    .line 1091
    goto/16 :goto_10

    .line 1092
    .line 1093
    :pswitch_32
    check-cast v14, Ljava/lang/Integer;

    .line 1094
    .line 1095
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 1096
    .line 1097
    .line 1098
    move-result v3

    .line 1099
    int-to-long v14, v3

    .line 1100
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 1101
    .line 1102
    .line 1103
    move-result v3

    .line 1104
    goto :goto_13

    .line 1105
    :pswitch_33
    check-cast v14, Ljava/lang/Long;

    .line 1106
    .line 1107
    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    .line 1108
    .line 1109
    .line 1110
    move-result-wide v14

    .line 1111
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 1112
    .line 1113
    .line 1114
    move-result v3

    .line 1115
    goto :goto_13

    .line 1116
    :pswitch_34
    check-cast v14, Ljava/lang/Long;

    .line 1117
    .line 1118
    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    .line 1119
    .line 1120
    .line 1121
    move-result-wide v14

    .line 1122
    invoke-static {v14, v15}, Lsq1;->b(J)I

    .line 1123
    .line 1124
    .line 1125
    move-result v3

    .line 1126
    goto :goto_13

    .line 1127
    :pswitch_35
    check-cast v14, Ljava/lang/Float;

    .line 1128
    .line 1129
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1130
    .line 1131
    .line 1132
    goto/16 :goto_11

    .line 1133
    .line 1134
    :pswitch_36
    check-cast v14, Ljava/lang/Double;

    .line 1135
    .line 1136
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1137
    .line 1138
    .line 1139
    goto/16 :goto_10

    .line 1140
    .line 1141
    :goto_13
    add-int/2addr v3, v5

    .line 1142
    add-int/2addr v3, v4

    .line 1143
    invoke-static {v3, v3, v7, v13}, Lj01;->u(IIII)I

    .line 1144
    .line 1145
    .line 1146
    move-result v13

    .line 1147
    move/from16 v10, v17

    .line 1148
    .line 1149
    move/from16 v15, v18

    .line 1150
    .line 1151
    move/from16 v8, v19

    .line 1152
    .line 1153
    move/from16 v7, v20

    .line 1154
    .line 1155
    move/from16 v3, v22

    .line 1156
    .line 1157
    move/from16 v4, v25

    .line 1158
    .line 1159
    move-object/from16 v5, v26

    .line 1160
    .line 1161
    goto/16 :goto_a

    .line 1162
    .line 1163
    :goto_14
    add-int/2addr v9, v13

    .line 1164
    :cond_11
    :goto_15
    move/from16 v3, v22

    .line 1165
    .line 1166
    move/from16 v4, v25

    .line 1167
    .line 1168
    goto/16 :goto_2b

    .line 1169
    .line 1170
    :pswitch_37
    move/from16 v22, v3

    .line 1171
    .line 1172
    move/from16 v25, v4

    .line 1173
    .line 1174
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1175
    .line 1176
    .line 1177
    move-result-object v3

    .line 1178
    check-cast v3, Ljava/util/List;

    .line 1179
    .line 1180
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 1181
    .line 1182
    .line 1183
    move-result-object v4

    .line 1184
    sget-object v5, Lfs1;->a:Ly62;

    .line 1185
    .line 1186
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1187
    .line 1188
    .line 1189
    move-result v5

    .line 1190
    if-nez v5, :cond_12

    .line 1191
    .line 1192
    move/from16 v8, v16

    .line 1193
    .line 1194
    goto :goto_17

    .line 1195
    :cond_12
    move/from16 v7, v16

    .line 1196
    .line 1197
    move v8, v7

    .line 1198
    :goto_16
    if-ge v7, v5, :cond_13

    .line 1199
    .line 1200
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v10

    .line 1204
    check-cast v10, Lr23;

    .line 1205
    .line 1206
    shl-int/lit8 v11, v12, 0x3

    .line 1207
    .line 1208
    invoke-static {v11}, Lsq1;->a(I)I

    .line 1209
    .line 1210
    .line 1211
    move-result v11

    .line 1212
    add-int/2addr v11, v11

    .line 1213
    invoke-virtual {v10, v4}, Lr23;->b(Les1;)I

    .line 1214
    .line 1215
    .line 1216
    move-result v10

    .line 1217
    add-int/2addr v10, v11

    .line 1218
    add-int/2addr v8, v10

    .line 1219
    add-int/lit8 v7, v7, 0x1

    .line 1220
    .line 1221
    goto :goto_16

    .line 1222
    :cond_13
    :goto_17
    add-int/2addr v9, v8

    .line 1223
    goto :goto_15

    .line 1224
    :pswitch_38
    move/from16 v22, v3

    .line 1225
    .line 1226
    move/from16 v25, v4

    .line 1227
    .line 1228
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1229
    .line 1230
    .line 1231
    move-result-object v3

    .line 1232
    check-cast v3, Ljava/util/List;

    .line 1233
    .line 1234
    invoke-static {v3}, Lfs1;->t(Ljava/util/List;)I

    .line 1235
    .line 1236
    .line 1237
    move-result v3

    .line 1238
    if-lez v3, :cond_11

    .line 1239
    .line 1240
    shl-int/lit8 v4, v12, 0x3

    .line 1241
    .line 1242
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1243
    .line 1244
    .line 1245
    move-result v4

    .line 1246
    :goto_18
    invoke-static {v3, v4, v3, v9}, Lj01;->u(IIII)I

    .line 1247
    .line 1248
    .line 1249
    move-result v9

    .line 1250
    goto :goto_15

    .line 1251
    :pswitch_39
    move/from16 v22, v3

    .line 1252
    .line 1253
    move/from16 v25, v4

    .line 1254
    .line 1255
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1256
    .line 1257
    .line 1258
    move-result-object v3

    .line 1259
    check-cast v3, Ljava/util/List;

    .line 1260
    .line 1261
    invoke-static {v3}, Lfs1;->x(Ljava/util/List;)I

    .line 1262
    .line 1263
    .line 1264
    move-result v3

    .line 1265
    if-lez v3, :cond_11

    .line 1266
    .line 1267
    shl-int/lit8 v4, v12, 0x3

    .line 1268
    .line 1269
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1270
    .line 1271
    .line 1272
    move-result v4

    .line 1273
    goto :goto_18

    .line 1274
    :pswitch_3a
    move/from16 v22, v3

    .line 1275
    .line 1276
    move/from16 v25, v4

    .line 1277
    .line 1278
    move/from16 v19, v8

    .line 1279
    .line 1280
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v3

    .line 1284
    check-cast v3, Ljava/util/List;

    .line 1285
    .line 1286
    sget-object v4, Lfs1;->a:Ly62;

    .line 1287
    .line 1288
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1289
    .line 1290
    .line 1291
    move-result v3

    .line 1292
    mul-int/lit8 v3, v3, 0x8

    .line 1293
    .line 1294
    if-lez v3, :cond_11

    .line 1295
    .line 1296
    shl-int/lit8 v4, v12, 0x3

    .line 1297
    .line 1298
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1299
    .line 1300
    .line 1301
    move-result v4

    .line 1302
    goto :goto_18

    .line 1303
    :pswitch_3b
    move/from16 v22, v3

    .line 1304
    .line 1305
    move/from16 v25, v4

    .line 1306
    .line 1307
    move/from16 v20, v7

    .line 1308
    .line 1309
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1310
    .line 1311
    .line 1312
    move-result-object v3

    .line 1313
    check-cast v3, Ljava/util/List;

    .line 1314
    .line 1315
    sget-object v4, Lfs1;->a:Ly62;

    .line 1316
    .line 1317
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1318
    .line 1319
    .line 1320
    move-result v3

    .line 1321
    mul-int/lit8 v3, v3, 0x4

    .line 1322
    .line 1323
    if-lez v3, :cond_11

    .line 1324
    .line 1325
    shl-int/lit8 v4, v12, 0x3

    .line 1326
    .line 1327
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1328
    .line 1329
    .line 1330
    move-result v4

    .line 1331
    goto :goto_18

    .line 1332
    :pswitch_3c
    move/from16 v22, v3

    .line 1333
    .line 1334
    move/from16 v25, v4

    .line 1335
    .line 1336
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1337
    .line 1338
    .line 1339
    move-result-object v3

    .line 1340
    check-cast v3, Ljava/util/List;

    .line 1341
    .line 1342
    invoke-static {v3}, Lfs1;->u(Ljava/util/List;)I

    .line 1343
    .line 1344
    .line 1345
    move-result v3

    .line 1346
    if-lez v3, :cond_11

    .line 1347
    .line 1348
    shl-int/lit8 v4, v12, 0x3

    .line 1349
    .line 1350
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1351
    .line 1352
    .line 1353
    move-result v4

    .line 1354
    goto :goto_18

    .line 1355
    :pswitch_3d
    move/from16 v22, v3

    .line 1356
    .line 1357
    move/from16 v25, v4

    .line 1358
    .line 1359
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1360
    .line 1361
    .line 1362
    move-result-object v3

    .line 1363
    check-cast v3, Ljava/util/List;

    .line 1364
    .line 1365
    invoke-static {v3}, Lfs1;->w(Ljava/util/List;)I

    .line 1366
    .line 1367
    .line 1368
    move-result v3

    .line 1369
    if-lez v3, :cond_11

    .line 1370
    .line 1371
    shl-int/lit8 v4, v12, 0x3

    .line 1372
    .line 1373
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1374
    .line 1375
    .line 1376
    move-result v4

    .line 1377
    goto/16 :goto_18

    .line 1378
    .line 1379
    :pswitch_3e
    move/from16 v22, v3

    .line 1380
    .line 1381
    move/from16 v25, v4

    .line 1382
    .line 1383
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v3

    .line 1387
    check-cast v3, Ljava/util/List;

    .line 1388
    .line 1389
    sget-object v4, Lfs1;->a:Ly62;

    .line 1390
    .line 1391
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1392
    .line 1393
    .line 1394
    move-result v3

    .line 1395
    if-lez v3, :cond_11

    .line 1396
    .line 1397
    shl-int/lit8 v4, v12, 0x3

    .line 1398
    .line 1399
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1400
    .line 1401
    .line 1402
    move-result v4

    .line 1403
    goto/16 :goto_18

    .line 1404
    .line 1405
    :pswitch_3f
    move/from16 v22, v3

    .line 1406
    .line 1407
    move/from16 v25, v4

    .line 1408
    .line 1409
    move/from16 v20, v7

    .line 1410
    .line 1411
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1412
    .line 1413
    .line 1414
    move-result-object v3

    .line 1415
    check-cast v3, Ljava/util/List;

    .line 1416
    .line 1417
    sget-object v4, Lfs1;->a:Ly62;

    .line 1418
    .line 1419
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1420
    .line 1421
    .line 1422
    move-result v3

    .line 1423
    mul-int/lit8 v3, v3, 0x4

    .line 1424
    .line 1425
    if-lez v3, :cond_11

    .line 1426
    .line 1427
    shl-int/lit8 v4, v12, 0x3

    .line 1428
    .line 1429
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1430
    .line 1431
    .line 1432
    move-result v4

    .line 1433
    goto/16 :goto_18

    .line 1434
    .line 1435
    :pswitch_40
    move/from16 v22, v3

    .line 1436
    .line 1437
    move/from16 v25, v4

    .line 1438
    .line 1439
    move/from16 v19, v8

    .line 1440
    .line 1441
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1442
    .line 1443
    .line 1444
    move-result-object v3

    .line 1445
    check-cast v3, Ljava/util/List;

    .line 1446
    .line 1447
    sget-object v4, Lfs1;->a:Ly62;

    .line 1448
    .line 1449
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1450
    .line 1451
    .line 1452
    move-result v3

    .line 1453
    mul-int/lit8 v3, v3, 0x8

    .line 1454
    .line 1455
    if-lez v3, :cond_11

    .line 1456
    .line 1457
    shl-int/lit8 v4, v12, 0x3

    .line 1458
    .line 1459
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1460
    .line 1461
    .line 1462
    move-result v4

    .line 1463
    goto/16 :goto_18

    .line 1464
    .line 1465
    :pswitch_41
    move/from16 v22, v3

    .line 1466
    .line 1467
    move/from16 v25, v4

    .line 1468
    .line 1469
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1470
    .line 1471
    .line 1472
    move-result-object v3

    .line 1473
    check-cast v3, Ljava/util/List;

    .line 1474
    .line 1475
    invoke-static {v3}, Lfs1;->v(Ljava/util/List;)I

    .line 1476
    .line 1477
    .line 1478
    move-result v3

    .line 1479
    if-lez v3, :cond_11

    .line 1480
    .line 1481
    shl-int/lit8 v4, v12, 0x3

    .line 1482
    .line 1483
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1484
    .line 1485
    .line 1486
    move-result v4

    .line 1487
    goto/16 :goto_18

    .line 1488
    .line 1489
    :pswitch_42
    move/from16 v22, v3

    .line 1490
    .line 1491
    move/from16 v25, v4

    .line 1492
    .line 1493
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1494
    .line 1495
    .line 1496
    move-result-object v3

    .line 1497
    check-cast v3, Ljava/util/List;

    .line 1498
    .line 1499
    invoke-static {v3}, Lfs1;->s(Ljava/util/List;)I

    .line 1500
    .line 1501
    .line 1502
    move-result v3

    .line 1503
    if-lez v3, :cond_11

    .line 1504
    .line 1505
    shl-int/lit8 v4, v12, 0x3

    .line 1506
    .line 1507
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1508
    .line 1509
    .line 1510
    move-result v4

    .line 1511
    goto/16 :goto_18

    .line 1512
    .line 1513
    :pswitch_43
    move/from16 v22, v3

    .line 1514
    .line 1515
    move/from16 v25, v4

    .line 1516
    .line 1517
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1518
    .line 1519
    .line 1520
    move-result-object v3

    .line 1521
    check-cast v3, Ljava/util/List;

    .line 1522
    .line 1523
    invoke-static {v3}, Lfs1;->r(Ljava/util/List;)I

    .line 1524
    .line 1525
    .line 1526
    move-result v3

    .line 1527
    if-lez v3, :cond_11

    .line 1528
    .line 1529
    shl-int/lit8 v4, v12, 0x3

    .line 1530
    .line 1531
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1532
    .line 1533
    .line 1534
    move-result v4

    .line 1535
    goto/16 :goto_18

    .line 1536
    .line 1537
    :pswitch_44
    move/from16 v22, v3

    .line 1538
    .line 1539
    move/from16 v25, v4

    .line 1540
    .line 1541
    move/from16 v20, v7

    .line 1542
    .line 1543
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1544
    .line 1545
    .line 1546
    move-result-object v3

    .line 1547
    check-cast v3, Ljava/util/List;

    .line 1548
    .line 1549
    sget-object v4, Lfs1;->a:Ly62;

    .line 1550
    .line 1551
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1552
    .line 1553
    .line 1554
    move-result v3

    .line 1555
    mul-int/lit8 v3, v3, 0x4

    .line 1556
    .line 1557
    if-lez v3, :cond_11

    .line 1558
    .line 1559
    shl-int/lit8 v4, v12, 0x3

    .line 1560
    .line 1561
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1562
    .line 1563
    .line 1564
    move-result v4

    .line 1565
    goto/16 :goto_18

    .line 1566
    .line 1567
    :pswitch_45
    move/from16 v22, v3

    .line 1568
    .line 1569
    move/from16 v25, v4

    .line 1570
    .line 1571
    move/from16 v19, v8

    .line 1572
    .line 1573
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1574
    .line 1575
    .line 1576
    move-result-object v3

    .line 1577
    check-cast v3, Ljava/util/List;

    .line 1578
    .line 1579
    sget-object v4, Lfs1;->a:Ly62;

    .line 1580
    .line 1581
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1582
    .line 1583
    .line 1584
    move-result v3

    .line 1585
    mul-int/lit8 v3, v3, 0x8

    .line 1586
    .line 1587
    if-lez v3, :cond_11

    .line 1588
    .line 1589
    shl-int/lit8 v4, v12, 0x3

    .line 1590
    .line 1591
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1592
    .line 1593
    .line 1594
    move-result v4

    .line 1595
    goto/16 :goto_18

    .line 1596
    .line 1597
    :pswitch_46
    move/from16 v22, v3

    .line 1598
    .line 1599
    move/from16 v25, v4

    .line 1600
    .line 1601
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1602
    .line 1603
    .line 1604
    move-result-object v3

    .line 1605
    check-cast v3, Ljava/util/List;

    .line 1606
    .line 1607
    sget-object v4, Lfs1;->a:Ly62;

    .line 1608
    .line 1609
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1610
    .line 1611
    .line 1612
    move-result v4

    .line 1613
    if-nez v4, :cond_14

    .line 1614
    .line 1615
    :goto_19
    move/from16 v5, v16

    .line 1616
    .line 1617
    goto :goto_1b

    .line 1618
    :cond_14
    shl-int/lit8 v5, v12, 0x3

    .line 1619
    .line 1620
    invoke-static {v3}, Lfs1;->t(Ljava/util/List;)I

    .line 1621
    .line 1622
    .line 1623
    move-result v3

    .line 1624
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1625
    .line 1626
    .line 1627
    move-result v5

    .line 1628
    :goto_1a
    mul-int/2addr v5, v4

    .line 1629
    add-int/2addr v5, v3

    .line 1630
    :cond_15
    :goto_1b
    add-int/2addr v9, v5

    .line 1631
    goto/16 :goto_15

    .line 1632
    .line 1633
    :pswitch_47
    move/from16 v22, v3

    .line 1634
    .line 1635
    move/from16 v25, v4

    .line 1636
    .line 1637
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1638
    .line 1639
    .line 1640
    move-result-object v3

    .line 1641
    check-cast v3, Ljava/util/List;

    .line 1642
    .line 1643
    sget-object v4, Lfs1;->a:Ly62;

    .line 1644
    .line 1645
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1646
    .line 1647
    .line 1648
    move-result v4

    .line 1649
    if-nez v4, :cond_16

    .line 1650
    .line 1651
    goto :goto_19

    .line 1652
    :cond_16
    shl-int/lit8 v5, v12, 0x3

    .line 1653
    .line 1654
    invoke-static {v3}, Lfs1;->x(Ljava/util/List;)I

    .line 1655
    .line 1656
    .line 1657
    move-result v3

    .line 1658
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1659
    .line 1660
    .line 1661
    move-result v5

    .line 1662
    goto :goto_1a

    .line 1663
    :pswitch_48
    move/from16 v22, v3

    .line 1664
    .line 1665
    move/from16 v25, v4

    .line 1666
    .line 1667
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1668
    .line 1669
    .line 1670
    move-result-object v3

    .line 1671
    check-cast v3, Ljava/util/List;

    .line 1672
    .line 1673
    invoke-static {v3, v12}, Lfs1;->z(Ljava/util/List;I)I

    .line 1674
    .line 1675
    .line 1676
    move-result v3

    .line 1677
    :goto_1c
    add-int/2addr v9, v3

    .line 1678
    move/from16 v3, v22

    .line 1679
    .line 1680
    goto/16 :goto_2b

    .line 1681
    .line 1682
    :pswitch_49
    move/from16 v22, v3

    .line 1683
    .line 1684
    move/from16 v25, v4

    .line 1685
    .line 1686
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1687
    .line 1688
    .line 1689
    move-result-object v3

    .line 1690
    check-cast v3, Ljava/util/List;

    .line 1691
    .line 1692
    invoke-static {v3, v12}, Lfs1;->y(Ljava/util/List;I)I

    .line 1693
    .line 1694
    .line 1695
    move-result v3

    .line 1696
    goto :goto_1c

    .line 1697
    :pswitch_4a
    move/from16 v22, v3

    .line 1698
    .line 1699
    move/from16 v25, v4

    .line 1700
    .line 1701
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1702
    .line 1703
    .line 1704
    move-result-object v3

    .line 1705
    check-cast v3, Ljava/util/List;

    .line 1706
    .line 1707
    sget-object v4, Lfs1;->a:Ly62;

    .line 1708
    .line 1709
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1710
    .line 1711
    .line 1712
    move-result v4

    .line 1713
    if-nez v4, :cond_17

    .line 1714
    .line 1715
    goto :goto_19

    .line 1716
    :cond_17
    shl-int/lit8 v5, v12, 0x3

    .line 1717
    .line 1718
    invoke-static {v3}, Lfs1;->u(Ljava/util/List;)I

    .line 1719
    .line 1720
    .line 1721
    move-result v3

    .line 1722
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1723
    .line 1724
    .line 1725
    move-result v5

    .line 1726
    goto :goto_1a

    .line 1727
    :pswitch_4b
    move/from16 v22, v3

    .line 1728
    .line 1729
    move/from16 v25, v4

    .line 1730
    .line 1731
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1732
    .line 1733
    .line 1734
    move-result-object v3

    .line 1735
    check-cast v3, Ljava/util/List;

    .line 1736
    .line 1737
    sget-object v4, Lfs1;->a:Ly62;

    .line 1738
    .line 1739
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1740
    .line 1741
    .line 1742
    move-result v4

    .line 1743
    if-nez v4, :cond_18

    .line 1744
    .line 1745
    goto/16 :goto_19

    .line 1746
    .line 1747
    :cond_18
    shl-int/lit8 v5, v12, 0x3

    .line 1748
    .line 1749
    invoke-static {v3}, Lfs1;->w(Ljava/util/List;)I

    .line 1750
    .line 1751
    .line 1752
    move-result v3

    .line 1753
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1754
    .line 1755
    .line 1756
    move-result v5

    .line 1757
    goto/16 :goto_1a

    .line 1758
    .line 1759
    :pswitch_4c
    move/from16 v22, v3

    .line 1760
    .line 1761
    move/from16 v25, v4

    .line 1762
    .line 1763
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1764
    .line 1765
    .line 1766
    move-result-object v3

    .line 1767
    check-cast v3, Ljava/util/List;

    .line 1768
    .line 1769
    sget-object v4, Lfs1;->a:Ly62;

    .line 1770
    .line 1771
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1772
    .line 1773
    .line 1774
    move-result v4

    .line 1775
    if-nez v4, :cond_19

    .line 1776
    .line 1777
    goto/16 :goto_19

    .line 1778
    .line 1779
    :cond_19
    shl-int/lit8 v5, v12, 0x3

    .line 1780
    .line 1781
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1782
    .line 1783
    .line 1784
    move-result v5

    .line 1785
    mul-int/2addr v5, v4

    .line 1786
    move/from16 v4, v16

    .line 1787
    .line 1788
    :goto_1d
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1789
    .line 1790
    .line 1791
    move-result v7

    .line 1792
    if-ge v4, v7, :cond_15

    .line 1793
    .line 1794
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1795
    .line 1796
    .line 1797
    move-result-object v7

    .line 1798
    check-cast v7, Lmq1;

    .line 1799
    .line 1800
    invoke-virtual {v7}, Lmq1;->b()I

    .line 1801
    .line 1802
    .line 1803
    move-result v7

    .line 1804
    invoke-static {v7, v7, v5}, Lj01;->t(III)I

    .line 1805
    .line 1806
    .line 1807
    move-result v5

    .line 1808
    add-int/lit8 v4, v4, 0x1

    .line 1809
    .line 1810
    goto :goto_1d

    .line 1811
    :pswitch_4d
    move/from16 v22, v3

    .line 1812
    .line 1813
    move/from16 v25, v4

    .line 1814
    .line 1815
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1816
    .line 1817
    .line 1818
    move-result-object v3

    .line 1819
    check-cast v3, Ljava/util/List;

    .line 1820
    .line 1821
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 1822
    .line 1823
    .line 1824
    move-result-object v4

    .line 1825
    sget-object v5, Lfs1;->a:Ly62;

    .line 1826
    .line 1827
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1828
    .line 1829
    .line 1830
    move-result v5

    .line 1831
    if-nez v5, :cond_1a

    .line 1832
    .line 1833
    move/from16 v7, v16

    .line 1834
    .line 1835
    goto :goto_1f

    .line 1836
    :cond_1a
    shl-int/lit8 v7, v12, 0x3

    .line 1837
    .line 1838
    invoke-static {v7}, Lsq1;->a(I)I

    .line 1839
    .line 1840
    .line 1841
    move-result v7

    .line 1842
    mul-int/2addr v7, v5

    .line 1843
    move/from16 v8, v16

    .line 1844
    .line 1845
    :goto_1e
    if-ge v8, v5, :cond_1b

    .line 1846
    .line 1847
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1848
    .line 1849
    .line 1850
    move-result-object v10

    .line 1851
    check-cast v10, Lr23;

    .line 1852
    .line 1853
    invoke-virtual {v10, v4}, Lr23;->b(Les1;)I

    .line 1854
    .line 1855
    .line 1856
    move-result v10

    .line 1857
    invoke-static {v10, v10, v7}, Lj01;->t(III)I

    .line 1858
    .line 1859
    .line 1860
    move-result v7

    .line 1861
    add-int/lit8 v8, v8, 0x1

    .line 1862
    .line 1863
    goto :goto_1e

    .line 1864
    :cond_1b
    :goto_1f
    add-int/2addr v9, v7

    .line 1865
    goto/16 :goto_15

    .line 1866
    .line 1867
    :pswitch_4e
    move/from16 v22, v3

    .line 1868
    .line 1869
    move/from16 v25, v4

    .line 1870
    .line 1871
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1872
    .line 1873
    .line 1874
    move-result-object v3

    .line 1875
    check-cast v3, Ljava/util/List;

    .line 1876
    .line 1877
    sget-object v4, Lfs1;->a:Ly62;

    .line 1878
    .line 1879
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1880
    .line 1881
    .line 1882
    move-result v4

    .line 1883
    if-nez v4, :cond_1c

    .line 1884
    .line 1885
    goto/16 :goto_19

    .line 1886
    .line 1887
    :cond_1c
    shl-int/lit8 v5, v12, 0x3

    .line 1888
    .line 1889
    invoke-static {v5}, Lsq1;->a(I)I

    .line 1890
    .line 1891
    .line 1892
    move-result v5

    .line 1893
    mul-int/2addr v5, v4

    .line 1894
    move/from16 v7, v16

    .line 1895
    .line 1896
    :goto_20
    if-ge v7, v4, :cond_15

    .line 1897
    .line 1898
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1899
    .line 1900
    .line 1901
    move-result-object v8

    .line 1902
    instance-of v10, v8, Lmq1;

    .line 1903
    .line 1904
    if-eqz v10, :cond_1d

    .line 1905
    .line 1906
    check-cast v8, Lmq1;

    .line 1907
    .line 1908
    invoke-virtual {v8}, Lmq1;->b()I

    .line 1909
    .line 1910
    .line 1911
    move-result v8

    .line 1912
    :goto_21
    invoke-static {v8, v8, v5}, Lj01;->t(III)I

    .line 1913
    .line 1914
    .line 1915
    move-result v5

    .line 1916
    goto :goto_22

    .line 1917
    :cond_1d
    check-cast v8, Ljava/lang/String;

    .line 1918
    .line 1919
    invoke-static {v8}, Lss1;->b(Ljava/lang/String;)I

    .line 1920
    .line 1921
    .line 1922
    move-result v8

    .line 1923
    goto :goto_21

    .line 1924
    :goto_22
    add-int/lit8 v7, v7, 0x1

    .line 1925
    .line 1926
    goto :goto_20

    .line 1927
    :pswitch_4f
    move/from16 v22, v3

    .line 1928
    .line 1929
    move/from16 v25, v4

    .line 1930
    .line 1931
    move/from16 v18, v15

    .line 1932
    .line 1933
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1934
    .line 1935
    .line 1936
    move-result-object v3

    .line 1937
    check-cast v3, Ljava/util/List;

    .line 1938
    .line 1939
    sget-object v4, Lfs1;->a:Ly62;

    .line 1940
    .line 1941
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 1942
    .line 1943
    .line 1944
    move-result v3

    .line 1945
    if-nez v3, :cond_1e

    .line 1946
    .line 1947
    :goto_23
    move/from16 v4, v16

    .line 1948
    .line 1949
    goto :goto_24

    .line 1950
    :cond_1e
    shl-int/lit8 v4, v12, 0x3

    .line 1951
    .line 1952
    invoke-static {v4}, Lsq1;->a(I)I

    .line 1953
    .line 1954
    .line 1955
    move-result v4

    .line 1956
    add-int/lit8 v4, v4, 0x1

    .line 1957
    .line 1958
    mul-int/2addr v4, v3

    .line 1959
    :goto_24
    add-int/2addr v9, v4

    .line 1960
    goto/16 :goto_15

    .line 1961
    .line 1962
    :pswitch_50
    move/from16 v22, v3

    .line 1963
    .line 1964
    move/from16 v25, v4

    .line 1965
    .line 1966
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1967
    .line 1968
    .line 1969
    move-result-object v3

    .line 1970
    check-cast v3, Ljava/util/List;

    .line 1971
    .line 1972
    invoke-static {v3, v12}, Lfs1;->y(Ljava/util/List;I)I

    .line 1973
    .line 1974
    .line 1975
    move-result v3

    .line 1976
    goto/16 :goto_1c

    .line 1977
    .line 1978
    :pswitch_51
    move/from16 v22, v3

    .line 1979
    .line 1980
    move/from16 v25, v4

    .line 1981
    .line 1982
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1983
    .line 1984
    .line 1985
    move-result-object v3

    .line 1986
    check-cast v3, Ljava/util/List;

    .line 1987
    .line 1988
    invoke-static {v3, v12}, Lfs1;->z(Ljava/util/List;I)I

    .line 1989
    .line 1990
    .line 1991
    move-result v3

    .line 1992
    goto/16 :goto_1c

    .line 1993
    .line 1994
    :pswitch_52
    move/from16 v22, v3

    .line 1995
    .line 1996
    move/from16 v25, v4

    .line 1997
    .line 1998
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1999
    .line 2000
    .line 2001
    move-result-object v3

    .line 2002
    check-cast v3, Ljava/util/List;

    .line 2003
    .line 2004
    sget-object v4, Lfs1;->a:Ly62;

    .line 2005
    .line 2006
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 2007
    .line 2008
    .line 2009
    move-result v4

    .line 2010
    if-nez v4, :cond_1f

    .line 2011
    .line 2012
    goto/16 :goto_19

    .line 2013
    .line 2014
    :cond_1f
    shl-int/lit8 v5, v12, 0x3

    .line 2015
    .line 2016
    invoke-static {v3}, Lfs1;->v(Ljava/util/List;)I

    .line 2017
    .line 2018
    .line 2019
    move-result v3

    .line 2020
    invoke-static {v5}, Lsq1;->a(I)I

    .line 2021
    .line 2022
    .line 2023
    move-result v5

    .line 2024
    goto/16 :goto_1a

    .line 2025
    .line 2026
    :pswitch_53
    move/from16 v22, v3

    .line 2027
    .line 2028
    move/from16 v25, v4

    .line 2029
    .line 2030
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2031
    .line 2032
    .line 2033
    move-result-object v3

    .line 2034
    check-cast v3, Ljava/util/List;

    .line 2035
    .line 2036
    sget-object v4, Lfs1;->a:Ly62;

    .line 2037
    .line 2038
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 2039
    .line 2040
    .line 2041
    move-result v4

    .line 2042
    if-nez v4, :cond_20

    .line 2043
    .line 2044
    goto/16 :goto_19

    .line 2045
    .line 2046
    :cond_20
    shl-int/lit8 v5, v12, 0x3

    .line 2047
    .line 2048
    invoke-static {v3}, Lfs1;->s(Ljava/util/List;)I

    .line 2049
    .line 2050
    .line 2051
    move-result v3

    .line 2052
    invoke-static {v5}, Lsq1;->a(I)I

    .line 2053
    .line 2054
    .line 2055
    move-result v5

    .line 2056
    goto/16 :goto_1a

    .line 2057
    .line 2058
    :pswitch_54
    move/from16 v22, v3

    .line 2059
    .line 2060
    move/from16 v25, v4

    .line 2061
    .line 2062
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2063
    .line 2064
    .line 2065
    move-result-object v3

    .line 2066
    check-cast v3, Ljava/util/List;

    .line 2067
    .line 2068
    sget-object v4, Lfs1;->a:Ly62;

    .line 2069
    .line 2070
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 2071
    .line 2072
    .line 2073
    move-result v4

    .line 2074
    if-nez v4, :cond_21

    .line 2075
    .line 2076
    goto/16 :goto_23

    .line 2077
    .line 2078
    :cond_21
    shl-int/lit8 v4, v12, 0x3

    .line 2079
    .line 2080
    invoke-static {v3}, Lfs1;->r(Ljava/util/List;)I

    .line 2081
    .line 2082
    .line 2083
    move-result v5

    .line 2084
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 2085
    .line 2086
    .line 2087
    move-result v3

    .line 2088
    invoke-static {v4}, Lsq1;->a(I)I

    .line 2089
    .line 2090
    .line 2091
    move-result v4

    .line 2092
    mul-int/2addr v4, v3

    .line 2093
    add-int/2addr v4, v5

    .line 2094
    goto/16 :goto_24

    .line 2095
    .line 2096
    :pswitch_55
    move/from16 v22, v3

    .line 2097
    .line 2098
    move/from16 v25, v4

    .line 2099
    .line 2100
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2101
    .line 2102
    .line 2103
    move-result-object v3

    .line 2104
    check-cast v3, Ljava/util/List;

    .line 2105
    .line 2106
    invoke-static {v3, v12}, Lfs1;->y(Ljava/util/List;I)I

    .line 2107
    .line 2108
    .line 2109
    move-result v3

    .line 2110
    goto/16 :goto_1c

    .line 2111
    .line 2112
    :pswitch_56
    move/from16 v22, v3

    .line 2113
    .line 2114
    move/from16 v25, v4

    .line 2115
    .line 2116
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2117
    .line 2118
    .line 2119
    move-result-object v3

    .line 2120
    check-cast v3, Ljava/util/List;

    .line 2121
    .line 2122
    invoke-static {v3, v12}, Lfs1;->z(Ljava/util/List;I)I

    .line 2123
    .line 2124
    .line 2125
    move-result v3

    .line 2126
    goto/16 :goto_1c

    .line 2127
    .line 2128
    :pswitch_57
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2129
    .line 2130
    .line 2131
    move-result v5

    .line 2132
    if-eqz v5, :cond_23

    .line 2133
    .line 2134
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2135
    .line 2136
    .line 2137
    move-result-object v5

    .line 2138
    check-cast v5, Lr23;

    .line 2139
    .line 2140
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 2141
    .line 2142
    .line 2143
    move-result-object v7

    .line 2144
    sget-object v8, Lfs1;->a:Ly62;

    .line 2145
    .line 2146
    shl-int/lit8 v8, v12, 0x3

    .line 2147
    .line 2148
    invoke-static {v8}, Lsq1;->a(I)I

    .line 2149
    .line 2150
    .line 2151
    move-result v8

    .line 2152
    add-int/2addr v8, v8

    .line 2153
    invoke-virtual {v5, v7}, Lr23;->b(Les1;)I

    .line 2154
    .line 2155
    .line 2156
    move-result v5

    .line 2157
    goto/16 :goto_3

    .line 2158
    .line 2159
    :pswitch_58
    move/from16 v17, v10

    .line 2160
    .line 2161
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2162
    .line 2163
    .line 2164
    move-result v5

    .line 2165
    if-eqz v5, :cond_23

    .line 2166
    .line 2167
    shl-int/lit8 v0, v12, 0x3

    .line 2168
    .line 2169
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2170
    .line 2171
    .line 2172
    move-result-wide v7

    .line 2173
    add-long v10, v7, v7

    .line 2174
    .line 2175
    shr-long v7, v7, v17

    .line 2176
    .line 2177
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2178
    .line 2179
    .line 2180
    move-result v0

    .line 2181
    xor-long/2addr v7, v10

    .line 2182
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 2183
    .line 2184
    .line 2185
    move-result v5

    .line 2186
    :goto_25
    add-int/2addr v5, v0

    .line 2187
    goto/16 :goto_4

    .line 2188
    .line 2189
    :pswitch_59
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2190
    .line 2191
    .line 2192
    move-result v5

    .line 2193
    if-eqz v5, :cond_23

    .line 2194
    .line 2195
    shl-int/lit8 v0, v12, 0x3

    .line 2196
    .line 2197
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2198
    .line 2199
    .line 2200
    move-result v5

    .line 2201
    add-int v7, v5, v5

    .line 2202
    .line 2203
    shr-int/lit8 v5, v5, 0x1f

    .line 2204
    .line 2205
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2206
    .line 2207
    .line 2208
    move-result v0

    .line 2209
    xor-int/2addr v5, v7

    .line 2210
    :goto_26
    invoke-static {v5, v0, v9}, Lj01;->t(III)I

    .line 2211
    .line 2212
    .line 2213
    move-result v9

    .line 2214
    goto/16 :goto_2b

    .line 2215
    .line 2216
    :pswitch_5a
    move/from16 v19, v8

    .line 2217
    .line 2218
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2219
    .line 2220
    .line 2221
    move-result v5

    .line 2222
    if-eqz v5, :cond_23

    .line 2223
    .line 2224
    shl-int/lit8 v0, v12, 0x3

    .line 2225
    .line 2226
    move/from16 v1, v19

    .line 2227
    .line 2228
    :goto_27
    invoke-static {v0, v1, v9}, Lj01;->t(III)I

    .line 2229
    .line 2230
    .line 2231
    move-result v9

    .line 2232
    goto/16 :goto_2b

    .line 2233
    .line 2234
    :pswitch_5b
    move/from16 v20, v7

    .line 2235
    .line 2236
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2237
    .line 2238
    .line 2239
    move-result v5

    .line 2240
    if-eqz v5, :cond_23

    .line 2241
    .line 2242
    shl-int/lit8 v0, v12, 0x3

    .line 2243
    .line 2244
    move/from16 v1, v20

    .line 2245
    .line 2246
    goto :goto_27

    .line 2247
    :pswitch_5c
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2248
    .line 2249
    .line 2250
    move-result v5

    .line 2251
    if-eqz v5, :cond_23

    .line 2252
    .line 2253
    shl-int/lit8 v0, v12, 0x3

    .line 2254
    .line 2255
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2256
    .line 2257
    .line 2258
    move-result v5

    .line 2259
    int-to-long v7, v5

    .line 2260
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2261
    .line 2262
    .line 2263
    move-result v0

    .line 2264
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 2265
    .line 2266
    .line 2267
    move-result v5

    .line 2268
    goto :goto_25

    .line 2269
    :pswitch_5d
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2270
    .line 2271
    .line 2272
    move-result v5

    .line 2273
    if-eqz v5, :cond_23

    .line 2274
    .line 2275
    shl-int/lit8 v0, v12, 0x3

    .line 2276
    .line 2277
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2278
    .line 2279
    .line 2280
    move-result v5

    .line 2281
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2282
    .line 2283
    .line 2284
    move-result v0

    .line 2285
    goto :goto_26

    .line 2286
    :pswitch_5e
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2287
    .line 2288
    .line 2289
    move-result v5

    .line 2290
    if-eqz v5, :cond_23

    .line 2291
    .line 2292
    shl-int/lit8 v0, v12, 0x3

    .line 2293
    .line 2294
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2295
    .line 2296
    .line 2297
    move-result-object v5

    .line 2298
    check-cast v5, Lmq1;

    .line 2299
    .line 2300
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2301
    .line 2302
    .line 2303
    move-result v0

    .line 2304
    invoke-virtual {v5}, Lmq1;->b()I

    .line 2305
    .line 2306
    .line 2307
    move-result v5

    .line 2308
    :goto_28
    invoke-static {v5, v5, v0, v9}, Lj01;->u(IIII)I

    .line 2309
    .line 2310
    .line 2311
    move-result v9

    .line 2312
    goto/16 :goto_2b

    .line 2313
    .line 2314
    :pswitch_5f
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2315
    .line 2316
    .line 2317
    move-result v5

    .line 2318
    if-eqz v5, :cond_23

    .line 2319
    .line 2320
    shl-int/lit8 v5, v12, 0x3

    .line 2321
    .line 2322
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2323
    .line 2324
    .line 2325
    move-result-object v7

    .line 2326
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 2327
    .line 2328
    .line 2329
    move-result-object v8

    .line 2330
    sget-object v10, Lfs1;->a:Ly62;

    .line 2331
    .line 2332
    check-cast v7, Lr23;

    .line 2333
    .line 2334
    invoke-static {v5}, Lsq1;->a(I)I

    .line 2335
    .line 2336
    .line 2337
    move-result v5

    .line 2338
    invoke-virtual {v7, v8}, Lr23;->b(Les1;)I

    .line 2339
    .line 2340
    .line 2341
    move-result v7

    .line 2342
    goto/16 :goto_9

    .line 2343
    .line 2344
    :pswitch_60
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2345
    .line 2346
    .line 2347
    move-result v5

    .line 2348
    if-eqz v5, :cond_23

    .line 2349
    .line 2350
    shl-int/lit8 v0, v12, 0x3

    .line 2351
    .line 2352
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2353
    .line 2354
    .line 2355
    move-result-object v5

    .line 2356
    instance-of v7, v5, Lmq1;

    .line 2357
    .line 2358
    if-eqz v7, :cond_22

    .line 2359
    .line 2360
    check-cast v5, Lmq1;

    .line 2361
    .line 2362
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2363
    .line 2364
    .line 2365
    move-result v0

    .line 2366
    invoke-virtual {v5}, Lmq1;->b()I

    .line 2367
    .line 2368
    .line 2369
    move-result v5

    .line 2370
    goto :goto_28

    .line 2371
    :cond_22
    check-cast v5, Ljava/lang/String;

    .line 2372
    .line 2373
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2374
    .line 2375
    .line 2376
    move-result v0

    .line 2377
    invoke-static {v5}, Lss1;->b(Ljava/lang/String;)I

    .line 2378
    .line 2379
    .line 2380
    move-result v5

    .line 2381
    goto :goto_28

    .line 2382
    :pswitch_61
    move/from16 v18, v15

    .line 2383
    .line 2384
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2385
    .line 2386
    .line 2387
    move-result v5

    .line 2388
    if-eqz v5, :cond_23

    .line 2389
    .line 2390
    shl-int/lit8 v0, v12, 0x3

    .line 2391
    .line 2392
    move/from16 v1, v18

    .line 2393
    .line 2394
    goto/16 :goto_27

    .line 2395
    .line 2396
    :pswitch_62
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2397
    .line 2398
    .line 2399
    move-result v5

    .line 2400
    if-eqz v5, :cond_23

    .line 2401
    .line 2402
    :goto_29
    shl-int/lit8 v0, v12, 0x3

    .line 2403
    .line 2404
    const/4 v1, 0x4

    .line 2405
    goto/16 :goto_27

    .line 2406
    .line 2407
    :pswitch_63
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2408
    .line 2409
    .line 2410
    move-result v5

    .line 2411
    if-eqz v5, :cond_23

    .line 2412
    .line 2413
    :goto_2a
    shl-int/lit8 v0, v12, 0x3

    .line 2414
    .line 2415
    const/16 v1, 0x8

    .line 2416
    .line 2417
    goto/16 :goto_27

    .line 2418
    .line 2419
    :pswitch_64
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2420
    .line 2421
    .line 2422
    move-result v5

    .line 2423
    if-eqz v5, :cond_23

    .line 2424
    .line 2425
    shl-int/lit8 v0, v12, 0x3

    .line 2426
    .line 2427
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2428
    .line 2429
    .line 2430
    move-result v5

    .line 2431
    int-to-long v7, v5

    .line 2432
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2433
    .line 2434
    .line 2435
    move-result v0

    .line 2436
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 2437
    .line 2438
    .line 2439
    move-result v5

    .line 2440
    goto/16 :goto_25

    .line 2441
    .line 2442
    :pswitch_65
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2443
    .line 2444
    .line 2445
    move-result v5

    .line 2446
    if-eqz v5, :cond_23

    .line 2447
    .line 2448
    shl-int/lit8 v0, v12, 0x3

    .line 2449
    .line 2450
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2451
    .line 2452
    .line 2453
    move-result-wide v7

    .line 2454
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2455
    .line 2456
    .line 2457
    move-result v0

    .line 2458
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 2459
    .line 2460
    .line 2461
    move-result v5

    .line 2462
    goto/16 :goto_25

    .line 2463
    .line 2464
    :pswitch_66
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2465
    .line 2466
    .line 2467
    move-result v5

    .line 2468
    if-eqz v5, :cond_23

    .line 2469
    .line 2470
    shl-int/lit8 v0, v12, 0x3

    .line 2471
    .line 2472
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2473
    .line 2474
    .line 2475
    move-result-wide v7

    .line 2476
    invoke-static {v0}, Lsq1;->a(I)I

    .line 2477
    .line 2478
    .line 2479
    move-result v0

    .line 2480
    invoke-static {v7, v8}, Lsq1;->b(J)I

    .line 2481
    .line 2482
    .line 2483
    move-result v5

    .line 2484
    goto/16 :goto_25

    .line 2485
    .line 2486
    :pswitch_67
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2487
    .line 2488
    .line 2489
    move-result v5

    .line 2490
    if-eqz v5, :cond_23

    .line 2491
    .line 2492
    goto :goto_29

    .line 2493
    :pswitch_68
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2494
    .line 2495
    .line 2496
    move-result v5

    .line 2497
    if-eqz v5, :cond_23

    .line 2498
    .line 2499
    goto :goto_2a

    .line 2500
    :cond_23
    :goto_2b
    add-int/lit8 v2, v2, 0x3

    .line 2501
    .line 2502
    move-object/from16 v0, p0

    .line 2503
    .line 2504
    move-object/from16 v1, p1

    .line 2505
    .line 2506
    const v8, 0xfffff

    .line 2507
    .line 2508
    .line 2509
    goto/16 :goto_0

    .line 2510
    .line 2511
    :cond_24
    move-object/from16 v0, p1

    .line 2512
    .line 2513
    check-cast v0, Lcr1;

    .line 2514
    .line 2515
    iget-object v0, v0, Lcr1;->zzc:Ljs1;

    .line 2516
    .line 2517
    invoke-virtual {v0}, Ljs1;->c()I

    .line 2518
    .line 2519
    .line 2520
    move-result v0

    .line 2521
    add-int/2addr v0, v9

    .line 2522
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
    .end packed-switch
.end method

.method public final g(Ljava/lang/Object;)Z
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    const v1, 0xfffff

    .line 3
    .line 4
    .line 5
    move v2, v0

    .line 6
    move v4, v2

    .line 7
    move v3, v1

    .line 8
    :goto_0
    iget v5, p0, Lur1;->h:I

    .line 9
    .line 10
    const/4 v6, 0x1

    .line 11
    if-ge v2, v5, :cond_b

    .line 12
    .line 13
    iget-object v5, p0, Lur1;->g:[I

    .line 14
    .line 15
    aget v9, v5, v2

    .line 16
    .line 17
    invoke-virtual {p0, v9}, Lur1;->j(I)I

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    add-int/lit8 v7, v9, 0x2

    .line 22
    .line 23
    iget-object v13, p0, Lur1;->a:[I

    .line 24
    .line 25
    aget v7, v13, v7

    .line 26
    .line 27
    and-int v8, v7, v1

    .line 28
    .line 29
    ushr-int/lit8 v7, v7, 0x14

    .line 30
    .line 31
    shl-int v12, v6, v7

    .line 32
    .line 33
    if-eq v8, v3, :cond_1

    .line 34
    .line 35
    if-eq v8, v1, :cond_0

    .line 36
    .line 37
    int-to-long v3, v8

    .line 38
    sget-object v6, Lur1;->l:Lsun/misc/Unsafe;

    .line 39
    .line 40
    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    :cond_0
    move v11, v4

    .line 45
    move v10, v8

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    move v10, v3

    .line 48
    move v11, v4

    .line 49
    :goto_1
    const/high16 v3, 0x10000000

    .line 50
    .line 51
    and-int/2addr v3, v5

    .line 52
    move-object v7, p0

    .line 53
    move-object v8, p1

    .line 54
    if-eqz v3, :cond_2

    .line 55
    .line 56
    invoke-virtual/range {v7 .. v12}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-nez p0, :cond_2

    .line 61
    .line 62
    goto/16 :goto_3

    .line 63
    .line 64
    :cond_2
    invoke-static {v5}, Lur1;->k(I)I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    const/16 p1, 0x9

    .line 69
    .line 70
    if-eq p0, p1, :cond_9

    .line 71
    .line 72
    const/16 p1, 0x11

    .line 73
    .line 74
    if-eq p0, p1, :cond_9

    .line 75
    .line 76
    const/16 p1, 0x1b

    .line 77
    .line 78
    if-eq p0, p1, :cond_7

    .line 79
    .line 80
    const/16 p1, 0x3c

    .line 81
    .line 82
    if-eq p0, p1, :cond_6

    .line 83
    .line 84
    const/16 p1, 0x44

    .line 85
    .line 86
    if-eq p0, p1, :cond_6

    .line 87
    .line 88
    const/16 p1, 0x31

    .line 89
    .line 90
    if-eq p0, p1, :cond_7

    .line 91
    .line 92
    const/16 p1, 0x32

    .line 93
    .line 94
    if-eq p0, p1, :cond_3

    .line 95
    .line 96
    goto/16 :goto_4

    .line 97
    .line 98
    :cond_3
    and-int p0, v5, v1

    .line 99
    .line 100
    int-to-long p0, p0

    .line 101
    invoke-static {p0, p1, v8}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Lqr1;

    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    if-nez p1, :cond_a

    .line 112
    .line 113
    invoke-virtual {v7, v9}, Lur1;->D(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    check-cast p1, Lpr1;

    .line 118
    .line 119
    iget-object p1, p1, Lpr1;->a:Lv6;

    .line 120
    .line 121
    iget-object p1, p1, Lv6;->k:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast p1, Lts1;

    .line 124
    .line 125
    iget-object p1, p1, Lts1;->c:Lus1;

    .line 126
    .line 127
    sget-object v3, Lus1;->q:Lus1;

    .line 128
    .line 129
    if-ne p1, v3, :cond_a

    .line 130
    .line 131
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    const/4 p1, 0x0

    .line 140
    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 141
    .line 142
    .line 143
    move-result v3

    .line 144
    if-eqz v3, :cond_a

    .line 145
    .line 146
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    if-nez p1, :cond_5

    .line 151
    .line 152
    sget-object p1, Lbs1;->c:Lbs1;

    .line 153
    .line 154
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 155
    .line 156
    .line 157
    move-result-object v4

    .line 158
    invoke-virtual {p1, v4}, Lbs1;->a(Ljava/lang/Class;)Les1;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    :cond_5
    invoke-interface {p1, v3}, Les1;->g(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    move-result v3

    .line 166
    if-nez v3, :cond_4

    .line 167
    .line 168
    goto :goto_3

    .line 169
    :cond_6
    aget p0, v13, v9

    .line 170
    .line 171
    invoke-virtual {v7, p0, v9, v8}, Lur1;->t(IILjava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    move-result p0

    .line 175
    if-eqz p0, :cond_a

    .line 176
    .line 177
    invoke-virtual {v7, v9}, Lur1;->C(I)Les1;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    and-int p1, v5, v1

    .line 182
    .line 183
    int-to-long v3, p1

    .line 184
    invoke-static {v3, v4, v8}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object p1

    .line 188
    invoke-interface {p0, p1}, Les1;->g(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result p0

    .line 192
    if-nez p0, :cond_a

    .line 193
    .line 194
    goto :goto_3

    .line 195
    :cond_7
    and-int p0, v5, v1

    .line 196
    .line 197
    int-to-long p0, p0

    .line 198
    invoke-static {p0, p1, v8}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object p0

    .line 202
    check-cast p0, Ljava/util/List;

    .line 203
    .line 204
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 205
    .line 206
    .line 207
    move-result p1

    .line 208
    if-nez p1, :cond_a

    .line 209
    .line 210
    invoke-virtual {v7, v9}, Lur1;->C(I)Les1;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    move v3, v0

    .line 215
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 216
    .line 217
    .line 218
    move-result v4

    .line 219
    if-ge v3, v4, :cond_a

    .line 220
    .line 221
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object v4

    .line 225
    invoke-interface {p1, v4}, Les1;->g(Ljava/lang/Object;)Z

    .line 226
    .line 227
    .line 228
    move-result v4

    .line 229
    if-nez v4, :cond_8

    .line 230
    .line 231
    goto :goto_3

    .line 232
    :cond_8
    add-int/lit8 v3, v3, 0x1

    .line 233
    .line 234
    goto :goto_2

    .line 235
    :cond_9
    invoke-virtual/range {v7 .. v12}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 236
    .line 237
    .line 238
    move-result p0

    .line 239
    if-eqz p0, :cond_a

    .line 240
    .line 241
    invoke-virtual {v7, v9}, Lur1;->C(I)Les1;

    .line 242
    .line 243
    .line 244
    move-result-object p0

    .line 245
    and-int p1, v5, v1

    .line 246
    .line 247
    int-to-long v3, p1

    .line 248
    invoke-static {v3, v4, v8}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    invoke-interface {p0, p1}, Les1;->g(Ljava/lang/Object;)Z

    .line 253
    .line 254
    .line 255
    move-result p0

    .line 256
    if-nez p0, :cond_a

    .line 257
    .line 258
    :goto_3
    return v0

    .line 259
    :cond_a
    :goto_4
    add-int/lit8 v2, v2, 0x1

    .line 260
    .line 261
    move-object p0, v7

    .line 262
    move-object p1, v8

    .line 263
    move v3, v10

    .line 264
    move v4, v11

    .line 265
    goto/16 :goto_0

    .line 266
    .line 267
    :cond_b
    return v6
.end method

.method public final h(Ljava/lang/Object;Ly31;)V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v6, p2

    .line 6
    .line 7
    sget-object v7, Lur1;->l:Lsun/misc/Unsafe;

    .line 8
    .line 9
    const v9, 0xfffff

    .line 10
    .line 11
    .line 12
    move v3, v9

    .line 13
    const/4 v2, 0x0

    .line 14
    const/4 v4, 0x0

    .line 15
    :goto_0
    iget-object v5, v0, Lur1;->a:[I

    .line 16
    .line 17
    array-length v10, v5

    .line 18
    if-ge v2, v10, :cond_12

    .line 19
    .line 20
    invoke-virtual {v0, v2}, Lur1;->j(I)I

    .line 21
    .line 22
    .line 23
    move-result v10

    .line 24
    invoke-static {v10}, Lur1;->k(I)I

    .line 25
    .line 26
    .line 27
    move-result v11

    .line 28
    aget v12, v5, v2

    .line 29
    .line 30
    const/16 v13, 0x11

    .line 31
    .line 32
    const/4 v14, 0x1

    .line 33
    if-gt v11, v13, :cond_2

    .line 34
    .line 35
    add-int/lit8 v13, v2, 0x2

    .line 36
    .line 37
    aget v13, v5, v13

    .line 38
    .line 39
    and-int v15, v13, v9

    .line 40
    .line 41
    if-eq v15, v3, :cond_1

    .line 42
    .line 43
    if-ne v15, v9, :cond_0

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    goto :goto_1

    .line 47
    :cond_0
    int-to-long v3, v15

    .line 48
    invoke-virtual {v7, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    move v4, v3

    .line 53
    :goto_1
    move v3, v15

    .line 54
    :cond_1
    ushr-int/lit8 v13, v13, 0x14

    .line 55
    .line 56
    shl-int v13, v14, v13

    .line 57
    .line 58
    goto :goto_2

    .line 59
    :cond_2
    const/4 v13, 0x0

    .line 60
    :goto_2
    and-int/2addr v10, v9

    .line 61
    int-to-long v9, v10

    .line 62
    const/16 v16, 0x3f

    .line 63
    .line 64
    const/4 v15, 0x4

    .line 65
    const/4 v8, 0x3

    .line 66
    packed-switch v11, :pswitch_data_0

    .line 67
    .line 68
    .line 69
    :cond_3
    :goto_3
    const/4 v11, 0x0

    .line 70
    goto/16 :goto_15

    .line 71
    .line 72
    :pswitch_0
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    if-eqz v5, :cond_3

    .line 77
    .line 78
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 83
    .line 84
    .line 85
    move-result-object v9

    .line 86
    iget-object v10, v6, Ly31;->j:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v10, Lsq1;

    .line 89
    .line 90
    check-cast v5, Lr23;

    .line 91
    .line 92
    invoke-virtual {v10, v12, v8}, Lsq1;->e(II)V

    .line 93
    .line 94
    .line 95
    invoke-interface {v9, v5, v6}, Les1;->h(Ljava/lang/Object;Ly31;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v10, v12, v15}, Lsq1;->e(II)V

    .line 99
    .line 100
    .line 101
    goto :goto_3

    .line 102
    :pswitch_1
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    if-eqz v5, :cond_3

    .line 107
    .line 108
    invoke-static {v9, v10, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 109
    .line 110
    .line 111
    move-result-wide v8

    .line 112
    add-long v10, v8, v8

    .line 113
    .line 114
    shr-long v8, v8, v16

    .line 115
    .line 116
    xor-long/2addr v8, v10

    .line 117
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v5, Lsq1;

    .line 120
    .line 121
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 122
    .line 123
    .line 124
    goto :goto_3

    .line 125
    :pswitch_2
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    if-eqz v5, :cond_3

    .line 130
    .line 131
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 132
    .line 133
    .line 134
    move-result v5

    .line 135
    add-int v8, v5, v5

    .line 136
    .line 137
    shr-int/lit8 v5, v5, 0x1f

    .line 138
    .line 139
    xor-int/2addr v5, v8

    .line 140
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v8, Lsq1;

    .line 143
    .line 144
    invoke-virtual {v8, v12, v5}, Lsq1;->g(II)V

    .line 145
    .line 146
    .line 147
    goto :goto_3

    .line 148
    :pswitch_3
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    if-eqz v5, :cond_3

    .line 153
    .line 154
    invoke-static {v9, v10, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 155
    .line 156
    .line 157
    move-result-wide v8

    .line 158
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v5, Lsq1;

    .line 161
    .line 162
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 163
    .line 164
    .line 165
    goto :goto_3

    .line 166
    :pswitch_4
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v5

    .line 170
    if-eqz v5, :cond_3

    .line 171
    .line 172
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast v8, Lsq1;

    .line 179
    .line 180
    invoke-virtual {v8, v12, v5}, Lsq1;->h(II)V

    .line 181
    .line 182
    .line 183
    goto :goto_3

    .line 184
    :pswitch_5
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    move-result v5

    .line 188
    if-eqz v5, :cond_3

    .line 189
    .line 190
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 191
    .line 192
    .line 193
    move-result v5

    .line 194
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v8, Lsq1;

    .line 197
    .line 198
    invoke-virtual {v8, v12, v5}, Lsq1;->f(II)V

    .line 199
    .line 200
    .line 201
    goto/16 :goto_3

    .line 202
    .line 203
    :pswitch_6
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    move-result v5

    .line 207
    if-eqz v5, :cond_3

    .line 208
    .line 209
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 210
    .line 211
    .line 212
    move-result v5

    .line 213
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v8, Lsq1;

    .line 216
    .line 217
    invoke-virtual {v8, v12, v5}, Lsq1;->g(II)V

    .line 218
    .line 219
    .line 220
    goto/16 :goto_3

    .line 221
    .line 222
    :pswitch_7
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    move-result v5

    .line 226
    if-eqz v5, :cond_3

    .line 227
    .line 228
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    check-cast v5, Lmq1;

    .line 233
    .line 234
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 235
    .line 236
    check-cast v8, Lsq1;

    .line 237
    .line 238
    invoke-virtual {v8, v12, v5}, Lsq1;->m(ILmq1;)V

    .line 239
    .line 240
    .line 241
    goto/16 :goto_3

    .line 242
    .line 243
    :pswitch_8
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 244
    .line 245
    .line 246
    move-result v5

    .line 247
    if-eqz v5, :cond_3

    .line 248
    .line 249
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v5

    .line 253
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 254
    .line 255
    .line 256
    move-result-object v8

    .line 257
    invoke-virtual {v6, v12, v5, v8}, Ly31;->E(ILjava/lang/Object;Les1;)V

    .line 258
    .line 259
    .line 260
    goto/16 :goto_3

    .line 261
    .line 262
    :pswitch_9
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v5

    .line 266
    if-eqz v5, :cond_3

    .line 267
    .line 268
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v5

    .line 272
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 273
    .line 274
    check-cast v8, Lsq1;

    .line 275
    .line 276
    instance-of v9, v5, Ljava/lang/String;

    .line 277
    .line 278
    if-eqz v9, :cond_4

    .line 279
    .line 280
    check-cast v5, Ljava/lang/String;

    .line 281
    .line 282
    invoke-virtual {v8, v12, v5}, Lsq1;->l(ILjava/lang/String;)V

    .line 283
    .line 284
    .line 285
    goto/16 :goto_3

    .line 286
    .line 287
    :cond_4
    check-cast v5, Lmq1;

    .line 288
    .line 289
    invoke-virtual {v8, v12, v5}, Lsq1;->m(ILmq1;)V

    .line 290
    .line 291
    .line 292
    goto/16 :goto_3

    .line 293
    .line 294
    :pswitch_a
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 295
    .line 296
    .line 297
    move-result v5

    .line 298
    if-eqz v5, :cond_3

    .line 299
    .line 300
    invoke-static {v9, v10, v1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v5

    .line 304
    check-cast v5, Ljava/lang/Boolean;

    .line 305
    .line 306
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 307
    .line 308
    .line 309
    move-result v5

    .line 310
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 311
    .line 312
    check-cast v8, Lsq1;

    .line 313
    .line 314
    invoke-virtual {v8, v12, v5}, Lsq1;->k(IZ)V

    .line 315
    .line 316
    .line 317
    goto/16 :goto_3

    .line 318
    .line 319
    :pswitch_b
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v5

    .line 323
    if-eqz v5, :cond_3

    .line 324
    .line 325
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 326
    .line 327
    .line 328
    move-result v5

    .line 329
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast v8, Lsq1;

    .line 332
    .line 333
    invoke-virtual {v8, v12, v5}, Lsq1;->h(II)V

    .line 334
    .line 335
    .line 336
    goto/16 :goto_3

    .line 337
    .line 338
    :pswitch_c
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    move-result v5

    .line 342
    if-eqz v5, :cond_3

    .line 343
    .line 344
    invoke-static {v9, v10, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 345
    .line 346
    .line 347
    move-result-wide v8

    .line 348
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 349
    .line 350
    check-cast v5, Lsq1;

    .line 351
    .line 352
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 353
    .line 354
    .line 355
    goto/16 :goto_3

    .line 356
    .line 357
    :pswitch_d
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v5

    .line 361
    if-eqz v5, :cond_3

    .line 362
    .line 363
    invoke-static {v9, v10, v1}, Lur1;->n(JLjava/lang/Object;)I

    .line 364
    .line 365
    .line 366
    move-result v5

    .line 367
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 368
    .line 369
    check-cast v8, Lsq1;

    .line 370
    .line 371
    invoke-virtual {v8, v12, v5}, Lsq1;->f(II)V

    .line 372
    .line 373
    .line 374
    goto/16 :goto_3

    .line 375
    .line 376
    :pswitch_e
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 377
    .line 378
    .line 379
    move-result v5

    .line 380
    if-eqz v5, :cond_3

    .line 381
    .line 382
    invoke-static {v9, v10, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 383
    .line 384
    .line 385
    move-result-wide v8

    .line 386
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 387
    .line 388
    check-cast v5, Lsq1;

    .line 389
    .line 390
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 391
    .line 392
    .line 393
    goto/16 :goto_3

    .line 394
    .line 395
    :pswitch_f
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 396
    .line 397
    .line 398
    move-result v5

    .line 399
    if-eqz v5, :cond_3

    .line 400
    .line 401
    invoke-static {v9, v10, v1}, Lur1;->o(JLjava/lang/Object;)J

    .line 402
    .line 403
    .line 404
    move-result-wide v8

    .line 405
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 406
    .line 407
    check-cast v5, Lsq1;

    .line 408
    .line 409
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 410
    .line 411
    .line 412
    goto/16 :goto_3

    .line 413
    .line 414
    :pswitch_10
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 415
    .line 416
    .line 417
    move-result v5

    .line 418
    if-eqz v5, :cond_3

    .line 419
    .line 420
    invoke-static {v9, v10, v1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    move-result-object v5

    .line 424
    check-cast v5, Ljava/lang/Float;

    .line 425
    .line 426
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    .line 427
    .line 428
    .line 429
    move-result v5

    .line 430
    iget-object v8, v6, Ly31;->j:Ljava/lang/Object;

    .line 431
    .line 432
    check-cast v8, Lsq1;

    .line 433
    .line 434
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 435
    .line 436
    .line 437
    move-result v5

    .line 438
    invoke-virtual {v8, v12, v5}, Lsq1;->h(II)V

    .line 439
    .line 440
    .line 441
    goto/16 :goto_3

    .line 442
    .line 443
    :pswitch_11
    invoke-virtual {v0, v12, v2, v1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 444
    .line 445
    .line 446
    move-result v5

    .line 447
    if-eqz v5, :cond_3

    .line 448
    .line 449
    invoke-static {v9, v10, v1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v5

    .line 453
    check-cast v5, Ljava/lang/Double;

    .line 454
    .line 455
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    .line 456
    .line 457
    .line 458
    move-result-wide v8

    .line 459
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 460
    .line 461
    check-cast v5, Lsq1;

    .line 462
    .line 463
    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 464
    .line 465
    .line 466
    move-result-wide v8

    .line 467
    invoke-virtual {v5, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 468
    .line 469
    .line 470
    goto/16 :goto_3

    .line 471
    .line 472
    :pswitch_12
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v5

    .line 476
    if-eqz v5, :cond_3

    .line 477
    .line 478
    invoke-virtual {v0, v2}, Lur1;->D(I)Ljava/lang/Object;

    .line 479
    .line 480
    .line 481
    move-result-object v8

    .line 482
    check-cast v8, Lpr1;

    .line 483
    .line 484
    iget-object v8, v8, Lpr1;->a:Lv6;

    .line 485
    .line 486
    check-cast v5, Lqr1;

    .line 487
    .line 488
    invoke-virtual {v5}, Lqr1;->entrySet()Ljava/util/Set;

    .line 489
    .line 490
    .line 491
    move-result-object v5

    .line 492
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 493
    .line 494
    .line 495
    move-result-object v5

    .line 496
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 497
    .line 498
    .line 499
    move-result v9

    .line 500
    if-eqz v9, :cond_3

    .line 501
    .line 502
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 503
    .line 504
    .line 505
    move-result-object v9

    .line 506
    check-cast v9, Ljava/util/Map$Entry;

    .line 507
    .line 508
    iget-object v10, v6, Ly31;->j:Ljava/lang/Object;

    .line 509
    .line 510
    check-cast v10, Lsq1;

    .line 511
    .line 512
    const/4 v11, 0x2

    .line 513
    invoke-virtual {v10, v12, v11}, Lsq1;->e(II)V

    .line 514
    .line 515
    .line 516
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 517
    .line 518
    .line 519
    move-result-object v13

    .line 520
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 521
    .line 522
    .line 523
    move-result-object v15

    .line 524
    iget-object v11, v8, Lv6;->j:Ljava/lang/Object;

    .line 525
    .line 526
    check-cast v11, Lts1;

    .line 527
    .line 528
    iget-object v14, v8, Lv6;->k:Ljava/lang/Object;

    .line 529
    .line 530
    check-cast v14, Lts1;

    .line 531
    .line 532
    sget v17, Lxq1;->c:I

    .line 533
    .line 534
    const/16 v17, 0x8

    .line 535
    .line 536
    invoke-static/range {v17 .. v17}, Lsq1;->a(I)I

    .line 537
    .line 538
    .line 539
    move-result v18

    .line 540
    move/from16 v19, v3

    .line 541
    .line 542
    sget-object v3, Lts1;->l:Lts1;

    .line 543
    .line 544
    if-ne v11, v3, :cond_5

    .line 545
    .line 546
    add-int v18, v18, v18

    .line 547
    .line 548
    :cond_5
    sget-object v20, Lus1;->c:Lus1;

    .line 549
    .line 550
    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    .line 551
    .line 552
    .line 553
    move-result v11

    .line 554
    const/16 v20, 0x0

    .line 555
    .line 556
    const-string v21, "There is no way to get here, but the compiler thinks otherwise."

    .line 557
    .line 558
    packed-switch v11, :pswitch_data_1

    .line 559
    .line 560
    .line 561
    invoke-static/range {v21 .. v21}, Loy;->h(Ljava/lang/String;)V

    .line 562
    .line 563
    .line 564
    return-void

    .line 565
    :pswitch_13
    check-cast v13, Ljava/lang/Long;

    .line 566
    .line 567
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    .line 568
    .line 569
    .line 570
    move-result-wide v22

    .line 571
    add-long v24, v22, v22

    .line 572
    .line 573
    shr-long v22, v22, v16

    .line 574
    .line 575
    xor-long v22, v24, v22

    .line 576
    .line 577
    invoke-static/range {v22 .. v23}, Lsq1;->b(J)I

    .line 578
    .line 579
    .line 580
    move-result v11

    .line 581
    :goto_5
    move/from16 v22, v4

    .line 582
    .line 583
    move-object/from16 v23, v5

    .line 584
    .line 585
    move v4, v11

    .line 586
    goto/16 :goto_9

    .line 587
    .line 588
    :pswitch_14
    check-cast v13, Ljava/lang/Integer;

    .line 589
    .line 590
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 591
    .line 592
    .line 593
    move-result v11

    .line 594
    add-int v13, v11, v11

    .line 595
    .line 596
    shr-int/lit8 v11, v11, 0x1f

    .line 597
    .line 598
    xor-int/2addr v11, v13

    .line 599
    invoke-static {v11}, Lsq1;->a(I)I

    .line 600
    .line 601
    .line 602
    move-result v11

    .line 603
    goto :goto_5

    .line 604
    :pswitch_15
    check-cast v13, Ljava/lang/Long;

    .line 605
    .line 606
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 607
    .line 608
    .line 609
    move/from16 v22, v4

    .line 610
    .line 611
    move-object/from16 v23, v5

    .line 612
    .line 613
    :goto_6
    move/from16 v4, v17

    .line 614
    .line 615
    goto/16 :goto_9

    .line 616
    .line 617
    :pswitch_16
    check-cast v13, Ljava/lang/Integer;

    .line 618
    .line 619
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 620
    .line 621
    .line 622
    move/from16 v22, v4

    .line 623
    .line 624
    move-object/from16 v23, v5

    .line 625
    .line 626
    :goto_7
    const/4 v4, 0x4

    .line 627
    goto/16 :goto_9

    .line 628
    .line 629
    :pswitch_17
    instance-of v11, v13, Lq23;

    .line 630
    .line 631
    if-eqz v11, :cond_6

    .line 632
    .line 633
    check-cast v13, Lq23;

    .line 634
    .line 635
    iget v11, v13, Lq23;->c:I

    .line 636
    .line 637
    move/from16 v22, v4

    .line 638
    .line 639
    move-object/from16 v23, v5

    .line 640
    .line 641
    int-to-long v4, v11

    .line 642
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 643
    .line 644
    .line 645
    move-result v4

    .line 646
    goto/16 :goto_9

    .line 647
    .line 648
    :cond_6
    move/from16 v22, v4

    .line 649
    .line 650
    move-object/from16 v23, v5

    .line 651
    .line 652
    check-cast v13, Ljava/lang/Integer;

    .line 653
    .line 654
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 655
    .line 656
    .line 657
    move-result v4

    .line 658
    int-to-long v4, v4

    .line 659
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 660
    .line 661
    .line 662
    move-result v4

    .line 663
    goto/16 :goto_9

    .line 664
    .line 665
    :pswitch_18
    move/from16 v22, v4

    .line 666
    .line 667
    move-object/from16 v23, v5

    .line 668
    .line 669
    check-cast v13, Ljava/lang/Integer;

    .line 670
    .line 671
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 672
    .line 673
    .line 674
    move-result v4

    .line 675
    invoke-static {v4}, Lsq1;->a(I)I

    .line 676
    .line 677
    .line 678
    move-result v4

    .line 679
    goto/16 :goto_9

    .line 680
    .line 681
    :pswitch_19
    move/from16 v22, v4

    .line 682
    .line 683
    move-object/from16 v23, v5

    .line 684
    .line 685
    instance-of v4, v13, Lmq1;

    .line 686
    .line 687
    if-eqz v4, :cond_7

    .line 688
    .line 689
    check-cast v13, Lmq1;

    .line 690
    .line 691
    invoke-virtual {v13}, Lmq1;->b()I

    .line 692
    .line 693
    .line 694
    move-result v4

    .line 695
    invoke-static {v4}, Lsq1;->a(I)I

    .line 696
    .line 697
    .line 698
    move-result v5

    .line 699
    :goto_8
    add-int/2addr v4, v5

    .line 700
    goto/16 :goto_9

    .line 701
    .line 702
    :cond_7
    check-cast v13, [B

    .line 703
    .line 704
    array-length v4, v13

    .line 705
    invoke-static {v4}, Lsq1;->a(I)I

    .line 706
    .line 707
    .line 708
    move-result v5

    .line 709
    goto :goto_8

    .line 710
    :pswitch_1a
    move/from16 v22, v4

    .line 711
    .line 712
    move-object/from16 v23, v5

    .line 713
    .line 714
    instance-of v4, v13, Ljr1;

    .line 715
    .line 716
    if-nez v4, :cond_8

    .line 717
    .line 718
    check-cast v13, Lr23;

    .line 719
    .line 720
    check-cast v13, Lcr1;

    .line 721
    .line 722
    invoke-virtual {v13}, Lcr1;->g()I

    .line 723
    .line 724
    .line 725
    move-result v4

    .line 726
    invoke-static {v4}, Lsq1;->a(I)I

    .line 727
    .line 728
    .line 729
    move-result v5

    .line 730
    goto :goto_8

    .line 731
    :cond_8
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 732
    .line 733
    .line 734
    throw v20

    .line 735
    :pswitch_1b
    move/from16 v22, v4

    .line 736
    .line 737
    move-object/from16 v23, v5

    .line 738
    .line 739
    check-cast v13, Lr23;

    .line 740
    .line 741
    check-cast v13, Lcr1;

    .line 742
    .line 743
    invoke-virtual {v13}, Lcr1;->g()I

    .line 744
    .line 745
    .line 746
    move-result v4

    .line 747
    goto/16 :goto_9

    .line 748
    .line 749
    :pswitch_1c
    move/from16 v22, v4

    .line 750
    .line 751
    move-object/from16 v23, v5

    .line 752
    .line 753
    instance-of v4, v13, Lmq1;

    .line 754
    .line 755
    if-eqz v4, :cond_9

    .line 756
    .line 757
    check-cast v13, Lmq1;

    .line 758
    .line 759
    invoke-virtual {v13}, Lmq1;->b()I

    .line 760
    .line 761
    .line 762
    move-result v4

    .line 763
    invoke-static {v4}, Lsq1;->a(I)I

    .line 764
    .line 765
    .line 766
    move-result v5

    .line 767
    goto :goto_8

    .line 768
    :cond_9
    check-cast v13, Ljava/lang/String;

    .line 769
    .line 770
    invoke-static {v13}, Lss1;->b(Ljava/lang/String;)I

    .line 771
    .line 772
    .line 773
    move-result v4

    .line 774
    invoke-static {v4}, Lsq1;->a(I)I

    .line 775
    .line 776
    .line 777
    move-result v5

    .line 778
    goto :goto_8

    .line 779
    :pswitch_1d
    move/from16 v22, v4

    .line 780
    .line 781
    move-object/from16 v23, v5

    .line 782
    .line 783
    check-cast v13, Ljava/lang/Boolean;

    .line 784
    .line 785
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 786
    .line 787
    .line 788
    const/4 v4, 0x1

    .line 789
    goto :goto_9

    .line 790
    :pswitch_1e
    move/from16 v22, v4

    .line 791
    .line 792
    move-object/from16 v23, v5

    .line 793
    .line 794
    check-cast v13, Ljava/lang/Integer;

    .line 795
    .line 796
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 797
    .line 798
    .line 799
    goto/16 :goto_7

    .line 800
    .line 801
    :pswitch_1f
    move/from16 v22, v4

    .line 802
    .line 803
    move-object/from16 v23, v5

    .line 804
    .line 805
    check-cast v13, Ljava/lang/Long;

    .line 806
    .line 807
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 808
    .line 809
    .line 810
    goto/16 :goto_6

    .line 811
    .line 812
    :pswitch_20
    move/from16 v22, v4

    .line 813
    .line 814
    move-object/from16 v23, v5

    .line 815
    .line 816
    check-cast v13, Ljava/lang/Integer;

    .line 817
    .line 818
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 819
    .line 820
    .line 821
    move-result v4

    .line 822
    int-to-long v4, v4

    .line 823
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 824
    .line 825
    .line 826
    move-result v4

    .line 827
    goto :goto_9

    .line 828
    :pswitch_21
    move/from16 v22, v4

    .line 829
    .line 830
    move-object/from16 v23, v5

    .line 831
    .line 832
    check-cast v13, Ljava/lang/Long;

    .line 833
    .line 834
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    .line 835
    .line 836
    .line 837
    move-result-wide v4

    .line 838
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 839
    .line 840
    .line 841
    move-result v4

    .line 842
    goto :goto_9

    .line 843
    :pswitch_22
    move/from16 v22, v4

    .line 844
    .line 845
    move-object/from16 v23, v5

    .line 846
    .line 847
    check-cast v13, Ljava/lang/Long;

    .line 848
    .line 849
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    .line 850
    .line 851
    .line 852
    move-result-wide v4

    .line 853
    invoke-static {v4, v5}, Lsq1;->b(J)I

    .line 854
    .line 855
    .line 856
    move-result v4

    .line 857
    goto :goto_9

    .line 858
    :pswitch_23
    move/from16 v22, v4

    .line 859
    .line 860
    move-object/from16 v23, v5

    .line 861
    .line 862
    check-cast v13, Ljava/lang/Float;

    .line 863
    .line 864
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 865
    .line 866
    .line 867
    goto/16 :goto_7

    .line 868
    .line 869
    :pswitch_24
    move/from16 v22, v4

    .line 870
    .line 871
    move-object/from16 v23, v5

    .line 872
    .line 873
    check-cast v13, Ljava/lang/Double;

    .line 874
    .line 875
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 876
    .line 877
    .line 878
    goto/16 :goto_6

    .line 879
    .line 880
    :goto_9
    add-int v4, v4, v18

    .line 881
    .line 882
    const/16 v5, 0x10

    .line 883
    .line 884
    invoke-static {v5}, Lsq1;->a(I)I

    .line 885
    .line 886
    .line 887
    move-result v5

    .line 888
    if-ne v14, v3, :cond_a

    .line 889
    .line 890
    add-int/2addr v5, v5

    .line 891
    :cond_a
    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    .line 892
    .line 893
    .line 894
    move-result v3

    .line 895
    packed-switch v3, :pswitch_data_2

    .line 896
    .line 897
    .line 898
    invoke-static/range {v21 .. v21}, Loy;->h(Ljava/lang/String;)V

    .line 899
    .line 900
    .line 901
    return-void

    .line 902
    :pswitch_25
    check-cast v15, Ljava/lang/Long;

    .line 903
    .line 904
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    .line 905
    .line 906
    .line 907
    move-result-wide v13

    .line 908
    add-long v17, v13, v13

    .line 909
    .line 910
    shr-long v13, v13, v16

    .line 911
    .line 912
    xor-long v13, v17, v13

    .line 913
    .line 914
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 915
    .line 916
    .line 917
    move-result v3

    .line 918
    goto/16 :goto_d

    .line 919
    .line 920
    :pswitch_26
    check-cast v15, Ljava/lang/Integer;

    .line 921
    .line 922
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 923
    .line 924
    .line 925
    move-result v3

    .line 926
    add-int v11, v3, v3

    .line 927
    .line 928
    shr-int/lit8 v3, v3, 0x1f

    .line 929
    .line 930
    xor-int/2addr v3, v11

    .line 931
    invoke-static {v3}, Lsq1;->a(I)I

    .line 932
    .line 933
    .line 934
    move-result v3

    .line 935
    goto/16 :goto_d

    .line 936
    .line 937
    :pswitch_27
    check-cast v15, Ljava/lang/Long;

    .line 938
    .line 939
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 940
    .line 941
    .line 942
    :goto_a
    move/from16 v3, v17

    .line 943
    .line 944
    goto/16 :goto_d

    .line 945
    .line 946
    :pswitch_28
    check-cast v15, Ljava/lang/Integer;

    .line 947
    .line 948
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 949
    .line 950
    .line 951
    :goto_b
    const/4 v3, 0x4

    .line 952
    goto/16 :goto_d

    .line 953
    .line 954
    :pswitch_29
    instance-of v3, v15, Lq23;

    .line 955
    .line 956
    if-eqz v3, :cond_b

    .line 957
    .line 958
    check-cast v15, Lq23;

    .line 959
    .line 960
    iget v3, v15, Lq23;->c:I

    .line 961
    .line 962
    int-to-long v13, v3

    .line 963
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 964
    .line 965
    .line 966
    move-result v3

    .line 967
    goto/16 :goto_d

    .line 968
    .line 969
    :cond_b
    check-cast v15, Ljava/lang/Integer;

    .line 970
    .line 971
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 972
    .line 973
    .line 974
    move-result v3

    .line 975
    int-to-long v13, v3

    .line 976
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 977
    .line 978
    .line 979
    move-result v3

    .line 980
    goto/16 :goto_d

    .line 981
    .line 982
    :pswitch_2a
    check-cast v15, Ljava/lang/Integer;

    .line 983
    .line 984
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 985
    .line 986
    .line 987
    move-result v3

    .line 988
    invoke-static {v3}, Lsq1;->a(I)I

    .line 989
    .line 990
    .line 991
    move-result v3

    .line 992
    goto/16 :goto_d

    .line 993
    .line 994
    :pswitch_2b
    instance-of v3, v15, Lmq1;

    .line 995
    .line 996
    if-eqz v3, :cond_c

    .line 997
    .line 998
    check-cast v15, Lmq1;

    .line 999
    .line 1000
    invoke-virtual {v15}, Lmq1;->b()I

    .line 1001
    .line 1002
    .line 1003
    move-result v3

    .line 1004
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1005
    .line 1006
    .line 1007
    move-result v11

    .line 1008
    :goto_c
    add-int/2addr v3, v11

    .line 1009
    goto/16 :goto_d

    .line 1010
    .line 1011
    :cond_c
    check-cast v15, [B

    .line 1012
    .line 1013
    array-length v3, v15

    .line 1014
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1015
    .line 1016
    .line 1017
    move-result v11

    .line 1018
    goto :goto_c

    .line 1019
    :pswitch_2c
    instance-of v3, v15, Ljr1;

    .line 1020
    .line 1021
    if-nez v3, :cond_d

    .line 1022
    .line 1023
    check-cast v15, Lr23;

    .line 1024
    .line 1025
    check-cast v15, Lcr1;

    .line 1026
    .line 1027
    invoke-virtual {v15}, Lcr1;->g()I

    .line 1028
    .line 1029
    .line 1030
    move-result v3

    .line 1031
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1032
    .line 1033
    .line 1034
    move-result v11

    .line 1035
    goto :goto_c

    .line 1036
    :cond_d
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1037
    .line 1038
    .line 1039
    throw v20

    .line 1040
    :pswitch_2d
    check-cast v15, Lr23;

    .line 1041
    .line 1042
    check-cast v15, Lcr1;

    .line 1043
    .line 1044
    invoke-virtual {v15}, Lcr1;->g()I

    .line 1045
    .line 1046
    .line 1047
    move-result v3

    .line 1048
    goto :goto_d

    .line 1049
    :pswitch_2e
    instance-of v3, v15, Lmq1;

    .line 1050
    .line 1051
    if-eqz v3, :cond_e

    .line 1052
    .line 1053
    check-cast v15, Lmq1;

    .line 1054
    .line 1055
    invoke-virtual {v15}, Lmq1;->b()I

    .line 1056
    .line 1057
    .line 1058
    move-result v3

    .line 1059
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1060
    .line 1061
    .line 1062
    move-result v11

    .line 1063
    goto :goto_c

    .line 1064
    :cond_e
    check-cast v15, Ljava/lang/String;

    .line 1065
    .line 1066
    invoke-static {v15}, Lss1;->b(Ljava/lang/String;)I

    .line 1067
    .line 1068
    .line 1069
    move-result v3

    .line 1070
    invoke-static {v3}, Lsq1;->a(I)I

    .line 1071
    .line 1072
    .line 1073
    move-result v11

    .line 1074
    goto :goto_c

    .line 1075
    :pswitch_2f
    check-cast v15, Ljava/lang/Boolean;

    .line 1076
    .line 1077
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1078
    .line 1079
    .line 1080
    const/4 v3, 0x1

    .line 1081
    goto :goto_d

    .line 1082
    :pswitch_30
    check-cast v15, Ljava/lang/Integer;

    .line 1083
    .line 1084
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1085
    .line 1086
    .line 1087
    goto/16 :goto_b

    .line 1088
    .line 1089
    :pswitch_31
    check-cast v15, Ljava/lang/Long;

    .line 1090
    .line 1091
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1092
    .line 1093
    .line 1094
    goto/16 :goto_a

    .line 1095
    .line 1096
    :pswitch_32
    check-cast v15, Ljava/lang/Integer;

    .line 1097
    .line 1098
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 1099
    .line 1100
    .line 1101
    move-result v3

    .line 1102
    int-to-long v13, v3

    .line 1103
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 1104
    .line 1105
    .line 1106
    move-result v3

    .line 1107
    goto :goto_d

    .line 1108
    :pswitch_33
    check-cast v15, Ljava/lang/Long;

    .line 1109
    .line 1110
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    .line 1111
    .line 1112
    .line 1113
    move-result-wide v13

    .line 1114
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 1115
    .line 1116
    .line 1117
    move-result v3

    .line 1118
    goto :goto_d

    .line 1119
    :pswitch_34
    check-cast v15, Ljava/lang/Long;

    .line 1120
    .line 1121
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    .line 1122
    .line 1123
    .line 1124
    move-result-wide v13

    .line 1125
    invoke-static {v13, v14}, Lsq1;->b(J)I

    .line 1126
    .line 1127
    .line 1128
    move-result v3

    .line 1129
    goto :goto_d

    .line 1130
    :pswitch_35
    check-cast v15, Ljava/lang/Float;

    .line 1131
    .line 1132
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1133
    .line 1134
    .line 1135
    goto/16 :goto_b

    .line 1136
    .line 1137
    :pswitch_36
    check-cast v15, Ljava/lang/Double;

    .line 1138
    .line 1139
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1140
    .line 1141
    .line 1142
    goto/16 :goto_a

    .line 1143
    .line 1144
    :goto_d
    add-int/2addr v3, v5

    .line 1145
    add-int/2addr v3, v4

    .line 1146
    invoke-virtual {v10, v3}, Lsq1;->s(I)V

    .line 1147
    .line 1148
    .line 1149
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1150
    .line 1151
    .line 1152
    move-result-object v3

    .line 1153
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1154
    .line 1155
    .line 1156
    move-result-object v4

    .line 1157
    iget-object v5, v8, Lv6;->j:Ljava/lang/Object;

    .line 1158
    .line 1159
    check-cast v5, Lts1;

    .line 1160
    .line 1161
    const/4 v9, 0x1

    .line 1162
    invoke-static {v10, v5, v9, v3}, Lxq1;->b(Lsq1;Lts1;ILjava/lang/Object;)V

    .line 1163
    .line 1164
    .line 1165
    iget-object v3, v8, Lv6;->k:Ljava/lang/Object;

    .line 1166
    .line 1167
    check-cast v3, Lts1;

    .line 1168
    .line 1169
    const/4 v5, 0x2

    .line 1170
    invoke-static {v10, v3, v5, v4}, Lxq1;->b(Lsq1;Lts1;ILjava/lang/Object;)V

    .line 1171
    .line 1172
    .line 1173
    move/from16 v3, v19

    .line 1174
    .line 1175
    move/from16 v4, v22

    .line 1176
    .line 1177
    move-object/from16 v5, v23

    .line 1178
    .line 1179
    const/4 v14, 0x1

    .line 1180
    const/4 v15, 0x4

    .line 1181
    goto/16 :goto_4

    .line 1182
    .line 1183
    :pswitch_37
    move/from16 v19, v3

    .line 1184
    .line 1185
    move/from16 v22, v4

    .line 1186
    .line 1187
    aget v3, v5, v2

    .line 1188
    .line 1189
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1190
    .line 1191
    .line 1192
    move-result-object v4

    .line 1193
    check-cast v4, Ljava/util/List;

    .line 1194
    .line 1195
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v5

    .line 1199
    sget-object v9, Lfs1;->a:Ly62;

    .line 1200
    .line 1201
    if-eqz v4, :cond_f

    .line 1202
    .line 1203
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 1204
    .line 1205
    .line 1206
    move-result v9

    .line 1207
    if-nez v9, :cond_f

    .line 1208
    .line 1209
    const/4 v9, 0x0

    .line 1210
    :goto_e
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1211
    .line 1212
    .line 1213
    move-result v10

    .line 1214
    if-ge v9, v10, :cond_f

    .line 1215
    .line 1216
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v10

    .line 1220
    iget-object v11, v6, Ly31;->j:Ljava/lang/Object;

    .line 1221
    .line 1222
    check-cast v11, Lsq1;

    .line 1223
    .line 1224
    check-cast v10, Lr23;

    .line 1225
    .line 1226
    invoke-virtual {v11, v3, v8}, Lsq1;->e(II)V

    .line 1227
    .line 1228
    .line 1229
    invoke-interface {v5, v10, v6}, Les1;->h(Ljava/lang/Object;Ly31;)V

    .line 1230
    .line 1231
    .line 1232
    const/4 v10, 0x4

    .line 1233
    invoke-virtual {v11, v3, v10}, Lsq1;->e(II)V

    .line 1234
    .line 1235
    .line 1236
    add-int/lit8 v9, v9, 0x1

    .line 1237
    .line 1238
    goto :goto_e

    .line 1239
    :cond_f
    :goto_f
    move/from16 v3, v19

    .line 1240
    .line 1241
    move/from16 v4, v22

    .line 1242
    .line 1243
    goto/16 :goto_3

    .line 1244
    .line 1245
    :pswitch_38
    move/from16 v19, v3

    .line 1246
    .line 1247
    move/from16 v22, v4

    .line 1248
    .line 1249
    aget v3, v5, v2

    .line 1250
    .line 1251
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1252
    .line 1253
    .line 1254
    move-result-object v4

    .line 1255
    check-cast v4, Ljava/util/List;

    .line 1256
    .line 1257
    const/4 v8, 0x1

    .line 1258
    invoke-static {v3, v4, v6, v8}, Lfs1;->h(ILjava/util/List;Ly31;Z)V

    .line 1259
    .line 1260
    .line 1261
    goto :goto_f

    .line 1262
    :pswitch_39
    move/from16 v19, v3

    .line 1263
    .line 1264
    move/from16 v22, v4

    .line 1265
    .line 1266
    move v8, v14

    .line 1267
    aget v3, v5, v2

    .line 1268
    .line 1269
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1270
    .line 1271
    .line 1272
    move-result-object v4

    .line 1273
    check-cast v4, Ljava/util/List;

    .line 1274
    .line 1275
    invoke-static {v3, v4, v6, v8}, Lfs1;->m(ILjava/util/List;Ly31;Z)V

    .line 1276
    .line 1277
    .line 1278
    goto :goto_f

    .line 1279
    :pswitch_3a
    move/from16 v19, v3

    .line 1280
    .line 1281
    move/from16 v22, v4

    .line 1282
    .line 1283
    move v8, v14

    .line 1284
    aget v3, v5, v2

    .line 1285
    .line 1286
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1287
    .line 1288
    .line 1289
    move-result-object v4

    .line 1290
    check-cast v4, Ljava/util/List;

    .line 1291
    .line 1292
    invoke-static {v3, v4, v6, v8}, Lfs1;->j(ILjava/util/List;Ly31;Z)V

    .line 1293
    .line 1294
    .line 1295
    goto :goto_f

    .line 1296
    :pswitch_3b
    move/from16 v19, v3

    .line 1297
    .line 1298
    move/from16 v22, v4

    .line 1299
    .line 1300
    move v8, v14

    .line 1301
    aget v3, v5, v2

    .line 1302
    .line 1303
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v4

    .line 1307
    check-cast v4, Ljava/util/List;

    .line 1308
    .line 1309
    invoke-static {v3, v4, v6, v8}, Lfs1;->o(ILjava/util/List;Ly31;Z)V

    .line 1310
    .line 1311
    .line 1312
    goto :goto_f

    .line 1313
    :pswitch_3c
    move/from16 v19, v3

    .line 1314
    .line 1315
    move/from16 v22, v4

    .line 1316
    .line 1317
    move v8, v14

    .line 1318
    aget v3, v5, v2

    .line 1319
    .line 1320
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1321
    .line 1322
    .line 1323
    move-result-object v4

    .line 1324
    check-cast v4, Ljava/util/List;

    .line 1325
    .line 1326
    invoke-static {v3, v4, v6, v8}, Lfs1;->p(ILjava/util/List;Ly31;Z)V

    .line 1327
    .line 1328
    .line 1329
    goto :goto_f

    .line 1330
    :pswitch_3d
    move/from16 v19, v3

    .line 1331
    .line 1332
    move/from16 v22, v4

    .line 1333
    .line 1334
    move v8, v14

    .line 1335
    aget v3, v5, v2

    .line 1336
    .line 1337
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1338
    .line 1339
    .line 1340
    move-result-object v4

    .line 1341
    check-cast v4, Ljava/util/List;

    .line 1342
    .line 1343
    invoke-static {v3, v4, v6, v8}, Lfs1;->l(ILjava/util/List;Ly31;Z)V

    .line 1344
    .line 1345
    .line 1346
    goto :goto_f

    .line 1347
    :pswitch_3e
    move/from16 v19, v3

    .line 1348
    .line 1349
    move/from16 v22, v4

    .line 1350
    .line 1351
    move v8, v14

    .line 1352
    aget v3, v5, v2

    .line 1353
    .line 1354
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1355
    .line 1356
    .line 1357
    move-result-object v4

    .line 1358
    check-cast v4, Ljava/util/List;

    .line 1359
    .line 1360
    invoke-static {v3, v4, v6, v8}, Lfs1;->q(ILjava/util/List;Ly31;Z)V

    .line 1361
    .line 1362
    .line 1363
    goto :goto_f

    .line 1364
    :pswitch_3f
    move/from16 v19, v3

    .line 1365
    .line 1366
    move/from16 v22, v4

    .line 1367
    .line 1368
    move v8, v14

    .line 1369
    aget v3, v5, v2

    .line 1370
    .line 1371
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1372
    .line 1373
    .line 1374
    move-result-object v4

    .line 1375
    check-cast v4, Ljava/util/List;

    .line 1376
    .line 1377
    invoke-static {v3, v4, v6, v8}, Lfs1;->n(ILjava/util/List;Ly31;Z)V

    .line 1378
    .line 1379
    .line 1380
    goto/16 :goto_f

    .line 1381
    .line 1382
    :pswitch_40
    move/from16 v19, v3

    .line 1383
    .line 1384
    move/from16 v22, v4

    .line 1385
    .line 1386
    move v8, v14

    .line 1387
    aget v3, v5, v2

    .line 1388
    .line 1389
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1390
    .line 1391
    .line 1392
    move-result-object v4

    .line 1393
    check-cast v4, Ljava/util/List;

    .line 1394
    .line 1395
    invoke-static {v3, v4, v6, v8}, Lfs1;->i(ILjava/util/List;Ly31;Z)V

    .line 1396
    .line 1397
    .line 1398
    goto/16 :goto_f

    .line 1399
    .line 1400
    :pswitch_41
    move/from16 v19, v3

    .line 1401
    .line 1402
    move/from16 v22, v4

    .line 1403
    .line 1404
    move v8, v14

    .line 1405
    aget v3, v5, v2

    .line 1406
    .line 1407
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v4

    .line 1411
    check-cast v4, Ljava/util/List;

    .line 1412
    .line 1413
    invoke-static {v3, v4, v6, v8}, Lfs1;->k(ILjava/util/List;Ly31;Z)V

    .line 1414
    .line 1415
    .line 1416
    goto/16 :goto_f

    .line 1417
    .line 1418
    :pswitch_42
    move/from16 v19, v3

    .line 1419
    .line 1420
    move/from16 v22, v4

    .line 1421
    .line 1422
    move v8, v14

    .line 1423
    aget v3, v5, v2

    .line 1424
    .line 1425
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1426
    .line 1427
    .line 1428
    move-result-object v4

    .line 1429
    check-cast v4, Ljava/util/List;

    .line 1430
    .line 1431
    invoke-static {v3, v4, v6, v8}, Lfs1;->g(ILjava/util/List;Ly31;Z)V

    .line 1432
    .line 1433
    .line 1434
    goto/16 :goto_f

    .line 1435
    .line 1436
    :pswitch_43
    move/from16 v19, v3

    .line 1437
    .line 1438
    move/from16 v22, v4

    .line 1439
    .line 1440
    move v8, v14

    .line 1441
    aget v3, v5, v2

    .line 1442
    .line 1443
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v4

    .line 1447
    check-cast v4, Ljava/util/List;

    .line 1448
    .line 1449
    invoke-static {v3, v4, v6, v8}, Lfs1;->f(ILjava/util/List;Ly31;Z)V

    .line 1450
    .line 1451
    .line 1452
    goto/16 :goto_f

    .line 1453
    .line 1454
    :pswitch_44
    move/from16 v19, v3

    .line 1455
    .line 1456
    move/from16 v22, v4

    .line 1457
    .line 1458
    move v8, v14

    .line 1459
    aget v3, v5, v2

    .line 1460
    .line 1461
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1462
    .line 1463
    .line 1464
    move-result-object v4

    .line 1465
    check-cast v4, Ljava/util/List;

    .line 1466
    .line 1467
    invoke-static {v3, v4, v6, v8}, Lfs1;->e(ILjava/util/List;Ly31;Z)V

    .line 1468
    .line 1469
    .line 1470
    goto/16 :goto_f

    .line 1471
    .line 1472
    :pswitch_45
    move/from16 v19, v3

    .line 1473
    .line 1474
    move/from16 v22, v4

    .line 1475
    .line 1476
    move v8, v14

    .line 1477
    aget v3, v5, v2

    .line 1478
    .line 1479
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1480
    .line 1481
    .line 1482
    move-result-object v4

    .line 1483
    check-cast v4, Ljava/util/List;

    .line 1484
    .line 1485
    invoke-static {v3, v4, v6, v8}, Lfs1;->d(ILjava/util/List;Ly31;Z)V

    .line 1486
    .line 1487
    .line 1488
    goto/16 :goto_f

    .line 1489
    .line 1490
    :pswitch_46
    move/from16 v19, v3

    .line 1491
    .line 1492
    move/from16 v22, v4

    .line 1493
    .line 1494
    aget v3, v5, v2

    .line 1495
    .line 1496
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1497
    .line 1498
    .line 1499
    move-result-object v4

    .line 1500
    check-cast v4, Ljava/util/List;

    .line 1501
    .line 1502
    const/4 v8, 0x0

    .line 1503
    invoke-static {v3, v4, v6, v8}, Lfs1;->h(ILjava/util/List;Ly31;Z)V

    .line 1504
    .line 1505
    .line 1506
    :goto_10
    move v11, v8

    .line 1507
    :goto_11
    move/from16 v3, v19

    .line 1508
    .line 1509
    move/from16 v4, v22

    .line 1510
    .line 1511
    goto/16 :goto_15

    .line 1512
    .line 1513
    :pswitch_47
    move/from16 v19, v3

    .line 1514
    .line 1515
    move/from16 v22, v4

    .line 1516
    .line 1517
    const/4 v8, 0x0

    .line 1518
    aget v3, v5, v2

    .line 1519
    .line 1520
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1521
    .line 1522
    .line 1523
    move-result-object v4

    .line 1524
    check-cast v4, Ljava/util/List;

    .line 1525
    .line 1526
    invoke-static {v3, v4, v6, v8}, Lfs1;->m(ILjava/util/List;Ly31;Z)V

    .line 1527
    .line 1528
    .line 1529
    goto :goto_10

    .line 1530
    :pswitch_48
    move/from16 v19, v3

    .line 1531
    .line 1532
    move/from16 v22, v4

    .line 1533
    .line 1534
    const/4 v8, 0x0

    .line 1535
    aget v3, v5, v2

    .line 1536
    .line 1537
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1538
    .line 1539
    .line 1540
    move-result-object v4

    .line 1541
    check-cast v4, Ljava/util/List;

    .line 1542
    .line 1543
    invoke-static {v3, v4, v6, v8}, Lfs1;->j(ILjava/util/List;Ly31;Z)V

    .line 1544
    .line 1545
    .line 1546
    goto :goto_10

    .line 1547
    :pswitch_49
    move/from16 v19, v3

    .line 1548
    .line 1549
    move/from16 v22, v4

    .line 1550
    .line 1551
    const/4 v8, 0x0

    .line 1552
    aget v3, v5, v2

    .line 1553
    .line 1554
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1555
    .line 1556
    .line 1557
    move-result-object v4

    .line 1558
    check-cast v4, Ljava/util/List;

    .line 1559
    .line 1560
    invoke-static {v3, v4, v6, v8}, Lfs1;->o(ILjava/util/List;Ly31;Z)V

    .line 1561
    .line 1562
    .line 1563
    goto :goto_10

    .line 1564
    :pswitch_4a
    move/from16 v19, v3

    .line 1565
    .line 1566
    move/from16 v22, v4

    .line 1567
    .line 1568
    const/4 v8, 0x0

    .line 1569
    aget v3, v5, v2

    .line 1570
    .line 1571
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1572
    .line 1573
    .line 1574
    move-result-object v4

    .line 1575
    check-cast v4, Ljava/util/List;

    .line 1576
    .line 1577
    invoke-static {v3, v4, v6, v8}, Lfs1;->p(ILjava/util/List;Ly31;Z)V

    .line 1578
    .line 1579
    .line 1580
    goto :goto_10

    .line 1581
    :pswitch_4b
    move/from16 v19, v3

    .line 1582
    .line 1583
    move/from16 v22, v4

    .line 1584
    .line 1585
    const/4 v8, 0x0

    .line 1586
    aget v3, v5, v2

    .line 1587
    .line 1588
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1589
    .line 1590
    .line 1591
    move-result-object v4

    .line 1592
    check-cast v4, Ljava/util/List;

    .line 1593
    .line 1594
    invoke-static {v3, v4, v6, v8}, Lfs1;->l(ILjava/util/List;Ly31;Z)V

    .line 1595
    .line 1596
    .line 1597
    goto :goto_10

    .line 1598
    :pswitch_4c
    move/from16 v19, v3

    .line 1599
    .line 1600
    move/from16 v22, v4

    .line 1601
    .line 1602
    aget v3, v5, v2

    .line 1603
    .line 1604
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v4

    .line 1608
    check-cast v4, Ljava/util/List;

    .line 1609
    .line 1610
    sget-object v5, Lfs1;->a:Ly62;

    .line 1611
    .line 1612
    if-eqz v4, :cond_f

    .line 1613
    .line 1614
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 1615
    .line 1616
    .line 1617
    move-result v5

    .line 1618
    if-nez v5, :cond_f

    .line 1619
    .line 1620
    const/4 v8, 0x0

    .line 1621
    :goto_12
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1622
    .line 1623
    .line 1624
    move-result v5

    .line 1625
    if-ge v8, v5, :cond_f

    .line 1626
    .line 1627
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 1628
    .line 1629
    check-cast v5, Lsq1;

    .line 1630
    .line 1631
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1632
    .line 1633
    .line 1634
    move-result-object v9

    .line 1635
    check-cast v9, Lmq1;

    .line 1636
    .line 1637
    invoke-virtual {v5, v3, v9}, Lsq1;->m(ILmq1;)V

    .line 1638
    .line 1639
    .line 1640
    add-int/lit8 v8, v8, 0x1

    .line 1641
    .line 1642
    goto :goto_12

    .line 1643
    :pswitch_4d
    move/from16 v19, v3

    .line 1644
    .line 1645
    move/from16 v22, v4

    .line 1646
    .line 1647
    aget v3, v5, v2

    .line 1648
    .line 1649
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1650
    .line 1651
    .line 1652
    move-result-object v4

    .line 1653
    check-cast v4, Ljava/util/List;

    .line 1654
    .line 1655
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 1656
    .line 1657
    .line 1658
    move-result-object v5

    .line 1659
    sget-object v8, Lfs1;->a:Ly62;

    .line 1660
    .line 1661
    if-eqz v4, :cond_f

    .line 1662
    .line 1663
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 1664
    .line 1665
    .line 1666
    move-result v8

    .line 1667
    if-nez v8, :cond_f

    .line 1668
    .line 1669
    const/4 v8, 0x0

    .line 1670
    :goto_13
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1671
    .line 1672
    .line 1673
    move-result v9

    .line 1674
    if-ge v8, v9, :cond_f

    .line 1675
    .line 1676
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1677
    .line 1678
    .line 1679
    move-result-object v9

    .line 1680
    invoke-virtual {v6, v3, v9, v5}, Ly31;->E(ILjava/lang/Object;Les1;)V

    .line 1681
    .line 1682
    .line 1683
    add-int/lit8 v8, v8, 0x1

    .line 1684
    .line 1685
    goto :goto_13

    .line 1686
    :pswitch_4e
    move/from16 v19, v3

    .line 1687
    .line 1688
    move/from16 v22, v4

    .line 1689
    .line 1690
    aget v3, v5, v2

    .line 1691
    .line 1692
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1693
    .line 1694
    .line 1695
    move-result-object v4

    .line 1696
    check-cast v4, Ljava/util/List;

    .line 1697
    .line 1698
    sget-object v5, Lfs1;->a:Ly62;

    .line 1699
    .line 1700
    if-eqz v4, :cond_f

    .line 1701
    .line 1702
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 1703
    .line 1704
    .line 1705
    move-result v5

    .line 1706
    if-nez v5, :cond_f

    .line 1707
    .line 1708
    const/4 v8, 0x0

    .line 1709
    :goto_14
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1710
    .line 1711
    .line 1712
    move-result v5

    .line 1713
    if-ge v8, v5, :cond_f

    .line 1714
    .line 1715
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 1716
    .line 1717
    check-cast v5, Lsq1;

    .line 1718
    .line 1719
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1720
    .line 1721
    .line 1722
    move-result-object v9

    .line 1723
    check-cast v9, Ljava/lang/String;

    .line 1724
    .line 1725
    invoke-virtual {v5, v3, v9}, Lsq1;->l(ILjava/lang/String;)V

    .line 1726
    .line 1727
    .line 1728
    add-int/lit8 v8, v8, 0x1

    .line 1729
    .line 1730
    goto :goto_14

    .line 1731
    :pswitch_4f
    move/from16 v19, v3

    .line 1732
    .line 1733
    move/from16 v22, v4

    .line 1734
    .line 1735
    aget v3, v5, v2

    .line 1736
    .line 1737
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1738
    .line 1739
    .line 1740
    move-result-object v4

    .line 1741
    check-cast v4, Ljava/util/List;

    .line 1742
    .line 1743
    const/4 v11, 0x0

    .line 1744
    invoke-static {v3, v4, v6, v11}, Lfs1;->q(ILjava/util/List;Ly31;Z)V

    .line 1745
    .line 1746
    .line 1747
    goto/16 :goto_11

    .line 1748
    .line 1749
    :pswitch_50
    move/from16 v19, v3

    .line 1750
    .line 1751
    move/from16 v22, v4

    .line 1752
    .line 1753
    const/4 v11, 0x0

    .line 1754
    aget v3, v5, v2

    .line 1755
    .line 1756
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1757
    .line 1758
    .line 1759
    move-result-object v4

    .line 1760
    check-cast v4, Ljava/util/List;

    .line 1761
    .line 1762
    invoke-static {v3, v4, v6, v11}, Lfs1;->n(ILjava/util/List;Ly31;Z)V

    .line 1763
    .line 1764
    .line 1765
    goto/16 :goto_11

    .line 1766
    .line 1767
    :pswitch_51
    move/from16 v19, v3

    .line 1768
    .line 1769
    move/from16 v22, v4

    .line 1770
    .line 1771
    const/4 v11, 0x0

    .line 1772
    aget v3, v5, v2

    .line 1773
    .line 1774
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1775
    .line 1776
    .line 1777
    move-result-object v4

    .line 1778
    check-cast v4, Ljava/util/List;

    .line 1779
    .line 1780
    invoke-static {v3, v4, v6, v11}, Lfs1;->i(ILjava/util/List;Ly31;Z)V

    .line 1781
    .line 1782
    .line 1783
    goto/16 :goto_11

    .line 1784
    .line 1785
    :pswitch_52
    move/from16 v19, v3

    .line 1786
    .line 1787
    move/from16 v22, v4

    .line 1788
    .line 1789
    const/4 v11, 0x0

    .line 1790
    aget v3, v5, v2

    .line 1791
    .line 1792
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1793
    .line 1794
    .line 1795
    move-result-object v4

    .line 1796
    check-cast v4, Ljava/util/List;

    .line 1797
    .line 1798
    invoke-static {v3, v4, v6, v11}, Lfs1;->k(ILjava/util/List;Ly31;Z)V

    .line 1799
    .line 1800
    .line 1801
    goto/16 :goto_11

    .line 1802
    .line 1803
    :pswitch_53
    move/from16 v19, v3

    .line 1804
    .line 1805
    move/from16 v22, v4

    .line 1806
    .line 1807
    const/4 v11, 0x0

    .line 1808
    aget v3, v5, v2

    .line 1809
    .line 1810
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1811
    .line 1812
    .line 1813
    move-result-object v4

    .line 1814
    check-cast v4, Ljava/util/List;

    .line 1815
    .line 1816
    invoke-static {v3, v4, v6, v11}, Lfs1;->g(ILjava/util/List;Ly31;Z)V

    .line 1817
    .line 1818
    .line 1819
    goto/16 :goto_11

    .line 1820
    .line 1821
    :pswitch_54
    move/from16 v19, v3

    .line 1822
    .line 1823
    move/from16 v22, v4

    .line 1824
    .line 1825
    const/4 v11, 0x0

    .line 1826
    aget v3, v5, v2

    .line 1827
    .line 1828
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1829
    .line 1830
    .line 1831
    move-result-object v4

    .line 1832
    check-cast v4, Ljava/util/List;

    .line 1833
    .line 1834
    invoke-static {v3, v4, v6, v11}, Lfs1;->f(ILjava/util/List;Ly31;Z)V

    .line 1835
    .line 1836
    .line 1837
    goto/16 :goto_11

    .line 1838
    .line 1839
    :pswitch_55
    move/from16 v19, v3

    .line 1840
    .line 1841
    move/from16 v22, v4

    .line 1842
    .line 1843
    const/4 v11, 0x0

    .line 1844
    aget v3, v5, v2

    .line 1845
    .line 1846
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1847
    .line 1848
    .line 1849
    move-result-object v4

    .line 1850
    check-cast v4, Ljava/util/List;

    .line 1851
    .line 1852
    invoke-static {v3, v4, v6, v11}, Lfs1;->e(ILjava/util/List;Ly31;Z)V

    .line 1853
    .line 1854
    .line 1855
    goto/16 :goto_11

    .line 1856
    .line 1857
    :pswitch_56
    move/from16 v19, v3

    .line 1858
    .line 1859
    move/from16 v22, v4

    .line 1860
    .line 1861
    const/4 v11, 0x0

    .line 1862
    aget v3, v5, v2

    .line 1863
    .line 1864
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1865
    .line 1866
    .line 1867
    move-result-object v4

    .line 1868
    check-cast v4, Ljava/util/List;

    .line 1869
    .line 1870
    invoke-static {v3, v4, v6, v11}, Lfs1;->d(ILjava/util/List;Ly31;Z)V

    .line 1871
    .line 1872
    .line 1873
    goto/16 :goto_11

    .line 1874
    .line 1875
    :pswitch_57
    move v5, v13

    .line 1876
    const/4 v11, 0x0

    .line 1877
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 1878
    .line 1879
    .line 1880
    move-result v5

    .line 1881
    if-eqz v5, :cond_11

    .line 1882
    .line 1883
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1884
    .line 1885
    .line 1886
    move-result-object v5

    .line 1887
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 1888
    .line 1889
    .line 1890
    move-result-object v9

    .line 1891
    iget-object v10, v6, Ly31;->j:Ljava/lang/Object;

    .line 1892
    .line 1893
    check-cast v10, Lsq1;

    .line 1894
    .line 1895
    check-cast v5, Lr23;

    .line 1896
    .line 1897
    invoke-virtual {v10, v12, v8}, Lsq1;->e(II)V

    .line 1898
    .line 1899
    .line 1900
    invoke-interface {v9, v5, v6}, Les1;->h(Ljava/lang/Object;Ly31;)V

    .line 1901
    .line 1902
    .line 1903
    const/4 v5, 0x4

    .line 1904
    invoke-virtual {v10, v12, v5}, Lsq1;->e(II)V

    .line 1905
    .line 1906
    .line 1907
    goto/16 :goto_15

    .line 1908
    .line 1909
    :pswitch_58
    move v5, v13

    .line 1910
    const/4 v11, 0x0

    .line 1911
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 1912
    .line 1913
    .line 1914
    move-result v5

    .line 1915
    if-eqz v5, :cond_11

    .line 1916
    .line 1917
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1918
    .line 1919
    .line 1920
    move-result-wide v8

    .line 1921
    add-long v13, v8, v8

    .line 1922
    .line 1923
    shr-long v8, v8, v16

    .line 1924
    .line 1925
    xor-long/2addr v8, v13

    .line 1926
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 1927
    .line 1928
    check-cast v0, Lsq1;

    .line 1929
    .line 1930
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 1931
    .line 1932
    .line 1933
    goto/16 :goto_15

    .line 1934
    .line 1935
    :pswitch_59
    move v5, v13

    .line 1936
    const/4 v11, 0x0

    .line 1937
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 1938
    .line 1939
    .line 1940
    move-result v5

    .line 1941
    if-eqz v5, :cond_11

    .line 1942
    .line 1943
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1944
    .line 1945
    .line 1946
    move-result v0

    .line 1947
    add-int v5, v0, v0

    .line 1948
    .line 1949
    shr-int/lit8 v0, v0, 0x1f

    .line 1950
    .line 1951
    xor-int/2addr v0, v5

    .line 1952
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 1953
    .line 1954
    check-cast v5, Lsq1;

    .line 1955
    .line 1956
    invoke-virtual {v5, v12, v0}, Lsq1;->g(II)V

    .line 1957
    .line 1958
    .line 1959
    goto/16 :goto_15

    .line 1960
    .line 1961
    :pswitch_5a
    move v5, v13

    .line 1962
    const/4 v11, 0x0

    .line 1963
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 1964
    .line 1965
    .line 1966
    move-result v5

    .line 1967
    if-eqz v5, :cond_11

    .line 1968
    .line 1969
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1970
    .line 1971
    .line 1972
    move-result-wide v8

    .line 1973
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 1974
    .line 1975
    check-cast v0, Lsq1;

    .line 1976
    .line 1977
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 1978
    .line 1979
    .line 1980
    goto/16 :goto_15

    .line 1981
    .line 1982
    :pswitch_5b
    move v5, v13

    .line 1983
    const/4 v11, 0x0

    .line 1984
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 1985
    .line 1986
    .line 1987
    move-result v5

    .line 1988
    if-eqz v5, :cond_11

    .line 1989
    .line 1990
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1991
    .line 1992
    .line 1993
    move-result v0

    .line 1994
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 1995
    .line 1996
    check-cast v5, Lsq1;

    .line 1997
    .line 1998
    invoke-virtual {v5, v12, v0}, Lsq1;->h(II)V

    .line 1999
    .line 2000
    .line 2001
    goto/16 :goto_15

    .line 2002
    .line 2003
    :pswitch_5c
    move v5, v13

    .line 2004
    const/4 v11, 0x0

    .line 2005
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2006
    .line 2007
    .line 2008
    move-result v5

    .line 2009
    if-eqz v5, :cond_11

    .line 2010
    .line 2011
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2012
    .line 2013
    .line 2014
    move-result v0

    .line 2015
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2016
    .line 2017
    check-cast v5, Lsq1;

    .line 2018
    .line 2019
    invoke-virtual {v5, v12, v0}, Lsq1;->f(II)V

    .line 2020
    .line 2021
    .line 2022
    goto/16 :goto_15

    .line 2023
    .line 2024
    :pswitch_5d
    move v5, v13

    .line 2025
    const/4 v11, 0x0

    .line 2026
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2027
    .line 2028
    .line 2029
    move-result v5

    .line 2030
    if-eqz v5, :cond_11

    .line 2031
    .line 2032
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2033
    .line 2034
    .line 2035
    move-result v0

    .line 2036
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2037
    .line 2038
    check-cast v5, Lsq1;

    .line 2039
    .line 2040
    invoke-virtual {v5, v12, v0}, Lsq1;->g(II)V

    .line 2041
    .line 2042
    .line 2043
    goto/16 :goto_15

    .line 2044
    .line 2045
    :pswitch_5e
    move v5, v13

    .line 2046
    const/4 v11, 0x0

    .line 2047
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2048
    .line 2049
    .line 2050
    move-result v5

    .line 2051
    if-eqz v5, :cond_11

    .line 2052
    .line 2053
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2054
    .line 2055
    .line 2056
    move-result-object v0

    .line 2057
    check-cast v0, Lmq1;

    .line 2058
    .line 2059
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2060
    .line 2061
    check-cast v5, Lsq1;

    .line 2062
    .line 2063
    invoke-virtual {v5, v12, v0}, Lsq1;->m(ILmq1;)V

    .line 2064
    .line 2065
    .line 2066
    goto/16 :goto_15

    .line 2067
    .line 2068
    :pswitch_5f
    move v5, v13

    .line 2069
    const/4 v11, 0x0

    .line 2070
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2071
    .line 2072
    .line 2073
    move-result v5

    .line 2074
    if-eqz v5, :cond_11

    .line 2075
    .line 2076
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2077
    .line 2078
    .line 2079
    move-result-object v5

    .line 2080
    invoke-virtual {v0, v2}, Lur1;->C(I)Les1;

    .line 2081
    .line 2082
    .line 2083
    move-result-object v8

    .line 2084
    invoke-virtual {v6, v12, v5, v8}, Ly31;->E(ILjava/lang/Object;Les1;)V

    .line 2085
    .line 2086
    .line 2087
    goto/16 :goto_15

    .line 2088
    .line 2089
    :pswitch_60
    move v5, v13

    .line 2090
    const/4 v11, 0x0

    .line 2091
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2092
    .line 2093
    .line 2094
    move-result v5

    .line 2095
    if-eqz v5, :cond_11

    .line 2096
    .line 2097
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2098
    .line 2099
    .line 2100
    move-result-object v0

    .line 2101
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2102
    .line 2103
    check-cast v5, Lsq1;

    .line 2104
    .line 2105
    instance-of v8, v0, Ljava/lang/String;

    .line 2106
    .line 2107
    if-eqz v8, :cond_10

    .line 2108
    .line 2109
    check-cast v0, Ljava/lang/String;

    .line 2110
    .line 2111
    invoke-virtual {v5, v12, v0}, Lsq1;->l(ILjava/lang/String;)V

    .line 2112
    .line 2113
    .line 2114
    goto/16 :goto_15

    .line 2115
    .line 2116
    :cond_10
    check-cast v0, Lmq1;

    .line 2117
    .line 2118
    invoke-virtual {v5, v12, v0}, Lsq1;->m(ILmq1;)V

    .line 2119
    .line 2120
    .line 2121
    goto/16 :goto_15

    .line 2122
    .line 2123
    :pswitch_61
    move v5, v13

    .line 2124
    const/4 v11, 0x0

    .line 2125
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2126
    .line 2127
    .line 2128
    move-result v5

    .line 2129
    if-eqz v5, :cond_11

    .line 2130
    .line 2131
    sget-object v0, Lns1;->c:Lso1;

    .line 2132
    .line 2133
    invoke-virtual {v0, v9, v10, v1}, Lso1;->i(JLjava/lang/Object;)Z

    .line 2134
    .line 2135
    .line 2136
    move-result v0

    .line 2137
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2138
    .line 2139
    check-cast v5, Lsq1;

    .line 2140
    .line 2141
    invoke-virtual {v5, v12, v0}, Lsq1;->k(IZ)V

    .line 2142
    .line 2143
    .line 2144
    goto/16 :goto_15

    .line 2145
    .line 2146
    :pswitch_62
    move v5, v13

    .line 2147
    const/4 v11, 0x0

    .line 2148
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2149
    .line 2150
    .line 2151
    move-result v5

    .line 2152
    if-eqz v5, :cond_11

    .line 2153
    .line 2154
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2155
    .line 2156
    .line 2157
    move-result v0

    .line 2158
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2159
    .line 2160
    check-cast v5, Lsq1;

    .line 2161
    .line 2162
    invoke-virtual {v5, v12, v0}, Lsq1;->h(II)V

    .line 2163
    .line 2164
    .line 2165
    goto/16 :goto_15

    .line 2166
    .line 2167
    :pswitch_63
    move v5, v13

    .line 2168
    const/4 v11, 0x0

    .line 2169
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2170
    .line 2171
    .line 2172
    move-result v5

    .line 2173
    if-eqz v5, :cond_11

    .line 2174
    .line 2175
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2176
    .line 2177
    .line 2178
    move-result-wide v8

    .line 2179
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 2180
    .line 2181
    check-cast v0, Lsq1;

    .line 2182
    .line 2183
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 2184
    .line 2185
    .line 2186
    goto/16 :goto_15

    .line 2187
    .line 2188
    :pswitch_64
    move v5, v13

    .line 2189
    const/4 v11, 0x0

    .line 2190
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2191
    .line 2192
    .line 2193
    move-result v5

    .line 2194
    if-eqz v5, :cond_11

    .line 2195
    .line 2196
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 2197
    .line 2198
    .line 2199
    move-result v0

    .line 2200
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2201
    .line 2202
    check-cast v5, Lsq1;

    .line 2203
    .line 2204
    invoke-virtual {v5, v12, v0}, Lsq1;->f(II)V

    .line 2205
    .line 2206
    .line 2207
    goto :goto_15

    .line 2208
    :pswitch_65
    move v5, v13

    .line 2209
    const/4 v11, 0x0

    .line 2210
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2211
    .line 2212
    .line 2213
    move-result v5

    .line 2214
    if-eqz v5, :cond_11

    .line 2215
    .line 2216
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2217
    .line 2218
    .line 2219
    move-result-wide v8

    .line 2220
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 2221
    .line 2222
    check-cast v0, Lsq1;

    .line 2223
    .line 2224
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 2225
    .line 2226
    .line 2227
    goto :goto_15

    .line 2228
    :pswitch_66
    move v5, v13

    .line 2229
    const/4 v11, 0x0

    .line 2230
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2231
    .line 2232
    .line 2233
    move-result v5

    .line 2234
    if-eqz v5, :cond_11

    .line 2235
    .line 2236
    invoke-virtual {v7, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 2237
    .line 2238
    .line 2239
    move-result-wide v8

    .line 2240
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 2241
    .line 2242
    check-cast v0, Lsq1;

    .line 2243
    .line 2244
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->i(IJ)V

    .line 2245
    .line 2246
    .line 2247
    goto :goto_15

    .line 2248
    :pswitch_67
    move v5, v13

    .line 2249
    const/4 v11, 0x0

    .line 2250
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2251
    .line 2252
    .line 2253
    move-result v5

    .line 2254
    if-eqz v5, :cond_11

    .line 2255
    .line 2256
    sget-object v0, Lns1;->c:Lso1;

    .line 2257
    .line 2258
    invoke-virtual {v0, v9, v10, v1}, Lso1;->k(JLjava/lang/Object;)F

    .line 2259
    .line 2260
    .line 2261
    move-result v0

    .line 2262
    iget-object v5, v6, Ly31;->j:Ljava/lang/Object;

    .line 2263
    .line 2264
    check-cast v5, Lsq1;

    .line 2265
    .line 2266
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 2267
    .line 2268
    .line 2269
    move-result v0

    .line 2270
    invoke-virtual {v5, v12, v0}, Lsq1;->h(II)V

    .line 2271
    .line 2272
    .line 2273
    goto :goto_15

    .line 2274
    :pswitch_68
    move v5, v13

    .line 2275
    const/4 v11, 0x0

    .line 2276
    invoke-virtual/range {v0 .. v5}, Lur1;->q(Ljava/lang/Object;IIII)Z

    .line 2277
    .line 2278
    .line 2279
    move-result v5

    .line 2280
    if-eqz v5, :cond_11

    .line 2281
    .line 2282
    sget-object v0, Lns1;->c:Lso1;

    .line 2283
    .line 2284
    invoke-virtual {v0, v9, v10, v1}, Lso1;->m(JLjava/lang/Object;)D

    .line 2285
    .line 2286
    .line 2287
    move-result-wide v8

    .line 2288
    iget-object v0, v6, Ly31;->j:Ljava/lang/Object;

    .line 2289
    .line 2290
    check-cast v0, Lsq1;

    .line 2291
    .line 2292
    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 2293
    .line 2294
    .line 2295
    move-result-wide v8

    .line 2296
    invoke-virtual {v0, v12, v8, v9}, Lsq1;->j(IJ)V

    .line 2297
    .line 2298
    .line 2299
    :cond_11
    :goto_15
    add-int/lit8 v2, v2, 0x3

    .line 2300
    .line 2301
    const v9, 0xfffff

    .line 2302
    .line 2303
    .line 2304
    move-object/from16 v0, p0

    .line 2305
    .line 2306
    goto/16 :goto_0

    .line 2307
    .line 2308
    :cond_12
    move-object v0, v1

    .line 2309
    check-cast v0, Lcr1;

    .line 2310
    .line 2311
    iget-object v0, v0, Lcr1;->zzc:Ljs1;

    .line 2312
    .line 2313
    invoke-virtual {v0, v6}, Ljs1;->b(Ly31;)V

    .line 2314
    .line 2315
    .line 2316
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
    .end packed-switch
.end method

.method public final i(Ljava/lang/Object;)V
    .locals 7

    .line 1
    invoke-static {p1}, Lur1;->l(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto/16 :goto_2

    .line 8
    .line 9
    :cond_0
    instance-of v0, p1, Lcr1;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    move-object v0, p1

    .line 15
    check-cast v0, Lcr1;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcr1;->f()V

    .line 18
    .line 19
    .line 20
    iput v1, v0, Lr23;->zza:I

    .line 21
    .line 22
    invoke-virtual {v0}, Lcr1;->r()V

    .line 23
    .line 24
    .line 25
    :cond_1
    move v0, v1

    .line 26
    :goto_0
    iget-object v2, p0, Lur1;->a:[I

    .line 27
    .line 28
    array-length v3, v2

    .line 29
    if-ge v0, v3, :cond_5

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Lur1;->j(I)I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const v4, 0xfffff

    .line 36
    .line 37
    .line 38
    and-int/2addr v4, v3

    .line 39
    invoke-static {v3}, Lur1;->k(I)I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    int-to-long v4, v4

    .line 44
    const/16 v6, 0x9

    .line 45
    .line 46
    if-eq v3, v6, :cond_3

    .line 47
    .line 48
    const/16 v6, 0x3c

    .line 49
    .line 50
    if-eq v3, v6, :cond_2

    .line 51
    .line 52
    const/16 v6, 0x44

    .line 53
    .line 54
    if-eq v3, v6, :cond_2

    .line 55
    .line 56
    packed-switch v3, :pswitch_data_0

    .line 57
    .line 58
    .line 59
    goto :goto_1

    .line 60
    :pswitch_0
    sget-object v2, Lur1;->l:Lsun/misc/Unsafe;

    .line 61
    .line 62
    invoke-virtual {v2, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    if-eqz v3, :cond_4

    .line 67
    .line 68
    move-object v6, v3

    .line 69
    check-cast v6, Lqr1;

    .line 70
    .line 71
    iput-boolean v1, v6, Lqr1;->c:Z

    .line 72
    .line 73
    invoke-virtual {v2, p1, v4, v5, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :pswitch_1
    invoke-static {v4, v5, p1}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    check-cast v2, Lhr1;

    .line 82
    .line 83
    check-cast v2, Ls23;

    .line 84
    .line 85
    iget-boolean v3, v2, Ls23;->c:Z

    .line 86
    .line 87
    if-eqz v3, :cond_4

    .line 88
    .line 89
    iput-boolean v1, v2, Ls23;->c:Z

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_2
    aget v2, v2, v0

    .line 93
    .line 94
    invoke-virtual {p0, v2, v0, p1}, Lur1;->t(IILjava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    if-eqz v2, :cond_4

    .line 99
    .line 100
    invoke-virtual {p0, v0}, Lur1;->C(I)Les1;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    sget-object v3, Lur1;->l:Lsun/misc/Unsafe;

    .line 105
    .line 106
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    invoke-interface {v2, v3}, Les1;->i(Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_3
    :pswitch_2
    invoke-virtual {p0, v0, p1}, Lur1;->r(ILjava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    if-eqz v2, :cond_4

    .line 119
    .line 120
    invoke-virtual {p0, v0}, Lur1;->C(I)Les1;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    sget-object v3, Lur1;->l:Lsun/misc/Unsafe;

    .line 125
    .line 126
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    invoke-interface {v2, v3}, Les1;->i(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x3

    .line 134
    .line 135
    goto :goto_0

    .line 136
    :cond_5
    iget-object p0, p0, Lur1;->j:Ly62;

    .line 137
    .line 138
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    check-cast p1, Lcr1;

    .line 142
    .line 143
    iget-object p0, p1, Lcr1;->zzc:Ljs1;

    .line 144
    .line 145
    iget-boolean p1, p0, Ljs1;->e:Z

    .line 146
    .line 147
    if-eqz p1, :cond_6

    .line 148
    .line 149
    iput-boolean v1, p0, Ljs1;->e:Z

    .line 150
    .line 151
    :cond_6
    :goto_2
    return-void

    .line 152
    nop

    .line 153
    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final j(I)I
    .locals 0

    .line 1
    add-int/lit8 p1, p1, 0x1

    .line 2
    .line 3
    iget-object p0, p0, Lur1;->a:[I

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    return p0
.end method

.method public final p(Lcr1;Lcr1;I)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p3, p1}, Lur1;->r(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p3, p2}, Lur1;->r(ILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-ne p1, p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final q(Ljava/lang/Object;IIII)Z
    .locals 1

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    if-ne p3, v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {p0, p2, p1}, Lur1;->r(ILjava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0

    .line 11
    :cond_0
    and-int p0, p4, p5

    .line 12
    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_1
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public final r(ILjava/lang/Object;)Z
    .locals 7

    .line 1
    add-int/lit8 v0, p1, 0x2

    .line 2
    .line 3
    iget-object v1, p0, Lur1;->a:[I

    .line 4
    .line 5
    aget v0, v1, v0

    .line 6
    .line 7
    const v1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int v2, v0, v1

    .line 11
    .line 12
    int-to-long v2, v2

    .line 13
    const-wide/32 v4, 0xfffff

    .line 14
    .line 15
    .line 16
    cmp-long v4, v2, v4

    .line 17
    .line 18
    const/4 v5, 0x0

    .line 19
    const/4 v6, 0x1

    .line 20
    if-nez v4, :cond_2

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Lur1;->j(I)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    and-int p1, p0, v1

    .line 27
    .line 28
    invoke-static {p0}, Lur1;->k(I)I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    int-to-long v0, p1

    .line 33
    const-wide/16 v2, 0x0

    .line 34
    .line 35
    packed-switch p0, :pswitch_data_0

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lyf0;->d()V

    .line 39
    .line 40
    .line 41
    return v5

    .line 42
    :pswitch_0
    invoke-static {v0, v1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    if-eqz p0, :cond_3

    .line 47
    .line 48
    goto/16 :goto_0

    .line 49
    .line 50
    :pswitch_1
    invoke-static {v0, v1, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 51
    .line 52
    .line 53
    move-result-wide p0

    .line 54
    cmp-long p0, p0, v2

    .line 55
    .line 56
    if-eqz p0, :cond_3

    .line 57
    .line 58
    goto/16 :goto_0

    .line 59
    .line 60
    :pswitch_2
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    if-eqz p0, :cond_3

    .line 65
    .line 66
    goto/16 :goto_0

    .line 67
    .line 68
    :pswitch_3
    invoke-static {v0, v1, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 69
    .line 70
    .line 71
    move-result-wide p0

    .line 72
    cmp-long p0, p0, v2

    .line 73
    .line 74
    if-eqz p0, :cond_3

    .line 75
    .line 76
    goto/16 :goto_0

    .line 77
    .line 78
    :pswitch_4
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    if-eqz p0, :cond_3

    .line 83
    .line 84
    goto/16 :goto_0

    .line 85
    .line 86
    :pswitch_5
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    if-eqz p0, :cond_3

    .line 91
    .line 92
    goto/16 :goto_0

    .line 93
    .line 94
    :pswitch_6
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 95
    .line 96
    .line 97
    move-result p0

    .line 98
    if-eqz p0, :cond_3

    .line 99
    .line 100
    goto/16 :goto_0

    .line 101
    .line 102
    :pswitch_7
    sget-object p0, Lmq1;->j:Llq1;

    .line 103
    .line 104
    invoke-static {v0, v1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    invoke-virtual {p0, p1}, Lmq1;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result p0

    .line 112
    if-nez p0, :cond_3

    .line 113
    .line 114
    goto/16 :goto_0

    .line 115
    .line 116
    :pswitch_8
    invoke-static {v0, v1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    if-eqz p0, :cond_3

    .line 121
    .line 122
    goto/16 :goto_0

    .line 123
    .line 124
    :pswitch_9
    invoke-static {v0, v1, p2}, Lns1;->i(JLjava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    instance-of p1, p0, Ljava/lang/String;

    .line 129
    .line 130
    if-eqz p1, :cond_0

    .line 131
    .line 132
    check-cast p0, Ljava/lang/String;

    .line 133
    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 135
    .line 136
    .line 137
    move-result p0

    .line 138
    if-nez p0, :cond_3

    .line 139
    .line 140
    goto/16 :goto_0

    .line 141
    .line 142
    :cond_0
    instance-of p1, p0, Lmq1;

    .line 143
    .line 144
    if-eqz p1, :cond_1

    .line 145
    .line 146
    sget-object p1, Lmq1;->j:Llq1;

    .line 147
    .line 148
    invoke-virtual {p1, p0}, Lmq1;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result p0

    .line 152
    if-nez p0, :cond_3

    .line 153
    .line 154
    goto :goto_0

    .line 155
    :cond_1
    invoke-static {}, Lyf0;->d()V

    .line 156
    .line 157
    .line 158
    return v5

    .line 159
    :pswitch_a
    sget-object p0, Lns1;->c:Lso1;

    .line 160
    .line 161
    invoke-virtual {p0, v0, v1, p2}, Lso1;->i(JLjava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result p0

    .line 165
    return p0

    .line 166
    :pswitch_b
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 167
    .line 168
    .line 169
    move-result p0

    .line 170
    if-eqz p0, :cond_3

    .line 171
    .line 172
    goto :goto_0

    .line 173
    :pswitch_c
    invoke-static {v0, v1, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 174
    .line 175
    .line 176
    move-result-wide p0

    .line 177
    cmp-long p0, p0, v2

    .line 178
    .line 179
    if-eqz p0, :cond_3

    .line 180
    .line 181
    goto :goto_0

    .line 182
    :pswitch_d
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 183
    .line 184
    .line 185
    move-result p0

    .line 186
    if-eqz p0, :cond_3

    .line 187
    .line 188
    goto :goto_0

    .line 189
    :pswitch_e
    invoke-static {v0, v1, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 190
    .line 191
    .line 192
    move-result-wide p0

    .line 193
    cmp-long p0, p0, v2

    .line 194
    .line 195
    if-eqz p0, :cond_3

    .line 196
    .line 197
    goto :goto_0

    .line 198
    :pswitch_f
    invoke-static {v0, v1, p2}, Lns1;->g(JLjava/lang/Object;)J

    .line 199
    .line 200
    .line 201
    move-result-wide p0

    .line 202
    cmp-long p0, p0, v2

    .line 203
    .line 204
    if-eqz p0, :cond_3

    .line 205
    .line 206
    goto :goto_0

    .line 207
    :pswitch_10
    sget-object p0, Lns1;->c:Lso1;

    .line 208
    .line 209
    invoke-virtual {p0, v0, v1, p2}, Lso1;->k(JLjava/lang/Object;)F

    .line 210
    .line 211
    .line 212
    move-result p0

    .line 213
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 214
    .line 215
    .line 216
    move-result p0

    .line 217
    if-eqz p0, :cond_3

    .line 218
    .line 219
    goto :goto_0

    .line 220
    :pswitch_11
    sget-object p0, Lns1;->c:Lso1;

    .line 221
    .line 222
    invoke-virtual {p0, v0, v1, p2}, Lso1;->m(JLjava/lang/Object;)D

    .line 223
    .line 224
    .line 225
    move-result-wide p0

    .line 226
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 227
    .line 228
    .line 229
    move-result-wide p0

    .line 230
    cmp-long p0, p0, v2

    .line 231
    .line 232
    if-eqz p0, :cond_3

    .line 233
    .line 234
    goto :goto_0

    .line 235
    :cond_2
    ushr-int/lit8 p0, v0, 0x14

    .line 236
    .line 237
    shl-int p0, v6, p0

    .line 238
    .line 239
    invoke-static {v2, v3, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 240
    .line 241
    .line 242
    move-result p1

    .line 243
    and-int/2addr p0, p1

    .line 244
    if-eqz p0, :cond_3

    .line 245
    .line 246
    :goto_0
    return v6

    .line 247
    :cond_3
    return v5

    .line 248
    nop

    .line 249
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final s(ILjava/lang/Object;)V
    .locals 4

    .line 1
    add-int/lit8 p1, p1, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Lur1;->a:[I

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    const p1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p1, p0

    .line 11
    int-to-long v0, p1

    .line 12
    const-wide/32 v2, 0xfffff

    .line 13
    .line 14
    .line 15
    cmp-long p1, v0, v2

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    ushr-int/lit8 p0, p0, 0x14

    .line 21
    .line 22
    invoke-static {v0, v1, p2}, Lns1;->e(JLjava/lang/Object;)I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    const/4 v2, 0x1

    .line 27
    shl-int p0, v2, p0

    .line 28
    .line 29
    or-int/2addr p0, p1

    .line 30
    invoke-static {p0, v0, v1, p2}, Lns1;->f(IJLjava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final t(IILjava/lang/Object;)Z
    .locals 2

    .line 1
    add-int/lit8 p2, p2, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Lur1;->a:[I

    .line 4
    .line 5
    aget p0, p0, p2

    .line 6
    .line 7
    const p2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p2

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {v0, v1, p3}, Lns1;->e(JLjava/lang/Object;)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-ne p0, p1, :cond_0

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final u(IILjava/lang/Object;)V
    .locals 2

    .line 1
    add-int/lit8 p2, p2, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Lur1;->a:[I

    .line 4
    .line 5
    aget p0, p0, p2

    .line 6
    .line 7
    const p2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p2

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1, p3}, Lns1;->f(IJLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final v(II)I
    .locals 5

    .line 1
    iget-object p0, p0, Lur1;->a:[I

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    div-int/lit8 v0, v0, 0x3

    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    add-int/2addr v0, v1

    .line 8
    :goto_0
    if-gt p2, v0, :cond_2

    .line 9
    .line 10
    add-int v2, v0, p2

    .line 11
    .line 12
    ushr-int/lit8 v2, v2, 0x1

    .line 13
    .line 14
    mul-int/lit8 v3, v2, 0x3

    .line 15
    .line 16
    aget v4, p0, v3

    .line 17
    .line 18
    if-ne p1, v4, :cond_0

    .line 19
    .line 20
    return v3

    .line 21
    :cond_0
    if-ge p1, v4, :cond_1

    .line 22
    .line 23
    add-int/lit8 v0, v2, -0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    add-int/lit8 p2, v2, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    return v1
.end method

.method public final x(Ljava/lang/Object;[BIIILh61;)I
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    .line 1
    invoke-static {v2}, Lur1;->m(Ljava/lang/Object;)V

    sget-object v1, Lur1;->l:Lsun/misc/Unsafe;

    move/from16 v4, p3

    const/4 v7, -0x1

    const/4 v8, 0x0

    const v9, 0xfffff

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    const-string v16, "Failed to parse the message."

    if-ge v4, v5, :cond_74

    add-int/lit8 v15, v4, 0x1

    .line 2
    aget-byte v4, v3, v4

    if-gez v4, :cond_0

    .line 3
    invoke-static {v4, v3, v15, v6}, Lsm2;->b(I[BILh61;)I

    move-result v15

    iget v4, v6, Lh61;->a:I

    :cond_0
    move/from16 v32, v15

    move v15, v4

    move/from16 v4, v32

    const v17, 0xfffff

    ushr-int/lit8 v13, v15, 0x3

    iget v12, v0, Lur1;->d:I

    const/16 p3, 0x3

    iget v11, v0, Lur1;->c:I

    if-le v13, v7, :cond_2

    div-int/lit8 v8, v8, 0x3

    if-lt v13, v11, :cond_1

    if-gt v13, v12, :cond_1

    .line 4
    invoke-virtual {v0, v13, v8}, Lur1;->v(II)I

    move-result v7

    goto :goto_1

    :cond_1
    const/4 v7, -0x1

    :goto_1
    move v11, v7

    goto :goto_3

    :cond_2
    if-lt v13, v11, :cond_3

    if-gt v13, v12, :cond_3

    const/4 v7, 0x0

    .line 5
    invoke-virtual {v0, v13, v7}, Lur1;->v(II)I

    move-result v8

    goto :goto_2

    :cond_3
    const/4 v8, -0x1

    :goto_2
    move v11, v8

    .line 6
    :goto_3
    sget-object v8, Ljs1;->f:Ljs1;

    const/4 v12, -0x1

    if-ne v11, v12, :cond_4

    move/from16 v7, p5

    move-object v11, v8

    move/from16 v31, v9

    move v8, v13

    move v10, v15

    const/16 v20, 0x0

    move-object v9, v1

    move-object v15, v2

    move v13, v4

    move-object v4, v6

    goto/16 :goto_46

    :cond_4
    and-int/lit8 v7, v15, 0x7

    add-int/lit8 v18, v11, 0x1

    .line 7
    iget-object v12, v0, Lur1;->a:[I

    aget v3, v12, v18

    move/from16 v18, v4

    invoke-static {v3}, Lur1;->k(I)I

    move-result v4

    and-int v5, v3, v17

    int-to-long v5, v5

    move-wide/from16 v20, v5

    const-wide/16 v22, 0x0

    const/high16 v24, 0x20000000

    const-string v6, ""

    const-string v26, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    const/16 v27, 0x1

    const/16 v5, 0x11

    if-gt v4, v5, :cond_17

    add-int/lit8 v5, v11, 0x2

    .line 8
    aget v5, v12, v5

    ushr-int/lit8 v12, v5, 0x14

    shl-int v12, v27, v12

    and-int v5, v5, v17

    move/from16 v25, v12

    if-eq v5, v9, :cond_7

    move/from16 v12, v17

    move/from16 v29, v13

    if-eq v9, v12, :cond_5

    int-to-long v12, v9

    .line 9
    invoke-virtual {v1, v2, v12, v13, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v12, 0xfffff

    :cond_5
    if-ne v5, v12, :cond_6

    const/4 v9, 0x0

    goto :goto_4

    :cond_6
    int-to-long v12, v5

    .line 10
    invoke-virtual {v1, v2, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v9

    :goto_4
    move v12, v5

    move v14, v9

    goto :goto_5

    :cond_7
    move/from16 v29, v13

    move v12, v9

    :goto_5
    packed-switch v4, :pswitch_data_0

    move/from16 v4, p3

    if-ne v7, v4, :cond_8

    or-int v14, v14, v25

    .line 11
    invoke-virtual {v0, v11, v2}, Lur1;->F(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    shl-int/lit8 v4, v29, 0x3

    or-int/lit8 v8, v4, 0x4

    .line 12
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v4

    move-object/from16 v5, p2

    move/from16 v7, p4

    move-object/from16 v9, p6

    move/from16 v6, v18

    .line 13
    invoke-static/range {v3 .. v9}, Lsm2;->i(Ljava/lang/Object;Les1;[BIIILh61;)I

    move-result v4

    move-object v13, v9

    move-object v9, v5

    .line 14
    invoke-virtual {v0, v11, v2, v3}, Lur1;->G(ILjava/lang/Object;Ljava/lang/Object;)V

    :goto_6
    move/from16 v5, p4

    :goto_7
    move-object v3, v9

    move v8, v11

    move v9, v12

    move-object v6, v13

    :goto_8
    move/from16 v7, v29

    goto/16 :goto_0

    :cond_8
    move-object/from16 v13, p2

    move-object/from16 v9, p6

    move/from16 p3, v12

    move/from16 v5, v18

    move-object v12, v1

    move-object v1, v2

    move/from16 v18, v14

    goto/16 :goto_15

    :pswitch_0
    move-object/from16 v9, p2

    move-object/from16 v13, p6

    move/from16 v4, v18

    if-nez v7, :cond_9

    or-int v14, v14, v25

    .line 15
    invoke-static {v9, v4, v13}, Lsm2;->c([BILh61;)I

    move-result v7

    iget-wide v3, v13, Lh61;->b:J

    .line 16
    invoke-static {v3, v4}, Lpq1;->k(J)J

    move-result-wide v5

    move-wide/from16 v3, v20

    .line 17
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v32, v2

    move-object v2, v1

    move-object/from16 v1, v32

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move/from16 v5, p4

    move v4, v7

    goto :goto_7

    :cond_9
    move-object/from16 v32, v2

    move-object v2, v1

    move-object/from16 v1, v32

    :cond_a
    move-object/from16 p3, v13

    move-object v13, v9

    move-object/from16 v9, p3

    move v5, v4

    move/from16 p3, v12

    move/from16 v18, v14

    move-object v12, v2

    goto/16 :goto_15

    :pswitch_1
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v9, p2

    move-object/from16 v13, p6

    move/from16 v4, v18

    move-wide/from16 v5, v20

    if-nez v7, :cond_a

    or-int v14, v14, v25

    .line 18
    invoke-static {v9, v4, v13}, Lsm2;->a([BILh61;)I

    move-result v4

    iget v3, v13, Lh61;->a:I

    .line 19
    invoke-static {v3}, Lpq1;->j(I)I

    move-result v3

    .line 20
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_9
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    goto :goto_6

    :pswitch_2
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v9, p2

    move-object/from16 v13, p6

    move/from16 v4, v18

    move-wide/from16 v5, v20

    if-nez v7, :cond_a

    .line 21
    invoke-static {v9, v4, v13}, Lsm2;->a([BILh61;)I

    move-result v4

    iget v7, v13, Lh61;->a:I

    .line 22
    invoke-virtual {v0, v11}, Lur1;->E(I)Lp23;

    move-result-object v16

    const/high16 v18, -0x80000000

    and-int v3, v3, v18

    if-eqz v3, :cond_d

    if-eqz v16, :cond_d

    invoke-static {v7}, Lp23;->a(I)Z

    move-result v3

    if-eqz v3, :cond_b

    goto :goto_a

    .line 23
    :cond_b
    move-object v3, v1

    check-cast v3, Lcr1;

    iget-object v5, v3, Lcr1;->zzc:Ljs1;

    if-ne v5, v8, :cond_c

    invoke-static {}, Ljs1;->a()Ljs1;

    move-result-object v5

    .line 24
    iput-object v5, v3, Lcr1;->zzc:Ljs1;

    :cond_c
    int-to-long v6, v7

    .line 25
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v15, v3}, Ljs1;->d(ILjava/lang/Object;)V

    goto :goto_9

    :cond_d
    :goto_a
    or-int v14, v14, v25

    .line 26
    invoke-virtual {v2, v1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_9

    :pswitch_3
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v9, p2

    move-object/from16 v13, p6

    move/from16 v4, v18

    move-wide/from16 v5, v20

    const/4 v3, 0x2

    if-ne v7, v3, :cond_a

    or-int v14, v14, v25

    .line 27
    invoke-static {v9, v4, v13}, Lsm2;->g([BILh61;)I

    move-result v4

    iget-object v3, v13, Lh61;->d:Ljava/lang/Object;

    .line 28
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_9

    :pswitch_4
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v9, p2

    move-object/from16 v13, p6

    move/from16 v4, v18

    const/4 v3, 0x2

    if-ne v7, v3, :cond_e

    or-int v14, v14, v25

    move-object v3, v1

    .line 29
    invoke-virtual {v0, v11, v3}, Lur1;->F(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 30
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v2

    move-object v6, v9

    move-object v9, v3

    move-object v3, v6

    move-object v6, v13

    move-object v13, v5

    move/from16 v5, p4

    .line 31
    invoke-static/range {v1 .. v6}, Lsm2;->h(Ljava/lang/Object;Les1;[BIILh61;)I

    move-result v4

    move-object v2, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v6

    .line 32
    invoke-virtual {v0, v11, v9, v3}, Lur1;->G(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object v3, v1

    move-object v2, v9

    move v8, v11

    move v9, v12

    move-object v1, v13

    goto/16 :goto_8

    :cond_e
    move-object v5, v9

    move-object v9, v1

    move-object v1, v5

    move-object v5, v13

    move-object v13, v2

    move-object v2, v5

    move v5, v4

    move/from16 p3, v12

    move-object v12, v13

    move/from16 v18, v14

    :goto_b
    move-object v13, v1

    move-object v1, v9

    move-object v9, v2

    goto/16 :goto_15

    :pswitch_5
    move-object v13, v1

    move-object v9, v2

    move/from16 p3, v12

    move/from16 v5, v18

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    move v12, v3

    move/from16 v18, v14

    move-wide/from16 v3, v20

    const/4 v14, 0x2

    if-ne v7, v14, :cond_12

    and-int v7, v12, v24

    if-eqz v7, :cond_f

    or-int v6, v18, v25

    .line 33
    invoke-static {v1, v5, v2}, Lsm2;->f([BILh61;)I

    move-result v5

    move v14, v6

    goto :goto_d

    .line 34
    :cond_f
    invoke-static {v1, v5, v2}, Lsm2;->a([BILh61;)I

    move-result v5

    iget v7, v2, Lh61;->a:I

    if-ltz v7, :cond_11

    or-int v8, v18, v25

    if-nez v7, :cond_10

    .line 35
    iput-object v6, v2, Lh61;->d:Ljava/lang/Object;

    :goto_c
    move v14, v8

    goto :goto_d

    :cond_10
    new-instance v6, Ljava/lang/String;

    .line 36
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v1, v5, v7, v12}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v6, v2, Lh61;->d:Ljava/lang/Object;

    add-int/2addr v5, v7

    goto :goto_c

    .line 37
    :goto_d
    iget-object v6, v2, Lh61;->d:Ljava/lang/Object;

    .line 38
    invoke-virtual {v13, v9, v3, v4, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_e
    move-object v3, v1

    move-object v6, v2

    move v4, v5

    move-object v2, v9

    move v8, v11

    move-object v1, v13

    :goto_f
    move/from16 v7, v29

    move/from16 v9, p3

    move/from16 v5, p4

    goto/16 :goto_0

    .line 39
    :cond_11
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_12
    move-object v12, v13

    goto :goto_b

    :pswitch_6
    move-object v13, v1

    move-object v9, v2

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    move/from16 v18, v14

    if-nez v7, :cond_12

    or-int v14, v18, v25

    .line 40
    invoke-static {v1, v5, v2}, Lsm2;->c([BILh61;)I

    move-result v5

    iget-wide v6, v2, Lh61;->b:J

    cmp-long v6, v6, v22

    if-eqz v6, :cond_13

    move/from16 v6, v27

    goto :goto_10

    :cond_13
    const/4 v6, 0x0

    .line 41
    :goto_10
    sget-object v7, Lns1;->c:Lso1;

    invoke-virtual {v7, v9, v3, v4, v6}, Lso1;->j(Ljava/lang/Object;JZ)V

    goto :goto_e

    :pswitch_7
    move-object v13, v1

    move-object v9, v2

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    const/4 v6, 0x5

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    move/from16 v18, v14

    if-ne v7, v6, :cond_12

    add-int/lit8 v6, v5, 0x4

    or-int v14, v18, v25

    .line 42
    invoke-static {v5, v1}, Lsm2;->d(I[B)I

    move-result v5

    invoke-virtual {v13, v9, v3, v4, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v5, p4

    move-object v3, v1

    move v4, v6

    move v8, v11

    move-object v1, v13

    move/from16 v7, v29

    move-object v6, v2

    move-object v2, v9

    :goto_11
    move/from16 v9, p3

    goto/16 :goto_0

    :pswitch_8
    move-object v13, v1

    move-object v9, v2

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    move/from16 v6, v27

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    move/from16 v18, v14

    if-ne v7, v6, :cond_14

    add-int/lit8 v7, v5, 0x8

    or-int v14, v18, v25

    .line 43
    invoke-static {v5, v1}, Lsm2;->e(I[B)J

    move-result-wide v5

    move-object/from16 v32, v13

    move-object v13, v1

    move-object/from16 v1, v32

    move-object/from16 v32, v9

    move-object v9, v2

    move-object/from16 v2, v32

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    :goto_12
    move/from16 v5, p4

    move v4, v7

    move-object v6, v9

    move v8, v11

    :goto_13
    move-object v3, v13

    move/from16 v7, v29

    goto :goto_11

    :cond_14
    move-object/from16 v32, v13

    move-object v13, v1

    move-object/from16 v1, v32

    move-object/from16 v32, v9

    move-object v9, v2

    move-object/from16 v2, v32

    :cond_15
    move-object v12, v1

    :cond_16
    move-object v1, v2

    goto/16 :goto_15

    :pswitch_9
    move-object/from16 v13, p2

    move-object/from16 v9, p6

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    move/from16 v18, v14

    if-nez v7, :cond_15

    or-int v14, v18, v25

    .line 44
    invoke-static {v13, v5, v9}, Lsm2;->a([BILh61;)I

    move-result v5

    iget v6, v9, Lh61;->a:I

    .line 45
    invoke-virtual {v1, v2, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v4, v5

    move-object v6, v9

    move v8, v11

    move-object v3, v13

    goto/16 :goto_f

    :pswitch_a
    move-object/from16 v13, p2

    move-object/from16 v9, p6

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    move/from16 v18, v14

    if-nez v7, :cond_15

    or-int v14, v18, v25

    .line 46
    invoke-static {v13, v5, v9}, Lsm2;->c([BILh61;)I

    move-result v7

    iget-wide v5, v9, Lh61;->b:J

    .line 47
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    goto :goto_12

    :pswitch_b
    move-object/from16 v13, p2

    move-object/from16 v9, p6

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    const/4 v6, 0x5

    move-object v12, v1

    move/from16 v18, v14

    if-ne v7, v6, :cond_16

    add-int/lit8 v1, v5, 0x4

    or-int v14, v18, v25

    .line 48
    invoke-static {v5, v13}, Lsm2;->d(I[B)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 49
    sget-object v6, Lns1;->c:Lso1;

    invoke-virtual {v6, v2, v3, v4, v5}, Lso1;->l(Ljava/lang/Object;JF)V

    move/from16 v5, p4

    move v4, v1

    :goto_14
    move-object v6, v9

    move v8, v11

    move-object v1, v12

    goto :goto_13

    :pswitch_c
    move-object/from16 v13, p2

    move-object/from16 v9, p6

    move/from16 p3, v12

    move/from16 v5, v18

    move-wide/from16 v3, v20

    move/from16 v6, v27

    move-object v12, v1

    move/from16 v18, v14

    if-ne v7, v6, :cond_16

    add-int/lit8 v7, v5, 0x8

    or-int v14, v18, v25

    .line 50
    invoke-static {v5, v13}, Lsm2;->e(I[B)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 51
    sget-object v1, Lns1;->c:Lso1;

    invoke-virtual/range {v1 .. v6}, Lso1;->n(Ljava/lang/Object;JD)V

    move/from16 v5, p4

    move v4, v7

    goto :goto_14

    :goto_15
    move/from16 v31, p3

    move/from16 v7, p5

    move-object v4, v9

    move/from16 v20, v11

    move-object v9, v12

    move-object v3, v13

    move v10, v15

    move/from16 v14, v18

    move-object v15, v1

    move v13, v5

    move-object v11, v8

    move/from16 v8, v29

    goto/16 :goto_46

    :cond_17
    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move/from16 v29, v13

    move/from16 v5, v18

    move/from16 v18, v14

    move-wide/from16 v13, v20

    move-object/from16 v20, v12

    move v12, v3

    const/16 v3, 0x1b

    move/from16 v21, v5

    if-ne v4, v3, :cond_1b

    const/4 v3, 0x2

    if-ne v7, v3, :cond_1a

    .line 52
    invoke-virtual {v2, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhr1;

    .line 53
    move-object v4, v3

    check-cast v4, Ls23;

    .line 54
    iget-boolean v4, v4, Ls23;->c:Z

    if-nez v4, :cond_19

    .line 55
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_18

    const/16 v5, 0xa

    goto :goto_16

    :cond_18
    add-int v5, v4, v4

    .line 56
    :goto_16
    invoke-interface {v3, v5}, Lhr1;->t(I)Lhr1;

    move-result-object v3

    .line 57
    invoke-virtual {v2, v1, v13, v14, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_19
    move-object v6, v3

    .line 58
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move-object v12, v2

    move v2, v15

    move/from16 v4, v21

    move-object/from16 v15, p1

    .line 59
    invoke-static/range {v1 .. v7}, Lsm2;->l(Les1;I[BIILhr1;Lh61;)I

    move-result v4

    move v1, v2

    move-object/from16 v6, p6

    move v8, v11

    move-object v2, v15

    move/from16 v14, v18

    move/from16 v7, v29

    move v15, v1

    move-object v1, v12

    goto/16 :goto_0

    :cond_1a
    move/from16 v32, v15

    move-object v15, v1

    move/from16 v1, v32

    move-object/from16 v3, p2

    move/from16 v31, v9

    move/from16 v10, v21

    move/from16 v21, v1

    move-object v9, v2

    move-object/from16 v2, p6

    :goto_17
    move/from16 v5, p4

    move-object/from16 v26, v8

    move/from16 v8, v29

    goto/16 :goto_39

    :cond_1b
    move v3, v15

    move-object v15, v1

    move v1, v3

    move/from16 v3, v21

    const/16 v5, 0x31

    const-string v25, "Protocol message had invalid UTF-8."

    const-string v30, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    if-gt v4, v5, :cond_56

    move/from16 v31, v9

    int-to-long v9, v12

    .line 60
    invoke-virtual {v2, v15, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lhr1;

    .line 61
    move-object v12, v5

    check-cast v12, Ls23;

    .line 62
    iget-boolean v12, v12, Ls23;->c:Z

    if-nez v12, :cond_1c

    .line 63
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v12

    add-int/2addr v12, v12

    .line 64
    invoke-interface {v5, v12}, Lhr1;->t(I)Lhr1;

    move-result-object v5

    .line 65
    invoke-virtual {v2, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1c
    move-object v12, v5

    packed-switch v4, :pswitch_data_1

    const/4 v4, 0x3

    if-ne v7, v4, :cond_1e

    and-int/lit8 v4, v1, -0x8

    or-int/lit8 v6, v4, 0x4

    move-object v13, v2

    .line 66
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v2

    move v4, v1

    .line 67
    invoke-interface {v2}, Les1;->zza()Lcr1;

    move-result-object v1

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v9, v4

    move v4, v3

    move-object/from16 v3, p2

    .line 68
    invoke-static/range {v1 .. v7}, Lsm2;->i(Ljava/lang/Object;Les1;[BIIILh61;)I

    move-result v10

    move v14, v4

    move-object v4, v1

    move v1, v6

    move-object v6, v7

    .line 69
    invoke-interface {v2, v4}, Les1;->i(Ljava/lang/Object;)V

    iput-object v4, v6, Lh61;->d:Ljava/lang/Object;

    .line 70
    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_18
    if-ge v10, v5, :cond_1d

    .line 71
    invoke-static {v3, v10, v6}, Lsm2;->a([BILh61;)I

    move-result v4

    iget v7, v6, Lh61;->a:I

    if-ne v9, v7, :cond_1d

    move v6, v1

    .line 72
    invoke-interface {v2}, Les1;->zza()Lcr1;

    move-result-object v1

    move-object/from16 v7, p6

    .line 73
    invoke-static/range {v1 .. v7}, Lsm2;->i(Ljava/lang/Object;Les1;[BIIILh61;)I

    move-result v10

    move-object v4, v1

    move v1, v6

    move-object v6, v7

    .line 74
    invoke-interface {v2, v4}, Les1;->i(Ljava/lang/Object;)V

    iput-object v4, v6, Lh61;->d:Ljava/lang/Object;

    .line 75
    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_1d
    move-object v2, v6

    move v4, v10

    :goto_19
    move v10, v14

    :goto_1a
    const/16 v19, 0x0

    goto/16 :goto_31

    :cond_1e
    move/from16 v5, p4

    move-object v13, v2

    move-object/from16 v2, p6

    move v9, v1

    move v10, v3

    const/16 v19, 0x0

    move-object/from16 v3, p2

    goto/16 :goto_30

    :pswitch_d
    move/from16 v5, p4

    move-object/from16 v6, p6

    move v9, v1

    move-object v13, v2

    move v14, v3

    const/4 v1, 0x2

    move-object/from16 v3, p2

    if-eq v7, v1, :cond_21

    if-eqz v7, :cond_20

    :cond_1f
    move-object v2, v6

    move v10, v14

    :goto_1b
    const/16 v19, 0x0

    goto/16 :goto_30

    .line 76
    :cond_20
    invoke-static {}, Lky0;->a()V

    const/16 v19, 0x0

    return v19

    :cond_21
    const/16 v19, 0x0

    .line 77
    invoke-static {}, Lky0;->a()V

    return v19

    :pswitch_e
    move/from16 v5, p4

    move-object/from16 v6, p6

    move v9, v1

    move-object v13, v2

    move v14, v3

    const/4 v1, 0x2

    move-object/from16 v3, p2

    if-ne v7, v1, :cond_27

    .line 78
    check-cast v12, Ldr1;

    .line 79
    invoke-static {v3, v14, v6}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v2, v6, Lh61;->a:I

    if-ltz v2, :cond_26

    .line 80
    array-length v4, v3

    sub-int/2addr v4, v1

    if-gt v2, v4, :cond_25

    add-int/2addr v2, v1

    :goto_1c
    if-ge v1, v2, :cond_22

    .line 81
    invoke-static {v3, v1, v6}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v4, v6, Lh61;->a:I

    .line 82
    invoke-static {v4}, Lpq1;->j(I)I

    move-result v4

    invoke-virtual {v12, v4}, Ldr1;->c(I)V

    goto :goto_1c

    :cond_22
    if-ne v1, v2, :cond_24

    :cond_23
    move v4, v1

    move-object v2, v6

    goto :goto_19

    .line 83
    :cond_24
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_25
    const/16 v19, 0x0

    .line 84
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_26
    const/16 v19, 0x0

    .line 85
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_27
    if-nez v7, :cond_1f

    .line 86
    check-cast v12, Ldr1;

    .line 87
    invoke-static {v3, v14, v6}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v2, v6, Lh61;->a:I

    .line 88
    invoke-static {v2}, Lpq1;->j(I)I

    move-result v2

    invoke-virtual {v12, v2}, Ldr1;->c(I)V

    :goto_1d
    if-ge v1, v5, :cond_23

    .line 89
    invoke-static {v3, v1, v6}, Lsm2;->a([BILh61;)I

    move-result v2

    iget v4, v6, Lh61;->a:I

    if-ne v9, v4, :cond_23

    .line 90
    invoke-static {v3, v2, v6}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v2, v6, Lh61;->a:I

    invoke-static {v2}, Lpq1;->j(I)I

    move-result v2

    .line 91
    invoke-virtual {v12, v2}, Ldr1;->c(I)V

    goto :goto_1d

    :pswitch_f
    move/from16 v5, p4

    move-object/from16 v6, p6

    move v9, v1

    move-object v13, v2

    move v14, v3

    const/4 v1, 0x2

    move-object/from16 v3, p2

    if-ne v7, v1, :cond_28

    .line 92
    invoke-static {v3, v14, v12, v6}, Lsm2;->k([BILhr1;Lh61;)I

    move-result v1

    move v7, v9

    move-object v9, v3

    move v3, v14

    move v14, v7

    move v7, v1

    move v10, v5

    move-object v5, v12

    :goto_1e
    move-object v12, v6

    goto :goto_1f

    :cond_28
    if-nez v7, :cond_29

    move-object v2, v3

    move v4, v5

    move v1, v9

    move-object v5, v12

    move v3, v14

    .line 93
    invoke-static/range {v1 .. v6}, Lsm2;->j(I[BIILhr1;Lh61;)I

    move-result v7

    move v14, v1

    move-object v9, v2

    move v10, v4

    goto :goto_1e

    .line 94
    :goto_1f
    invoke-virtual {v0, v11}, Lur1;->E(I)Lp23;

    move-result-object v4

    move-object v6, v5

    const/4 v5, 0x0

    move/from16 v21, v3

    move-object v3, v6

    iget-object v6, v0, Lur1;->j:Ly62;

    move-object v1, v15

    move/from16 v15, v21

    move/from16 v2, v29

    .line 95
    invoke-static/range {v1 .. v6}, Lfs1;->c(Ljava/lang/Object;ILhr1;Lp23;Ljava/lang/Object;Ly62;)Ljava/lang/Object;

    move v4, v7

    move-object v3, v9

    move-object v2, v12

    move v9, v14

    move v10, v15

    const/16 v19, 0x0

    :goto_20
    move-object/from16 v15, p1

    goto/16 :goto_31

    :cond_29
    move v10, v5

    move v15, v14

    move v14, v9

    move-object v2, v6

    :goto_21
    move v10, v15

    const/16 v19, 0x0

    move-object/from16 v15, p1

    goto/16 :goto_30

    :pswitch_10
    move-object/from16 v9, p2

    move/from16 v10, p4

    move v14, v1

    move-object v13, v2

    move v15, v3

    move-object v5, v12

    const/4 v1, 0x2

    move-object/from16 v12, p6

    if-ne v7, v1, :cond_31

    .line 96
    invoke-static {v9, v15, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v2, v12, Lh61;->a:I

    if-ltz v2, :cond_30

    .line 97
    array-length v3, v9

    sub-int/2addr v3, v1

    if-gt v2, v3, :cond_2f

    if-nez v2, :cond_2a

    .line 98
    sget-object v2, Lmq1;->j:Llq1;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 99
    :cond_2a
    invoke-static {v9, v1, v2}, Lmq1;->k([BII)Llq1;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    add-int/2addr v1, v2

    :goto_23
    if-ge v1, v10, :cond_2e

    .line 100
    invoke-static {v9, v1, v12}, Lsm2;->a([BILh61;)I

    move-result v2

    iget v3, v12, Lh61;->a:I

    if-ne v14, v3, :cond_2e

    .line 101
    invoke-static {v9, v2, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v2, v12, Lh61;->a:I

    if-ltz v2, :cond_2d

    .line 102
    array-length v3, v9

    sub-int/2addr v3, v1

    if-gt v2, v3, :cond_2c

    if-nez v2, :cond_2b

    .line 103
    sget-object v2, Lmq1;->j:Llq1;

    .line 104
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 105
    :cond_2b
    invoke-static {v9, v1, v2}, Lmq1;->k([BII)Llq1;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 106
    :cond_2c
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_2d
    const/16 v19, 0x0

    .line 107
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_2e
    const/16 v19, 0x0

    move v4, v1

    move-object v3, v9

    move-object v2, v12

    move v9, v14

    move v10, v15

    goto :goto_20

    :cond_2f
    const/16 v19, 0x0

    .line 108
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_30
    const/16 v19, 0x0

    .line 109
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_31
    move-object v3, v9

    move-object v2, v12

    move v9, v14

    goto :goto_21

    :pswitch_11
    move-object/from16 v9, p2

    move/from16 v10, p4

    move v14, v1

    move-object v13, v2

    move v15, v3

    move-object v5, v12

    const/4 v1, 0x2

    move-object/from16 v12, p6

    if-ne v7, v1, :cond_32

    .line 110
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v1

    move-object v6, v5

    move-object v3, v9

    move v5, v10

    move-object v7, v12

    move v2, v14

    move v4, v15

    move-object/from16 v15, p1

    .line 111
    invoke-static/range {v1 .. v7}, Lsm2;->l(Les1;I[BIILhr1;Lh61;)I

    move-result v1

    move v9, v2

    move v10, v4

    move-object v2, v7

    :goto_24
    const/16 v19, 0x0

    :goto_25
    move v4, v1

    goto/16 :goto_31

    :cond_32
    move v5, v10

    move v4, v15

    move-object/from16 v15, p1

    move v10, v4

    move-object v3, v9

    move-object v2, v12

    move v9, v14

    goto/16 :goto_1b

    :pswitch_12
    move/from16 v5, p4

    move-object v13, v2

    move v4, v3

    move-object v14, v12

    move-object/from16 v3, p2

    move-object/from16 v12, p6

    move v2, v1

    const/4 v1, 0x2

    if-ne v7, v1, :cond_3f

    const-wide/32 v20, 0x20000000

    and-long v9, v9, v20

    cmp-long v1, v9, v22

    if-nez v1, :cond_38

    .line 112
    invoke-static {v3, v4, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v7, v12, Lh61;->a:I

    if-ltz v7, :cond_37

    if-nez v7, :cond_33

    .line 113
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    .line 114
    :cond_33
    new-instance v9, Ljava/lang/String;

    .line 115
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v1, v7, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 116
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_26
    add-int/2addr v1, v7

    :goto_27
    if-ge v1, v5, :cond_36

    .line 117
    invoke-static {v3, v1, v12}, Lsm2;->a([BILh61;)I

    move-result v7

    iget v9, v12, Lh61;->a:I

    if-ne v2, v9, :cond_36

    .line 118
    invoke-static {v3, v7, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v7, v12, Lh61;->a:I

    if-ltz v7, :cond_35

    if-nez v7, :cond_34

    .line 119
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_34
    new-instance v9, Ljava/lang/String;

    .line 120
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v1, v7, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 121
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 122
    :cond_35
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_36
    const/16 v19, 0x0

    move v9, v2

    move v10, v4

    move-object v2, v12

    goto :goto_25

    :cond_37
    const/16 v19, 0x0

    .line 123
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    .line 124
    :cond_38
    invoke-static {v3, v4, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v7, v12, Lh61;->a:I

    if-ltz v7, :cond_3e

    if-nez v7, :cond_39

    .line 125
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_39
    add-int v9, v1, v7

    .line 126
    invoke-static {v3, v1, v9}, Lss1;->a([BII)Z

    move-result v10

    if-eqz v10, :cond_3d

    .line 127
    new-instance v10, Ljava/lang/String;

    move/from16 p3, v9

    .line 128
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v3, v1, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 129
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_28
    move/from16 v1, p3

    :goto_29
    if-ge v1, v5, :cond_36

    .line 130
    invoke-static {v3, v1, v12}, Lsm2;->a([BILh61;)I

    move-result v7

    iget v9, v12, Lh61;->a:I

    if-ne v2, v9, :cond_36

    .line 131
    invoke-static {v3, v7, v12}, Lsm2;->a([BILh61;)I

    move-result v1

    iget v7, v12, Lh61;->a:I

    if-ltz v7, :cond_3c

    if-nez v7, :cond_3a

    .line 132
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_3a
    add-int v9, v1, v7

    .line 133
    invoke-static {v3, v1, v9}, Lss1;->a([BII)Z

    move-result v10

    if-eqz v10, :cond_3b

    .line 134
    new-instance v10, Ljava/lang/String;

    move/from16 p3, v9

    .line 135
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v3, v1, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 136
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 137
    :cond_3b
    invoke-static/range {v25 .. v25}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_3c
    const/16 v19, 0x0

    .line 138
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_3d
    const/16 v19, 0x0

    .line 139
    invoke-static/range {v25 .. v25}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_3e
    const/16 v19, 0x0

    .line 140
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_3f
    const/16 v19, 0x0

    :goto_2a
    move v9, v2

    move v10, v4

    move-object v2, v12

    goto/16 :goto_30

    :pswitch_13
    move/from16 v5, p4

    move-object/from16 v12, p6

    move-object v13, v2

    move v4, v3

    const/16 v19, 0x0

    move-object/from16 v3, p2

    move v2, v1

    const/4 v1, 0x2

    if-eq v7, v1, :cond_41

    if-eqz v7, :cond_40

    goto :goto_2a

    .line 141
    :cond_40
    invoke-static {}, Lky0;->a()V

    return v19

    .line 142
    :cond_41
    invoke-static {}, Lky0;->a()V

    return v19

    :pswitch_14
    move/from16 v5, p4

    move-object v13, v2

    move v4, v3

    move-object v14, v12

    move-object/from16 v3, p2

    move-object/from16 v12, p6

    move v2, v1

    const/4 v1, 0x2

    if-ne v7, v1, :cond_49

    .line 143
    move-object v1, v14

    check-cast v1, Ldr1;

    .line 144
    invoke-static {v3, v4, v12}, Lsm2;->a([BILh61;)I

    move-result v6

    iget v7, v12, Lh61;->a:I

    if-ltz v7, :cond_48

    .line 145
    array-length v9, v3

    sub-int/2addr v9, v6

    if-gt v7, v9, :cond_47

    add-int v9, v6, v7

    .line 146
    iget v10, v1, Ldr1;->k:I

    shr-int/lit8 v7, v7, 0x2

    add-int/2addr v10, v7

    .line 147
    iget-object v7, v1, Ldr1;->j:[I

    array-length v7, v7

    if-gt v10, v7, :cond_42

    goto :goto_2c

    :cond_42
    if-eqz v7, :cond_44

    :goto_2b
    if-ge v7, v10, :cond_43

    mul-int/lit8 v7, v7, 0x3

    const/16 v28, 0x2

    .line 148
    div-int/lit8 v7, v7, 0x2

    const/16 v27, 0x1

    add-int/lit8 v7, v7, 0x1

    const/16 v14, 0xa

    invoke-static {v7, v14}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_2b

    .line 149
    :cond_43
    iget-object v10, v1, Ldr1;->j:[I

    .line 150
    invoke-static {v10, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v7

    iput-object v7, v1, Ldr1;->j:[I

    goto :goto_2c

    :cond_44
    const/16 v14, 0xa

    .line 151
    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v7

    new-array v7, v7, [I

    iput-object v7, v1, Ldr1;->j:[I

    :goto_2c
    if-ge v6, v9, :cond_45

    .line 152
    invoke-static {v6, v3}, Lsm2;->d(I[B)I

    move-result v7

    invoke-virtual {v1, v7}, Ldr1;->c(I)V

    add-int/lit8 v6, v6, 0x4

    goto :goto_2c

    :cond_45
    if-ne v6, v9, :cond_46

    move v9, v2

    move v10, v4

    move v4, v6

    move-object v2, v12

    goto/16 :goto_1a

    .line 153
    :cond_46
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_47
    const/16 v19, 0x0

    .line 154
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_48
    const/16 v19, 0x0

    .line 155
    invoke-static/range {v26 .. v26}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_49
    const/4 v6, 0x5

    if-ne v7, v6, :cond_4b

    add-int/lit8 v1, v4, 0x4

    .line 156
    move-object v6, v14

    check-cast v6, Ldr1;

    .line 157
    invoke-static {v4, v3}, Lsm2;->d(I[B)I

    move-result v7

    invoke-virtual {v6, v7}, Ldr1;->c(I)V

    :goto_2d
    if-ge v1, v5, :cond_4a

    .line 158
    invoke-static {v3, v1, v12}, Lsm2;->a([BILh61;)I

    move-result v7

    iget v9, v12, Lh61;->a:I

    if-ne v2, v9, :cond_4a

    .line 159
    invoke-static {v7, v3}, Lsm2;->d(I[B)I

    move-result v1

    invoke-virtual {v6, v1}, Ldr1;->c(I)V

    add-int/lit8 v1, v7, 0x4

    goto :goto_2d

    :cond_4a
    :goto_2e
    move v9, v2

    move v10, v4

    move-object v2, v12

    goto/16 :goto_24

    :cond_4b
    :goto_2f
    move v9, v2

    move v10, v4

    move-object v2, v12

    goto/16 :goto_1b

    :pswitch_15
    move/from16 v5, p4

    move-object/from16 v12, p6

    move-object v13, v2

    move v4, v3

    move-object/from16 v3, p2

    move v2, v1

    const/4 v1, 0x2

    if-eq v7, v1, :cond_4d

    const/4 v6, 0x1

    if-eq v7, v6, :cond_4c

    goto :goto_2f

    .line 160
    :cond_4c
    invoke-static {}, Lky0;->a()V

    const/16 v19, 0x0

    return v19

    :cond_4d
    const/16 v19, 0x0

    .line 161
    invoke-static {}, Lky0;->a()V

    return v19

    :pswitch_16
    move/from16 v5, p4

    move-object v13, v2

    move v4, v3

    move-object v14, v12

    move-object/from16 v3, p2

    move-object/from16 v12, p6

    move v2, v1

    const/4 v1, 0x2

    if-ne v7, v1, :cond_4e

    .line 162
    invoke-static {v3, v4, v14, v12}, Lsm2;->k([BILhr1;Lh61;)I

    move-result v1

    goto :goto_2e

    :cond_4e
    if-nez v7, :cond_4b

    move v1, v2

    move-object v2, v3

    move v3, v4

    move v4, v5

    move-object v6, v12

    move-object v5, v14

    .line 163
    invoke-static/range {v1 .. v6}, Lsm2;->j(I[BIILhr1;Lh61;)I

    move-result v5

    move v9, v1

    move v10, v3

    move-object v3, v2

    move-object v2, v6

    move v4, v5

    goto/16 :goto_1a

    :pswitch_17
    move v9, v1

    move-object v13, v2

    move v10, v3

    const/4 v1, 0x2

    move-object/from16 v3, p2

    move-object/from16 v2, p6

    if-eq v7, v1, :cond_50

    if-eqz v7, :cond_4f

    goto/16 :goto_1b

    .line 164
    :cond_4f
    invoke-static {}, Lky0;->a()V

    const/16 v19, 0x0

    return v19

    :cond_50
    const/16 v19, 0x0

    .line 165
    invoke-static {}, Lky0;->a()V

    return v19

    :pswitch_18
    move v9, v1

    move-object v13, v2

    move v10, v3

    const/4 v1, 0x2

    const/16 v19, 0x0

    move-object/from16 v3, p2

    move-object/from16 v2, p6

    if-eq v7, v1, :cond_52

    const/4 v6, 0x5

    if-eq v7, v6, :cond_51

    goto :goto_30

    .line 166
    :cond_51
    invoke-static {}, Lky0;->a()V

    return v19

    .line 167
    :cond_52
    invoke-static {}, Lky0;->a()V

    return v19

    :pswitch_19
    move v9, v1

    move-object v13, v2

    move v10, v3

    const/4 v1, 0x2

    const/16 v19, 0x0

    move-object/from16 v3, p2

    move-object/from16 v2, p6

    if-eq v7, v1, :cond_55

    const/4 v6, 0x1

    if-eq v7, v6, :cond_54

    :goto_30
    move v4, v10

    :goto_31
    if-eq v4, v10, :cond_53

    move/from16 v5, p4

    move-object v6, v2

    move v8, v11

    move-object v1, v13

    move-object v2, v15

    move/from16 v14, v18

    move/from16 v7, v29

    move v15, v9

    :goto_32
    move/from16 v9, v31

    goto/16 :goto_0

    :cond_53
    move/from16 v7, p5

    move v10, v9

    move/from16 v20, v11

    move-object v9, v13

    move/from16 v14, v18

    move v13, v4

    move-object v11, v8

    move/from16 v8, v29

    move-object v4, v2

    goto/16 :goto_46

    .line 168
    :cond_54
    invoke-static {}, Lky0;->a()V

    return v19

    .line 169
    :cond_55
    invoke-static {}, Lky0;->a()V

    return v19

    :cond_56
    move v10, v3

    move/from16 v31, v9

    move-object/from16 v3, p2

    move v9, v1

    move-object v1, v2

    move-object/from16 v2, p6

    const/16 v5, 0x32

    if-ne v4, v5, :cond_62

    const/4 v5, 0x2

    if-ne v7, v5, :cond_61

    .line 170
    invoke-virtual {v0, v11}, Lur1;->D(I)Ljava/lang/Object;

    move-result-object v4

    .line 171
    invoke-virtual {v1, v15, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 172
    move-object v7, v5

    check-cast v7, Lqr1;

    .line 173
    iget-boolean v7, v7, Lqr1;->c:Z

    if-nez v7, :cond_57

    .line 174
    sget-object v7, Lqr1;->j:Lqr1;

    .line 175
    invoke-virtual {v7}, Lqr1;->a()Lqr1;

    move-result-object v7

    .line 176
    invoke-static {v7, v5}, Llg0;->j(Ljava/lang/Object;Ljava/lang/Object;)Lqr1;

    .line 177
    invoke-virtual {v1, v15, v13, v14, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v5, v7

    .line 178
    :cond_57
    check-cast v4, Lpr1;

    .line 179
    iget-object v7, v4, Lpr1;->a:Lv6;

    .line 180
    move-object v12, v5

    check-cast v12, Lqr1;

    .line 181
    invoke-static {v3, v10, v2}, Lsm2;->a([BILh61;)I

    move-result v4

    iget v5, v2, Lh61;->a:I

    if-ltz v5, :cond_60

    sub-int v13, p4, v4

    if-gt v5, v13, :cond_60

    add-int v13, v4, v5

    .line 182
    iget-object v14, v7, Lv6;->l:Ljava/lang/Object;

    move-object v5, v14

    :goto_33
    if-ge v4, v13, :cond_5d

    move-object/from16 v21, v1

    add-int/lit8 v1, v4, 0x1

    .line 183
    aget-byte v4, v3, v4

    if-gez v4, :cond_58

    .line 184
    invoke-static {v4, v3, v1, v2}, Lsm2;->b(I[BILh61;)I

    move-result v1

    iget v4, v2, Lh61;->a:I

    :cond_58
    move/from16 p3, v1

    ushr-int/lit8 v1, v4, 0x3

    and-int/lit8 v2, v4, 0x7

    const/4 v3, 0x1

    if-eq v1, v3, :cond_5b

    const/4 v3, 0x2

    if-eq v1, v3, :cond_59

    move-object/from16 v1, v21

    move/from16 v21, v9

    move-object v9, v1

    move-object/from16 v3, p2

    move-object/from16 v2, p6

    move-object v1, v5

    move-object/from16 v26, v8

    move-object/from16 v20, v14

    move/from16 v8, v29

    move/from16 v5, p4

    move-object v14, v6

    move/from16 v6, p3

    goto/16 :goto_37

    .line 185
    :cond_59
    iget-object v1, v7, Lv6;->k:Ljava/lang/Object;

    check-cast v1, Lts1;

    .line 186
    iget v3, v1, Lts1;->j:I

    if-ne v2, v3, :cond_5a

    .line 187
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    move-object/from16 v2, v21

    move/from16 v21, v9

    move-object v9, v2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object v4, v1

    move-object/from16 v26, v8

    move-object/from16 v20, v14

    move/from16 v8, v29

    move-object/from16 v1, p2

    move-object v14, v6

    move-object/from16 v6, p6

    .line 188
    invoke-static/range {v1 .. v6}, Lur1;->w([BIILts1;Ljava/lang/Class;Lh61;)I

    move-result v4

    iget-object v5, v6, Lh61;->d:Ljava/lang/Object;

    move-object/from16 v3, p2

    move-object v2, v6

    :goto_34
    move-object v1, v9

    move-object v6, v14

    :goto_35
    move-object/from16 v14, v20

    move/from16 v9, v21

    move-object/from16 v8, v26

    goto :goto_33

    :cond_5a
    move-object/from16 v20, v21

    move/from16 v21, v9

    move-object/from16 v9, v20

    move-object/from16 v26, v8

    move-object/from16 v20, v14

    move/from16 v8, v29

    move-object v14, v6

    move-object/from16 v3, p2

    move/from16 v6, p3

    move-object/from16 v2, p6

    move-object v1, v5

    :goto_36
    move/from16 v5, p4

    goto :goto_37

    :cond_5b
    move-object/from16 v1, v21

    move/from16 v21, v9

    move-object v9, v1

    move/from16 v1, p3

    move-object/from16 v26, v8

    move-object/from16 v20, v14

    move/from16 v8, v29

    move-object v14, v6

    move-object/from16 v6, p6

    iget-object v3, v7, Lv6;->j:Ljava/lang/Object;

    check-cast v3, Lts1;

    .line 189
    iget v1, v3, Lts1;->j:I

    if-ne v2, v1, :cond_5c

    move-object v1, v5

    const/4 v5, 0x0

    move/from16 v2, p3

    move-object v14, v1

    move-object v4, v3

    move-object/from16 v1, p2

    move/from16 v3, p4

    .line 190
    invoke-static/range {v1 .. v6}, Lur1;->w([BIILts1;Ljava/lang/Class;Lh61;)I

    move-result v4

    move v5, v3

    move-object v2, v6

    move-object v3, v1

    iget-object v6, v2, Lh61;->d:Ljava/lang/Object;

    move/from16 v29, v8

    move-object v1, v9

    move-object v5, v14

    goto :goto_35

    :cond_5c
    move-object/from16 v3, p2

    move-object v1, v5

    move-object v2, v6

    move/from16 v6, p3

    goto :goto_36

    .line 191
    :goto_37
    invoke-static {v4, v3, v6, v5, v2}, Lsm2;->n(I[BIILh61;)I

    move-result v4

    move-object v5, v1

    move/from16 v29, v8

    goto :goto_34

    :cond_5d
    move-object v14, v6

    move-object/from16 v26, v8

    move/from16 v21, v9

    move/from16 v8, v29

    move-object v9, v1

    move-object v1, v5

    move/from16 v5, p4

    if-ne v4, v13, :cond_5f

    .line 192
    invoke-virtual {v12, v14, v1}, Lqr1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v13, v10, :cond_5e

    move-object v6, v2

    move v7, v8

    move-object v1, v9

    move v8, v11

    move v4, v13

    move-object v2, v15

    move/from16 v14, v18

    move/from16 v15, v21

    goto/16 :goto_32

    :cond_5e
    move/from16 v7, p5

    move-object v4, v2

    :goto_38
    move/from16 v20, v11

    move/from16 v14, v18

    move/from16 v10, v21

    move-object/from16 v11, v26

    goto/16 :goto_46

    .line 193
    :cond_5f
    invoke-static/range {v16 .. v16}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_60
    const/16 v19, 0x0

    .line 194
    invoke-static/range {v30 .. v30}, Ls31;->j(Ljava/lang/String;)V

    return v19

    :cond_61
    move/from16 v21, v9

    move-object v9, v1

    goto/16 :goto_17

    :goto_39
    move/from16 v7, p5

    move-object v4, v2

    move v13, v10

    goto :goto_38

    :cond_62
    move/from16 v5, p4

    move-object/from16 v26, v8

    move/from16 v21, v9

    move/from16 v8, v29

    move-object v9, v1

    add-int/lit8 v1, v11, 0x2

    .line 195
    aget v1, v20, v1

    const v17, 0xfffff

    and-int v1, v1, v17

    int-to-long v1, v1

    packed-switch v4, :pswitch_data_2

    :cond_63
    move-object/from16 v4, p6

    move v12, v10

    :goto_3a
    move/from16 v20, v11

    :goto_3b
    move/from16 v10, v21

    move-object/from16 v11, v26

    goto/16 :goto_43

    :pswitch_1a
    const/4 v4, 0x3

    if-ne v7, v4, :cond_63

    and-int/lit8 v1, v21, -0x8

    or-int/lit8 v6, v1, 0x4

    .line 196
    invoke-virtual {v0, v8, v11, v15}, Lur1;->H(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 197
    invoke-virtual {v0, v11}, Lur1;->C(I)Les1;

    move-result-object v2

    move-object/from16 v7, p6

    move v4, v10

    .line 198
    invoke-static/range {v1 .. v7}, Lsm2;->i(Ljava/lang/Object;Les1;[BIIILh61;)I

    move-result v2

    move-object v6, v7

    .line 199
    invoke-virtual {v0, v8, v11, v15, v1}, Lur1;->I(IILjava/lang/Object;Ljava/lang/Object;)V

    move v0, v2

    move v12, v4

    move-object v4, v6

    move/from16 v20, v11

    :goto_3c
    move/from16 v10, v21

    move-object/from16 v11, v26

    goto/16 :goto_44

    :pswitch_1b
    move-object/from16 v6, p6

    move v4, v10

    if-nez v7, :cond_64

    .line 200
    invoke-static {v3, v4, v6}, Lsm2;->c([BILh61;)I

    move-result v5

    move/from16 v20, v11

    iget-wide v10, v6, Lh61;->b:J

    .line 201
    invoke-static {v10, v11}, Lpq1;->k(J)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v9, v15, v13, v14, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 202
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_3d
    move v12, v4

    move v0, v5

    move-object v4, v6

    goto :goto_3c

    :cond_64
    move v12, v4

    move-object v4, v6

    goto :goto_3a

    :pswitch_1c
    move-object/from16 v6, p6

    move v4, v10

    move/from16 v20, v11

    if-nez v7, :cond_65

    .line 203
    invoke-static {v3, v4, v6}, Lsm2;->a([BILh61;)I

    move-result v5

    iget v7, v6, Lh61;->a:I

    .line 204
    invoke-static {v7}, Lpq1;->j(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v9, v15, v13, v14, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 205
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_3d

    :cond_65
    move v12, v4

    move-object v4, v6

    goto :goto_3b

    :pswitch_1d
    move-object/from16 v6, p6

    move v4, v10

    move/from16 v20, v11

    if-nez v7, :cond_69

    .line 206
    invoke-static {v3, v4, v6}, Lsm2;->a([BILh61;)I

    move-result v5

    iget v7, v6, Lh61;->a:I

    move/from16 v10, v20

    .line 207
    invoke-virtual {v0, v10}, Lur1;->E(I)Lp23;

    move-result-object v11

    if-eqz v11, :cond_66

    invoke-static {v7}, Lp23;->a(I)Z

    move-result v11

    if-eqz v11, :cond_67

    :cond_66
    move/from16 v12, v21

    move-object/from16 v11, v26

    goto :goto_3e

    .line 208
    :cond_67
    move-object v1, v15

    check-cast v1, Lcr1;

    iget-object v2, v1, Lcr1;->zzc:Ljs1;

    move-object/from16 v11, v26

    if-ne v2, v11, :cond_68

    invoke-static {}, Ljs1;->a()Ljs1;

    move-result-object v2

    .line 209
    iput-object v2, v1, Lcr1;->zzc:Ljs1;

    :cond_68
    int-to-long v12, v7

    .line 210
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move/from16 v12, v21

    invoke-virtual {v2, v12, v1}, Ljs1;->d(ILjava/lang/Object;)V

    goto :goto_3f

    .line 211
    :goto_3e
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v9, v15, v13, v14, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 212
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_3f
    move v0, v5

    move/from16 v20, v10

    move v10, v12

    move v12, v4

    move-object v4, v6

    goto/16 :goto_44

    :cond_69
    move-object/from16 v11, v26

    move v12, v4

    move-object v4, v6

    move/from16 v10, v21

    goto/16 :goto_43

    :pswitch_1e
    move-object/from16 v6, p6

    move v4, v10

    move v10, v11

    move/from16 v12, v21

    move-object/from16 v11, v26

    const/4 v5, 0x2

    if-ne v7, v5, :cond_6a

    .line 213
    invoke-static {v3, v4, v6}, Lsm2;->g([BILh61;)I

    move-result v5

    iget-object v7, v6, Lh61;->d:Ljava/lang/Object;

    .line 214
    invoke-virtual {v9, v15, v13, v14, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 215
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_3f

    :cond_6a
    move/from16 v20, v10

    move v10, v12

    move v12, v4

    move-object v4, v6

    goto/16 :goto_43

    :pswitch_1f
    move-object/from16 v6, p6

    move v4, v10

    move v10, v11

    move/from16 v12, v21

    move-object/from16 v11, v26

    const/4 v5, 0x2

    if-ne v7, v5, :cond_6b

    .line 216
    invoke-virtual {v0, v8, v10, v15}, Lur1;->H(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 217
    invoke-virtual {v0, v10}, Lur1;->C(I)Les1;

    move-result-object v2

    move/from16 v5, p4

    .line 218
    invoke-static/range {v1 .. v6}, Lsm2;->h(Ljava/lang/Object;Les1;[BIILh61;)I

    move-result v2

    move/from16 v21, v4

    move-object v4, v6

    .line 219
    invoke-virtual {v0, v8, v10, v15, v1}, Lur1;->I(IILjava/lang/Object;Ljava/lang/Object;)V

    move v0, v2

    move/from16 v20, v10

    move v10, v12

    move/from16 v12, v21

    goto/16 :goto_44

    :cond_6b
    move/from16 v21, v4

    move-object v4, v6

    move/from16 v20, v10

    move v10, v12

    move/from16 v12, v21

    goto/16 :goto_43

    :pswitch_20
    move-object/from16 v4, p6

    move/from16 v20, v11

    move/from16 p3, v12

    move-object/from16 v11, v26

    const/4 v5, 0x2

    move v12, v10

    move/from16 v10, v21

    if-ne v7, v5, :cond_70

    .line 220
    invoke-static {v3, v12, v4}, Lsm2;->a([BILh61;)I

    move-result v5

    iget v7, v4, Lh61;->a:I

    if-nez v7, :cond_6c

    .line 221
    invoke-virtual {v9, v15, v13, v14, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_41

    :cond_6c
    add-int v6, v5, v7

    and-int v21, p3, v24

    if-eqz v21, :cond_6d

    .line 222
    invoke-static {v3, v5, v6}, Lss1;->a([BII)Z

    move-result v21

    if-eqz v21, :cond_6e

    :cond_6d
    move/from16 p3, v6

    goto :goto_40

    .line 223
    :cond_6e
    invoke-static/range {v25 .. v25}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :goto_40
    new-instance v6, Ljava/lang/String;

    .line 224
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v3, v5, v7, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 225
    invoke-virtual {v9, v15, v13, v14, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 v5, p3

    .line 226
    :goto_41
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v0, v5

    goto/16 :goto_44

    :pswitch_21
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    if-nez v7, :cond_70

    .line 227
    invoke-static {v3, v12, v4}, Lsm2;->c([BILh61;)I

    move-result v0

    iget-wide v5, v4, Lh61;->b:J

    cmp-long v5, v5, v22

    if-eqz v5, :cond_6f

    const/4 v7, 0x1

    goto :goto_42

    :cond_6f
    const/4 v7, 0x0

    .line 228
    :goto_42
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 229
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_44

    :pswitch_22
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    const/4 v6, 0x5

    if-ne v7, v6, :cond_70

    add-int/lit8 v0, v12, 0x4

    .line 230
    invoke-static {v12, v3}, Lsm2;->d(I[B)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 231
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_44

    :pswitch_23
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    const/4 v6, 0x1

    if-ne v7, v6, :cond_70

    add-int/lit8 v0, v12, 0x8

    .line 232
    invoke-static {v12, v3}, Lsm2;->e(I[B)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 233
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_44

    :pswitch_24
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    if-nez v7, :cond_70

    .line 234
    invoke-static {v3, v12, v4}, Lsm2;->a([BILh61;)I

    move-result v0

    iget v5, v4, Lh61;->a:I

    .line 235
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 236
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :pswitch_25
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    if-nez v7, :cond_70

    .line 237
    invoke-static {v3, v12, v4}, Lsm2;->c([BILh61;)I

    move-result v0

    iget-wide v5, v4, Lh61;->b:J

    .line 238
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 239
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :pswitch_26
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    const/4 v6, 0x5

    if-ne v7, v6, :cond_70

    add-int/lit8 v0, v12, 0x4

    .line 240
    invoke-static {v12, v3}, Lsm2;->d(I[B)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 241
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 242
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :pswitch_27
    move-object/from16 v4, p6

    move v12, v10

    move/from16 v20, v11

    move/from16 v10, v21

    move-object/from16 v11, v26

    const/4 v6, 0x1

    if-ne v7, v6, :cond_70

    add-int/lit8 v0, v12, 0x8

    .line 243
    invoke-static {v12, v3}, Lsm2;->e(I[B)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 244
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v9, v15, v13, v14, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 245
    invoke-virtual {v9, v15, v1, v2, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :cond_70
    :goto_43
    move v0, v12

    :goto_44
    if-eq v0, v12, :cond_71

    move/from16 v5, p4

    move-object v6, v4

    move v7, v8

    move-object v1, v9

    move-object v2, v15

    move/from16 v14, v18

    move/from16 v8, v20

    move/from16 v9, v31

    move v4, v0

    move v15, v10

    :goto_45
    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_71
    move/from16 v7, p5

    move v13, v0

    move/from16 v14, v18

    :goto_46
    if-ne v10, v7, :cond_72

    if-eqz v7, :cond_72

    move-object v2, v15

    move v15, v10

    move/from16 v10, p4

    :goto_47
    move/from16 v0, v31

    const v12, 0xfffff

    goto :goto_48

    .line 246
    :cond_72
    move-object v0, v15

    check-cast v0, Lcr1;

    iget-object v1, v0, Lcr1;->zzc:Ljs1;

    if-ne v1, v11, :cond_73

    invoke-static {}, Ljs1;->a()Ljs1;

    move-result-object v1

    .line 247
    iput-object v1, v0, Lcr1;->zzc:Ljs1;

    :cond_73
    move-object v5, v1

    move-object v2, v3

    move-object v6, v4

    move v1, v10

    move v3, v13

    move/from16 v4, p4

    .line 248
    invoke-static/range {v1 .. v6}, Lsm2;->m(I[BIILjs1;Lh61;)I

    move-result v0

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move v5, v4

    move v7, v8

    move-object v2, v15

    move/from16 v8, v20

    move v4, v0

    move v15, v1

    move-object v1, v9

    move/from16 v9, v31

    goto :goto_45

    :cond_74
    move/from16 v7, p5

    move v10, v5

    move/from16 v31, v9

    move/from16 v18, v14

    move-object v9, v1

    move v13, v4

    goto :goto_47

    :goto_48
    if-eq v0, v12, :cond_75

    int-to-long v0, v0

    .line 249
    invoke-virtual {v9, v2, v0, v1, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_75
    const/4 v0, 0x0

    move-object/from16 v1, p0

    iget v3, v1, Lur1;->h:I

    move v6, v3

    move-object v3, v0

    :goto_49
    iget v0, v1, Lur1;->i:I

    if-ge v6, v0, :cond_76

    iget-object v4, v1, Lur1;->j:Ly62;

    .line 250
    iget-object v0, v1, Lur1;->g:[I

    aget v0, v0, v6

    move-object/from16 v5, p1

    move-object/from16 v32, v2

    move v2, v0

    move-object v0, v1

    move-object/from16 v1, v32

    .line 251
    invoke-virtual/range {v0 .. v5}, Lur1;->J(Ljava/lang/Object;ILjava/lang/Object;Ly62;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljs1;

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, p1

    move-object v1, v0

    goto :goto_49

    :cond_76
    move-object v0, v1

    if-eqz v3, :cond_77

    iget-object v0, v0, Lur1;->j:Ly62;

    .line 252
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 253
    move-object/from16 v0, p1

    check-cast v0, Lcr1;

    iput-object v3, v0, Lcr1;->zzc:Ljs1;

    :cond_77
    if-nez v7, :cond_79

    if-ne v13, v10, :cond_78

    goto :goto_4a

    .line 254
    :cond_78
    invoke-static/range {v16 .. v16}, Ls31;->j(Ljava/lang/String;)V

    const/16 v19, 0x0

    return v19

    :cond_79
    const/16 v19, 0x0

    if-gt v13, v10, :cond_7a

    if-ne v15, v7, :cond_7a

    :goto_4a
    return v13

    .line 255
    :cond_7a
    invoke-static/range {v16 .. v16}, Ls31;->j(Ljava/lang/String;)V

    return v19

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_2
        :pswitch_7
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x33
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_24
        :pswitch_1d
        :pswitch_22
        :pswitch_23
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public final zza()Lcr1;
    .locals 0

    .line 1
    iget-object p0, p0, Lur1;->e:Lr23;

    .line 2
    .line 3
    check-cast p0, Lcr1;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcr1;->c()Lcr1;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
