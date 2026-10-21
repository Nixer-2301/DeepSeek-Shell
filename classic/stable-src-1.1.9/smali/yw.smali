.class public final Lyw;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcv;


# static fields
.field public static final N:[B

.field public static final O:Llw;


# instance fields
.field public A:Lxw;

.field public B:I

.field public C:I

.field public D:I

.field public E:Z

.field public F:Z

.field public G:Ldv;

.field public H:[Lbz0;

.field public I:[Lbz0;

.field public J:Z

.field public K:Z

.field public L:J

.field public M:J

.field public final a:Lmv0;

.field public final b:I

.field public final c:Ljava/util/List;

.field public final d:Landroid/util/SparseArray;

.field public final e:Lij0;

.field public final f:Lij0;

.field public final g:Lij0;

.field public final h:[B

.field public final i:Lij0;

.field public final j:Lby0;

.field public final k:Lm5;

.field public final l:Lij0;

.field public final m:Ljava/util/ArrayDeque;

.field public final n:Ljava/util/ArrayDeque;

.field public final o:Lq4;

.field public final p:Ly31;

.field public q:I

.field public r:I

.field public s:J

.field public t:I

.field public u:Lij0;

.field public v:J

.field public w:I

.field public x:J

.field public y:J

.field public z:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/16 v0, 0x10

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    fill-array-data v0, :array_0

    .line 6
    .line 7
    .line 8
    sput-object v0, Lyw;->N:[B

    .line 9
    .line 10
    new-instance v0, Lkw;

    .line 11
    .line 12
    invoke-direct {v0}, Lkw;-><init>()V

    .line 13
    .line 14
    .line 15
    const-string v1, "application/x-emsg"

    .line 16
    .line 17
    invoke-static {v1}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iput-object v1, v0, Lkw;->n:Ljava/lang/String;

    .line 22
    .line 23
    new-instance v1, Llw;

    .line 24
    .line 25
    invoke-direct {v1, v0}, Llw;-><init>(Lkw;)V

    .line 26
    .line 27
    .line 28
    sput-object v1, Lyw;->O:Llw;

    .line 29
    .line 30
    return-void

    :array_0
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>(Lmv0;ILby0;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lyw;->a:Lmv0;

    .line 5
    .line 6
    iput p2, p0, Lyw;->b:I

    .line 7
    .line 8
    iput-object p3, p0, Lyw;->j:Lby0;

    .line 9
    .line 10
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lyw;->c:Ljava/util/List;

    .line 15
    .line 16
    new-instance p1, Lm5;

    .line 17
    .line 18
    const/16 p2, 0xe

    .line 19
    .line 20
    invoke-direct {p1, p2}, Lm5;-><init>(I)V

    .line 21
    .line 22
    .line 23
    iput-object p1, p0, Lyw;->k:Lm5;

    .line 24
    .line 25
    new-instance p1, Lij0;

    .line 26
    .line 27
    const/16 p2, 0x10

    .line 28
    .line 29
    invoke-direct {p1, p2}, Lij0;-><init>(I)V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Lyw;->l:Lij0;

    .line 33
    .line 34
    new-instance p1, Lij0;

    .line 35
    .line 36
    sget-object p3, Luu1;->a:[B

    .line 37
    .line 38
    invoke-direct {p1, p3}, Lij0;-><init>([B)V

    .line 39
    .line 40
    .line 41
    iput-object p1, p0, Lyw;->e:Lij0;

    .line 42
    .line 43
    new-instance p1, Lij0;

    .line 44
    .line 45
    const/4 p3, 0x6

    .line 46
    invoke-direct {p1, p3}, Lij0;-><init>(I)V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, Lyw;->f:Lij0;

    .line 50
    .line 51
    new-instance p1, Lij0;

    .line 52
    .line 53
    invoke-direct {p1}, Lij0;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Lyw;->g:Lij0;

    .line 57
    .line 58
    new-array p1, p2, [B

    .line 59
    .line 60
    iput-object p1, p0, Lyw;->h:[B

    .line 61
    .line 62
    new-instance p2, Lij0;

    .line 63
    .line 64
    invoke-direct {p2, p1}, Lij0;-><init>([B)V

    .line 65
    .line 66
    .line 67
    iput-object p2, p0, Lyw;->i:Lij0;

    .line 68
    .line 69
    new-instance p1, Ljava/util/ArrayDeque;

    .line 70
    .line 71
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object p1, p0, Lyw;->m:Ljava/util/ArrayDeque;

    .line 75
    .line 76
    new-instance p1, Ljava/util/ArrayDeque;

    .line 77
    .line 78
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 79
    .line 80
    .line 81
    iput-object p1, p0, Lyw;->n:Ljava/util/ArrayDeque;

    .line 82
    .line 83
    new-instance p1, Landroid/util/SparseArray;

    .line 84
    .line 85
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 86
    .line 87
    .line 88
    iput-object p1, p0, Lyw;->d:Landroid/util/SparseArray;

    .line 89
    .line 90
    sget-object p1, Lv40;->j:Ls40;

    .line 91
    .line 92
    sget-object p1, Lzn0;->m:Lzn0;

    .line 93
    .line 94
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    iput-wide p1, p0, Lyw;->y:J

    .line 100
    .line 101
    iput-wide p1, p0, Lyw;->x:J

    .line 102
    .line 103
    iput-wide p1, p0, Lyw;->z:J

    .line 104
    .line 105
    sget-object p1, Ldv;->f:Llg0;

    .line 106
    .line 107
    iput-object p1, p0, Lyw;->G:Ldv;

    .line 108
    .line 109
    const/4 p1, 0x0

    .line 110
    new-array p2, p1, [Lbz0;

    .line 111
    .line 112
    iput-object p2, p0, Lyw;->H:[Lbz0;

    .line 113
    .line 114
    new-array p2, p1, [Lbz0;

    .line 115
    .line 116
    iput-object p2, p0, Lyw;->I:[Lbz0;

    .line 117
    .line 118
    new-instance p2, Lq4;

    .line 119
    .line 120
    new-instance p3, Laa;

    .line 121
    .line 122
    const/16 p4, 0xf

    .line 123
    .line 124
    invoke-direct {p3, p0, p4}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 125
    .line 126
    .line 127
    invoke-direct {p2, p3}, Lq4;-><init>(Laa;)V

    .line 128
    .line 129
    .line 130
    iput-object p2, p0, Lyw;->o:Lq4;

    .line 131
    .line 132
    new-instance p2, Ly31;

    .line 133
    .line 134
    const/16 p3, 0x8

    .line 135
    .line 136
    invoke-direct {p2, p3, p1}, Ly31;-><init>(IB)V

    .line 137
    .line 138
    .line 139
    iput-object p2, p0, Lyw;->p:Ly31;

    .line 140
    .line 141
    const-wide/16 p1, -0x1

    .line 142
    .line 143
    iput-wide p1, p0, Lyw;->L:J

    .line 144
    .line 145
    iput-wide p1, p0, Lyw;->M:J

    .line 146
    .line 147
    return-void
.end method

.method public static f(Ljava/util/List;)Lgq;
    .locals 18

    .line 1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v2, 0x0

    .line 6
    move v3, v2

    .line 7
    const/4 v4, 0x0

    .line 8
    :goto_0
    if-ge v3, v0, :cond_b

    .line 9
    .line 10
    move-object/from16 v5, p0

    .line 11
    .line 12
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v6

    .line 16
    check-cast v6, Leg0;

    .line 17
    .line 18
    iget v7, v6, Lwd;->j:I

    .line 19
    .line 20
    const v8, 0x70737368    # 3.013775E29f

    .line 21
    .line 22
    .line 23
    if-ne v7, v8, :cond_a

    .line 24
    .line 25
    if-nez v4, :cond_0

    .line 26
    .line 27
    new-instance v4, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    .line 32
    :cond_0
    iget-object v6, v6, Leg0;->k:Lij0;

    .line 33
    .line 34
    iget-object v6, v6, Lij0;->a:[B

    .line 35
    .line 36
    new-instance v7, Lij0;

    .line 37
    .line 38
    invoke-direct {v7, v6}, Lij0;-><init>([B)V

    .line 39
    .line 40
    .line 41
    iget v9, v7, Lij0;->c:I

    .line 42
    .line 43
    const/16 v10, 0x20

    .line 44
    .line 45
    if-ge v9, v10, :cond_1

    .line 46
    .line 47
    :goto_1
    const/4 v1, 0x0

    .line 48
    goto/16 :goto_4

    .line 49
    .line 50
    :cond_1
    invoke-virtual {v7, v2}, Lij0;->F(I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v7}, Lij0;->a()I

    .line 54
    .line 55
    .line 56
    move-result v9

    .line 57
    invoke-virtual {v7}, Lij0;->l()I

    .line 58
    .line 59
    .line 60
    move-result v10

    .line 61
    const-string v11, "PsshAtomUtil"

    .line 62
    .line 63
    if-eq v10, v9, :cond_2

    .line 64
    .line 65
    new-instance v7, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v8, "Advertised atom size ("

    .line 68
    .line 69
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    const-string v8, ") does not match buffer size: "

    .line 76
    .line 77
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v7

    .line 87
    invoke-static {v11, v7}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_2
    invoke-virtual {v7}, Lij0;->l()I

    .line 92
    .line 93
    .line 94
    move-result v9

    .line 95
    if-eq v9, v8, :cond_3

    .line 96
    .line 97
    const-string v7, "Atom type is not pssh: "

    .line 98
    .line 99
    invoke-static {v9, v7, v11}, Lqt0;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_3
    invoke-virtual {v7}, Lij0;->l()I

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    invoke-static {v8}, Lsd;->d(I)I

    .line 108
    .line 109
    .line 110
    move-result v8

    .line 111
    const/4 v9, 0x1

    .line 112
    if-le v8, v9, :cond_4

    .line 113
    .line 114
    const-string v7, "Unsupported pssh version: "

    .line 115
    .line 116
    invoke-static {v8, v7, v11}, Lqt0;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_4
    new-instance v10, Ljava/util/UUID;

    .line 121
    .line 122
    invoke-virtual {v7}, Lij0;->n()J

    .line 123
    .line 124
    .line 125
    move-result-wide v12

    .line 126
    invoke-virtual {v7}, Lij0;->n()J

    .line 127
    .line 128
    .line 129
    move-result-wide v14

    .line 130
    invoke-direct {v10, v12, v13, v14, v15}, Ljava/util/UUID;-><init>(JJ)V

    .line 131
    .line 132
    .line 133
    if-ne v8, v9, :cond_6

    .line 134
    .line 135
    invoke-virtual {v7}, Lij0;->x()I

    .line 136
    .line 137
    .line 138
    move-result v9

    .line 139
    new-array v12, v9, [Ljava/util/UUID;

    .line 140
    .line 141
    move v13, v2

    .line 142
    :goto_2
    if-ge v13, v9, :cond_5

    .line 143
    .line 144
    new-instance v14, Ljava/util/UUID;

    .line 145
    .line 146
    invoke-virtual {v7}, Lij0;->n()J

    .line 147
    .line 148
    .line 149
    move-result-wide v1

    .line 150
    move-object/from16 v16, v12

    .line 151
    .line 152
    move/from16 v17, v13

    .line 153
    .line 154
    invoke-virtual {v7}, Lij0;->n()J

    .line 155
    .line 156
    .line 157
    move-result-wide v12

    .line 158
    invoke-direct {v14, v1, v2, v12, v13}, Ljava/util/UUID;-><init>(JJ)V

    .line 159
    .line 160
    .line 161
    aput-object v14, v16, v17

    .line 162
    .line 163
    add-int/lit8 v13, v17, 0x1

    .line 164
    .line 165
    move-object/from16 v12, v16

    .line 166
    .line 167
    const/4 v2, 0x0

    .line 168
    goto :goto_2

    .line 169
    :cond_5
    move-object/from16 v16, v12

    .line 170
    .line 171
    goto :goto_3

    .line 172
    :cond_6
    const/4 v12, 0x0

    .line 173
    :goto_3
    invoke-virtual {v7}, Lij0;->x()I

    .line 174
    .line 175
    .line 176
    move-result v1

    .line 177
    invoke-virtual {v7}, Lij0;->a()I

    .line 178
    .line 179
    .line 180
    move-result v2

    .line 181
    if-eq v1, v2, :cond_7

    .line 182
    .line 183
    new-instance v7, Ljava/lang/StringBuilder;

    .line 184
    .line 185
    const-string v8, "Atom data size ("

    .line 186
    .line 187
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    const-string v1, ") does not match the bytes left: "

    .line 194
    .line 195
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    invoke-static {v11, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    goto/16 :goto_1

    .line 209
    .line 210
    :cond_7
    new-array v2, v1, [B

    .line 211
    .line 212
    const/4 v9, 0x0

    .line 213
    invoke-virtual {v7, v2, v9, v1}, Lij0;->j([BII)V

    .line 214
    .line 215
    .line 216
    new-instance v1, Ly71;

    .line 217
    .line 218
    invoke-direct {v1, v10, v8, v2, v12}, Ly71;-><init>(Ljava/util/UUID;I[B[Ljava/util/UUID;)V

    .line 219
    .line 220
    .line 221
    :goto_4
    if-nez v1, :cond_8

    .line 222
    .line 223
    const/4 v1, 0x0

    .line 224
    goto :goto_5

    .line 225
    :cond_8
    iget-object v1, v1, Ly71;->j:Ljava/lang/Object;

    .line 226
    .line 227
    check-cast v1, Ljava/util/UUID;

    .line 228
    .line 229
    :goto_5
    if-nez v1, :cond_9

    .line 230
    .line 231
    const-string v1, "FragmentedMp4Extractor"

    .line 232
    .line 233
    const-string v2, "Skipped pssh atom (failed to extract uuid)"

    .line 234
    .line 235
    invoke-static {v1, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    goto :goto_6

    .line 239
    :cond_9
    new-instance v2, Lfq;

    .line 240
    .line 241
    const-string v7, "video/mp4"

    .line 242
    .line 243
    const/4 v15, 0x0

    .line 244
    invoke-direct {v2, v1, v15, v7, v6}, Lfq;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    .line 249
    .line 250
    goto :goto_7

    .line 251
    :cond_a
    :goto_6
    const/4 v15, 0x0

    .line 252
    :goto_7
    add-int/lit8 v3, v3, 0x1

    .line 253
    .line 254
    const/4 v2, 0x0

    .line 255
    goto/16 :goto_0

    .line 256
    .line 257
    :cond_b
    const/4 v15, 0x0

    .line 258
    if-nez v4, :cond_c

    .line 259
    .line 260
    return-object v15

    .line 261
    :cond_c
    new-instance v0, Lgq;

    .line 262
    .line 263
    const/4 v9, 0x0

    .line 264
    new-array v1, v9, [Lfq;

    .line 265
    .line 266
    invoke-interface {v4, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 267
    .line 268
    .line 269
    move-result-object v1

    .line 270
    check-cast v1, [Lfq;

    .line 271
    .line 272
    invoke-direct {v0, v15, v9, v1}, Lgq;-><init>(Ljava/lang/String;Z[Lfq;)V

    .line 273
    .line 274
    .line 275
    return-object v0
.end method

.method public static i(Lij0;ILxy0;)V
    .locals 5

    .line 1
    add-int/lit8 p1, p1, 0x8

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lij0;->F(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lij0;->l()I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    sget-object v0, Lsd;->a:[B

    .line 11
    .line 12
    and-int/lit8 v0, p1, 0x1

    .line 13
    .line 14
    if-nez v0, :cond_3

    .line 15
    .line 16
    and-int/lit8 p1, p1, 0x2

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    const/4 v1, 0x1

    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    move p1, v1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move p1, v0

    .line 25
    :goto_0
    invoke-virtual {p0}, Lij0;->x()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-nez v2, :cond_1

    .line 30
    .line 31
    iget-object p0, p2, Lxy0;->l:[Z

    .line 32
    .line 33
    iget p1, p2, Lxy0;->e:I

    .line 34
    .line 35
    invoke-static {p0, v0, p1, v0}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_1
    iget v3, p2, Lxy0;->e:I

    .line 40
    .line 41
    iget-object v4, p2, Lxy0;->n:Lij0;

    .line 42
    .line 43
    if-ne v2, v3, :cond_2

    .line 44
    .line 45
    iget-object v3, p2, Lxy0;->l:[Z

    .line 46
    .line 47
    invoke-static {v3, v0, v2, p1}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0}, Lij0;->a()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v4, p1}, Lij0;->C(I)V

    .line 55
    .line 56
    .line 57
    iput-boolean v1, p2, Lxy0;->k:Z

    .line 58
    .line 59
    iput-boolean v1, p2, Lxy0;->o:Z

    .line 60
    .line 61
    iget-object p1, v4, Lij0;->a:[B

    .line 62
    .line 63
    iget v1, v4, Lij0;->c:I

    .line 64
    .line 65
    invoke-virtual {p0, p1, v0, v1}, Lij0;->j([BII)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v4, v0}, Lij0;->F(I)V

    .line 69
    .line 70
    .line 71
    iput-boolean v0, p2, Lxy0;->o:Z

    .line 72
    .line 73
    return-void

    .line 74
    :cond_2
    const-string p0, "Senc sample count "

    .line 75
    .line 76
    const-string p1, " is different from fragment sample count"

    .line 77
    .line 78
    invoke-static {v2, p0, p1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    iget p1, p2, Lxy0;->e:I

    .line 83
    .line 84
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    const/4 p1, 0x0

    .line 92
    invoke-static {p0, p1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    throw p0

    .line 97
    :cond_3
    const-string p0, "Overriding TrackEncryptionBox parameters is unsupported."

    .line 98
    .line 99
    invoke-static {p0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    throw p0
.end method

.method public static j(JLij0;)Landroid/util/Pair;
    .locals 22

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lij0;->F(I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Lij0;->l()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    invoke-static {v1}, Lsd;->d(I)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const/4 v2, 0x4

    .line 17
    invoke-virtual {v0, v2}, Lij0;->G(I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Lij0;->v()J

    .line 21
    .line 22
    .line 23
    move-result-wide v7

    .line 24
    if-nez v1, :cond_0

    .line 25
    .line 26
    invoke-virtual {v0}, Lij0;->v()J

    .line 27
    .line 28
    .line 29
    move-result-wide v3

    .line 30
    invoke-virtual {v0}, Lij0;->v()J

    .line 31
    .line 32
    .line 33
    move-result-wide v5

    .line 34
    :goto_0
    add-long v5, v5, p0

    .line 35
    .line 36
    move-wide v10, v5

    .line 37
    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v0}, Lij0;->z()J

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    invoke-virtual {v0}, Lij0;->z()J

    .line 43
    .line 44
    .line 45
    move-result-wide v5

    .line 46
    goto :goto_0

    .line 47
    :goto_1
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 48
    .line 49
    sget-object v9, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 50
    .line 51
    const-wide/32 v5, 0xf4240

    .line 52
    .line 53
    .line 54
    invoke-static/range {v3 .. v9}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 55
    .line 56
    .line 57
    move-result-wide v12

    .line 58
    const/4 v1, 0x2

    .line 59
    invoke-virtual {v0, v1}, Lij0;->G(I)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0}, Lij0;->A()I

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    new-array v14, v1, [I

    .line 67
    .line 68
    new-array v15, v1, [J

    .line 69
    .line 70
    new-array v5, v1, [J

    .line 71
    .line 72
    new-array v6, v1, [J

    .line 73
    .line 74
    const/4 v9, 0x0

    .line 75
    move-wide/from16 v16, v10

    .line 76
    .line 77
    move-wide/from16 v18, v12

    .line 78
    .line 79
    move v10, v9

    .line 80
    :goto_2
    if-ge v10, v1, :cond_2

    .line 81
    .line 82
    invoke-virtual {v0}, Lij0;->l()I

    .line 83
    .line 84
    .line 85
    move-result v9

    .line 86
    const/high16 v11, -0x80000000

    .line 87
    .line 88
    and-int/2addr v11, v9

    .line 89
    if-nez v11, :cond_1

    .line 90
    .line 91
    invoke-virtual {v0}, Lij0;->v()J

    .line 92
    .line 93
    .line 94
    move-result-wide v20

    .line 95
    const v11, 0x7fffffff

    .line 96
    .line 97
    .line 98
    and-int/2addr v9, v11

    .line 99
    aput v9, v14, v10

    .line 100
    .line 101
    aput-wide v16, v15, v10

    .line 102
    .line 103
    aput-wide v18, v6, v10

    .line 104
    .line 105
    add-long v3, v3, v20

    .line 106
    .line 107
    move-object v9, v5

    .line 108
    move-object v11, v6

    .line 109
    const-wide/32 v5, 0xf4240

    .line 110
    .line 111
    .line 112
    move-object/from16 v18, v9

    .line 113
    .line 114
    sget-object v9, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 115
    .line 116
    move-object v2, v11

    .line 117
    move-object/from16 v11, v18

    .line 118
    .line 119
    invoke-static/range {v3 .. v9}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 120
    .line 121
    .line 122
    move-result-wide v5

    .line 123
    aget-wide v19, v2, v10

    .line 124
    .line 125
    sub-long v19, v5, v19

    .line 126
    .line 127
    aput-wide v19, v11, v10

    .line 128
    .line 129
    const/4 v9, 0x4

    .line 130
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    .line 131
    .line 132
    .line 133
    aget v9, v14, v10

    .line 134
    .line 135
    move/from16 p0, v1

    .line 136
    .line 137
    int-to-long v0, v9

    .line 138
    add-long v16, v16, v0

    .line 139
    .line 140
    add-int/lit8 v10, v10, 0x1

    .line 141
    .line 142
    move/from16 v1, p0

    .line 143
    .line 144
    move-object/from16 v0, p2

    .line 145
    .line 146
    move-wide/from16 v18, v5

    .line 147
    .line 148
    move-object v5, v11

    .line 149
    move-object v6, v2

    .line 150
    const/4 v2, 0x4

    .line 151
    goto :goto_2

    .line 152
    :cond_1
    const-string v0, "Unhandled indirect reference"

    .line 153
    .line 154
    const/4 v1, 0x0

    .line 155
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    throw v0

    .line 160
    :cond_2
    move-object v11, v5

    .line 161
    move-object v2, v6

    .line 162
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    new-instance v1, Log;

    .line 167
    .line 168
    invoke-direct {v1, v14, v15, v11, v2}, Log;-><init>([I[J[J[J)V

    .line 169
    .line 170
    .line 171
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lyw;->d:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    move v3, v2

    .line 9
    :goto_0
    if-ge v3, v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    check-cast v4, Lxw;

    .line 16
    .line 17
    invoke-virtual {v4}, Lxw;->e()V

    .line 18
    .line 19
    .line 20
    add-int/lit8 v3, v3, 0x1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object v0, p0, Lyw;->n:Ljava/util/ArrayDeque;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 26
    .line 27
    .line 28
    iput v2, p0, Lyw;->w:I

    .line 29
    .line 30
    iget-object v0, p0, Lyw;->o:Lq4;

    .line 31
    .line 32
    iget-object v0, v0, Lq4;->e:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v0, Ljava/util/PriorityQueue;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->clear()V

    .line 37
    .line 38
    .line 39
    const-wide/16 v0, 0x0

    .line 40
    .line 41
    iput-wide v0, p0, Lyw;->x:J

    .line 42
    .line 43
    iget-object v0, p0, Lyw;->m:Ljava/util/ArrayDeque;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 46
    .line 47
    .line 48
    const-wide/16 v0, -0x1

    .line 49
    .line 50
    iput-wide v0, p0, Lyw;->M:J

    .line 51
    .line 52
    invoke-virtual {p0}, Lyw;->e()V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public final b(Lin;)Z
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    iget-wide v1, v0, Lin;->c:J

    .line 4
    .line 5
    const-wide/16 v3, -0x1

    .line 6
    .line 7
    cmp-long v5, v1, v3

    .line 8
    .line 9
    const-wide/16 v6, 0x1000

    .line 10
    .line 11
    if-eqz v5, :cond_1

    .line 12
    .line 13
    cmp-long v8, v1, v6

    .line 14
    .line 15
    if-lez v8, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move-wide v6, v1

    .line 19
    :cond_1
    :goto_0
    long-to-int v6, v6

    .line 20
    new-instance v7, Lij0;

    .line 21
    .line 22
    const/16 v8, 0x40

    .line 23
    .line 24
    invoke-direct {v7, v8}, Lij0;-><init>(I)V

    .line 25
    .line 26
    .line 27
    const/4 v8, 0x0

    .line 28
    move v9, v8

    .line 29
    move v10, v9

    .line 30
    :goto_1
    const/4 v11, 0x1

    .line 31
    if-ge v9, v6, :cond_10

    .line 32
    .line 33
    const/16 v13, 0x8

    .line 34
    .line 35
    invoke-virtual {v7, v13}, Lij0;->C(I)V

    .line 36
    .line 37
    .line 38
    iget-object v14, v7, Lij0;->a:[B

    .line 39
    .line 40
    invoke-virtual {v0, v14, v8, v13, v11}, Lin;->e([BIIZ)Z

    .line 41
    .line 42
    .line 43
    move-result v14

    .line 44
    if-nez v14, :cond_2

    .line 45
    .line 46
    goto/16 :goto_7

    .line 47
    .line 48
    :cond_2
    invoke-virtual {v7}, Lij0;->v()J

    .line 49
    .line 50
    .line 51
    move-result-wide v14

    .line 52
    move-wide/from16 v16, v3

    .line 53
    .line 54
    invoke-virtual {v7}, Lij0;->l()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    const-wide/16 v18, 0x1

    .line 59
    .line 60
    cmp-long v4, v14, v18

    .line 61
    .line 62
    if-nez v4, :cond_3

    .line 63
    .line 64
    iget-object v4, v7, Lij0;->a:[B

    .line 65
    .line 66
    invoke-virtual {v0, v4, v13, v13, v8}, Lin;->e([BIIZ)Z

    .line 67
    .line 68
    .line 69
    const/16 v4, 0x10

    .line 70
    .line 71
    invoke-virtual {v7, v4}, Lij0;->E(I)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v7}, Lij0;->n()J

    .line 75
    .line 76
    .line 77
    move-result-wide v14

    .line 78
    goto :goto_2

    .line 79
    :cond_3
    const-wide/16 v18, 0x0

    .line 80
    .line 81
    cmp-long v4, v14, v18

    .line 82
    .line 83
    if-nez v4, :cond_4

    .line 84
    .line 85
    cmp-long v4, v1, v16

    .line 86
    .line 87
    if-eqz v4, :cond_4

    .line 88
    .line 89
    iget-wide v14, v0, Lin;->d:J

    .line 90
    .line 91
    iget v4, v0, Lin;->f:I

    .line 92
    .line 93
    int-to-long v11, v4

    .line 94
    add-long/2addr v14, v11

    .line 95
    sub-long v11, v1, v14

    .line 96
    .line 97
    const-wide/16 v14, 0x8

    .line 98
    .line 99
    add-long/2addr v14, v11

    .line 100
    :cond_4
    move v4, v13

    .line 101
    :goto_2
    int-to-long v11, v4

    .line 102
    cmp-long v19, v14, v11

    .line 103
    .line 104
    if-gez v19, :cond_6

    .line 105
    .line 106
    const v8, 0x66726565

    .line 107
    .line 108
    .line 109
    if-ne v3, v8, :cond_5

    .line 110
    .line 111
    if-ne v4, v13, :cond_5

    .line 112
    .line 113
    move-wide v14, v11

    .line 114
    goto :goto_3

    .line 115
    :cond_5
    new-instance v12, Ls7;

    .line 116
    .line 117
    invoke-direct {v12, v14, v15, v3, v4}, Ls7;-><init>(JII)V

    .line 118
    .line 119
    .line 120
    goto/16 :goto_12

    .line 121
    .line 122
    :cond_6
    :goto_3
    add-int/2addr v9, v4

    .line 123
    const v4, 0x6d6f6f76

    .line 124
    .line 125
    .line 126
    if-eq v3, v4, :cond_8

    .line 127
    .line 128
    const v8, 0x75756964

    .line 129
    .line 130
    .line 131
    if-ne v3, v8, :cond_7

    .line 132
    .line 133
    goto :goto_4

    .line 134
    :cond_7
    move-wide/from16 v20, v14

    .line 135
    .line 136
    goto :goto_6

    .line 137
    :cond_8
    :goto_4
    long-to-int v8, v14

    .line 138
    add-int/2addr v6, v8

    .line 139
    move-wide/from16 v20, v14

    .line 140
    .line 141
    if-eqz v5, :cond_9

    .line 142
    .line 143
    int-to-long v13, v6

    .line 144
    cmp-long v13, v13, v1

    .line 145
    .line 146
    if-lez v13, :cond_9

    .line 147
    .line 148
    long-to-int v6, v1

    .line 149
    :cond_9
    if-ne v3, v4, :cond_b

    .line 150
    .line 151
    :cond_a
    :goto_5
    move-wide/from16 v3, v16

    .line 152
    .line 153
    const/4 v8, 0x0

    .line 154
    goto :goto_1

    .line 155
    :cond_b
    :goto_6
    const v4, 0x7472616b

    .line 156
    .line 157
    .line 158
    if-eq v3, v4, :cond_c

    .line 159
    .line 160
    const v4, 0x6d646961

    .line 161
    .line 162
    .line 163
    if-eq v3, v4, :cond_c

    .line 164
    .line 165
    const v4, 0x6d696e66

    .line 166
    .line 167
    .line 168
    if-ne v3, v4, :cond_d

    .line 169
    .line 170
    :cond_c
    move v4, v9

    .line 171
    goto/16 :goto_10

    .line 172
    .line 173
    :cond_d
    const v4, 0x6d6f6f66

    .line 174
    .line 175
    .line 176
    if-eq v3, v4, :cond_1d

    .line 177
    .line 178
    const v4, 0x6d766578

    .line 179
    .line 180
    .line 181
    if-ne v3, v4, :cond_e

    .line 182
    .line 183
    goto/16 :goto_f

    .line 184
    .line 185
    :cond_e
    const v4, 0x6d646174

    .line 186
    .line 187
    .line 188
    if-ne v3, v4, :cond_f

    .line 189
    .line 190
    const/4 v10, 0x1

    .line 191
    :cond_f
    const v4, 0x7374626c

    .line 192
    .line 193
    .line 194
    if-ne v3, v4, :cond_11

    .line 195
    .line 196
    const-wide/32 v13, 0xf4240

    .line 197
    .line 198
    .line 199
    cmp-long v4, v20, v13

    .line 200
    .line 201
    if-lez v4, :cond_11

    .line 202
    .line 203
    :cond_10
    :goto_7
    const/4 v4, 0x0

    .line 204
    goto/16 :goto_11

    .line 205
    .line 206
    :cond_11
    int-to-long v13, v9

    .line 207
    add-long v13, v13, v20

    .line 208
    .line 209
    sub-long/2addr v13, v11

    .line 210
    move v4, v9

    .line 211
    int-to-long v8, v6

    .line 212
    cmp-long v8, v13, v8

    .line 213
    .line 214
    if-ltz v8, :cond_12

    .line 215
    .line 216
    goto :goto_7

    .line 217
    :cond_12
    sub-long v8, v20, v11

    .line 218
    .line 219
    long-to-int v8, v8

    .line 220
    add-int v9, v4, v8

    .line 221
    .line 222
    const v4, 0x66747970

    .line 223
    .line 224
    .line 225
    if-ne v3, v4, :cond_1c

    .line 226
    .line 227
    const/16 v15, 0x8

    .line 228
    .line 229
    if-ge v8, v15, :cond_13

    .line 230
    .line 231
    new-instance v12, Ls7;

    .line 232
    .line 233
    int-to-long v0, v8

    .line 234
    invoke-direct {v12, v0, v1, v3, v15}, Ls7;-><init>(JII)V

    .line 235
    .line 236
    .line 237
    goto/16 :goto_12

    .line 238
    .line 239
    :cond_13
    invoke-virtual {v7, v8}, Lij0;->C(I)V

    .line 240
    .line 241
    .line 242
    iget-object v3, v7, Lij0;->a:[B

    .line 243
    .line 244
    const/4 v4, 0x0

    .line 245
    invoke-virtual {v0, v3, v4, v8, v4}, Lin;->e([BIIZ)Z

    .line 246
    .line 247
    .line 248
    invoke-virtual {v7}, Lij0;->l()I

    .line 249
    .line 250
    .line 251
    move-result v3

    .line 252
    ushr-int/lit8 v4, v3, 0x8

    .line 253
    .line 254
    const/16 v8, 0x1d

    .line 255
    .line 256
    sget-object v11, Lev1;->a:[I

    .line 257
    .line 258
    const v12, 0x336770

    .line 259
    .line 260
    .line 261
    if-ne v4, v12, :cond_14

    .line 262
    .line 263
    goto :goto_9

    .line 264
    :cond_14
    const/4 v4, 0x0

    .line 265
    :goto_8
    if-ge v4, v8, :cond_16

    .line 266
    .line 267
    aget v13, v11, v4

    .line 268
    .line 269
    if-ne v13, v3, :cond_15

    .line 270
    .line 271
    :goto_9
    const/4 v10, 0x1

    .line 272
    goto :goto_a

    .line 273
    :cond_15
    add-int/lit8 v4, v4, 0x1

    .line 274
    .line 275
    goto :goto_8

    .line 276
    :cond_16
    :goto_a
    const/4 v4, 0x4

    .line 277
    invoke-virtual {v7, v4}, Lij0;->G(I)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v7}, Lij0;->a()I

    .line 281
    .line 282
    .line 283
    move-result v13

    .line 284
    div-int/2addr v13, v4

    .line 285
    if-nez v10, :cond_1b

    .line 286
    .line 287
    if-lez v13, :cond_1b

    .line 288
    .line 289
    new-array v4, v13, [I

    .line 290
    .line 291
    const/4 v14, 0x0

    .line 292
    :goto_b
    if-ge v14, v13, :cond_1a

    .line 293
    .line 294
    invoke-virtual {v7}, Lij0;->l()I

    .line 295
    .line 296
    .line 297
    move-result v15

    .line 298
    aput v15, v4, v14

    .line 299
    .line 300
    ushr-int/lit8 v8, v15, 0x8

    .line 301
    .line 302
    if-ne v8, v12, :cond_17

    .line 303
    .line 304
    goto :goto_d

    .line 305
    :cond_17
    const/4 v8, 0x0

    .line 306
    :goto_c
    const/16 v12, 0x1d

    .line 307
    .line 308
    if-ge v8, v12, :cond_19

    .line 309
    .line 310
    aget v12, v11, v8

    .line 311
    .line 312
    if-ne v12, v15, :cond_18

    .line 313
    .line 314
    :goto_d
    move-object v12, v4

    .line 315
    const/4 v10, 0x1

    .line 316
    goto :goto_e

    .line 317
    :cond_18
    add-int/lit8 v8, v8, 0x1

    .line 318
    .line 319
    goto :goto_c

    .line 320
    :cond_19
    add-int/lit8 v14, v14, 0x1

    .line 321
    .line 322
    const/16 v8, 0x1d

    .line 323
    .line 324
    const v12, 0x336770

    .line 325
    .line 326
    .line 327
    goto :goto_b

    .line 328
    :cond_1a
    move-object v12, v4

    .line 329
    goto :goto_e

    .line 330
    :cond_1b
    const/4 v12, 0x0

    .line 331
    :goto_e
    if-nez v10, :cond_a

    .line 332
    .line 333
    new-instance v0, Lp3;

    .line 334
    .line 335
    invoke-direct {v0, v3, v12}, Lp3;-><init>(I[I)V

    .line 336
    .line 337
    .line 338
    move-object v12, v0

    .line 339
    goto :goto_12

    .line 340
    :cond_1c
    if-eqz v8, :cond_a

    .line 341
    .line 342
    const/4 v4, 0x0

    .line 343
    invoke-virtual {v0, v8, v4}, Lin;->d(IZ)Z

    .line 344
    .line 345
    .line 346
    goto/16 :goto_5

    .line 347
    .line 348
    :cond_1d
    :goto_f
    const/4 v4, 0x1

    .line 349
    goto :goto_11

    .line 350
    :goto_10
    move v9, v4

    .line 351
    goto/16 :goto_5

    .line 352
    .line 353
    :goto_11
    if-nez v10, :cond_1e

    .line 354
    .line 355
    sget-object v12, Ltm2;->k:Ltm2;

    .line 356
    .line 357
    goto :goto_12

    .line 358
    :cond_1e
    const/4 v0, 0x1

    .line 359
    if-eq v0, v4, :cond_20

    .line 360
    .line 361
    if-eqz v4, :cond_1f

    .line 362
    .line 363
    sget-object v12, Lqe;->d:Lqe;

    .line 364
    .line 365
    goto :goto_12

    .line 366
    :cond_1f
    sget-object v12, Lqe;->e:Lqe;

    .line 367
    .line 368
    goto :goto_12

    .line 369
    :cond_20
    const/4 v12, 0x0

    .line 370
    :goto_12
    if-eqz v12, :cond_21

    .line 371
    .line 372
    invoke-static {v12}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    .line 373
    .line 374
    .line 375
    goto :goto_13

    .line 376
    :cond_21
    sget-object v0, Lv40;->j:Ls40;

    .line 377
    .line 378
    sget-object v0, Lzn0;->m:Lzn0;

    .line 379
    .line 380
    :goto_13
    if-nez v12, :cond_22

    .line 381
    .line 382
    const/4 v0, 0x1

    .line 383
    return v0

    .line 384
    :cond_22
    const/16 v19, 0x0

    .line 385
    .line 386
    return v19
.end method

.method public final c(Lin;)I
    .locals 45

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v2, v1, Lin;->c:J

    .line 6
    .line 7
    :goto_0
    iget v4, v0, Lyw;->q:I

    .line 8
    .line 9
    iget-object v5, v0, Lyw;->p:Ly31;

    .line 10
    .line 11
    iget-object v6, v0, Lyw;->o:Lq4;

    .line 12
    .line 13
    const/4 v8, 0x5

    .line 14
    const/4 v10, 0x1

    .line 15
    if-eqz v4, :cond_7e

    .line 16
    .line 17
    iget-object v13, v0, Lyw;->n:Ljava/util/ArrayDeque;

    .line 18
    .line 19
    iget v14, v0, Lyw;->b:I

    .line 20
    .line 21
    const-string v15, "FragmentedMp4Extractor"

    .line 22
    .line 23
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    iget-object v11, v0, Lyw;->j:Lby0;

    .line 29
    .line 30
    if-eq v4, v10, :cond_6e

    .line 31
    .line 32
    const-wide v18, 0x7fffffffffffffffL

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    const/16 v20, -0x1

    .line 38
    .line 39
    iget-object v7, v0, Lyw;->d:Landroid/util/SparseArray;

    .line 40
    .line 41
    const/16 v21, 0x8

    .line 42
    .line 43
    move/from16 v22, v10

    .line 44
    .line 45
    const/4 v10, 0x2

    .line 46
    if-eq v4, v10, :cond_69

    .line 47
    .line 48
    const-wide/16 v23, 0x0

    .line 49
    .line 50
    move/from16 v25, v10

    .line 51
    .line 52
    const/16 v27, 0x4

    .line 53
    .line 54
    iget-object v10, v0, Lyw;->i:Lij0;

    .line 55
    .line 56
    const/4 v12, 0x6

    .line 57
    if-eq v4, v8, :cond_63

    .line 58
    .line 59
    if-eq v4, v12, :cond_48

    .line 60
    .line 61
    iget-object v4, v0, Lyw;->A:Lxw;

    .line 62
    .line 63
    if-nez v4, :cond_a

    .line 64
    .line 65
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    move/from16 v29, v8

    .line 70
    .line 71
    move/from16 v30, v12

    .line 72
    .line 73
    const/4 v8, 0x0

    .line 74
    const/4 v12, 0x0

    .line 75
    :goto_1
    if-ge v12, v4, :cond_4

    .line 76
    .line 77
    invoke-virtual {v7, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v16

    .line 81
    move-object/from16 v5, v16

    .line 82
    .line 83
    check-cast v5, Lxw;

    .line 84
    .line 85
    iget-boolean v9, v5, Lxw;->n:Z

    .line 86
    .line 87
    move-wide/from16 v32, v2

    .line 88
    .line 89
    iget-object v2, v5, Lxw;->b:Lxy0;

    .line 90
    .line 91
    if-nez v9, :cond_0

    .line 92
    .line 93
    iget v3, v5, Lxw;->f:I

    .line 94
    .line 95
    move/from16 v16, v4

    .line 96
    .line 97
    iget-object v4, v5, Lxw;->d:Lcz0;

    .line 98
    .line 99
    iget v4, v4, Lcz0;->b:I

    .line 100
    .line 101
    if-eq v3, v4, :cond_3

    .line 102
    .line 103
    goto :goto_2

    .line 104
    :cond_0
    move/from16 v16, v4

    .line 105
    .line 106
    :goto_2
    if-eqz v9, :cond_1

    .line 107
    .line 108
    iget v3, v5, Lxw;->h:I

    .line 109
    .line 110
    iget v4, v2, Lxy0;->d:I

    .line 111
    .line 112
    if-ne v3, v4, :cond_1

    .line 113
    .line 114
    goto :goto_4

    .line 115
    :cond_1
    if-nez v9, :cond_2

    .line 116
    .line 117
    iget-object v2, v5, Lxw;->d:Lcz0;

    .line 118
    .line 119
    iget-object v2, v2, Lcz0;->c:[J

    .line 120
    .line 121
    iget v3, v5, Lxw;->f:I

    .line 122
    .line 123
    aget-wide v3, v2, v3

    .line 124
    .line 125
    goto :goto_3

    .line 126
    :cond_2
    iget-object v2, v2, Lxy0;->f:[J

    .line 127
    .line 128
    iget v3, v5, Lxw;->h:I

    .line 129
    .line 130
    aget-wide v3, v2, v3

    .line 131
    .line 132
    :goto_3
    cmp-long v2, v3, v18

    .line 133
    .line 134
    if-gez v2, :cond_3

    .line 135
    .line 136
    move-wide/from16 v18, v3

    .line 137
    .line 138
    move-object v8, v5

    .line 139
    :cond_3
    :goto_4
    add-int/lit8 v12, v12, 0x1

    .line 140
    .line 141
    move/from16 v4, v16

    .line 142
    .line 143
    move-wide/from16 v2, v32

    .line 144
    .line 145
    goto :goto_1

    .line 146
    :cond_4
    move-wide/from16 v32, v2

    .line 147
    .line 148
    if-nez v8, :cond_7

    .line 149
    .line 150
    iget-wide v2, v0, Lyw;->v:J

    .line 151
    .line 152
    iget-wide v4, v1, Lin;->d:J

    .line 153
    .line 154
    sub-long/2addr v2, v4

    .line 155
    long-to-int v2, v2

    .line 156
    if-ltz v2, :cond_6

    .line 157
    .line 158
    const/4 v3, 0x0

    .line 159
    invoke-virtual {v1, v2, v3}, Lin;->h(IZ)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {v0}, Lyw;->e()V

    .line 163
    .line 164
    .line 165
    :cond_5
    :goto_5
    move-wide/from16 v2, v32

    .line 166
    .line 167
    goto/16 :goto_0

    .line 168
    .line 169
    :cond_6
    const-string v0, "Offset to end of mdat was negative."

    .line 170
    .line 171
    const/4 v1, 0x0

    .line 172
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    throw v0

    .line 177
    :cond_7
    iget-boolean v2, v8, Lxw;->n:Z

    .line 178
    .line 179
    if-nez v2, :cond_8

    .line 180
    .line 181
    iget-object v2, v8, Lxw;->d:Lcz0;

    .line 182
    .line 183
    iget-object v2, v2, Lcz0;->c:[J

    .line 184
    .line 185
    iget v3, v8, Lxw;->f:I

    .line 186
    .line 187
    aget-wide v3, v2, v3

    .line 188
    .line 189
    :goto_6
    move-wide/from16 v16, v3

    .line 190
    .line 191
    goto :goto_7

    .line 192
    :cond_8
    iget-object v2, v8, Lxw;->b:Lxy0;

    .line 193
    .line 194
    iget-object v2, v2, Lxy0;->f:[J

    .line 195
    .line 196
    iget v3, v8, Lxw;->h:I

    .line 197
    .line 198
    aget-wide v3, v2, v3

    .line 199
    .line 200
    goto :goto_6

    .line 201
    :goto_7
    iget-wide v2, v1, Lin;->d:J

    .line 202
    .line 203
    sub-long v2, v16, v2

    .line 204
    .line 205
    long-to-int v2, v2

    .line 206
    if-gez v2, :cond_9

    .line 207
    .line 208
    const-string v2, "Ignoring negative offset to sample data."

    .line 209
    .line 210
    invoke-static {v15, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    const/4 v2, 0x0

    .line 214
    :cond_9
    const/4 v3, 0x0

    .line 215
    invoke-virtual {v1, v2, v3}, Lin;->h(IZ)V

    .line 216
    .line 217
    .line 218
    iput-object v8, v0, Lyw;->A:Lxw;

    .line 219
    .line 220
    move-object v4, v8

    .line 221
    goto :goto_8

    .line 222
    :cond_a
    move/from16 v29, v8

    .line 223
    .line 224
    move/from16 v30, v12

    .line 225
    .line 226
    :goto_8
    iget-object v2, v4, Lxw;->a:Lbz0;

    .line 227
    .line 228
    iget-object v3, v4, Lxw;->b:Lxy0;

    .line 229
    .line 230
    iget v5, v0, Lyw;->q:I

    .line 231
    .line 232
    const-string v7, "video/avc"

    .line 233
    .line 234
    const-string v8, "video/hevc"

    .line 235
    .line 236
    const/4 v9, 0x7

    .line 237
    const/4 v12, 0x3

    .line 238
    if-ne v5, v12, :cond_15

    .line 239
    .line 240
    iget-boolean v5, v4, Lxw;->n:Z

    .line 241
    .line 242
    if-nez v5, :cond_b

    .line 243
    .line 244
    iget-object v5, v4, Lxw;->d:Lcz0;

    .line 245
    .line 246
    iget-object v5, v5, Lcz0;->d:[I

    .line 247
    .line 248
    iget v12, v4, Lxw;->f:I

    .line 249
    .line 250
    aget v5, v5, v12

    .line 251
    .line 252
    goto :goto_9

    .line 253
    :cond_b
    iget-object v5, v3, Lxy0;->h:[I

    .line 254
    .line 255
    iget v12, v4, Lxw;->f:I

    .line 256
    .line 257
    aget v5, v5, v12

    .line 258
    .line 259
    :goto_9
    iput v5, v0, Lyw;->B:I

    .line 260
    .line 261
    iget-object v5, v4, Lxw;->d:Lcz0;

    .line 262
    .line 263
    iget-object v5, v5, Lcz0;->a:Lvy0;

    .line 264
    .line 265
    iget-object v5, v5, Lvy0;->g:Llw;

    .line 266
    .line 267
    iget-object v12, v5, Llw;->o:Ljava/lang/String;

    .line 268
    .line 269
    invoke-static {v12, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v12

    .line 273
    const/16 v15, 0x40

    .line 274
    .line 275
    if-eqz v12, :cond_d

    .line 276
    .line 277
    and-int/lit8 v5, v14, 0x40

    .line 278
    .line 279
    if-eqz v5, :cond_c

    .line 280
    .line 281
    :goto_a
    move/from16 v5, v22

    .line 282
    .line 283
    goto :goto_b

    .line 284
    :cond_c
    const/4 v5, 0x0

    .line 285
    goto :goto_b

    .line 286
    :cond_d
    iget-object v5, v5, Llw;->o:Ljava/lang/String;

    .line 287
    .line 288
    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-result v5

    .line 292
    if-eqz v5, :cond_c

    .line 293
    .line 294
    and-int/lit16 v5, v14, 0x80

    .line 295
    .line 296
    if-eqz v5, :cond_c

    .line 297
    .line 298
    goto :goto_a

    .line 299
    :goto_b
    xor-int/lit8 v5, v5, 0x1

    .line 300
    .line 301
    iput-boolean v5, v0, Lyw;->E:Z

    .line 302
    .line 303
    iget v5, v4, Lxw;->f:I

    .line 304
    .line 305
    iget v12, v4, Lxw;->i:I

    .line 306
    .line 307
    if-ge v5, v12, :cond_12

    .line 308
    .line 309
    iget v2, v0, Lyw;->B:I

    .line 310
    .line 311
    const/4 v5, 0x0

    .line 312
    invoke-virtual {v1, v2, v5}, Lin;->h(IZ)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v4}, Lxw;->b()Lwy0;

    .line 316
    .line 317
    .line 318
    move-result-object v1

    .line 319
    if-nez v1, :cond_e

    .line 320
    .line 321
    goto :goto_c

    .line 322
    :cond_e
    iget-object v2, v3, Lxy0;->n:Lij0;

    .line 323
    .line 324
    iget v1, v1, Lwy0;->d:I

    .line 325
    .line 326
    if-eqz v1, :cond_f

    .line 327
    .line 328
    invoke-virtual {v2, v1}, Lij0;->G(I)V

    .line 329
    .line 330
    .line 331
    :cond_f
    iget v1, v4, Lxw;->f:I

    .line 332
    .line 333
    iget-boolean v5, v3, Lxy0;->k:Z

    .line 334
    .line 335
    if-eqz v5, :cond_10

    .line 336
    .line 337
    iget-object v3, v3, Lxy0;->l:[Z

    .line 338
    .line 339
    aget-boolean v1, v3, v1

    .line 340
    .line 341
    if-eqz v1, :cond_10

    .line 342
    .line 343
    invoke-virtual {v2}, Lij0;->A()I

    .line 344
    .line 345
    .line 346
    move-result v1

    .line 347
    mul-int/lit8 v1, v1, 0x6

    .line 348
    .line 349
    invoke-virtual {v2, v1}, Lij0;->G(I)V

    .line 350
    .line 351
    .line 352
    :cond_10
    :goto_c
    invoke-virtual {v4}, Lxw;->c()Z

    .line 353
    .line 354
    .line 355
    move-result v1

    .line 356
    if-nez v1, :cond_11

    .line 357
    .line 358
    const/4 v1, 0x0

    .line 359
    iput-object v1, v0, Lyw;->A:Lxw;

    .line 360
    .line 361
    :cond_11
    const/4 v12, 0x3

    .line 362
    iput v12, v0, Lyw;->q:I

    .line 363
    .line 364
    const/4 v5, 0x0

    .line 365
    return v5

    .line 366
    :cond_12
    const/4 v5, 0x0

    .line 367
    iget-object v12, v4, Lxw;->d:Lcz0;

    .line 368
    .line 369
    iget-object v12, v12, Lcz0;->a:Lvy0;

    .line 370
    .line 371
    iget v12, v12, Lvy0;->h:I

    .line 372
    .line 373
    move/from16 v14, v22

    .line 374
    .line 375
    if-ne v12, v14, :cond_13

    .line 376
    .line 377
    iget v12, v0, Lyw;->B:I

    .line 378
    .line 379
    add-int/lit8 v12, v12, -0x8

    .line 380
    .line 381
    iput v12, v0, Lyw;->B:I

    .line 382
    .line 383
    move/from16 v12, v21

    .line 384
    .line 385
    invoke-virtual {v1, v12, v5}, Lin;->h(IZ)V

    .line 386
    .line 387
    .line 388
    :cond_13
    iget-object v5, v4, Lxw;->d:Lcz0;

    .line 389
    .line 390
    iget-object v5, v5, Lcz0;->a:Lvy0;

    .line 391
    .line 392
    iget-object v5, v5, Lvy0;->g:Llw;

    .line 393
    .line 394
    iget-object v5, v5, Llw;->o:Ljava/lang/String;

    .line 395
    .line 396
    const-string v12, "audio/ac4"

    .line 397
    .line 398
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 399
    .line 400
    .line 401
    move-result v5

    .line 402
    iget v12, v0, Lyw;->B:I

    .line 403
    .line 404
    if-eqz v5, :cond_14

    .line 405
    .line 406
    invoke-virtual {v4, v12, v9}, Lxw;->d(II)I

    .line 407
    .line 408
    .line 409
    move-result v5

    .line 410
    iput v5, v0, Lyw;->C:I

    .line 411
    .line 412
    iget v5, v0, Lyw;->B:I

    .line 413
    .line 414
    invoke-virtual {v10, v9}, Lij0;->C(I)V

    .line 415
    .line 416
    .line 417
    iget-object v12, v10, Lij0;->a:[B

    .line 418
    .line 419
    const/16 v14, -0x54

    .line 420
    .line 421
    const/16 v31, 0x0

    .line 422
    .line 423
    aput-byte v14, v12, v31

    .line 424
    .line 425
    const/16 v22, 0x1

    .line 426
    .line 427
    aput-byte v15, v12, v22

    .line 428
    .line 429
    aput-byte v20, v12, v25

    .line 430
    .line 431
    const/16 v28, 0x3

    .line 432
    .line 433
    aput-byte v20, v12, v28

    .line 434
    .line 435
    shr-int/lit8 v14, v5, 0x10

    .line 436
    .line 437
    and-int/lit16 v14, v14, 0xff

    .line 438
    .line 439
    int-to-byte v14, v14

    .line 440
    aput-byte v14, v12, v27

    .line 441
    .line 442
    shr-int/lit8 v14, v5, 0x8

    .line 443
    .line 444
    and-int/lit16 v14, v14, 0xff

    .line 445
    .line 446
    int-to-byte v14, v14

    .line 447
    aput-byte v14, v12, v29

    .line 448
    .line 449
    and-int/lit16 v5, v5, 0xff

    .line 450
    .line 451
    int-to-byte v5, v5

    .line 452
    aput-byte v5, v12, v30

    .line 453
    .line 454
    const/4 v5, 0x0

    .line 455
    invoke-interface {v2, v10, v9, v5}, Lbz0;->b(Lij0;II)V

    .line 456
    .line 457
    .line 458
    iget v10, v0, Lyw;->C:I

    .line 459
    .line 460
    add-int/2addr v10, v9

    .line 461
    iput v10, v0, Lyw;->C:I

    .line 462
    .line 463
    goto :goto_d

    .line 464
    :cond_14
    const/4 v5, 0x0

    .line 465
    invoke-virtual {v4, v12, v5}, Lxw;->d(II)I

    .line 466
    .line 467
    .line 468
    move-result v10

    .line 469
    iput v10, v0, Lyw;->C:I

    .line 470
    .line 471
    :goto_d
    iget v10, v0, Lyw;->B:I

    .line 472
    .line 473
    iget v12, v0, Lyw;->C:I

    .line 474
    .line 475
    add-int/2addr v10, v12

    .line 476
    iput v10, v0, Lyw;->B:I

    .line 477
    .line 478
    move/from16 v10, v27

    .line 479
    .line 480
    iput v10, v0, Lyw;->q:I

    .line 481
    .line 482
    iput v5, v0, Lyw;->D:I

    .line 483
    .line 484
    :cond_15
    iget-object v5, v4, Lxw;->d:Lcz0;

    .line 485
    .line 486
    iget-object v10, v5, Lcz0;->a:Lvy0;

    .line 487
    .line 488
    iget-boolean v12, v4, Lxw;->n:Z

    .line 489
    .line 490
    if-nez v12, :cond_16

    .line 491
    .line 492
    iget-object v3, v5, Lcz0;->e:[J

    .line 493
    .line 494
    iget v5, v4, Lxw;->f:I

    .line 495
    .line 496
    aget-wide v14, v3, v5

    .line 497
    .line 498
    goto :goto_e

    .line 499
    :cond_16
    iget v5, v4, Lxw;->f:I

    .line 500
    .line 501
    iget-object v3, v3, Lxy0;->i:[J

    .line 502
    .line 503
    aget-wide v14, v3, v5

    .line 504
    .line 505
    :goto_e
    if-eqz v11, :cond_17

    .line 506
    .line 507
    invoke-virtual {v11, v14, v15}, Lby0;->a(J)J

    .line 508
    .line 509
    .line 510
    move-result-wide v14

    .line 511
    :cond_17
    iget v3, v10, Lvy0;->k:I

    .line 512
    .line 513
    iget-object v5, v10, Lvy0;->g:Llw;

    .line 514
    .line 515
    if-eqz v3, :cond_32

    .line 516
    .line 517
    iget-object v9, v0, Lyw;->f:Lij0;

    .line 518
    .line 519
    iget-object v10, v9, Lij0;->a:[B

    .line 520
    .line 521
    const/16 v31, 0x0

    .line 522
    .line 523
    aput-byte v31, v10, v31

    .line 524
    .line 525
    const/16 v22, 0x1

    .line 526
    .line 527
    aput-byte v31, v10, v22

    .line 528
    .line 529
    aput-byte v31, v10, v25

    .line 530
    .line 531
    rsub-int/lit8 v12, v3, 0x4

    .line 532
    .line 533
    move/from16 v16, v3

    .line 534
    .line 535
    :goto_f
    iget v3, v0, Lyw;->C:I

    .line 536
    .line 537
    move-object/from16 v39, v13

    .line 538
    .line 539
    iget v13, v0, Lyw;->B:I

    .line 540
    .line 541
    if-ge v3, v13, :cond_31

    .line 542
    .line 543
    iget v3, v0, Lyw;->D:I

    .line 544
    .line 545
    if-nez v3, :cond_2c

    .line 546
    .line 547
    iget-object v3, v0, Lyw;->I:[Lbz0;

    .line 548
    .line 549
    array-length v3, v3

    .line 550
    const-string v13, "video/vvc"

    .line 551
    .line 552
    if-gtz v3, :cond_19

    .line 553
    .line 554
    iget-boolean v3, v0, Lyw;->E:Z

    .line 555
    .line 556
    if-nez v3, :cond_18

    .line 557
    .line 558
    goto :goto_10

    .line 559
    :cond_18
    move-object/from16 v40, v11

    .line 560
    .line 561
    goto :goto_13

    .line 562
    :cond_19
    :goto_10
    invoke-static {v5}, Luu1;->c(Llw;)Ljava/lang/String;

    .line 563
    .line 564
    .line 565
    move-result-object v3

    .line 566
    invoke-static {v3, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 567
    .line 568
    .line 569
    move-result v17

    .line 570
    if-eqz v17, :cond_1a

    .line 571
    .line 572
    const/16 v17, 0x1

    .line 573
    .line 574
    goto :goto_12

    .line 575
    :cond_1a
    invoke-static {v3, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 576
    .line 577
    .line 578
    move-result v17

    .line 579
    if-nez v17, :cond_1c

    .line 580
    .line 581
    invoke-static {v3, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 582
    .line 583
    .line 584
    move-result v3

    .line 585
    if-eqz v3, :cond_1b

    .line 586
    .line 587
    goto :goto_11

    .line 588
    :cond_1b
    const/16 v17, 0x0

    .line 589
    .line 590
    goto :goto_12

    .line 591
    :cond_1c
    :goto_11
    move/from16 v17, v25

    .line 592
    .line 593
    :goto_12
    add-int v3, v16, v17

    .line 594
    .line 595
    move-object/from16 v40, v11

    .line 596
    .line 597
    iget v11, v0, Lyw;->B:I

    .line 598
    .line 599
    move/from16 v18, v11

    .line 600
    .line 601
    iget v11, v0, Lyw;->C:I

    .line 602
    .line 603
    sub-int v11, v18, v11

    .line 604
    .line 605
    if-gt v3, v11, :cond_1d

    .line 606
    .line 607
    move/from16 v3, v17

    .line 608
    .line 609
    goto :goto_14

    .line 610
    :cond_1d
    :goto_13
    const/4 v3, 0x0

    .line 611
    :goto_14
    add-int v11, v16, v3

    .line 612
    .line 613
    move-object/from16 v17, v4

    .line 614
    .line 615
    const/4 v4, 0x0

    .line 616
    invoke-virtual {v1, v10, v12, v11, v4}, Lin;->g([BIIZ)Z

    .line 617
    .line 618
    .line 619
    invoke-virtual {v9, v4}, Lij0;->F(I)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {v9}, Lij0;->l()I

    .line 623
    .line 624
    .line 625
    move-result v11

    .line 626
    if-ltz v11, :cond_2b

    .line 627
    .line 628
    sub-int/2addr v11, v3

    .line 629
    iput v11, v0, Lyw;->D:I

    .line 630
    .line 631
    iget-object v11, v0, Lyw;->e:Lij0;

    .line 632
    .line 633
    invoke-virtual {v11, v4}, Lij0;->F(I)V

    .line 634
    .line 635
    .line 636
    move/from16 v18, v12

    .line 637
    .line 638
    const/4 v12, 0x4

    .line 639
    invoke-interface {v2, v11, v12, v4}, Lbz0;->b(Lij0;II)V

    .line 640
    .line 641
    .line 642
    iget v4, v0, Lyw;->C:I

    .line 643
    .line 644
    add-int/2addr v4, v12

    .line 645
    iput v4, v0, Lyw;->C:I

    .line 646
    .line 647
    iget v4, v0, Lyw;->B:I

    .line 648
    .line 649
    add-int v4, v4, v18

    .line 650
    .line 651
    iput v4, v0, Lyw;->B:I

    .line 652
    .line 653
    iget-object v4, v0, Lyw;->I:[Lbz0;

    .line 654
    .line 655
    array-length v4, v4

    .line 656
    if-lez v4, :cond_22

    .line 657
    .line 658
    if-lez v3, :cond_22

    .line 659
    .line 660
    invoke-static {v5}, Luu1;->c(Llw;)Ljava/lang/String;

    .line 661
    .line 662
    .line 663
    move-result-object v4

    .line 664
    if-nez v4, :cond_1e

    .line 665
    .line 666
    goto :goto_18

    .line 667
    :cond_1e
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    .line 668
    .line 669
    .line 670
    move-result v11

    .line 671
    sparse-switch v11, :sswitch_data_0

    .line 672
    .line 673
    .line 674
    :goto_15
    move/from16 v4, v20

    .line 675
    .line 676
    goto :goto_16

    .line 677
    :sswitch_0
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 678
    .line 679
    .line 680
    move-result v4

    .line 681
    if-nez v4, :cond_1f

    .line 682
    .line 683
    goto :goto_15

    .line 684
    :cond_1f
    move/from16 v4, v25

    .line 685
    .line 686
    goto :goto_16

    .line 687
    :sswitch_1
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 688
    .line 689
    .line 690
    move-result v4

    .line 691
    if-nez v4, :cond_20

    .line 692
    .line 693
    goto :goto_15

    .line 694
    :cond_20
    const/4 v4, 0x1

    .line 695
    goto :goto_16

    .line 696
    :sswitch_2
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 697
    .line 698
    .line 699
    move-result v4

    .line 700
    if-nez v4, :cond_21

    .line 701
    .line 702
    goto :goto_15

    .line 703
    :cond_21
    const/4 v4, 0x0

    .line 704
    :goto_16
    packed-switch v4, :pswitch_data_0

    .line 705
    .line 706
    .line 707
    goto :goto_18

    .line 708
    :pswitch_0
    aget-byte v4, v10, v29

    .line 709
    .line 710
    and-int/lit16 v4, v4, 0xf8

    .line 711
    .line 712
    const/16 v28, 0x3

    .line 713
    .line 714
    shr-int/lit8 v4, v4, 0x3

    .line 715
    .line 716
    const/16 v11, 0x17

    .line 717
    .line 718
    if-ne v4, v11, :cond_22

    .line 719
    .line 720
    goto :goto_17

    .line 721
    :pswitch_1
    const/16 v27, 0x4

    .line 722
    .line 723
    aget-byte v4, v10, v27

    .line 724
    .line 725
    and-int/lit8 v4, v4, 0x1f

    .line 726
    .line 727
    move/from16 v11, v30

    .line 728
    .line 729
    if-ne v4, v11, :cond_22

    .line 730
    .line 731
    goto :goto_17

    .line 732
    :pswitch_2
    const/16 v27, 0x4

    .line 733
    .line 734
    aget-byte v4, v10, v27

    .line 735
    .line 736
    and-int/lit8 v4, v4, 0x7e

    .line 737
    .line 738
    const/16 v22, 0x1

    .line 739
    .line 740
    shr-int/lit8 v4, v4, 0x1

    .line 741
    .line 742
    const/16 v11, 0x27

    .line 743
    .line 744
    if-ne v4, v11, :cond_22

    .line 745
    .line 746
    :goto_17
    const/4 v4, 0x1

    .line 747
    goto :goto_19

    .line 748
    :cond_22
    :goto_18
    const/4 v4, 0x0

    .line 749
    :goto_19
    iput-boolean v4, v0, Lyw;->F:Z

    .line 750
    .line 751
    const/4 v4, 0x0

    .line 752
    invoke-interface {v2, v9, v3, v4}, Lbz0;->b(Lij0;II)V

    .line 753
    .line 754
    .line 755
    iget v4, v0, Lyw;->C:I

    .line 756
    .line 757
    add-int/2addr v4, v3

    .line 758
    iput v4, v0, Lyw;->C:I

    .line 759
    .line 760
    if-lez v3, :cond_2a

    .line 761
    .line 762
    iget-boolean v4, v0, Lyw;->E:Z

    .line 763
    .line 764
    if-nez v4, :cond_2a

    .line 765
    .line 766
    iget-object v4, v5, Llw;->o:Ljava/lang/String;

    .line 767
    .line 768
    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 769
    .line 770
    .line 771
    move-result v4

    .line 772
    const/16 v11, 0xe

    .line 773
    .line 774
    if-eqz v4, :cond_27

    .line 775
    .line 776
    const/16 v27, 0x4

    .line 777
    .line 778
    aget-byte v3, v10, v27

    .line 779
    .line 780
    and-int/lit8 v4, v3, 0x60

    .line 781
    .line 782
    shr-int/lit8 v4, v4, 0x5

    .line 783
    .line 784
    if-eqz v4, :cond_23

    .line 785
    .line 786
    goto :goto_1b

    .line 787
    :cond_23
    and-int/lit8 v3, v3, 0x1f

    .line 788
    .line 789
    const/4 v4, 0x1

    .line 790
    if-ne v3, v4, :cond_24

    .line 791
    .line 792
    goto :goto_1a

    .line 793
    :cond_24
    const/16 v4, 0x9

    .line 794
    .line 795
    if-ne v3, v4, :cond_25

    .line 796
    .line 797
    goto :goto_1a

    .line 798
    :cond_25
    if-ne v3, v11, :cond_26

    .line 799
    .line 800
    :goto_1a
    goto :goto_1c

    .line 801
    :cond_26
    :goto_1b
    const/4 v11, 0x1

    .line 802
    goto :goto_1d

    .line 803
    :cond_27
    iget-object v4, v5, Llw;->o:Ljava/lang/String;

    .line 804
    .line 805
    invoke-static {v4, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 806
    .line 807
    .line 808
    move-result v4

    .line 809
    if-eqz v4, :cond_26

    .line 810
    .line 811
    new-instance v4, Lmb;

    .line 812
    .line 813
    const/4 v12, 0x4

    .line 814
    add-int/2addr v3, v12

    .line 815
    invoke-direct {v4, v10, v12, v3}, Lmb;-><init>([BII)V

    .line 816
    .line 817
    .line 818
    invoke-static {v4}, Luu1;->d(Lmb;)Li1;

    .line 819
    .line 820
    .line 821
    move-result-object v3

    .line 822
    iget v4, v3, Li1;->a:I

    .line 823
    .line 824
    const/16 v12, 0x23

    .line 825
    .line 826
    if-ne v4, v12, :cond_28

    .line 827
    .line 828
    :goto_1c
    const/4 v11, 0x1

    .line 829
    goto :goto_1e

    .line 830
    :cond_28
    if-gt v4, v11, :cond_26

    .line 831
    .line 832
    rem-int/lit8 v4, v4, 0x2

    .line 833
    .line 834
    if-nez v4, :cond_26

    .line 835
    .line 836
    iget v3, v3, Li1;->c:I

    .line 837
    .line 838
    iget v4, v5, Llw;->H:I

    .line 839
    .line 840
    const/4 v11, 0x1

    .line 841
    sub-int/2addr v4, v11

    .line 842
    if-ne v3, v4, :cond_29

    .line 843
    .line 844
    goto :goto_1e

    .line 845
    :cond_29
    :goto_1d
    iput-boolean v11, v0, Lyw;->E:Z

    .line 846
    .line 847
    :cond_2a
    :goto_1e
    move-object/from16 v4, v17

    .line 848
    .line 849
    move/from16 v12, v18

    .line 850
    .line 851
    move-object/from16 v13, v39

    .line 852
    .line 853
    move-object/from16 v11, v40

    .line 854
    .line 855
    :goto_1f
    const/16 v30, 0x6

    .line 856
    .line 857
    goto/16 :goto_f

    .line 858
    .line 859
    :cond_2b
    const-string v0, "Invalid NAL length"

    .line 860
    .line 861
    const/4 v1, 0x0

    .line 862
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 863
    .line 864
    .line 865
    move-result-object v0

    .line 866
    throw v0

    .line 867
    :cond_2c
    move-object/from16 v17, v4

    .line 868
    .line 869
    move-object/from16 v40, v11

    .line 870
    .line 871
    move/from16 v18, v12

    .line 872
    .line 873
    iget-boolean v4, v0, Lyw;->F:Z

    .line 874
    .line 875
    if-eqz v4, :cond_30

    .line 876
    .line 877
    iget-object v4, v0, Lyw;->g:Lij0;

    .line 878
    .line 879
    invoke-virtual {v4, v3}, Lij0;->C(I)V

    .line 880
    .line 881
    .line 882
    iget-object v3, v4, Lij0;->a:[B

    .line 883
    .line 884
    iget v11, v0, Lyw;->D:I

    .line 885
    .line 886
    const/4 v12, 0x0

    .line 887
    invoke-virtual {v1, v3, v12, v11, v12}, Lin;->g([BIIZ)Z

    .line 888
    .line 889
    .line 890
    iget v3, v0, Lyw;->D:I

    .line 891
    .line 892
    invoke-interface {v2, v4, v3, v12}, Lbz0;->b(Lij0;II)V

    .line 893
    .line 894
    .line 895
    iget v3, v0, Lyw;->D:I

    .line 896
    .line 897
    iget-object v11, v4, Lij0;->a:[B

    .line 898
    .line 899
    iget v13, v4, Lij0;->c:I

    .line 900
    .line 901
    invoke-static {v13, v11}, Luu1;->k(I[B)I

    .line 902
    .line 903
    .line 904
    move-result v11

    .line 905
    invoke-virtual {v4, v12}, Lij0;->F(I)V

    .line 906
    .line 907
    .line 908
    invoke-virtual {v4, v11}, Lij0;->E(I)V

    .line 909
    .line 910
    .line 911
    iget v11, v5, Llw;->q:I

    .line 912
    .line 913
    move/from16 v13, v20

    .line 914
    .line 915
    if-ne v11, v13, :cond_2d

    .line 916
    .line 917
    iget v11, v6, Lq4;->a:I

    .line 918
    .line 919
    if-eqz v11, :cond_2e

    .line 920
    .line 921
    invoke-virtual {v6, v12}, Lq4;->k(I)V

    .line 922
    .line 923
    .line 924
    goto :goto_20

    .line 925
    :cond_2d
    iget v12, v6, Lq4;->a:I

    .line 926
    .line 927
    if-eq v12, v11, :cond_2e

    .line 928
    .line 929
    invoke-virtual {v6, v11}, Lq4;->k(I)V

    .line 930
    .line 931
    .line 932
    :cond_2e
    :goto_20
    invoke-virtual {v6, v14, v15, v4}, Lq4;->a(JLij0;)V

    .line 933
    .line 934
    .line 935
    invoke-virtual/range {v17 .. v17}, Lxw;->a()I

    .line 936
    .line 937
    .line 938
    move-result v4

    .line 939
    const/16 v27, 0x4

    .line 940
    .line 941
    and-int/lit8 v4, v4, 0x4

    .line 942
    .line 943
    if-eqz v4, :cond_2f

    .line 944
    .line 945
    const/4 v4, 0x0

    .line 946
    invoke-virtual {v6, v4}, Lq4;->c(I)V

    .line 947
    .line 948
    .line 949
    goto :goto_21

    .line 950
    :cond_2f
    const/4 v4, 0x0

    .line 951
    goto :goto_21

    .line 952
    :cond_30
    const/4 v4, 0x0

    .line 953
    invoke-interface {v2, v1, v3, v4}, Lbz0;->c(Lin;IZ)I

    .line 954
    .line 955
    .line 956
    move-result v3

    .line 957
    :goto_21
    iget v4, v0, Lyw;->C:I

    .line 958
    .line 959
    add-int/2addr v4, v3

    .line 960
    iput v4, v0, Lyw;->C:I

    .line 961
    .line 962
    iget v4, v0, Lyw;->D:I

    .line 963
    .line 964
    sub-int/2addr v4, v3

    .line 965
    iput v4, v0, Lyw;->D:I

    .line 966
    .line 967
    move-object/from16 v4, v17

    .line 968
    .line 969
    move/from16 v12, v18

    .line 970
    .line 971
    move-object/from16 v13, v39

    .line 972
    .line 973
    move-object/from16 v11, v40

    .line 974
    .line 975
    const/16 v20, -0x1

    .line 976
    .line 977
    goto :goto_1f

    .line 978
    :cond_31
    move-object/from16 v40, v11

    .line 979
    .line 980
    goto/16 :goto_25

    .line 981
    .line 982
    :cond_32
    move-object/from16 v40, v11

    .line 983
    .line 984
    move-object/from16 v39, v13

    .line 985
    .line 986
    iget-object v3, v4, Lxw;->l:Llw;

    .line 987
    .line 988
    if-eqz v3, :cond_3f

    .line 989
    .line 990
    iget-object v5, v5, Llw;->o:Ljava/lang/String;

    .line 991
    .line 992
    const-string v6, "audio/vnd.dts"

    .line 993
    .line 994
    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 995
    .line 996
    .line 997
    move-result v6

    .line 998
    const-string v7, "audio/vnd.dts.hd"

    .line 999
    .line 1000
    if-nez v6, :cond_33

    .line 1001
    .line 1002
    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1003
    .line 1004
    .line 1005
    move-result v5

    .line 1006
    if-eqz v5, :cond_3f

    .line 1007
    .line 1008
    :cond_33
    iget v5, v0, Lyw;->B:I

    .line 1009
    .line 1010
    iget-object v6, v4, Lxw;->m:Llw;

    .line 1011
    .line 1012
    new-instance v8, Lij0;

    .line 1013
    .line 1014
    invoke-direct {v8, v5}, Lij0;-><init>(I)V

    .line 1015
    .line 1016
    .line 1017
    iget-object v10, v8, Lij0;->a:[B

    .line 1018
    .line 1019
    const/4 v11, 0x1

    .line 1020
    const/4 v12, 0x0

    .line 1021
    invoke-virtual {v1, v10, v12, v5, v11}, Lin;->e([BIIZ)Z

    .line 1022
    .line 1023
    .line 1024
    move-result v5

    .line 1025
    if-nez v5, :cond_34

    .line 1026
    .line 1027
    goto/16 :goto_23

    .line 1028
    .line 1029
    :cond_34
    iput v12, v1, Lin;->f:I

    .line 1030
    .line 1031
    invoke-virtual {v8}, Lij0;->h()I

    .line 1032
    .line 1033
    .line 1034
    move-result v5

    .line 1035
    invoke-static {v5}, Lcn1;->b(I)I

    .line 1036
    .line 1037
    .line 1038
    move-result v10

    .line 1039
    if-ne v10, v11, :cond_37

    .line 1040
    .line 1041
    invoke-virtual {v8}, Lij0;->a()I

    .line 1042
    .line 1043
    .line 1044
    move-result v5

    .line 1045
    const/16 v10, 0xa

    .line 1046
    .line 1047
    if-ge v5, v10, :cond_35

    .line 1048
    .line 1049
    goto/16 :goto_23

    .line 1050
    .line 1051
    :cond_35
    new-array v5, v10, [B

    .line 1052
    .line 1053
    invoke-virtual {v8, v5, v12, v10}, Lij0;->j([BII)V

    .line 1054
    .line 1055
    .line 1056
    invoke-static {v5}, Lcn1;->a([B)I

    .line 1057
    .line 1058
    .line 1059
    move-result v5

    .line 1060
    if-lez v5, :cond_3e

    .line 1061
    .line 1062
    iget v10, v8, Lij0;->c:I

    .line 1063
    .line 1064
    add-int/lit8 v11, v5, 0x4

    .line 1065
    .line 1066
    if-ge v10, v11, :cond_36

    .line 1067
    .line 1068
    goto/16 :goto_23

    .line 1069
    .line 1070
    :cond_36
    invoke-virtual {v8, v5}, Lij0;->F(I)V

    .line 1071
    .line 1072
    .line 1073
    invoke-virtual {v8}, Lij0;->h()I

    .line 1074
    .line 1075
    .line 1076
    move-result v5

    .line 1077
    :cond_37
    invoke-static {v5}, Lcn1;->b(I)I

    .line 1078
    .line 1079
    .line 1080
    move-result v5

    .line 1081
    move/from16 v10, v25

    .line 1082
    .line 1083
    if-eq v5, v10, :cond_38

    .line 1084
    .line 1085
    goto :goto_23

    .line 1086
    :cond_38
    invoke-virtual {v8}, Lij0;->a()I

    .line 1087
    .line 1088
    .line 1089
    move-result v5

    .line 1090
    if-ge v5, v9, :cond_39

    .line 1091
    .line 1092
    goto :goto_23

    .line 1093
    :cond_39
    iget v5, v8, Lij0;->b:I

    .line 1094
    .line 1095
    new-array v10, v9, [B

    .line 1096
    .line 1097
    const/4 v12, 0x0

    .line 1098
    invoke-virtual {v8, v10, v12, v9}, Lij0;->j([BII)V

    .line 1099
    .line 1100
    .line 1101
    invoke-virtual {v8, v5}, Lij0;->F(I)V

    .line 1102
    .line 1103
    .line 1104
    invoke-static {v10}, Lcn1;->c([B)Lag;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v5

    .line 1108
    const/16 v9, 0x2a

    .line 1109
    .line 1110
    invoke-virtual {v5, v9}, Lag;->o(I)V

    .line 1111
    .line 1112
    .line 1113
    invoke-virtual {v5}, Lag;->f()Z

    .line 1114
    .line 1115
    .line 1116
    move-result v9

    .line 1117
    if-eqz v9, :cond_3a

    .line 1118
    .line 1119
    const/16 v12, 0xc

    .line 1120
    .line 1121
    goto :goto_22

    .line 1122
    :cond_3a
    const/16 v12, 0x8

    .line 1123
    .line 1124
    :goto_22
    invoke-virtual {v5, v12}, Lag;->g(I)I

    .line 1125
    .line 1126
    .line 1127
    move-result v5

    .line 1128
    const/16 v22, 0x1

    .line 1129
    .line 1130
    add-int/lit8 v5, v5, 0x1

    .line 1131
    .line 1132
    if-lez v5, :cond_3e

    .line 1133
    .line 1134
    invoke-virtual {v8}, Lij0;->a()I

    .line 1135
    .line 1136
    .line 1137
    move-result v9

    .line 1138
    if-ge v9, v5, :cond_3b

    .line 1139
    .line 1140
    goto :goto_23

    .line 1141
    :cond_3b
    new-array v9, v5, [B

    .line 1142
    .line 1143
    const/4 v12, 0x0

    .line 1144
    invoke-virtual {v8, v9, v12, v5}, Lij0;->j([BII)V

    .line 1145
    .line 1146
    .line 1147
    invoke-static {v9}, Lcn1;->e([B)Ltq;

    .line 1148
    .line 1149
    .line 1150
    move-result-object v5

    .line 1151
    iget-object v5, v5, Ltq;->a:Ljava/lang/String;

    .line 1152
    .line 1153
    if-eqz v5, :cond_3c

    .line 1154
    .line 1155
    move-object v7, v5

    .line 1156
    :cond_3c
    iget-object v5, v6, Llw;->o:Ljava/lang/String;

    .line 1157
    .line 1158
    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1159
    .line 1160
    .line 1161
    move-result v5

    .line 1162
    if-eqz v5, :cond_3d

    .line 1163
    .line 1164
    goto :goto_23

    .line 1165
    :cond_3d
    invoke-virtual {v6}, Llw;->a()Lkw;

    .line 1166
    .line 1167
    .line 1168
    move-result-object v5

    .line 1169
    invoke-static {v7}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 1170
    .line 1171
    .line 1172
    move-result-object v6

    .line 1173
    iput-object v6, v5, Lkw;->n:Ljava/lang/String;

    .line 1174
    .line 1175
    new-instance v6, Llw;

    .line 1176
    .line 1177
    invoke-direct {v6, v5}, Llw;-><init>(Lkw;)V

    .line 1178
    .line 1179
    .line 1180
    :cond_3e
    :goto_23
    iput-object v6, v4, Lxw;->m:Llw;

    .line 1181
    .line 1182
    invoke-virtual {v6}, Llw;->a()Lkw;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v5

    .line 1186
    iget-object v3, v3, Llw;->s:Lgq;

    .line 1187
    .line 1188
    iput-object v3, v5, Lkw;->r:Lgq;

    .line 1189
    .line 1190
    new-instance v3, Llw;

    .line 1191
    .line 1192
    invoke-direct {v3, v5}, Llw;-><init>(Lkw;)V

    .line 1193
    .line 1194
    .line 1195
    invoke-interface {v2, v3}, Lbz0;->d(Llw;)V

    .line 1196
    .line 1197
    .line 1198
    const/4 v3, 0x0

    .line 1199
    iput-object v3, v4, Lxw;->l:Llw;

    .line 1200
    .line 1201
    :cond_3f
    :goto_24
    iget v3, v0, Lyw;->C:I

    .line 1202
    .line 1203
    iget v5, v0, Lyw;->B:I

    .line 1204
    .line 1205
    if-ge v3, v5, :cond_40

    .line 1206
    .line 1207
    sub-int/2addr v5, v3

    .line 1208
    const/4 v12, 0x0

    .line 1209
    invoke-interface {v2, v1, v5, v12}, Lbz0;->c(Lin;IZ)I

    .line 1210
    .line 1211
    .line 1212
    move-result v3

    .line 1213
    iget v5, v0, Lyw;->C:I

    .line 1214
    .line 1215
    add-int/2addr v5, v3

    .line 1216
    iput v5, v0, Lyw;->C:I

    .line 1217
    .line 1218
    goto :goto_24

    .line 1219
    :cond_40
    :goto_25
    invoke-virtual {v4}, Lxw;->a()I

    .line 1220
    .line 1221
    .line 1222
    move-result v1

    .line 1223
    iget-boolean v3, v0, Lyw;->E:Z

    .line 1224
    .line 1225
    if-nez v3, :cond_41

    .line 1226
    .line 1227
    const/high16 v3, 0x4000000

    .line 1228
    .line 1229
    or-int/2addr v1, v3

    .line 1230
    :cond_41
    move/from16 v35, v1

    .line 1231
    .line 1232
    invoke-virtual {v4}, Lxw;->b()Lwy0;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v1

    .line 1236
    if-eqz v1, :cond_42

    .line 1237
    .line 1238
    iget-object v1, v1, Lwy0;->c:Laz0;

    .line 1239
    .line 1240
    move-object/from16 v38, v1

    .line 1241
    .line 1242
    goto :goto_26

    .line 1243
    :cond_42
    const/16 v38, 0x0

    .line 1244
    .line 1245
    :goto_26
    iget v1, v0, Lyw;->B:I

    .line 1246
    .line 1247
    const/16 v37, 0x0

    .line 1248
    .line 1249
    move/from16 v36, v1

    .line 1250
    .line 1251
    move-object/from16 v32, v2

    .line 1252
    .line 1253
    move-wide/from16 v33, v14

    .line 1254
    .line 1255
    invoke-interface/range {v32 .. v38}, Lbz0;->a(JIIILaz0;)V

    .line 1256
    .line 1257
    .line 1258
    :goto_27
    invoke-virtual/range {v39 .. v39}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1259
    .line 1260
    .line 1261
    move-result v1

    .line 1262
    if-nez v1, :cond_46

    .line 1263
    .line 1264
    invoke-virtual/range {v39 .. v39}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v1

    .line 1268
    check-cast v1, Lww;

    .line 1269
    .line 1270
    iget v2, v0, Lyw;->w:I

    .line 1271
    .line 1272
    iget v3, v1, Lww;->c:I

    .line 1273
    .line 1274
    sub-int/2addr v2, v3

    .line 1275
    iput v2, v0, Lyw;->w:I

    .line 1276
    .line 1277
    iget-wide v2, v1, Lww;->a:J

    .line 1278
    .line 1279
    iget-boolean v5, v1, Lww;->b:Z

    .line 1280
    .line 1281
    if-eqz v5, :cond_43

    .line 1282
    .line 1283
    add-long v2, v2, v33

    .line 1284
    .line 1285
    :cond_43
    move-object/from16 v6, v40

    .line 1286
    .line 1287
    if-eqz v40, :cond_44

    .line 1288
    .line 1289
    invoke-virtual {v6, v2, v3}, Lby0;->a(J)J

    .line 1290
    .line 1291
    .line 1292
    move-result-wide v2

    .line 1293
    :cond_44
    move-wide v8, v2

    .line 1294
    iget-object v2, v0, Lyw;->H:[Lbz0;

    .line 1295
    .line 1296
    array-length v3, v2

    .line 1297
    const/4 v5, 0x0

    .line 1298
    :goto_28
    if-ge v5, v3, :cond_45

    .line 1299
    .line 1300
    aget-object v7, v2, v5

    .line 1301
    .line 1302
    iget v11, v1, Lww;->c:I

    .line 1303
    .line 1304
    iget v12, v0, Lyw;->w:I

    .line 1305
    .line 1306
    const/4 v13, 0x0

    .line 1307
    const/4 v10, 0x1

    .line 1308
    invoke-interface/range {v7 .. v13}, Lbz0;->a(JIIILaz0;)V

    .line 1309
    .line 1310
    .line 1311
    add-int/lit8 v5, v5, 0x1

    .line 1312
    .line 1313
    goto :goto_28

    .line 1314
    :cond_45
    move-object/from16 v40, v6

    .line 1315
    .line 1316
    goto :goto_27

    .line 1317
    :cond_46
    invoke-virtual {v4}, Lxw;->c()Z

    .line 1318
    .line 1319
    .line 1320
    move-result v1

    .line 1321
    if-nez v1, :cond_47

    .line 1322
    .line 1323
    const/4 v1, 0x0

    .line 1324
    iput-object v1, v0, Lyw;->A:Lxw;

    .line 1325
    .line 1326
    :cond_47
    const/4 v12, 0x3

    .line 1327
    iput v12, v0, Lyw;->q:I

    .line 1328
    .line 1329
    :goto_29
    const/4 v12, 0x0

    .line 1330
    return v12

    .line 1331
    :cond_48
    move-wide/from16 v32, v2

    .line 1332
    .line 1333
    const/4 v12, 0x0

    .line 1334
    iget-wide v2, v1, Lin;->d:J

    .line 1335
    .line 1336
    sub-long v2, v32, v2

    .line 1337
    .line 1338
    const/16 v4, 0x8

    .line 1339
    .line 1340
    invoke-virtual {v10, v4}, Lij0;->C(I)V

    .line 1341
    .line 1342
    .line 1343
    iget-object v5, v10, Lij0;->a:[B

    .line 1344
    .line 1345
    const/4 v11, 0x1

    .line 1346
    invoke-virtual {v1, v5, v12, v4, v11}, Lin;->e([BIIZ)Z

    .line 1347
    .line 1348
    .line 1349
    move-result v5

    .line 1350
    if-nez v5, :cond_49

    .line 1351
    .line 1352
    new-instance v2, Lvr0;

    .line 1353
    .line 1354
    iget-wide v3, v0, Lyw;->y:J

    .line 1355
    .line 1356
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1357
    .line 1358
    .line 1359
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1360
    .line 1361
    .line 1362
    goto/16 :goto_38

    .line 1363
    .line 1364
    :cond_49
    invoke-virtual {v10, v12}, Lij0;->F(I)V

    .line 1365
    .line 1366
    .line 1367
    invoke-virtual {v10}, Lij0;->l()I

    .line 1368
    .line 1369
    .line 1370
    move-result v4

    .line 1371
    invoke-virtual {v10}, Lij0;->l()I

    .line 1372
    .line 1373
    .line 1374
    move-result v5

    .line 1375
    const v6, 0x6d667261

    .line 1376
    .line 1377
    .line 1378
    if-eq v5, v6, :cond_4a

    .line 1379
    .line 1380
    new-instance v2, Lvr0;

    .line 1381
    .line 1382
    iget-wide v3, v0, Lyw;->y:J

    .line 1383
    .line 1384
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1385
    .line 1386
    .line 1387
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1388
    .line 1389
    .line 1390
    goto/16 :goto_38

    .line 1391
    .line 1392
    :cond_4a
    new-instance v5, Lij0;

    .line 1393
    .line 1394
    long-to-int v2, v2

    .line 1395
    invoke-direct {v5, v2}, Lij0;-><init>(I)V

    .line 1396
    .line 1397
    .line 1398
    iget-object v3, v5, Lij0;->a:[B

    .line 1399
    .line 1400
    invoke-virtual {v1, v3, v12, v2, v12}, Lin;->g([BIIZ)Z

    .line 1401
    .line 1402
    .line 1403
    const/4 v11, 0x1

    .line 1404
    if-ne v4, v11, :cond_4b

    .line 1405
    .line 1406
    const/16 v2, 0x10

    .line 1407
    .line 1408
    goto :goto_2a

    .line 1409
    :cond_4b
    const/16 v2, 0x8

    .line 1410
    .line 1411
    :goto_2a
    invoke-virtual {v5, v2}, Lij0;->F(I)V

    .line 1412
    .line 1413
    .line 1414
    new-instance v2, Landroid/util/SparseArray;

    .line 1415
    .line 1416
    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 1417
    .line 1418
    .line 1419
    new-instance v3, Landroid/util/SparseArray;

    .line 1420
    .line 1421
    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    .line 1422
    .line 1423
    .line 1424
    :goto_2b
    invoke-virtual {v5}, Lij0;->a()I

    .line 1425
    .line 1426
    .line 1427
    move-result v4

    .line 1428
    const/16 v12, 0x8

    .line 1429
    .line 1430
    if-lt v4, v12, :cond_5a

    .line 1431
    .line 1432
    iget v4, v5, Lij0;->b:I

    .line 1433
    .line 1434
    invoke-virtual {v5}, Lij0;->v()J

    .line 1435
    .line 1436
    .line 1437
    move-result-wide v8

    .line 1438
    invoke-virtual {v5}, Lij0;->l()I

    .line 1439
    .line 1440
    .line 1441
    move-result v6

    .line 1442
    const-wide/16 v10, 0x1

    .line 1443
    .line 1444
    cmp-long v10, v8, v10

    .line 1445
    .line 1446
    if-nez v10, :cond_4d

    .line 1447
    .line 1448
    invoke-virtual {v5}, Lij0;->a()I

    .line 1449
    .line 1450
    .line 1451
    move-result v8

    .line 1452
    if-ge v8, v12, :cond_4c

    .line 1453
    .line 1454
    goto/16 :goto_34

    .line 1455
    .line 1456
    :cond_4c
    invoke-virtual {v5}, Lij0;->n()J

    .line 1457
    .line 1458
    .line 1459
    move-result-wide v8

    .line 1460
    goto :goto_2c

    .line 1461
    :cond_4d
    cmp-long v11, v8, v23

    .line 1462
    .line 1463
    if-nez v11, :cond_4e

    .line 1464
    .line 1465
    iget v8, v5, Lij0;->c:I

    .line 1466
    .line 1467
    int-to-long v8, v8

    .line 1468
    int-to-long v11, v4

    .line 1469
    sub-long/2addr v8, v11

    .line 1470
    :cond_4e
    :goto_2c
    if-nez v10, :cond_4f

    .line 1471
    .line 1472
    const/16 v10, 0x10

    .line 1473
    .line 1474
    goto :goto_2d

    .line 1475
    :cond_4f
    const/16 v10, 0x8

    .line 1476
    .line 1477
    :goto_2d
    int-to-long v11, v10

    .line 1478
    cmp-long v11, v8, v11

    .line 1479
    .line 1480
    if-ltz v11, :cond_5a

    .line 1481
    .line 1482
    iget v11, v5, Lij0;->c:I

    .line 1483
    .line 1484
    int-to-long v11, v11

    .line 1485
    int-to-long v13, v4

    .line 1486
    sub-long/2addr v11, v13

    .line 1487
    cmp-long v4, v8, v11

    .line 1488
    .line 1489
    if-lez v4, :cond_50

    .line 1490
    .line 1491
    goto/16 :goto_34

    .line 1492
    .line 1493
    :cond_50
    const v4, 0x74667261

    .line 1494
    .line 1495
    .line 1496
    if-ne v6, v4, :cond_59

    .line 1497
    .line 1498
    add-int/lit8 v10, v10, 0x10

    .line 1499
    .line 1500
    int-to-long v10, v10

    .line 1501
    cmp-long v4, v8, v10

    .line 1502
    .line 1503
    if-gez v4, :cond_51

    .line 1504
    .line 1505
    add-long/2addr v13, v8

    .line 1506
    long-to-int v4, v13

    .line 1507
    invoke-virtual {v5, v4}, Lij0;->F(I)V

    .line 1508
    .line 1509
    .line 1510
    goto :goto_2b

    .line 1511
    :cond_51
    invoke-virtual {v5}, Lij0;->l()I

    .line 1512
    .line 1513
    .line 1514
    move-result v4

    .line 1515
    invoke-static {v4}, Lsd;->d(I)I

    .line 1516
    .line 1517
    .line 1518
    move-result v4

    .line 1519
    invoke-virtual {v5}, Lij0;->l()I

    .line 1520
    .line 1521
    .line 1522
    move-result v6

    .line 1523
    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1524
    .line 1525
    .line 1526
    move-result-object v10

    .line 1527
    check-cast v10, Lxw;

    .line 1528
    .line 1529
    if-nez v10, :cond_52

    .line 1530
    .line 1531
    add-long/2addr v13, v8

    .line 1532
    long-to-int v4, v13

    .line 1533
    invoke-virtual {v5, v4}, Lij0;->F(I)V

    .line 1534
    .line 1535
    .line 1536
    goto :goto_2b

    .line 1537
    :cond_52
    iget-object v10, v10, Lxw;->d:Lcz0;

    .line 1538
    .line 1539
    iget-object v10, v10, Lcz0;->a:Lvy0;

    .line 1540
    .line 1541
    iget-wide v10, v10, Lvy0;->c:J

    .line 1542
    .line 1543
    invoke-virtual {v5}, Lij0;->l()I

    .line 1544
    .line 1545
    .line 1546
    move-result v12

    .line 1547
    shr-int/lit8 v15, v12, 0x4

    .line 1548
    .line 1549
    const/16 v28, 0x3

    .line 1550
    .line 1551
    and-int/lit8 v15, v15, 0x3

    .line 1552
    .line 1553
    shr-int/lit8 v18, v12, 0x2

    .line 1554
    .line 1555
    and-int/lit8 v18, v18, 0x3

    .line 1556
    .line 1557
    and-int/lit8 v12, v12, 0x3

    .line 1558
    .line 1559
    move-wide/from16 v29, v8

    .line 1560
    .line 1561
    invoke-virtual {v5}, Lij0;->v()J

    .line 1562
    .line 1563
    .line 1564
    move-result-wide v8

    .line 1565
    move-wide/from16 v38, v10

    .line 1566
    .line 1567
    const/4 v10, 0x1

    .line 1568
    if-ne v4, v10, :cond_53

    .line 1569
    .line 1570
    const-wide/16 v34, 0x10

    .line 1571
    .line 1572
    goto :goto_2e

    .line 1573
    :cond_53
    const-wide/16 v34, 0x8

    .line 1574
    .line 1575
    :goto_2e
    add-int/2addr v15, v10

    .line 1576
    move/from16 v22, v10

    .line 1577
    .line 1578
    int-to-long v10, v15

    .line 1579
    add-long v34, v34, v10

    .line 1580
    .line 1581
    add-int/lit8 v10, v18, 0x1

    .line 1582
    .line 1583
    move/from16 v18, v12

    .line 1584
    .line 1585
    int-to-long v11, v10

    .line 1586
    add-long v34, v34, v11

    .line 1587
    .line 1588
    add-int/lit8 v12, v18, 0x1

    .line 1589
    .line 1590
    move/from16 v18, v10

    .line 1591
    .line 1592
    int-to-long v10, v12

    .line 1593
    add-long v34, v34, v10

    .line 1594
    .line 1595
    mul-long v34, v34, v8

    .line 1596
    .line 1597
    invoke-virtual {v5}, Lij0;->a()I

    .line 1598
    .line 1599
    .line 1600
    move-result v10

    .line 1601
    int-to-long v10, v10

    .line 1602
    cmp-long v10, v34, v10

    .line 1603
    .line 1604
    if-lez v10, :cond_54

    .line 1605
    .line 1606
    add-long v13, v13, v29

    .line 1607
    .line 1608
    long-to-int v4, v13

    .line 1609
    invoke-virtual {v5, v4}, Lij0;->F(I)V

    .line 1610
    .line 1611
    .line 1612
    goto/16 :goto_2b

    .line 1613
    .line 1614
    :cond_54
    long-to-int v8, v8

    .line 1615
    new-array v9, v8, [J

    .line 1616
    .line 1617
    new-array v10, v8, [J

    .line 1618
    .line 1619
    const/4 v11, 0x0

    .line 1620
    :goto_2f
    if-ge v11, v8, :cond_58

    .line 1621
    .line 1622
    move/from16 v19, v8

    .line 1623
    .line 1624
    const/4 v8, 0x1

    .line 1625
    if-ne v4, v8, :cond_55

    .line 1626
    .line 1627
    invoke-virtual {v5}, Lij0;->z()J

    .line 1628
    .line 1629
    .line 1630
    move-result-wide v34

    .line 1631
    goto :goto_30

    .line 1632
    :cond_55
    invoke-virtual {v5}, Lij0;->v()J

    .line 1633
    .line 1634
    .line 1635
    move-result-wide v34

    .line 1636
    :goto_30
    if-ne v4, v8, :cond_56

    .line 1637
    .line 1638
    invoke-virtual {v5}, Lij0;->z()J

    .line 1639
    .line 1640
    .line 1641
    move-result-wide v36

    .line 1642
    :goto_31
    move-wide/from16 v41, v36

    .line 1643
    .line 1644
    goto :goto_32

    .line 1645
    :cond_56
    invoke-virtual {v5}, Lij0;->v()J

    .line 1646
    .line 1647
    .line 1648
    move-result-wide v36

    .line 1649
    goto :goto_31

    .line 1650
    :goto_32
    add-int v8, v15, v18

    .line 1651
    .line 1652
    add-int/2addr v8, v12

    .line 1653
    invoke-virtual {v5, v8}, Lij0;->G(I)V

    .line 1654
    .line 1655
    .line 1656
    cmp-long v8, v38, v16

    .line 1657
    .line 1658
    if-eqz v8, :cond_57

    .line 1659
    .line 1660
    const-wide/32 v36, 0xf4240

    .line 1661
    .line 1662
    .line 1663
    sget-object v40, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1664
    .line 1665
    invoke-static/range {v34 .. v40}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1666
    .line 1667
    .line 1668
    move-result-wide v34

    .line 1669
    :cond_57
    aput-wide v34, v9, v11

    .line 1670
    .line 1671
    aput-wide v41, v10, v11

    .line 1672
    .line 1673
    add-int/lit8 v11, v11, 0x1

    .line 1674
    .line 1675
    move/from16 v8, v19

    .line 1676
    .line 1677
    goto :goto_2f

    .line 1678
    :cond_58
    invoke-virtual {v2, v6, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1679
    .line 1680
    .line 1681
    invoke-virtual {v3, v6, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1682
    .line 1683
    .line 1684
    goto :goto_33

    .line 1685
    :cond_59
    move-wide/from16 v29, v8

    .line 1686
    .line 1687
    :goto_33
    add-long v13, v13, v29

    .line 1688
    .line 1689
    long-to-int v4, v13

    .line 1690
    invoke-virtual {v5, v4}, Lij0;->F(I)V

    .line 1691
    .line 1692
    .line 1693
    goto/16 :goto_2b

    .line 1694
    .line 1695
    :cond_5a
    :goto_34
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 1696
    .line 1697
    .line 1698
    move-result v3

    .line 1699
    if-nez v3, :cond_5b

    .line 1700
    .line 1701
    new-instance v2, Lvr0;

    .line 1702
    .line 1703
    iget-wide v3, v0, Lyw;->y:J

    .line 1704
    .line 1705
    const/4 v12, 0x0

    .line 1706
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1707
    .line 1708
    .line 1709
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1710
    .line 1711
    .line 1712
    goto :goto_38

    .line 1713
    :cond_5b
    const/4 v3, -0x1

    .line 1714
    const/4 v4, -0x1

    .line 1715
    const/4 v5, 0x0

    .line 1716
    :goto_35
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 1717
    .line 1718
    .line 1719
    move-result v6

    .line 1720
    if-ge v5, v6, :cond_5f

    .line 1721
    .line 1722
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->keyAt(I)I

    .line 1723
    .line 1724
    .line 1725
    move-result v6

    .line 1726
    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1727
    .line 1728
    .line 1729
    move-result-object v8

    .line 1730
    check-cast v8, Lxw;

    .line 1731
    .line 1732
    if-nez v8, :cond_5c

    .line 1733
    .line 1734
    const/4 v10, 0x2

    .line 1735
    const/4 v13, -0x1

    .line 1736
    goto :goto_36

    .line 1737
    :cond_5c
    iget-object v8, v8, Lxw;->d:Lcz0;

    .line 1738
    .line 1739
    iget-object v8, v8, Lcz0;->a:Lvy0;

    .line 1740
    .line 1741
    iget v8, v8, Lvy0;->b:I

    .line 1742
    .line 1743
    const/4 v13, -0x1

    .line 1744
    const/4 v10, 0x2

    .line 1745
    if-ne v3, v13, :cond_5d

    .line 1746
    .line 1747
    if-ne v8, v10, :cond_5d

    .line 1748
    .line 1749
    move v3, v6

    .line 1750
    goto :goto_36

    .line 1751
    :cond_5d
    if-ne v4, v13, :cond_5e

    .line 1752
    .line 1753
    const/4 v11, 0x1

    .line 1754
    if-ne v8, v11, :cond_5e

    .line 1755
    .line 1756
    move v4, v6

    .line 1757
    :cond_5e
    :goto_36
    add-int/lit8 v5, v5, 0x1

    .line 1758
    .line 1759
    goto :goto_35

    .line 1760
    :cond_5f
    const/4 v13, -0x1

    .line 1761
    if-eq v3, v13, :cond_60

    .line 1762
    .line 1763
    goto :goto_37

    .line 1764
    :cond_60
    if-eq v4, v13, :cond_61

    .line 1765
    .line 1766
    goto :goto_37

    .line 1767
    :cond_61
    const/4 v12, 0x0

    .line 1768
    invoke-virtual {v2, v12}, Landroid/util/SparseArray;->keyAt(I)I

    .line 1769
    .line 1770
    .line 1771
    :goto_37
    new-instance v2, Led;

    .line 1772
    .line 1773
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1774
    .line 1775
    .line 1776
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1777
    .line 1778
    .line 1779
    :goto_38
    iget v2, v0, Lyw;->q:I

    .line 1780
    .line 1781
    if-nez v2, :cond_5

    .line 1782
    .line 1783
    :cond_62
    :goto_39
    const/4 v11, 0x1

    .line 1784
    goto/16 :goto_46

    .line 1785
    .line 1786
    :cond_63
    move-wide/from16 v32, v2

    .line 1787
    .line 1788
    const/16 v2, 0x10

    .line 1789
    .line 1790
    invoke-virtual {v10, v2}, Lij0;->C(I)V

    .line 1791
    .line 1792
    .line 1793
    iget-object v3, v10, Lij0;->a:[B

    .line 1794
    .line 1795
    const/4 v11, 0x1

    .line 1796
    const/4 v12, 0x0

    .line 1797
    invoke-virtual {v1, v3, v12, v2, v11}, Lin;->g([BIIZ)Z

    .line 1798
    .line 1799
    .line 1800
    move-result v3

    .line 1801
    if-nez v3, :cond_64

    .line 1802
    .line 1803
    new-instance v2, Lvr0;

    .line 1804
    .line 1805
    iget-wide v3, v0, Lyw;->y:J

    .line 1806
    .line 1807
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1808
    .line 1809
    .line 1810
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1811
    .line 1812
    .line 1813
    goto :goto_3c

    .line 1814
    :cond_64
    invoke-virtual {v10, v12}, Lij0;->F(I)V

    .line 1815
    .line 1816
    .line 1817
    invoke-virtual {v10}, Lij0;->l()I

    .line 1818
    .line 1819
    .line 1820
    move-result v3

    .line 1821
    invoke-virtual {v10}, Lij0;->l()I

    .line 1822
    .line 1823
    .line 1824
    move-result v4

    .line 1825
    if-ne v3, v2, :cond_65

    .line 1826
    .line 1827
    const v2, 0x6d66726f

    .line 1828
    .line 1829
    .line 1830
    if-eq v4, v2, :cond_66

    .line 1831
    .line 1832
    :cond_65
    const/4 v12, 0x0

    .line 1833
    goto :goto_3b

    .line 1834
    :cond_66
    const/4 v12, 0x4

    .line 1835
    invoke-virtual {v10, v12}, Lij0;->G(I)V

    .line 1836
    .line 1837
    .line 1838
    invoke-virtual {v10}, Lij0;->v()J

    .line 1839
    .line 1840
    .line 1841
    move-result-wide v2

    .line 1842
    sub-long v4, v32, v2

    .line 1843
    .line 1844
    cmp-long v6, v2, v23

    .line 1845
    .line 1846
    if-lez v6, :cond_68

    .line 1847
    .line 1848
    const-wide/32 v6, 0x7fffffff

    .line 1849
    .line 1850
    .line 1851
    cmp-long v2, v2, v6

    .line 1852
    .line 1853
    if-gtz v2, :cond_68

    .line 1854
    .line 1855
    cmp-long v2, v4, v23

    .line 1856
    .line 1857
    if-ltz v2, :cond_68

    .line 1858
    .line 1859
    iget-wide v2, v0, Lyw;->M:J

    .line 1860
    .line 1861
    cmp-long v2, v4, v2

    .line 1862
    .line 1863
    if-gez v2, :cond_67

    .line 1864
    .line 1865
    goto :goto_3a

    .line 1866
    :cond_67
    const/4 v11, 0x6

    .line 1867
    iput v11, v0, Lyw;->q:I

    .line 1868
    .line 1869
    goto :goto_3c

    .line 1870
    :cond_68
    :goto_3a
    new-instance v2, Lvr0;

    .line 1871
    .line 1872
    iget-wide v3, v0, Lyw;->y:J

    .line 1873
    .line 1874
    const/4 v12, 0x0

    .line 1875
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1876
    .line 1877
    .line 1878
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1879
    .line 1880
    .line 1881
    goto :goto_3c

    .line 1882
    :goto_3b
    new-instance v2, Lvr0;

    .line 1883
    .line 1884
    iget-wide v3, v0, Lyw;->y:J

    .line 1885
    .line 1886
    invoke-direct {v2, v3, v4, v12}, Lvr0;-><init>(JI)V

    .line 1887
    .line 1888
    .line 1889
    invoke-virtual {v0, v2}, Lyw;->g(Lwr0;)V

    .line 1890
    .line 1891
    .line 1892
    :goto_3c
    iget v2, v0, Lyw;->q:I

    .line 1893
    .line 1894
    const/4 v11, 0x6

    .line 1895
    if-eq v2, v11, :cond_62

    .line 1896
    .line 1897
    if-nez v2, :cond_5

    .line 1898
    .line 1899
    goto :goto_39

    .line 1900
    :cond_69
    move-wide/from16 v32, v2

    .line 1901
    .line 1902
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    .line 1903
    .line 1904
    .line 1905
    move-result v2

    .line 1906
    const/4 v3, 0x0

    .line 1907
    const/4 v4, 0x0

    .line 1908
    :goto_3d
    if-ge v4, v2, :cond_6b

    .line 1909
    .line 1910
    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1911
    .line 1912
    .line 1913
    move-result-object v5

    .line 1914
    check-cast v5, Lxw;

    .line 1915
    .line 1916
    iget-object v5, v5, Lxw;->b:Lxy0;

    .line 1917
    .line 1918
    iget-boolean v6, v5, Lxy0;->o:Z

    .line 1919
    .line 1920
    if-eqz v6, :cond_6a

    .line 1921
    .line 1922
    iget-wide v5, v5, Lxy0;->c:J

    .line 1923
    .line 1924
    cmp-long v8, v5, v18

    .line 1925
    .line 1926
    if-gez v8, :cond_6a

    .line 1927
    .line 1928
    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1929
    .line 1930
    .line 1931
    move-result-object v3

    .line 1932
    check-cast v3, Lxw;

    .line 1933
    .line 1934
    move-wide/from16 v18, v5

    .line 1935
    .line 1936
    :cond_6a
    add-int/lit8 v4, v4, 0x1

    .line 1937
    .line 1938
    goto :goto_3d

    .line 1939
    :cond_6b
    if-nez v3, :cond_6c

    .line 1940
    .line 1941
    const/4 v12, 0x3

    .line 1942
    iput v12, v0, Lyw;->q:I

    .line 1943
    .line 1944
    goto/16 :goto_5

    .line 1945
    .line 1946
    :cond_6c
    iget-wide v4, v1, Lin;->d:J

    .line 1947
    .line 1948
    sub-long v4, v18, v4

    .line 1949
    .line 1950
    long-to-int v2, v4

    .line 1951
    if-ltz v2, :cond_6d

    .line 1952
    .line 1953
    const/4 v12, 0x0

    .line 1954
    invoke-virtual {v1, v2, v12}, Lin;->h(IZ)V

    .line 1955
    .line 1956
    .line 1957
    iget-object v2, v3, Lxw;->b:Lxy0;

    .line 1958
    .line 1959
    iget-object v3, v2, Lxy0;->n:Lij0;

    .line 1960
    .line 1961
    iget-object v4, v3, Lij0;->a:[B

    .line 1962
    .line 1963
    iget v5, v3, Lij0;->c:I

    .line 1964
    .line 1965
    invoke-virtual {v1, v4, v12, v5, v12}, Lin;->g([BIIZ)Z

    .line 1966
    .line 1967
    .line 1968
    invoke-virtual {v3, v12}, Lij0;->F(I)V

    .line 1969
    .line 1970
    .line 1971
    iput-boolean v12, v2, Lxy0;->o:Z

    .line 1972
    .line 1973
    goto/16 :goto_5

    .line 1974
    .line 1975
    :cond_6d
    const-string v0, "Offset to encryption data was negative."

    .line 1976
    .line 1977
    const/4 v1, 0x0

    .line 1978
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 1979
    .line 1980
    .line 1981
    move-result-object v0

    .line 1982
    throw v0

    .line 1983
    :cond_6e
    move-wide/from16 v32, v2

    .line 1984
    .line 1985
    move-object v6, v11

    .line 1986
    move-object/from16 v39, v13

    .line 1987
    .line 1988
    iget-wide v2, v0, Lyw;->s:J

    .line 1989
    .line 1990
    iget v4, v0, Lyw;->t:I

    .line 1991
    .line 1992
    int-to-long v7, v4

    .line 1993
    sub-long/2addr v2, v7

    .line 1994
    long-to-int v2, v2

    .line 1995
    iget-object v3, v0, Lyw;->u:Lij0;

    .line 1996
    .line 1997
    if-eqz v3, :cond_7d

    .line 1998
    .line 1999
    iget-object v4, v3, Lij0;->a:[B

    .line 2000
    .line 2001
    const/4 v7, 0x0

    .line 2002
    const/16 v12, 0x8

    .line 2003
    .line 2004
    invoke-virtual {v1, v4, v12, v2, v7}, Lin;->g([BIIZ)Z

    .line 2005
    .line 2006
    .line 2007
    new-instance v2, Leg0;

    .line 2008
    .line 2009
    iget v4, v0, Lyw;->r:I

    .line 2010
    .line 2011
    invoke-direct {v2, v4, v3}, Leg0;-><init>(ILij0;)V

    .line 2012
    .line 2013
    .line 2014
    iget-object v7, v0, Lyw;->m:Ljava/util/ArrayDeque;

    .line 2015
    .line 2016
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 2017
    .line 2018
    .line 2019
    move-result v8

    .line 2020
    if-nez v8, :cond_6f

    .line 2021
    .line 2022
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 2023
    .line 2024
    .line 2025
    move-result-object v3

    .line 2026
    check-cast v3, Ldg0;

    .line 2027
    .line 2028
    iget-object v3, v3, Ldg0;->l:Ljava/util/ArrayList;

    .line 2029
    .line 2030
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2031
    .line 2032
    .line 2033
    goto/16 :goto_44

    .line 2034
    .line 2035
    :cond_6f
    const v2, 0x73696478

    .line 2036
    .line 2037
    .line 2038
    if-ne v4, v2, :cond_72

    .line 2039
    .line 2040
    iget-wide v6, v1, Lin;->d:J

    .line 2041
    .line 2042
    invoke-static {v6, v7, v3}, Lyw;->j(JLij0;)Landroid/util/Pair;

    .line 2043
    .line 2044
    .line 2045
    move-result-object v2

    .line 2046
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 2047
    .line 2048
    check-cast v3, Log;

    .line 2049
    .line 2050
    invoke-virtual {v5, v3}, Ly31;->e(Log;)V

    .line 2051
    .line 2052
    .line 2053
    iget-object v3, v5, Ly31;->j:Ljava/lang/Object;

    .line 2054
    .line 2055
    check-cast v3, Ljava/util/LinkedHashMap;

    .line 2056
    .line 2057
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 2058
    .line 2059
    check-cast v4, Ljava/lang/Long;

    .line 2060
    .line 2061
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 2062
    .line 2063
    .line 2064
    move-result-wide v6

    .line 2065
    iput-wide v6, v0, Lyw;->z:J

    .line 2066
    .line 2067
    iget-boolean v4, v0, Lyw;->K:Z

    .line 2068
    .line 2069
    if-nez v4, :cond_71

    .line 2070
    .line 2071
    iget-object v4, v0, Lyw;->G:Ldv;

    .line 2072
    .line 2073
    invoke-interface {v3}, Ljava/util/Map;->size()I

    .line 2074
    .line 2075
    .line 2076
    move-result v6

    .line 2077
    const/4 v11, 0x1

    .line 2078
    if-ne v6, v11, :cond_70

    .line 2079
    .line 2080
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 2081
    .line 2082
    check-cast v2, Lwr0;

    .line 2083
    .line 2084
    goto :goto_3e

    .line 2085
    :cond_70
    invoke-virtual {v5}, Ly31;->n()Log;

    .line 2086
    .line 2087
    .line 2088
    move-result-object v2

    .line 2089
    :goto_3e
    invoke-interface {v4, v2}, Ldv;->s(Lwr0;)V

    .line 2090
    .line 2091
    .line 2092
    iput-boolean v11, v0, Lyw;->J:Z

    .line 2093
    .line 2094
    goto :goto_3f

    .line 2095
    :cond_71
    const/4 v11, 0x1

    .line 2096
    :goto_3f
    and-int/lit16 v2, v14, 0x100

    .line 2097
    .line 2098
    if-eqz v2, :cond_7c

    .line 2099
    .line 2100
    iget-boolean v2, v0, Lyw;->K:Z

    .line 2101
    .line 2102
    if-nez v2, :cond_7c

    .line 2103
    .line 2104
    invoke-interface {v3}, Ljava/util/Map;->size()I

    .line 2105
    .line 2106
    .line 2107
    move-result v2

    .line 2108
    if-le v2, v11, :cond_7c

    .line 2109
    .line 2110
    iget-wide v2, v1, Lin;->d:J

    .line 2111
    .line 2112
    iput-wide v2, v0, Lyw;->L:J

    .line 2113
    .line 2114
    goto/16 :goto_44

    .line 2115
    .line 2116
    :cond_72
    const v2, 0x656d7367

    .line 2117
    .line 2118
    .line 2119
    if-ne v4, v2, :cond_7c

    .line 2120
    .line 2121
    iget-object v2, v0, Lyw;->H:[Lbz0;

    .line 2122
    .line 2123
    array-length v2, v2

    .line 2124
    if-nez v2, :cond_73

    .line 2125
    .line 2126
    goto/16 :goto_44

    .line 2127
    .line 2128
    :cond_73
    const/16 v12, 0x8

    .line 2129
    .line 2130
    invoke-virtual {v3, v12}, Lij0;->F(I)V

    .line 2131
    .line 2132
    .line 2133
    invoke-virtual {v3}, Lij0;->l()I

    .line 2134
    .line 2135
    .line 2136
    move-result v2

    .line 2137
    invoke-static {v2}, Lsd;->d(I)I

    .line 2138
    .line 2139
    .line 2140
    move-result v2

    .line 2141
    if-eqz v2, :cond_75

    .line 2142
    .line 2143
    const/4 v11, 0x1

    .line 2144
    if-eq v2, v11, :cond_74

    .line 2145
    .line 2146
    const-string v3, "Skipping unsupported emsg version: "

    .line 2147
    .line 2148
    invoke-static {v2, v3, v15}, Lqt0;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 2149
    .line 2150
    .line 2151
    goto/16 :goto_44

    .line 2152
    .line 2153
    :cond_74
    invoke-virtual {v3}, Lij0;->v()J

    .line 2154
    .line 2155
    .line 2156
    move-result-wide v11

    .line 2157
    invoke-virtual {v3}, Lij0;->z()J

    .line 2158
    .line 2159
    .line 2160
    move-result-wide v7

    .line 2161
    sget-object v13, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 2162
    .line 2163
    const-wide/32 v9, 0xf4240

    .line 2164
    .line 2165
    .line 2166
    invoke-static/range {v7 .. v13}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 2167
    .line 2168
    .line 2169
    move-result-wide v4

    .line 2170
    invoke-virtual {v3}, Lij0;->v()J

    .line 2171
    .line 2172
    .line 2173
    move-result-wide v7

    .line 2174
    const-wide/16 v9, 0x3e8

    .line 2175
    .line 2176
    invoke-static/range {v7 .. v13}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 2177
    .line 2178
    .line 2179
    move-result-wide v7

    .line 2180
    invoke-virtual {v3}, Lij0;->v()J

    .line 2181
    .line 2182
    .line 2183
    move-result-wide v9

    .line 2184
    invoke-virtual {v3}, Lij0;->o()Ljava/lang/String;

    .line 2185
    .line 2186
    .line 2187
    move-result-object v2

    .line 2188
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2189
    .line 2190
    .line 2191
    invoke-virtual {v3}, Lij0;->o()Ljava/lang/String;

    .line 2192
    .line 2193
    .line 2194
    move-result-object v11

    .line 2195
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2196
    .line 2197
    .line 2198
    move-wide v12, v9

    .line 2199
    move-wide v9, v7

    .line 2200
    move-wide/from16 v7, v16

    .line 2201
    .line 2202
    goto :goto_41

    .line 2203
    :cond_75
    invoke-virtual {v3}, Lij0;->o()Ljava/lang/String;

    .line 2204
    .line 2205
    .line 2206
    move-result-object v2

    .line 2207
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2208
    .line 2209
    .line 2210
    invoke-virtual {v3}, Lij0;->o()Ljava/lang/String;

    .line 2211
    .line 2212
    .line 2213
    move-result-object v11

    .line 2214
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2215
    .line 2216
    .line 2217
    invoke-virtual {v3}, Lij0;->v()J

    .line 2218
    .line 2219
    .line 2220
    move-result-wide v27

    .line 2221
    invoke-virtual {v3}, Lij0;->v()J

    .line 2222
    .line 2223
    .line 2224
    move-result-wide v23

    .line 2225
    sget-object v29, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 2226
    .line 2227
    const-wide/32 v25, 0xf4240

    .line 2228
    .line 2229
    .line 2230
    invoke-static/range {v23 .. v29}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 2231
    .line 2232
    .line 2233
    move-result-wide v4

    .line 2234
    iget-wide v7, v0, Lyw;->z:J

    .line 2235
    .line 2236
    cmp-long v9, v7, v16

    .line 2237
    .line 2238
    if-eqz v9, :cond_76

    .line 2239
    .line 2240
    add-long/2addr v7, v4

    .line 2241
    goto :goto_40

    .line 2242
    :cond_76
    move-wide/from16 v7, v16

    .line 2243
    .line 2244
    :goto_40
    invoke-virtual {v3}, Lij0;->v()J

    .line 2245
    .line 2246
    .line 2247
    move-result-wide v23

    .line 2248
    const-wide/16 v25, 0x3e8

    .line 2249
    .line 2250
    invoke-static/range {v23 .. v29}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 2251
    .line 2252
    .line 2253
    move-result-wide v9

    .line 2254
    invoke-virtual {v3}, Lij0;->v()J

    .line 2255
    .line 2256
    .line 2257
    move-result-wide v12

    .line 2258
    move-wide/from16 v43, v7

    .line 2259
    .line 2260
    move-wide v7, v4

    .line 2261
    move-wide/from16 v4, v43

    .line 2262
    .line 2263
    :goto_41
    invoke-virtual {v3}, Lij0;->a()I

    .line 2264
    .line 2265
    .line 2266
    move-result v14

    .line 2267
    new-array v14, v14, [B

    .line 2268
    .line 2269
    invoke-virtual {v3}, Lij0;->a()I

    .line 2270
    .line 2271
    .line 2272
    move-result v15

    .line 2273
    const/4 v1, 0x0

    .line 2274
    invoke-virtual {v3, v14, v1, v15}, Lij0;->j([BII)V

    .line 2275
    .line 2276
    .line 2277
    new-instance v1, Lot;

    .line 2278
    .line 2279
    new-instance v1, Lij0;

    .line 2280
    .line 2281
    iget-object v3, v0, Lyw;->k:Lm5;

    .line 2282
    .line 2283
    iget-object v15, v3, Lm5;->k:Ljava/lang/Object;

    .line 2284
    .line 2285
    check-cast v15, Ljava/io/DataOutputStream;

    .line 2286
    .line 2287
    iget-object v3, v3, Lm5;->j:Ljava/lang/Object;

    .line 2288
    .line 2289
    check-cast v3, Ljava/io/ByteArrayOutputStream;

    .line 2290
    .line 2291
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 2292
    .line 2293
    .line 2294
    :try_start_0
    invoke-virtual {v15, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 2295
    .line 2296
    .line 2297
    const/4 v2, 0x0

    .line 2298
    invoke-virtual {v15, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 2299
    .line 2300
    .line 2301
    invoke-virtual {v15, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 2302
    .line 2303
    .line 2304
    invoke-virtual {v15, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 2305
    .line 2306
    .line 2307
    invoke-virtual {v15, v9, v10}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 2308
    .line 2309
    .line 2310
    invoke-virtual {v15, v12, v13}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 2311
    .line 2312
    .line 2313
    invoke-virtual {v15, v14}, Ljava/io/OutputStream;->write([B)V

    .line 2314
    .line 2315
    .line 2316
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->flush()V

    .line 2317
    .line 2318
    .line 2319
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 2320
    .line 2321
    .line 2322
    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2323
    invoke-direct {v1, v2}, Lij0;-><init>([B)V

    .line 2324
    .line 2325
    .line 2326
    invoke-virtual {v1}, Lij0;->a()I

    .line 2327
    .line 2328
    .line 2329
    move-result v13

    .line 2330
    iget-object v2, v0, Lyw;->H:[Lbz0;

    .line 2331
    .line 2332
    array-length v3, v2

    .line 2333
    const/4 v9, 0x0

    .line 2334
    :goto_42
    if-ge v9, v3, :cond_77

    .line 2335
    .line 2336
    aget-object v10, v2, v9

    .line 2337
    .line 2338
    const/4 v12, 0x0

    .line 2339
    invoke-virtual {v1, v12}, Lij0;->F(I)V

    .line 2340
    .line 2341
    .line 2342
    invoke-interface {v10, v1, v13, v12}, Lbz0;->b(Lij0;II)V

    .line 2343
    .line 2344
    .line 2345
    add-int/lit8 v9, v9, 0x1

    .line 2346
    .line 2347
    goto :goto_42

    .line 2348
    :cond_77
    cmp-long v1, v4, v16

    .line 2349
    .line 2350
    if-nez v1, :cond_78

    .line 2351
    .line 2352
    new-instance v1, Lww;

    .line 2353
    .line 2354
    const/4 v11, 0x1

    .line 2355
    invoke-direct {v1, v13, v7, v8, v11}, Lww;-><init>(IJZ)V

    .line 2356
    .line 2357
    .line 2358
    move-object/from16 v2, v39

    .line 2359
    .line 2360
    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 2361
    .line 2362
    .line 2363
    iget v1, v0, Lyw;->w:I

    .line 2364
    .line 2365
    add-int/2addr v1, v13

    .line 2366
    iput v1, v0, Lyw;->w:I

    .line 2367
    .line 2368
    goto :goto_44

    .line 2369
    :cond_78
    move-object/from16 v2, v39

    .line 2370
    .line 2371
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 2372
    .line 2373
    .line 2374
    move-result v1

    .line 2375
    if-nez v1, :cond_79

    .line 2376
    .line 2377
    new-instance v1, Lww;

    .line 2378
    .line 2379
    const/4 v12, 0x0

    .line 2380
    invoke-direct {v1, v13, v4, v5, v12}, Lww;-><init>(IJZ)V

    .line 2381
    .line 2382
    .line 2383
    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 2384
    .line 2385
    .line 2386
    iget v1, v0, Lyw;->w:I

    .line 2387
    .line 2388
    add-int/2addr v1, v13

    .line 2389
    iput v1, v0, Lyw;->w:I

    .line 2390
    .line 2391
    goto :goto_44

    .line 2392
    :cond_79
    const/4 v12, 0x0

    .line 2393
    if-eqz v6, :cond_7a

    .line 2394
    .line 2395
    invoke-virtual {v6}, Lby0;->c()Z

    .line 2396
    .line 2397
    .line 2398
    move-result v1

    .line 2399
    if-nez v1, :cond_7a

    .line 2400
    .line 2401
    new-instance v1, Lww;

    .line 2402
    .line 2403
    invoke-direct {v1, v13, v4, v5, v12}, Lww;-><init>(IJZ)V

    .line 2404
    .line 2405
    .line 2406
    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 2407
    .line 2408
    .line 2409
    iget v1, v0, Lyw;->w:I

    .line 2410
    .line 2411
    add-int/2addr v1, v13

    .line 2412
    iput v1, v0, Lyw;->w:I

    .line 2413
    .line 2414
    goto :goto_44

    .line 2415
    :cond_7a
    if-eqz v6, :cond_7b

    .line 2416
    .line 2417
    invoke-virtual {v6, v4, v5}, Lby0;->a(J)J

    .line 2418
    .line 2419
    .line 2420
    move-result-wide v4

    .line 2421
    :cond_7b
    move-wide v10, v4

    .line 2422
    iget-object v1, v0, Lyw;->H:[Lbz0;

    .line 2423
    .line 2424
    array-length v2, v1

    .line 2425
    const/4 v3, 0x0

    .line 2426
    :goto_43
    if-ge v3, v2, :cond_7c

    .line 2427
    .line 2428
    aget-object v9, v1, v3

    .line 2429
    .line 2430
    const/4 v14, 0x0

    .line 2431
    const/4 v15, 0x0

    .line 2432
    const/4 v12, 0x1

    .line 2433
    invoke-interface/range {v9 .. v15}, Lbz0;->a(JIIILaz0;)V

    .line 2434
    .line 2435
    .line 2436
    add-int/lit8 v3, v3, 0x1

    .line 2437
    .line 2438
    goto :goto_43

    .line 2439
    :catch_0
    move-exception v0

    .line 2440
    invoke-static {v0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 2441
    .line 2442
    .line 2443
    goto/16 :goto_29

    .line 2444
    .line 2445
    :cond_7c
    :goto_44
    move-object/from16 v1, p1

    .line 2446
    .line 2447
    goto :goto_45

    .line 2448
    :cond_7d
    const/4 v12, 0x0

    .line 2449
    invoke-virtual {v1, v2, v12}, Lin;->h(IZ)V

    .line 2450
    .line 2451
    .line 2452
    :goto_45
    iget-wide v2, v1, Lin;->d:J

    .line 2453
    .line 2454
    invoke-virtual {v0, v2, v3}, Lyw;->k(J)V

    .line 2455
    .line 2456
    .line 2457
    goto/16 :goto_5

    .line 2458
    .line 2459
    :cond_7e
    move-wide/from16 v32, v2

    .line 2460
    .line 2461
    move/from16 v29, v8

    .line 2462
    .line 2463
    invoke-virtual/range {p0 .. p1}, Lyw;->l(Lin;)Z

    .line 2464
    .line 2465
    .line 2466
    move-result v2

    .line 2467
    if-nez v2, :cond_80

    .line 2468
    .line 2469
    iget-wide v1, v0, Lyw;->L:J

    .line 2470
    .line 2471
    const-wide/16 v3, -0x1

    .line 2472
    .line 2473
    cmp-long v1, v1, v3

    .line 2474
    .line 2475
    if-eqz v1, :cond_7f

    .line 2476
    .line 2477
    iput-wide v3, v0, Lyw;->L:J

    .line 2478
    .line 2479
    iget-object v1, v0, Lyw;->G:Ldv;

    .line 2480
    .line 2481
    invoke-virtual {v5}, Ly31;->n()Log;

    .line 2482
    .line 2483
    .line 2484
    move-result-object v2

    .line 2485
    invoke-interface {v1, v2}, Ldv;->s(Lwr0;)V

    .line 2486
    .line 2487
    .line 2488
    const/4 v11, 0x1

    .line 2489
    iput-boolean v11, v0, Lyw;->K:Z

    .line 2490
    .line 2491
    return v11

    .line 2492
    :cond_7f
    const/4 v12, 0x0

    .line 2493
    invoke-virtual {v6, v12}, Lq4;->c(I)V

    .line 2494
    .line 2495
    .line 2496
    const/16 v20, -0x1

    .line 2497
    .line 2498
    return v20

    .line 2499
    :cond_80
    const/4 v11, 0x1

    .line 2500
    iget v2, v0, Lyw;->q:I

    .line 2501
    .line 2502
    move/from16 v3, v29

    .line 2503
    .line 2504
    if-ne v2, v3, :cond_5

    .line 2505
    .line 2506
    :goto_46
    return v11

    .line 2507
    :sswitch_data_0
    .sparse-switch
        -0x63185e82 -> :sswitch_2
        0x4f62373a -> :sswitch_1
        0x4f62860f -> :sswitch_0
    .end sparse-switch

    .line 2508
    .line 2509
    .line 2510
    .line 2511
    .line 2512
    .line 2513
    .line 2514
    .line 2515
    .line 2516
    .line 2517
    .line 2518
    .line 2519
    .line 2520
    .line 2521
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Ldv;)V
    .locals 6

    .line 1
    iget v0, p0, Lyw;->b:I

    .line 2
    .line 3
    and-int/lit8 v1, v0, 0x20

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    new-instance v1, Lb8;

    .line 8
    .line 9
    iget-object v2, p0, Lyw;->a:Lmv0;

    .line 10
    .line 11
    invoke-direct {v1, p1, v2}, Lb8;-><init>(Ldv;Lmv0;)V

    .line 12
    .line 13
    .line 14
    move-object p1, v1

    .line 15
    :cond_0
    iput-object p1, p0, Lyw;->G:Ldv;

    .line 16
    .line 17
    invoke-virtual {p0}, Lyw;->e()V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x2

    .line 21
    new-array p1, p1, [Lbz0;

    .line 22
    .line 23
    iput-object p1, p0, Lyw;->H:[Lbz0;

    .line 24
    .line 25
    and-int/lit8 v0, v0, 0x4

    .line 26
    .line 27
    const/16 v1, 0x64

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    iget-object v0, p0, Lyw;->G:Ldv;

    .line 33
    .line 34
    const/4 v3, 0x5

    .line 35
    invoke-interface {v0, v1, v3}, Ldv;->n(II)Lbz0;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    aput-object v0, p1, v2

    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    const/16 v1, 0x65

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    move p1, v2

    .line 46
    :goto_0
    iget-object v0, p0, Lyw;->H:[Lbz0;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lb11;->K(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    check-cast p1, [Lbz0;

    .line 53
    .line 54
    iput-object p1, p0, Lyw;->H:[Lbz0;

    .line 55
    .line 56
    array-length v0, p1

    .line 57
    move v3, v2

    .line 58
    :goto_1
    if-ge v3, v0, :cond_2

    .line 59
    .line 60
    aget-object v4, p1, v3

    .line 61
    .line 62
    sget-object v5, Lyw;->O:Llw;

    .line 63
    .line 64
    invoke-interface {v4, v5}, Lbz0;->d(Llw;)V

    .line 65
    .line 66
    .line 67
    add-int/lit8 v3, v3, 0x1

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_2
    iget-object p1, p0, Lyw;->c:Ljava/util/List;

    .line 71
    .line 72
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    new-array v0, v0, [Lbz0;

    .line 77
    .line 78
    iput-object v0, p0, Lyw;->I:[Lbz0;

    .line 79
    .line 80
    :goto_2
    iget-object v0, p0, Lyw;->I:[Lbz0;

    .line 81
    .line 82
    array-length v0, v0

    .line 83
    if-ge v2, v0, :cond_3

    .line 84
    .line 85
    iget-object v0, p0, Lyw;->G:Ldv;

    .line 86
    .line 87
    add-int/lit8 v3, v1, 0x1

    .line 88
    .line 89
    const/4 v4, 0x3

    .line 90
    invoke-interface {v0, v1, v4}, Ldv;->n(II)Lbz0;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Llw;

    .line 99
    .line 100
    invoke-interface {v0, v1}, Lbz0;->d(Llw;)V

    .line 101
    .line 102
    .line 103
    iget-object v1, p0, Lyw;->I:[Lbz0;

    .line 104
    .line 105
    aput-object v0, v1, v2

    .line 106
    .line 107
    add-int/lit8 v2, v2, 0x1

    .line 108
    .line 109
    move v1, v3

    .line 110
    goto :goto_2

    .line 111
    :cond_3
    return-void
.end method

.method public final e()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lyw;->q:I

    .line 3
    .line 4
    iput v0, p0, Lyw;->t:I

    .line 5
    .line 6
    return-void
.end method

.method public final g(Lwr0;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lyw;->G:Ldv;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ldv;->s(Lwr0;)V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Lyw;->J:Z

    .line 8
    .line 9
    invoke-virtual {p0}, Lyw;->e()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final h(Ldg0;)V
    .locals 50

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v1, Ldg0;->m:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v5, 0x0

    .line 12
    :goto_0
    iget-object v7, v0, Lyw;->d:Landroid/util/SparseArray;

    .line 13
    .line 14
    if-ge v5, v3, :cond_47

    .line 15
    .line 16
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v8

    .line 20
    check-cast v8, Ldg0;

    .line 21
    .line 22
    iget v9, v8, Lwd;->j:I

    .line 23
    .line 24
    const v10, 0x74726166

    .line 25
    .line 26
    .line 27
    if-ne v9, v10, :cond_45

    .line 28
    .line 29
    const v9, 0x74666864

    .line 30
    .line 31
    .line 32
    invoke-virtual {v8, v9}, Ldg0;->f(I)Leg0;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    iget-object v10, v8, Ldg0;->l:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    iget-object v9, v9, Leg0;->k:Lij0;

    .line 42
    .line 43
    const/16 v11, 0x8

    .line 44
    .line 45
    invoke-virtual {v9, v11}, Lij0;->F(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v9}, Lij0;->l()I

    .line 49
    .line 50
    .line 51
    move-result v12

    .line 52
    sget-object v13, Lsd;->a:[B

    .line 53
    .line 54
    invoke-virtual {v9}, Lij0;->l()I

    .line 55
    .line 56
    .line 57
    move-result v13

    .line 58
    invoke-virtual {v7, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    check-cast v7, Lxw;

    .line 63
    .line 64
    const/4 v13, 0x1

    .line 65
    if-nez v7, :cond_0

    .line 66
    .line 67
    move/from16 v16, v5

    .line 68
    .line 69
    const/4 v7, 0x0

    .line 70
    goto :goto_5

    .line 71
    :cond_0
    iget-object v14, v7, Lxw;->b:Lxy0;

    .line 72
    .line 73
    and-int/lit8 v15, v12, 0x1

    .line 74
    .line 75
    move/from16 v16, v5

    .line 76
    .line 77
    if-eqz v15, :cond_1

    .line 78
    .line 79
    invoke-virtual {v9}, Lij0;->z()J

    .line 80
    .line 81
    .line 82
    move-result-wide v4

    .line 83
    iput-wide v4, v14, Lxy0;->b:J

    .line 84
    .line 85
    iput-wide v4, v14, Lxy0;->c:J

    .line 86
    .line 87
    :cond_1
    iget-object v4, v7, Lxw;->e:Lyn;

    .line 88
    .line 89
    and-int/lit8 v5, v12, 0x2

    .line 90
    .line 91
    if-eqz v5, :cond_2

    .line 92
    .line 93
    invoke-virtual {v9}, Lij0;->l()I

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    sub-int/2addr v5, v13

    .line 98
    goto :goto_1

    .line 99
    :cond_2
    iget v5, v4, Lyn;->a:I

    .line 100
    .line 101
    :goto_1
    and-int/lit8 v17, v12, 0x8

    .line 102
    .line 103
    if-eqz v17, :cond_3

    .line 104
    .line 105
    invoke-virtual {v9}, Lij0;->l()I

    .line 106
    .line 107
    .line 108
    move-result v17

    .line 109
    move/from16 v15, v17

    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_3
    iget v15, v4, Lyn;->b:I

    .line 113
    .line 114
    :goto_2
    and-int/lit8 v18, v12, 0x10

    .line 115
    .line 116
    if-eqz v18, :cond_4

    .line 117
    .line 118
    invoke-virtual {v9}, Lij0;->l()I

    .line 119
    .line 120
    .line 121
    move-result v18

    .line 122
    move/from16 v6, v18

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_4
    iget v6, v4, Lyn;->c:I

    .line 126
    .line 127
    :goto_3
    and-int/lit8 v12, v12, 0x20

    .line 128
    .line 129
    if-eqz v12, :cond_5

    .line 130
    .line 131
    invoke-virtual {v9}, Lij0;->l()I

    .line 132
    .line 133
    .line 134
    move-result v4

    .line 135
    goto :goto_4

    .line 136
    :cond_5
    iget v4, v4, Lyn;->d:I

    .line 137
    .line 138
    :goto_4
    new-instance v9, Lyn;

    .line 139
    .line 140
    invoke-direct {v9, v5, v15, v6, v4}, Lyn;-><init>(IIII)V

    .line 141
    .line 142
    .line 143
    iput-object v9, v14, Lxy0;->a:Lyn;

    .line 144
    .line 145
    :goto_5
    if-nez v7, :cond_6

    .line 146
    .line 147
    move-object/from16 v25, v2

    .line 148
    .line 149
    move/from16 v26, v3

    .line 150
    .line 151
    goto/16 :goto_2e

    .line 152
    .line 153
    :cond_6
    iget-object v4, v7, Lxw;->b:Lxy0;

    .line 154
    .line 155
    iget-wide v5, v4, Lxy0;->p:J

    .line 156
    .line 157
    iget-boolean v9, v4, Lxy0;->q:Z

    .line 158
    .line 159
    invoke-virtual {v7}, Lxw;->e()V

    .line 160
    .line 161
    .line 162
    iput-boolean v13, v7, Lxw;->n:Z

    .line 163
    .line 164
    const v12, 0x74666474

    .line 165
    .line 166
    .line 167
    invoke-virtual {v8, v12}, Ldg0;->f(I)Leg0;

    .line 168
    .line 169
    .line 170
    move-result-object v12

    .line 171
    iget v14, v0, Lyw;->b:I

    .line 172
    .line 173
    if-eqz v12, :cond_8

    .line 174
    .line 175
    and-int/lit8 v15, v14, 0x2

    .line 176
    .line 177
    if-nez v15, :cond_8

    .line 178
    .line 179
    iget-object v5, v12, Leg0;->k:Lij0;

    .line 180
    .line 181
    invoke-virtual {v5, v11}, Lij0;->F(I)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v5}, Lij0;->l()I

    .line 185
    .line 186
    .line 187
    move-result v6

    .line 188
    invoke-static {v6}, Lsd;->d(I)I

    .line 189
    .line 190
    .line 191
    move-result v6

    .line 192
    if-ne v6, v13, :cond_7

    .line 193
    .line 194
    invoke-virtual {v5}, Lij0;->z()J

    .line 195
    .line 196
    .line 197
    move-result-wide v5

    .line 198
    goto :goto_6

    .line 199
    :cond_7
    invoke-virtual {v5}, Lij0;->v()J

    .line 200
    .line 201
    .line 202
    move-result-wide v5

    .line 203
    :goto_6
    iput-wide v5, v4, Lxy0;->p:J

    .line 204
    .line 205
    iput-boolean v13, v4, Lxy0;->q:Z

    .line 206
    .line 207
    goto :goto_7

    .line 208
    :cond_8
    iput-wide v5, v4, Lxy0;->p:J

    .line 209
    .line 210
    iput-boolean v9, v4, Lxy0;->q:Z

    .line 211
    .line 212
    :goto_7
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    const/4 v6, 0x0

    .line 217
    const/4 v9, 0x0

    .line 218
    const/4 v15, 0x0

    .line 219
    :goto_8
    const v13, 0x7472756e

    .line 220
    .line 221
    .line 222
    if-ge v15, v5, :cond_a

    .line 223
    .line 224
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object v20

    .line 228
    move-object/from16 v11, v20

    .line 229
    .line 230
    check-cast v11, Leg0;

    .line 231
    .line 232
    iget v12, v11, Lwd;->j:I

    .line 233
    .line 234
    if-ne v12, v13, :cond_9

    .line 235
    .line 236
    iget-object v11, v11, Leg0;->k:Lij0;

    .line 237
    .line 238
    const/16 v12, 0xc

    .line 239
    .line 240
    invoke-virtual {v11, v12}, Lij0;->F(I)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v11}, Lij0;->x()I

    .line 244
    .line 245
    .line 246
    move-result v11

    .line 247
    if-lez v11, :cond_9

    .line 248
    .line 249
    add-int/2addr v9, v11

    .line 250
    add-int/lit8 v6, v6, 0x1

    .line 251
    .line 252
    :cond_9
    add-int/lit8 v15, v15, 0x1

    .line 253
    .line 254
    const/16 v11, 0x8

    .line 255
    .line 256
    const/4 v13, 0x1

    .line 257
    goto :goto_8

    .line 258
    :cond_a
    const/4 v15, 0x0

    .line 259
    iput v15, v7, Lxw;->h:I

    .line 260
    .line 261
    iput v15, v7, Lxw;->g:I

    .line 262
    .line 263
    iput v15, v7, Lxw;->f:I

    .line 264
    .line 265
    iput v6, v4, Lxy0;->d:I

    .line 266
    .line 267
    iput v9, v4, Lxy0;->e:I

    .line 268
    .line 269
    iget-object v11, v4, Lxy0;->g:[I

    .line 270
    .line 271
    array-length v11, v11

    .line 272
    if-ge v11, v6, :cond_b

    .line 273
    .line 274
    new-array v11, v6, [J

    .line 275
    .line 276
    iput-object v11, v4, Lxy0;->f:[J

    .line 277
    .line 278
    new-array v6, v6, [I

    .line 279
    .line 280
    iput-object v6, v4, Lxy0;->g:[I

    .line 281
    .line 282
    :cond_b
    iget-object v6, v4, Lxy0;->h:[I

    .line 283
    .line 284
    array-length v6, v6

    .line 285
    if-ge v6, v9, :cond_c

    .line 286
    .line 287
    mul-int/lit8 v9, v9, 0x7d

    .line 288
    .line 289
    div-int/lit8 v9, v9, 0x64

    .line 290
    .line 291
    new-array v6, v9, [I

    .line 292
    .line 293
    iput-object v6, v4, Lxy0;->h:[I

    .line 294
    .line 295
    new-array v6, v9, [J

    .line 296
    .line 297
    iput-object v6, v4, Lxy0;->i:[J

    .line 298
    .line 299
    new-array v6, v9, [Z

    .line 300
    .line 301
    iput-object v6, v4, Lxy0;->j:[Z

    .line 302
    .line 303
    new-array v6, v9, [Z

    .line 304
    .line 305
    iput-object v6, v4, Lxy0;->l:[Z

    .line 306
    .line 307
    :cond_c
    const/4 v6, 0x0

    .line 308
    const/4 v9, 0x0

    .line 309
    const/4 v11, 0x0

    .line 310
    :goto_9
    const-wide/16 v21, 0x0

    .line 311
    .line 312
    if-ge v6, v5, :cond_26

    .line 313
    .line 314
    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    move-result-object v23

    .line 318
    const/16 v24, 0x10

    .line 319
    .line 320
    move-object/from16 v12, v23

    .line 321
    .line 322
    check-cast v12, Leg0;

    .line 323
    .line 324
    iget v15, v12, Lwd;->j:I

    .line 325
    .line 326
    if-ne v15, v13, :cond_25

    .line 327
    .line 328
    add-int/lit8 v15, v9, 0x1

    .line 329
    .line 330
    iget-object v12, v12, Leg0;->k:Lij0;

    .line 331
    .line 332
    const/16 v13, 0x8

    .line 333
    .line 334
    invoke-virtual {v12, v13}, Lij0;->F(I)V

    .line 335
    .line 336
    .line 337
    invoke-virtual {v12}, Lij0;->l()I

    .line 338
    .line 339
    .line 340
    move-result v13

    .line 341
    sget-object v25, Lsd;->a:[B

    .line 342
    .line 343
    move-object/from16 v25, v2

    .line 344
    .line 345
    iget-object v2, v7, Lxw;->d:Lcz0;

    .line 346
    .line 347
    iget-object v2, v2, Lcz0;->a:Lvy0;

    .line 348
    .line 349
    move/from16 v26, v3

    .line 350
    .line 351
    iget-object v3, v4, Lxy0;->a:Lyn;

    .line 352
    .line 353
    sget-object v27, Lb11;->a:Ljava/lang/String;

    .line 354
    .line 355
    move/from16 v27, v5

    .line 356
    .line 357
    iget-object v5, v4, Lxy0;->g:[I

    .line 358
    .line 359
    invoke-virtual {v12}, Lij0;->x()I

    .line 360
    .line 361
    .line 362
    move-result v28

    .line 363
    aput v28, v5, v9

    .line 364
    .line 365
    iget-object v5, v4, Lxy0;->f:[J

    .line 366
    .line 367
    move-object/from16 v29, v5

    .line 368
    .line 369
    move/from16 v28, v6

    .line 370
    .line 371
    iget-wide v5, v4, Lxy0;->b:J

    .line 372
    .line 373
    aput-wide v5, v29, v9

    .line 374
    .line 375
    and-int/lit8 v30, v13, 0x1

    .line 376
    .line 377
    if-eqz v30, :cond_d

    .line 378
    .line 379
    move-wide/from16 v30, v5

    .line 380
    .line 381
    invoke-virtual {v12}, Lij0;->l()I

    .line 382
    .line 383
    .line 384
    move-result v5

    .line 385
    int-to-long v5, v5

    .line 386
    add-long v5, v30, v5

    .line 387
    .line 388
    aput-wide v5, v29, v9

    .line 389
    .line 390
    :cond_d
    and-int/lit8 v5, v13, 0x4

    .line 391
    .line 392
    if-eqz v5, :cond_e

    .line 393
    .line 394
    const/4 v5, 0x1

    .line 395
    goto :goto_a

    .line 396
    :cond_e
    const/4 v5, 0x0

    .line 397
    :goto_a
    iget v6, v3, Lyn;->d:I

    .line 398
    .line 399
    if-eqz v5, :cond_f

    .line 400
    .line 401
    invoke-virtual {v12}, Lij0;->l()I

    .line 402
    .line 403
    .line 404
    move-result v6

    .line 405
    :cond_f
    move/from16 v29, v5

    .line 406
    .line 407
    and-int/lit16 v5, v13, 0x100

    .line 408
    .line 409
    if-eqz v5, :cond_10

    .line 410
    .line 411
    const/4 v5, 0x1

    .line 412
    goto :goto_b

    .line 413
    :cond_10
    const/4 v5, 0x0

    .line 414
    :goto_b
    move/from16 v30, v5

    .line 415
    .line 416
    and-int/lit16 v5, v13, 0x200

    .line 417
    .line 418
    if-eqz v5, :cond_11

    .line 419
    .line 420
    const/4 v5, 0x1

    .line 421
    goto :goto_c

    .line 422
    :cond_11
    const/4 v5, 0x0

    .line 423
    :goto_c
    move/from16 v31, v5

    .line 424
    .line 425
    and-int/lit16 v5, v13, 0x400

    .line 426
    .line 427
    if-eqz v5, :cond_12

    .line 428
    .line 429
    const/4 v5, 0x1

    .line 430
    goto :goto_d

    .line 431
    :cond_12
    const/4 v5, 0x0

    .line 432
    :goto_d
    and-int/lit16 v13, v13, 0x800

    .line 433
    .line 434
    if-eqz v13, :cond_13

    .line 435
    .line 436
    const/4 v13, 0x1

    .line 437
    :goto_e
    move/from16 v32, v5

    .line 438
    .line 439
    goto :goto_f

    .line 440
    :cond_13
    const/4 v13, 0x0

    .line 441
    goto :goto_e

    .line 442
    :goto_f
    iget-object v5, v2, Lvy0;->i:Lw40;

    .line 443
    .line 444
    move/from16 v33, v6

    .line 445
    .line 446
    iget-object v6, v2, Lvy0;->j:Lw40;

    .line 447
    .line 448
    move/from16 v34, v9

    .line 449
    .line 450
    if-eqz v5, :cond_17

    .line 451
    .line 452
    iget v9, v5, Lw40;->j:I

    .line 453
    .line 454
    move/from16 v35, v11

    .line 455
    .line 456
    const/4 v11, 0x1

    .line 457
    if-ne v9, v11, :cond_14

    .line 458
    .line 459
    if-nez v6, :cond_15

    .line 460
    .line 461
    :cond_14
    move-object v5, v10

    .line 462
    :goto_10
    move-object/from16 v17, v12

    .line 463
    .line 464
    goto :goto_12

    .line 465
    :cond_15
    const/4 v9, 0x0

    .line 466
    invoke-virtual {v5, v9}, Lw40;->a(I)J

    .line 467
    .line 468
    .line 469
    move-result-wide v36

    .line 470
    cmp-long v11, v36, v21

    .line 471
    .line 472
    if-nez v11, :cond_16

    .line 473
    .line 474
    move-object v5, v10

    .line 475
    move-object/from16 v17, v12

    .line 476
    .line 477
    goto :goto_11

    .line 478
    :cond_16
    invoke-virtual {v5, v9}, Lw40;->a(I)J

    .line 479
    .line 480
    .line 481
    move-result-wide v36

    .line 482
    move-object v5, v10

    .line 483
    iget-wide v9, v2, Lvy0;->d:J

    .line 484
    .line 485
    sget-object v44, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 486
    .line 487
    const-wide/32 v38, 0xf4240

    .line 488
    .line 489
    .line 490
    move-wide/from16 v40, v9

    .line 491
    .line 492
    move-object/from16 v42, v44

    .line 493
    .line 494
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 495
    .line 496
    .line 497
    move-result-wide v9

    .line 498
    const/4 v11, 0x0

    .line 499
    invoke-virtual {v6, v11}, Lw40;->a(I)J

    .line 500
    .line 501
    .line 502
    move-result-wide v38

    .line 503
    const-wide/32 v40, 0xf4240

    .line 504
    .line 505
    .line 506
    move-object/from16 v17, v12

    .line 507
    .line 508
    iget-wide v11, v2, Lvy0;->c:J

    .line 509
    .line 510
    move-wide/from16 v42, v11

    .line 511
    .line 512
    invoke-static/range {v38 .. v44}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 513
    .line 514
    .line 515
    move-result-wide v11

    .line 516
    add-long/2addr v9, v11

    .line 517
    iget-wide v11, v2, Lvy0;->e:J

    .line 518
    .line 519
    cmp-long v9, v9, v11

    .line 520
    .line 521
    if-ltz v9, :cond_18

    .line 522
    .line 523
    const/4 v9, 0x0

    .line 524
    :goto_11
    invoke-virtual {v6, v9}, Lw40;->a(I)J

    .line 525
    .line 526
    .line 527
    move-result-wide v21

    .line 528
    goto :goto_12

    .line 529
    :cond_17
    move-object v5, v10

    .line 530
    move/from16 v35, v11

    .line 531
    .line 532
    goto :goto_10

    .line 533
    :cond_18
    :goto_12
    iget-object v6, v4, Lxy0;->h:[I

    .line 534
    .line 535
    iget-object v10, v4, Lxy0;->i:[J

    .line 536
    .line 537
    iget-object v11, v4, Lxy0;->j:[Z

    .line 538
    .line 539
    iget v12, v2, Lvy0;->b:I

    .line 540
    .line 541
    const/4 v9, 0x2

    .line 542
    if-ne v12, v9, :cond_19

    .line 543
    .line 544
    and-int/lit8 v9, v14, 0x1

    .line 545
    .line 546
    if-eqz v9, :cond_19

    .line 547
    .line 548
    const/4 v9, 0x1

    .line 549
    goto :goto_13

    .line 550
    :cond_19
    const/4 v9, 0x0

    .line 551
    :goto_13
    iget-object v12, v4, Lxy0;->g:[I

    .line 552
    .line 553
    aget v12, v12, v34

    .line 554
    .line 555
    add-int v12, v35, v12

    .line 556
    .line 557
    move-object/from16 v44, v5

    .line 558
    .line 559
    move-object/from16 v23, v6

    .line 560
    .line 561
    iget-wide v5, v2, Lvy0;->c:J

    .line 562
    .line 563
    move-wide/from16 v41, v5

    .line 564
    .line 565
    iget-wide v5, v4, Lxy0;->p:J

    .line 566
    .line 567
    move/from16 v2, v35

    .line 568
    .line 569
    :goto_14
    if-ge v2, v12, :cond_24

    .line 570
    .line 571
    if-eqz v30, :cond_1a

    .line 572
    .line 573
    invoke-virtual/range {v17 .. v17}, Lij0;->l()I

    .line 574
    .line 575
    .line 576
    move-result v34

    .line 577
    move/from16 v45, v34

    .line 578
    .line 579
    move/from16 v34, v2

    .line 580
    .line 581
    move/from16 v2, v45

    .line 582
    .line 583
    :goto_15
    move/from16 v45, v9

    .line 584
    .line 585
    goto :goto_16

    .line 586
    :cond_1a
    move/from16 v34, v2

    .line 587
    .line 588
    iget v2, v3, Lyn;->b:I

    .line 589
    .line 590
    goto :goto_15

    .line 591
    :goto_16
    const-string v9, "Unexpected negative value: "

    .line 592
    .line 593
    if-ltz v2, :cond_23

    .line 594
    .line 595
    if-eqz v31, :cond_1b

    .line 596
    .line 597
    invoke-virtual/range {v17 .. v17}, Lij0;->l()I

    .line 598
    .line 599
    .line 600
    move-result v35

    .line 601
    move-object/from16 v46, v10

    .line 602
    .line 603
    move/from16 v10, v35

    .line 604
    .line 605
    goto :goto_17

    .line 606
    :cond_1b
    move-object/from16 v46, v10

    .line 607
    .line 608
    iget v10, v3, Lyn;->c:I

    .line 609
    .line 610
    :goto_17
    if-ltz v10, :cond_22

    .line 611
    .line 612
    if-eqz v32, :cond_1c

    .line 613
    .line 614
    invoke-virtual/range {v17 .. v17}, Lij0;->l()I

    .line 615
    .line 616
    .line 617
    move-result v9

    .line 618
    goto :goto_18

    .line 619
    :cond_1c
    if-nez v34, :cond_1d

    .line 620
    .line 621
    if-eqz v29, :cond_1d

    .line 622
    .line 623
    move/from16 v9, v33

    .line 624
    .line 625
    goto :goto_18

    .line 626
    :cond_1d
    iget v9, v3, Lyn;->d:I

    .line 627
    .line 628
    :goto_18
    if-eqz v13, :cond_1e

    .line 629
    .line 630
    invoke-virtual/range {v17 .. v17}, Lij0;->l()I

    .line 631
    .line 632
    .line 633
    move-result v35

    .line 634
    move-object/from16 v47, v3

    .line 635
    .line 636
    move/from16 v3, v35

    .line 637
    .line 638
    :goto_19
    move-object/from16 v48, v11

    .line 639
    .line 640
    move/from16 v49, v12

    .line 641
    .line 642
    goto :goto_1a

    .line 643
    :cond_1e
    move-object/from16 v47, v3

    .line 644
    .line 645
    const/4 v3, 0x0

    .line 646
    goto :goto_19

    .line 647
    :goto_1a
    int-to-long v11, v3

    .line 648
    add-long/2addr v11, v5

    .line 649
    sub-long v37, v11, v21

    .line 650
    .line 651
    const-wide/32 v39, 0xf4240

    .line 652
    .line 653
    .line 654
    sget-object v43, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 655
    .line 656
    invoke-static/range {v37 .. v43}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 657
    .line 658
    .line 659
    move-result-wide v11

    .line 660
    aput-wide v11, v46, v34

    .line 661
    .line 662
    iget-boolean v3, v4, Lxy0;->q:Z

    .line 663
    .line 664
    if-nez v3, :cond_1f

    .line 665
    .line 666
    iget-object v3, v7, Lxw;->d:Lcz0;

    .line 667
    .line 668
    move-wide/from16 v37, v11

    .line 669
    .line 670
    iget-wide v11, v3, Lcz0;->g:J

    .line 671
    .line 672
    add-long v11, v37, v11

    .line 673
    .line 674
    aput-wide v11, v46, v34

    .line 675
    .line 676
    :cond_1f
    aput v10, v23, v34

    .line 677
    .line 678
    shr-int/lit8 v3, v9, 0x10

    .line 679
    .line 680
    const/16 v19, 0x1

    .line 681
    .line 682
    and-int/lit8 v3, v3, 0x1

    .line 683
    .line 684
    if-nez v3, :cond_21

    .line 685
    .line 686
    if-eqz v45, :cond_20

    .line 687
    .line 688
    if-nez v34, :cond_21

    .line 689
    .line 690
    :cond_20
    const/4 v3, 0x1

    .line 691
    goto :goto_1b

    .line 692
    :cond_21
    const/4 v3, 0x0

    .line 693
    :goto_1b
    aput-boolean v3, v48, v34

    .line 694
    .line 695
    int-to-long v2, v2

    .line 696
    add-long/2addr v5, v2

    .line 697
    add-int/lit8 v2, v34, 0x1

    .line 698
    .line 699
    move/from16 v9, v45

    .line 700
    .line 701
    move-object/from16 v10, v46

    .line 702
    .line 703
    move-object/from16 v3, v47

    .line 704
    .line 705
    move-object/from16 v11, v48

    .line 706
    .line 707
    move/from16 v12, v49

    .line 708
    .line 709
    goto/16 :goto_14

    .line 710
    .line 711
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    .line 712
    .line 713
    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 714
    .line 715
    .line 716
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 717
    .line 718
    .line 719
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 720
    .line 721
    .line 722
    move-result-object v0

    .line 723
    const/4 v1, 0x0

    .line 724
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 725
    .line 726
    .line 727
    move-result-object v0

    .line 728
    throw v0

    .line 729
    :cond_23
    const/4 v1, 0x0

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    .line 731
    .line 732
    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 733
    .line 734
    .line 735
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 736
    .line 737
    .line 738
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 743
    .line 744
    .line 745
    move-result-object v0

    .line 746
    throw v0

    .line 747
    :cond_24
    move/from16 v49, v12

    .line 748
    .line 749
    iput-wide v5, v4, Lxy0;->p:J

    .line 750
    .line 751
    move v9, v15

    .line 752
    move/from16 v11, v49

    .line 753
    .line 754
    goto :goto_1c

    .line 755
    :cond_25
    move-object/from16 v25, v2

    .line 756
    .line 757
    move/from16 v26, v3

    .line 758
    .line 759
    move/from16 v27, v5

    .line 760
    .line 761
    move/from16 v28, v6

    .line 762
    .line 763
    move/from16 v34, v9

    .line 764
    .line 765
    move-object/from16 v44, v10

    .line 766
    .line 767
    move/from16 v35, v11

    .line 768
    .line 769
    :goto_1c
    add-int/lit8 v6, v28, 0x1

    .line 770
    .line 771
    move-object/from16 v2, v25

    .line 772
    .line 773
    move/from16 v3, v26

    .line 774
    .line 775
    move/from16 v5, v27

    .line 776
    .line 777
    move-object/from16 v10, v44

    .line 778
    .line 779
    const v13, 0x7472756e

    .line 780
    .line 781
    .line 782
    goto/16 :goto_9

    .line 783
    .line 784
    :cond_26
    move-object/from16 v25, v2

    .line 785
    .line 786
    move/from16 v26, v3

    .line 787
    .line 788
    move-object/from16 v44, v10

    .line 789
    .line 790
    const/16 v24, 0x10

    .line 791
    .line 792
    iget-object v2, v7, Lxw;->d:Lcz0;

    .line 793
    .line 794
    iget-object v2, v2, Lcz0;->a:Lvy0;

    .line 795
    .line 796
    iget-object v3, v4, Lxy0;->a:Lyn;

    .line 797
    .line 798
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 799
    .line 800
    .line 801
    iget v3, v3, Lyn;->a:I

    .line 802
    .line 803
    iget-object v2, v2, Lvy0;->n:[Lwy0;

    .line 804
    .line 805
    if-nez v2, :cond_27

    .line 806
    .line 807
    const/4 v2, 0x0

    .line 808
    goto :goto_1d

    .line 809
    :cond_27
    aget-object v2, v2, v3

    .line 810
    .line 811
    :goto_1d
    const v3, 0x7361697a

    .line 812
    .line 813
    .line 814
    invoke-virtual {v8, v3}, Ldg0;->f(I)Leg0;

    .line 815
    .line 816
    .line 817
    move-result-object v3

    .line 818
    if-eqz v3, :cond_2e

    .line 819
    .line 820
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 821
    .line 822
    .line 823
    iget-object v3, v3, Leg0;->k:Lij0;

    .line 824
    .line 825
    iget v5, v2, Lwy0;->d:I

    .line 826
    .line 827
    const/16 v13, 0x8

    .line 828
    .line 829
    invoke-virtual {v3, v13}, Lij0;->F(I)V

    .line 830
    .line 831
    .line 832
    invoke-virtual {v3}, Lij0;->l()I

    .line 833
    .line 834
    .line 835
    move-result v6

    .line 836
    sget-object v7, Lsd;->a:[B

    .line 837
    .line 838
    const/4 v11, 0x1

    .line 839
    and-int/2addr v6, v11

    .line 840
    if-ne v6, v11, :cond_28

    .line 841
    .line 842
    invoke-virtual {v3, v13}, Lij0;->G(I)V

    .line 843
    .line 844
    .line 845
    :cond_28
    invoke-virtual {v3}, Lij0;->t()I

    .line 846
    .line 847
    .line 848
    move-result v6

    .line 849
    invoke-virtual {v3}, Lij0;->x()I

    .line 850
    .line 851
    .line 852
    move-result v7

    .line 853
    iget v9, v4, Lxy0;->e:I

    .line 854
    .line 855
    if-gt v7, v9, :cond_2d

    .line 856
    .line 857
    if-nez v6, :cond_2b

    .line 858
    .line 859
    iget-object v6, v4, Lxy0;->l:[Z

    .line 860
    .line 861
    const/4 v9, 0x0

    .line 862
    const/4 v15, 0x0

    .line 863
    :goto_1e
    if-ge v15, v7, :cond_2a

    .line 864
    .line 865
    invoke-virtual {v3}, Lij0;->t()I

    .line 866
    .line 867
    .line 868
    move-result v10

    .line 869
    add-int/2addr v9, v10

    .line 870
    if-le v10, v5, :cond_29

    .line 871
    .line 872
    const/4 v10, 0x1

    .line 873
    goto :goto_1f

    .line 874
    :cond_29
    const/4 v10, 0x0

    .line 875
    :goto_1f
    aput-boolean v10, v6, v15

    .line 876
    .line 877
    add-int/lit8 v15, v15, 0x1

    .line 878
    .line 879
    goto :goto_1e

    .line 880
    :cond_2a
    const/4 v11, 0x0

    .line 881
    goto :goto_21

    .line 882
    :cond_2b
    if-le v6, v5, :cond_2c

    .line 883
    .line 884
    const/4 v15, 0x1

    .line 885
    goto :goto_20

    .line 886
    :cond_2c
    const/4 v15, 0x0

    .line 887
    :goto_20
    mul-int v9, v6, v7

    .line 888
    .line 889
    iget-object v3, v4, Lxy0;->l:[Z

    .line 890
    .line 891
    const/4 v11, 0x0

    .line 892
    invoke-static {v3, v11, v7, v15}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 893
    .line 894
    .line 895
    :goto_21
    iget-object v3, v4, Lxy0;->l:[Z

    .line 896
    .line 897
    iget v5, v4, Lxy0;->e:I

    .line 898
    .line 899
    invoke-static {v3, v7, v5, v11}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 900
    .line 901
    .line 902
    if-lez v9, :cond_2e

    .line 903
    .line 904
    iget-object v3, v4, Lxy0;->n:Lij0;

    .line 905
    .line 906
    invoke-virtual {v3, v9}, Lij0;->C(I)V

    .line 907
    .line 908
    .line 909
    const/4 v11, 0x1

    .line 910
    iput-boolean v11, v4, Lxy0;->k:Z

    .line 911
    .line 912
    iput-boolean v11, v4, Lxy0;->o:Z

    .line 913
    .line 914
    goto :goto_22

    .line 915
    :cond_2d
    const-string v0, "Saiz sample count "

    .line 916
    .line 917
    const-string v1, " is greater than fragment sample count"

    .line 918
    .line 919
    invoke-static {v7, v0, v1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 920
    .line 921
    .line 922
    move-result-object v0

    .line 923
    iget v1, v4, Lxy0;->e:I

    .line 924
    .line 925
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 926
    .line 927
    .line 928
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    const/4 v1, 0x0

    .line 933
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 934
    .line 935
    .line 936
    move-result-object v0

    .line 937
    throw v0

    .line 938
    :cond_2e
    :goto_22
    const v3, 0x7361696f

    .line 939
    .line 940
    .line 941
    invoke-virtual {v8, v3}, Ldg0;->f(I)Leg0;

    .line 942
    .line 943
    .line 944
    move-result-object v3

    .line 945
    if-eqz v3, :cond_31

    .line 946
    .line 947
    iget-object v3, v3, Leg0;->k:Lij0;

    .line 948
    .line 949
    const/16 v13, 0x8

    .line 950
    .line 951
    invoke-virtual {v3, v13}, Lij0;->F(I)V

    .line 952
    .line 953
    .line 954
    invoke-virtual {v3}, Lij0;->l()I

    .line 955
    .line 956
    .line 957
    move-result v5

    .line 958
    sget-object v6, Lsd;->a:[B

    .line 959
    .line 960
    and-int/lit8 v6, v5, 0x1

    .line 961
    .line 962
    const/4 v11, 0x1

    .line 963
    if-ne v6, v11, :cond_2f

    .line 964
    .line 965
    invoke-virtual {v3, v13}, Lij0;->G(I)V

    .line 966
    .line 967
    .line 968
    :cond_2f
    invoke-virtual {v3}, Lij0;->x()I

    .line 969
    .line 970
    .line 971
    move-result v6

    .line 972
    if-ne v6, v11, :cond_32

    .line 973
    .line 974
    invoke-static {v5}, Lsd;->d(I)I

    .line 975
    .line 976
    .line 977
    move-result v5

    .line 978
    iget-wide v6, v4, Lxy0;->c:J

    .line 979
    .line 980
    if-nez v5, :cond_30

    .line 981
    .line 982
    invoke-virtual {v3}, Lij0;->v()J

    .line 983
    .line 984
    .line 985
    move-result-wide v9

    .line 986
    goto :goto_23

    .line 987
    :cond_30
    invoke-virtual {v3}, Lij0;->z()J

    .line 988
    .line 989
    .line 990
    move-result-wide v9

    .line 991
    :goto_23
    add-long/2addr v6, v9

    .line 992
    iput-wide v6, v4, Lxy0;->c:J

    .line 993
    .line 994
    :cond_31
    const/4 v3, 0x0

    .line 995
    goto :goto_24

    .line 996
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    .line 997
    .line 998
    const-string v1, "Unexpected saio entry count: "

    .line 999
    .line 1000
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1001
    .line 1002
    .line 1003
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1004
    .line 1005
    .line 1006
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1007
    .line 1008
    .line 1009
    move-result-object v0

    .line 1010
    const/4 v3, 0x0

    .line 1011
    invoke-static {v0, v3}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 1012
    .line 1013
    .line 1014
    move-result-object v0

    .line 1015
    throw v0

    .line 1016
    :goto_24
    const v5, 0x73656e63

    .line 1017
    .line 1018
    .line 1019
    invoke-virtual {v8, v5}, Ldg0;->f(I)Leg0;

    .line 1020
    .line 1021
    .line 1022
    move-result-object v5

    .line 1023
    if-eqz v5, :cond_33

    .line 1024
    .line 1025
    iget-object v5, v5, Leg0;->k:Lij0;

    .line 1026
    .line 1027
    const/4 v15, 0x0

    .line 1028
    invoke-static {v5, v15, v4}, Lyw;->i(Lij0;ILxy0;)V

    .line 1029
    .line 1030
    .line 1031
    :cond_33
    if-eqz v2, :cond_34

    .line 1032
    .line 1033
    iget-object v2, v2, Lwy0;->b:Ljava/lang/String;

    .line 1034
    .line 1035
    move-object v7, v2

    .line 1036
    goto :goto_25

    .line 1037
    :cond_34
    move-object v7, v3

    .line 1038
    :goto_25
    move-object v2, v3

    .line 1039
    move-object v5, v2

    .line 1040
    const/4 v6, 0x0

    .line 1041
    :goto_26
    invoke-virtual/range {v44 .. v44}, Ljava/util/ArrayList;->size()I

    .line 1042
    .line 1043
    .line 1044
    move-result v8

    .line 1045
    if-ge v6, v8, :cond_37

    .line 1046
    .line 1047
    move-object/from16 v13, v44

    .line 1048
    .line 1049
    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1050
    .line 1051
    .line 1052
    move-result-object v8

    .line 1053
    check-cast v8, Leg0;

    .line 1054
    .line 1055
    iget-object v9, v8, Leg0;->k:Lij0;

    .line 1056
    .line 1057
    iget v8, v8, Lwd;->j:I

    .line 1058
    .line 1059
    const v10, 0x73626770

    .line 1060
    .line 1061
    .line 1062
    const v11, 0x73656967

    .line 1063
    .line 1064
    .line 1065
    if-ne v8, v10, :cond_35

    .line 1066
    .line 1067
    const/16 v12, 0xc

    .line 1068
    .line 1069
    invoke-virtual {v9, v12}, Lij0;->F(I)V

    .line 1070
    .line 1071
    .line 1072
    invoke-virtual {v9}, Lij0;->l()I

    .line 1073
    .line 1074
    .line 1075
    move-result v8

    .line 1076
    if-ne v8, v11, :cond_36

    .line 1077
    .line 1078
    move-object v2, v9

    .line 1079
    goto :goto_27

    .line 1080
    :cond_35
    const/16 v12, 0xc

    .line 1081
    .line 1082
    const v10, 0x73677064

    .line 1083
    .line 1084
    .line 1085
    if-ne v8, v10, :cond_36

    .line 1086
    .line 1087
    invoke-virtual {v9, v12}, Lij0;->F(I)V

    .line 1088
    .line 1089
    .line 1090
    invoke-virtual {v9}, Lij0;->l()I

    .line 1091
    .line 1092
    .line 1093
    move-result v8

    .line 1094
    if-ne v8, v11, :cond_36

    .line 1095
    .line 1096
    move-object v5, v9

    .line 1097
    :cond_36
    :goto_27
    add-int/lit8 v6, v6, 0x1

    .line 1098
    .line 1099
    move-object/from16 v44, v13

    .line 1100
    .line 1101
    goto :goto_26

    .line 1102
    :cond_37
    move-object/from16 v13, v44

    .line 1103
    .line 1104
    if-eqz v2, :cond_42

    .line 1105
    .line 1106
    if-nez v5, :cond_38

    .line 1107
    .line 1108
    goto/16 :goto_2b

    .line 1109
    .line 1110
    :cond_38
    const/16 v6, 0x8

    .line 1111
    .line 1112
    invoke-virtual {v2, v6}, Lij0;->F(I)V

    .line 1113
    .line 1114
    .line 1115
    invoke-virtual {v2}, Lij0;->l()I

    .line 1116
    .line 1117
    .line 1118
    move-result v8

    .line 1119
    invoke-static {v8}, Lsd;->d(I)I

    .line 1120
    .line 1121
    .line 1122
    move-result v8

    .line 1123
    const/4 v9, 0x4

    .line 1124
    invoke-virtual {v2, v9}, Lij0;->G(I)V

    .line 1125
    .line 1126
    .line 1127
    const/4 v11, 0x1

    .line 1128
    if-ne v8, v11, :cond_39

    .line 1129
    .line 1130
    invoke-virtual {v2, v9}, Lij0;->G(I)V

    .line 1131
    .line 1132
    .line 1133
    :cond_39
    invoke-virtual {v2}, Lij0;->l()I

    .line 1134
    .line 1135
    .line 1136
    move-result v2

    .line 1137
    if-ne v2, v11, :cond_41

    .line 1138
    .line 1139
    invoke-virtual {v5, v6}, Lij0;->F(I)V

    .line 1140
    .line 1141
    .line 1142
    invoke-virtual {v5}, Lij0;->l()I

    .line 1143
    .line 1144
    .line 1145
    move-result v2

    .line 1146
    invoke-static {v2}, Lsd;->d(I)I

    .line 1147
    .line 1148
    .line 1149
    move-result v2

    .line 1150
    invoke-virtual {v5, v9}, Lij0;->G(I)V

    .line 1151
    .line 1152
    .line 1153
    if-lt v2, v11, :cond_3a

    .line 1154
    .line 1155
    invoke-virtual {v5}, Lij0;->v()J

    .line 1156
    .line 1157
    .line 1158
    move-result-wide v10

    .line 1159
    :goto_28
    const/4 v6, 0x2

    .line 1160
    goto :goto_29

    .line 1161
    :cond_3a
    move-wide/from16 v10, v21

    .line 1162
    .line 1163
    goto :goto_28

    .line 1164
    :goto_29
    if-lt v2, v6, :cond_3b

    .line 1165
    .line 1166
    invoke-virtual {v5, v9}, Lij0;->G(I)V

    .line 1167
    .line 1168
    .line 1169
    :cond_3b
    invoke-virtual {v5}, Lij0;->v()J

    .line 1170
    .line 1171
    .line 1172
    move-result-wide v17

    .line 1173
    const-wide/16 v27, 0x1

    .line 1174
    .line 1175
    cmp-long v6, v17, v27

    .line 1176
    .line 1177
    if-nez v6, :cond_40

    .line 1178
    .line 1179
    const/4 v6, 0x1

    .line 1180
    if-lt v2, v6, :cond_3c

    .line 1181
    .line 1182
    cmp-long v2, v10, v21

    .line 1183
    .line 1184
    if-nez v2, :cond_3c

    .line 1185
    .line 1186
    invoke-virtual {v5, v9}, Lij0;->G(I)V

    .line 1187
    .line 1188
    .line 1189
    :cond_3c
    invoke-virtual {v5, v6}, Lij0;->G(I)V

    .line 1190
    .line 1191
    .line 1192
    invoke-virtual {v5}, Lij0;->t()I

    .line 1193
    .line 1194
    .line 1195
    move-result v2

    .line 1196
    and-int/lit16 v8, v2, 0xf0

    .line 1197
    .line 1198
    shr-int/lit8 v10, v8, 0x4

    .line 1199
    .line 1200
    and-int/lit8 v11, v2, 0xf

    .line 1201
    .line 1202
    invoke-virtual {v5}, Lij0;->t()I

    .line 1203
    .line 1204
    .line 1205
    move-result v2

    .line 1206
    if-ne v2, v6, :cond_3d

    .line 1207
    .line 1208
    const/4 v6, 0x1

    .line 1209
    goto :goto_2a

    .line 1210
    :cond_3d
    const/4 v6, 0x0

    .line 1211
    :goto_2a
    if-nez v6, :cond_3e

    .line 1212
    .line 1213
    goto :goto_2b

    .line 1214
    :cond_3e
    invoke-virtual {v5}, Lij0;->t()I

    .line 1215
    .line 1216
    .line 1217
    move-result v8

    .line 1218
    move/from16 v2, v24

    .line 1219
    .line 1220
    new-array v9, v2, [B

    .line 1221
    .line 1222
    const/4 v15, 0x0

    .line 1223
    invoke-virtual {v5, v9, v15, v2}, Lij0;->j([BII)V

    .line 1224
    .line 1225
    .line 1226
    if-nez v8, :cond_3f

    .line 1227
    .line 1228
    invoke-virtual {v5}, Lij0;->t()I

    .line 1229
    .line 1230
    .line 1231
    move-result v2

    .line 1232
    new-array v3, v2, [B

    .line 1233
    .line 1234
    invoke-virtual {v5, v3, v15, v2}, Lij0;->j([BII)V

    .line 1235
    .line 1236
    .line 1237
    :cond_3f
    move-object v12, v3

    .line 1238
    const/4 v2, 0x1

    .line 1239
    iput-boolean v2, v4, Lxy0;->k:Z

    .line 1240
    .line 1241
    new-instance v5, Lwy0;

    .line 1242
    .line 1243
    invoke-direct/range {v5 .. v12}, Lwy0;-><init>(ZLjava/lang/String;I[BII[B)V

    .line 1244
    .line 1245
    .line 1246
    iput-object v5, v4, Lxy0;->m:Lwy0;

    .line 1247
    .line 1248
    goto :goto_2b

    .line 1249
    :cond_40
    const-string v0, "Entry count in sgpd != 1 (unsupported)."

    .line 1250
    .line 1251
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 1252
    .line 1253
    .line 1254
    move-result-object v0

    .line 1255
    throw v0

    .line 1256
    :cond_41
    const-string v0, "Entry count in sbgp != 1 (unsupported)."

    .line 1257
    .line 1258
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 1259
    .line 1260
    .line 1261
    move-result-object v0

    .line 1262
    throw v0

    .line 1263
    :cond_42
    :goto_2b
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 1264
    .line 1265
    .line 1266
    move-result v2

    .line 1267
    const/4 v3, 0x0

    .line 1268
    :goto_2c
    if-ge v3, v2, :cond_46

    .line 1269
    .line 1270
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v5

    .line 1274
    check-cast v5, Leg0;

    .line 1275
    .line 1276
    iget v6, v5, Lwd;->j:I

    .line 1277
    .line 1278
    const v7, 0x75756964

    .line 1279
    .line 1280
    .line 1281
    if-ne v6, v7, :cond_44

    .line 1282
    .line 1283
    iget-object v5, v5, Leg0;->k:Lij0;

    .line 1284
    .line 1285
    const/16 v6, 0x8

    .line 1286
    .line 1287
    invoke-virtual {v5, v6}, Lij0;->F(I)V

    .line 1288
    .line 1289
    .line 1290
    iget-object v7, v0, Lyw;->h:[B

    .line 1291
    .line 1292
    const/16 v8, 0x10

    .line 1293
    .line 1294
    const/4 v15, 0x0

    .line 1295
    invoke-virtual {v5, v7, v15, v8}, Lij0;->j([BII)V

    .line 1296
    .line 1297
    .line 1298
    sget-object v9, Lyw;->N:[B

    .line 1299
    .line 1300
    invoke-static {v7, v9}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1301
    .line 1302
    .line 1303
    move-result v7

    .line 1304
    if-nez v7, :cond_43

    .line 1305
    .line 1306
    goto :goto_2d

    .line 1307
    :cond_43
    invoke-static {v5, v8, v4}, Lyw;->i(Lij0;ILxy0;)V

    .line 1308
    .line 1309
    .line 1310
    goto :goto_2d

    .line 1311
    :cond_44
    const/16 v6, 0x8

    .line 1312
    .line 1313
    const/16 v8, 0x10

    .line 1314
    .line 1315
    const/4 v15, 0x0

    .line 1316
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    .line 1317
    .line 1318
    goto :goto_2c

    .line 1319
    :cond_45
    move-object/from16 v25, v2

    .line 1320
    .line 1321
    move/from16 v26, v3

    .line 1322
    .line 1323
    move/from16 v16, v5

    .line 1324
    .line 1325
    :cond_46
    :goto_2e
    const/4 v15, 0x0

    .line 1326
    add-int/lit8 v5, v16, 0x1

    .line 1327
    .line 1328
    move-object/from16 v2, v25

    .line 1329
    .line 1330
    move/from16 v3, v26

    .line 1331
    .line 1332
    goto/16 :goto_0

    .line 1333
    .line 1334
    :cond_47
    const/4 v3, 0x0

    .line 1335
    const/4 v15, 0x0

    .line 1336
    iget-object v1, v1, Ldg0;->l:Ljava/util/ArrayList;

    .line 1337
    .line 1338
    invoke-static {v1}, Lyw;->f(Ljava/util/List;)Lgq;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v1

    .line 1342
    if-eqz v1, :cond_4b

    .line 1343
    .line 1344
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    .line 1345
    .line 1346
    .line 1347
    move-result v2

    .line 1348
    move v4, v15

    .line 1349
    :goto_2f
    if-ge v4, v2, :cond_4b

    .line 1350
    .line 1351
    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1352
    .line 1353
    .line 1354
    move-result-object v5

    .line 1355
    check-cast v5, Lxw;

    .line 1356
    .line 1357
    iget-object v6, v5, Lxw;->d:Lcz0;

    .line 1358
    .line 1359
    iget-object v6, v6, Lcz0;->a:Lvy0;

    .line 1360
    .line 1361
    iget-object v8, v5, Lxw;->b:Lxy0;

    .line 1362
    .line 1363
    iget-object v8, v8, Lxy0;->a:Lyn;

    .line 1364
    .line 1365
    sget-object v9, Lb11;->a:Ljava/lang/String;

    .line 1366
    .line 1367
    iget v8, v8, Lyn;->a:I

    .line 1368
    .line 1369
    iget-object v6, v6, Lvy0;->n:[Lwy0;

    .line 1370
    .line 1371
    if-nez v6, :cond_48

    .line 1372
    .line 1373
    move-object v6, v3

    .line 1374
    goto :goto_30

    .line 1375
    :cond_48
    aget-object v6, v6, v8

    .line 1376
    .line 1377
    :goto_30
    if-eqz v6, :cond_49

    .line 1378
    .line 1379
    iget-object v6, v6, Lwy0;->b:Ljava/lang/String;

    .line 1380
    .line 1381
    goto :goto_31

    .line 1382
    :cond_49
    move-object v6, v3

    .line 1383
    :goto_31
    invoke-virtual {v1, v6}, Lgq;->a(Ljava/lang/String;)Lgq;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v6

    .line 1387
    iget-object v8, v5, Lxw;->m:Llw;

    .line 1388
    .line 1389
    invoke-virtual {v8}, Llw;->a()Lkw;

    .line 1390
    .line 1391
    .line 1392
    move-result-object v8

    .line 1393
    iput-object v6, v8, Lkw;->r:Lgq;

    .line 1394
    .line 1395
    new-instance v6, Llw;

    .line 1396
    .line 1397
    invoke-direct {v6, v8}, Llw;-><init>(Lkw;)V

    .line 1398
    .line 1399
    .line 1400
    iget-object v8, v5, Lxw;->l:Llw;

    .line 1401
    .line 1402
    if-eqz v8, :cond_4a

    .line 1403
    .line 1404
    iput-object v6, v5, Lxw;->l:Llw;

    .line 1405
    .line 1406
    goto :goto_32

    .line 1407
    :cond_4a
    iget-object v5, v5, Lxw;->a:Lbz0;

    .line 1408
    .line 1409
    invoke-interface {v5, v6}, Lbz0;->d(Llw;)V

    .line 1410
    .line 1411
    .line 1412
    :goto_32
    add-int/lit8 v4, v4, 0x1

    .line 1413
    .line 1414
    goto :goto_2f

    .line 1415
    :cond_4b
    iget-wide v1, v0, Lyw;->x:J

    .line 1416
    .line 1417
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    cmp-long v1, v1, v3

    .line 1423
    .line 1424
    if-eqz v1, :cond_4f

    .line 1425
    .line 1426
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    .line 1427
    .line 1428
    .line 1429
    move-result v1

    .line 1430
    :goto_33
    if-ge v15, v1, :cond_4e

    .line 1431
    .line 1432
    invoke-virtual {v7, v15}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v2

    .line 1436
    check-cast v2, Lxw;

    .line 1437
    .line 1438
    iget-wide v5, v0, Lyw;->x:J

    .line 1439
    .line 1440
    iget v8, v2, Lxw;->f:I

    .line 1441
    .line 1442
    :goto_34
    iget-object v9, v2, Lxw;->b:Lxy0;

    .line 1443
    .line 1444
    iget v10, v9, Lxy0;->e:I

    .line 1445
    .line 1446
    if-ge v8, v10, :cond_4d

    .line 1447
    .line 1448
    iget-object v10, v9, Lxy0;->i:[J

    .line 1449
    .line 1450
    aget-wide v11, v10, v8

    .line 1451
    .line 1452
    cmp-long v10, v11, v5

    .line 1453
    .line 1454
    if-gtz v10, :cond_4d

    .line 1455
    .line 1456
    iget-object v9, v9, Lxy0;->j:[Z

    .line 1457
    .line 1458
    aget-boolean v9, v9, v8

    .line 1459
    .line 1460
    if-eqz v9, :cond_4c

    .line 1461
    .line 1462
    iput v8, v2, Lxw;->i:I

    .line 1463
    .line 1464
    :cond_4c
    add-int/lit8 v8, v8, 0x1

    .line 1465
    .line 1466
    goto :goto_34

    .line 1467
    :cond_4d
    add-int/lit8 v15, v15, 0x1

    .line 1468
    .line 1469
    goto :goto_33

    .line 1470
    :cond_4e
    iput-wide v3, v0, Lyw;->x:J

    .line 1471
    .line 1472
    :cond_4f
    return-void
.end method

.method public final k(J)V
    .locals 40

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    :cond_0
    :goto_0
    iget-object v1, v0, Lyw;->m:Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-nez v2, :cond_77

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    check-cast v2, Ldg0;

    .line 16
    .line 17
    iget-wide v2, v2, Ldg0;->k:J

    .line 18
    .line 19
    cmp-long v2, v2, p1

    .line 20
    .line 21
    if-nez v2, :cond_77

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    move-object v3, v2

    .line 28
    check-cast v3, Ldg0;

    .line 29
    .line 30
    iget v2, v3, Lwd;->j:I

    .line 31
    .line 32
    const v4, 0x6d6f6f76

    .line 33
    .line 34
    .line 35
    if-ne v2, v4, :cond_75

    .line 36
    .line 37
    iget-object v1, v3, Ldg0;->l:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-static {v1}, Lyw;->f(Ljava/util/List;)Lgq;

    .line 40
    .line 41
    .line 42
    move-result-object v7

    .line 43
    const v1, 0x6d766578

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3, v1}, Ldg0;->d(I)Ldg0;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    new-instance v2, Landroid/util/SparseArray;

    .line 54
    .line 55
    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 56
    .line 57
    .line 58
    iget-object v1, v1, Ldg0;->l:Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    move-wide v11, v5

    .line 70
    const/4 v8, 0x0

    .line 71
    :goto_1
    const/4 v13, 0x1

    .line 72
    const/16 v9, 0x8

    .line 73
    .line 74
    const/16 v14, 0xc

    .line 75
    .line 76
    if-ge v8, v4, :cond_4

    .line 77
    .line 78
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v15

    .line 82
    check-cast v15, Leg0;

    .line 83
    .line 84
    iget v11, v15, Lwd;->j:I

    .line 85
    .line 86
    iget-object v12, v15, Leg0;->k:Lij0;

    .line 87
    .line 88
    const v15, 0x74726578

    .line 89
    .line 90
    .line 91
    if-ne v11, v15, :cond_1

    .line 92
    .line 93
    invoke-virtual {v12, v14}, Lij0;->F(I)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v12}, Lij0;->l()I

    .line 97
    .line 98
    .line 99
    move-result v9

    .line 100
    invoke-virtual {v12}, Lij0;->l()I

    .line 101
    .line 102
    .line 103
    move-result v11

    .line 104
    sub-int/2addr v11, v13

    .line 105
    invoke-virtual {v12}, Lij0;->l()I

    .line 106
    .line 107
    .line 108
    move-result v13

    .line 109
    invoke-virtual {v12}, Lij0;->l()I

    .line 110
    .line 111
    .line 112
    move-result v14

    .line 113
    invoke-virtual {v12}, Lij0;->l()I

    .line 114
    .line 115
    .line 116
    move-result v12

    .line 117
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 118
    .line 119
    .line 120
    move-result-object v9

    .line 121
    new-instance v15, Lyn;

    .line 122
    .line 123
    invoke-direct {v15, v11, v13, v14, v12}, Lyn;-><init>(IIII)V

    .line 124
    .line 125
    .line 126
    invoke-static {v9, v15}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    iget-object v11, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v11, Ljava/lang/Integer;

    .line 133
    .line 134
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 135
    .line 136
    .line 137
    move-result v11

    .line 138
    iget-object v9, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v9, Lyn;

    .line 141
    .line 142
    invoke-virtual {v2, v11, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_1
    const v13, 0x6d656864

    .line 147
    .line 148
    .line 149
    if-ne v11, v13, :cond_3

    .line 150
    .line 151
    invoke-virtual {v12, v9}, Lij0;->F(I)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v12}, Lij0;->l()I

    .line 155
    .line 156
    .line 157
    move-result v5

    .line 158
    invoke-static {v5}, Lsd;->d(I)I

    .line 159
    .line 160
    .line 161
    move-result v5

    .line 162
    if-nez v5, :cond_2

    .line 163
    .line 164
    invoke-virtual {v12}, Lij0;->v()J

    .line 165
    .line 166
    .line 167
    move-result-wide v5

    .line 168
    goto :goto_2

    .line 169
    :cond_2
    invoke-virtual {v12}, Lij0;->z()J

    .line 170
    .line 171
    .line 172
    move-result-wide v5

    .line 173
    :cond_3
    :goto_2
    add-int/lit8 v8, v8, 0x1

    .line 174
    .line 175
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    goto :goto_1

    .line 181
    :cond_4
    const v1, 0x6d657461

    .line 182
    .line 183
    .line 184
    invoke-virtual {v3, v1}, Ldg0;->d(I)Ldg0;

    .line 185
    .line 186
    .line 187
    move-result-object v4

    .line 188
    const v8, 0x68646c72    # 4.3148E24f

    .line 189
    .line 190
    .line 191
    const/16 v11, 0x10

    .line 192
    .line 193
    const/4 v12, 0x4

    .line 194
    const-string v15, "MetadataUtil"

    .line 195
    .line 196
    move/from16 v18, v13

    .line 197
    .line 198
    const v1, 0x696c7374

    .line 199
    .line 200
    .line 201
    if-eqz v4, :cond_d

    .line 202
    .line 203
    sget-object v21, Lsd;->a:[B

    .line 204
    .line 205
    invoke-virtual {v4, v8}, Ldg0;->f(I)Leg0;

    .line 206
    .line 207
    .line 208
    move-result-object v10

    .line 209
    const v8, 0x6b657973

    .line 210
    .line 211
    .line 212
    invoke-virtual {v4, v8}, Ldg0;->f(I)Leg0;

    .line 213
    .line 214
    .line 215
    move-result-object v8

    .line 216
    invoke-virtual {v4, v1}, Ldg0;->f(I)Leg0;

    .line 217
    .line 218
    .line 219
    move-result-object v4

    .line 220
    if-eqz v10, :cond_d

    .line 221
    .line 222
    if-eqz v8, :cond_d

    .line 223
    .line 224
    if-eqz v4, :cond_d

    .line 225
    .line 226
    iget-object v10, v10, Leg0;->k:Lij0;

    .line 227
    .line 228
    invoke-virtual {v10, v11}, Lij0;->F(I)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v10}, Lij0;->l()I

    .line 232
    .line 233
    .line 234
    move-result v10

    .line 235
    const v11, 0x6d647461

    .line 236
    .line 237
    .line 238
    if-eq v10, v11, :cond_5

    .line 239
    .line 240
    goto/16 :goto_9

    .line 241
    .line 242
    :cond_5
    iget-object v8, v8, Leg0;->k:Lij0;

    .line 243
    .line 244
    invoke-virtual {v8, v14}, Lij0;->F(I)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v8}, Lij0;->l()I

    .line 248
    .line 249
    .line 250
    move-result v10

    .line 251
    new-array v11, v10, [Ljava/lang/String;

    .line 252
    .line 253
    const/4 v14, 0x0

    .line 254
    :goto_3
    if-ge v14, v10, :cond_6

    .line 255
    .line 256
    invoke-virtual {v8}, Lij0;->l()I

    .line 257
    .line 258
    .line 259
    move-result v25

    .line 260
    invoke-virtual {v8, v12}, Lij0;->G(I)V

    .line 261
    .line 262
    .line 263
    add-int/lit8 v1, v25, -0x8

    .line 264
    .line 265
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 266
    .line 267
    invoke-virtual {v8, v1, v12}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v1

    .line 271
    aput-object v1, v11, v14

    .line 272
    .line 273
    add-int/lit8 v14, v14, 0x1

    .line 274
    .line 275
    const v1, 0x696c7374

    .line 276
    .line 277
    .line 278
    const/4 v12, 0x4

    .line 279
    goto :goto_3

    .line 280
    :cond_6
    iget-object v1, v4, Leg0;->k:Lij0;

    .line 281
    .line 282
    invoke-virtual {v1, v9}, Lij0;->F(I)V

    .line 283
    .line 284
    .line 285
    new-instance v4, Ljava/util/ArrayList;

    .line 286
    .line 287
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 288
    .line 289
    .line 290
    :goto_4
    invoke-virtual {v1}, Lij0;->a()I

    .line 291
    .line 292
    .line 293
    move-result v8

    .line 294
    if-le v8, v9, :cond_b

    .line 295
    .line 296
    iget v8, v1, Lij0;->b:I

    .line 297
    .line 298
    invoke-virtual {v1}, Lij0;->l()I

    .line 299
    .line 300
    .line 301
    move-result v12

    .line 302
    invoke-virtual {v1}, Lij0;->l()I

    .line 303
    .line 304
    .line 305
    move-result v14

    .line 306
    add-int/lit8 v14, v14, -0x1

    .line 307
    .line 308
    if-ltz v14, :cond_9

    .line 309
    .line 310
    if-ge v14, v10, :cond_9

    .line 311
    .line 312
    aget-object v14, v11, v14

    .line 313
    .line 314
    add-int v9, v8, v12

    .line 315
    .line 316
    :goto_5
    iget v13, v1, Lij0;->b:I

    .line 317
    .line 318
    if-ge v13, v9, :cond_8

    .line 319
    .line 320
    invoke-virtual {v1}, Lij0;->l()I

    .line 321
    .line 322
    .line 323
    move-result v29

    .line 324
    move-wide/from16 v30, v5

    .line 325
    .line 326
    invoke-virtual {v1}, Lij0;->l()I

    .line 327
    .line 328
    .line 329
    move-result v5

    .line 330
    const v6, 0x64617461

    .line 331
    .line 332
    .line 333
    if-ne v5, v6, :cond_7

    .line 334
    .line 335
    invoke-virtual {v1}, Lij0;->l()I

    .line 336
    .line 337
    .line 338
    move-result v5

    .line 339
    invoke-virtual {v1}, Lij0;->l()I

    .line 340
    .line 341
    .line 342
    move-result v6

    .line 343
    add-int/lit8 v9, v29, -0x10

    .line 344
    .line 345
    new-array v13, v9, [B

    .line 346
    .line 347
    move-object/from16 v32, v7

    .line 348
    .line 349
    const/4 v7, 0x0

    .line 350
    invoke-virtual {v1, v13, v7, v9}, Lij0;->j([BII)V

    .line 351
    .line 352
    .line 353
    :try_start_0
    new-instance v7, Lvb0;

    .line 354
    .line 355
    invoke-direct {v7, v6, v5, v14, v13}, Lvb0;-><init>(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 356
    .line 357
    .line 358
    goto :goto_7

    .line 359
    :catch_0
    const-string v5, "Failed to parse metadata entry with key: "

    .line 360
    .line 361
    invoke-static {v5, v14, v15}, Lqt0;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    goto :goto_6

    .line 365
    :cond_7
    move-object/from16 v32, v7

    .line 366
    .line 367
    add-int v13, v13, v29

    .line 368
    .line 369
    invoke-virtual {v1, v13}, Lij0;->F(I)V

    .line 370
    .line 371
    .line 372
    move-wide/from16 v5, v30

    .line 373
    .line 374
    goto :goto_5

    .line 375
    :cond_8
    move-wide/from16 v30, v5

    .line 376
    .line 377
    move-object/from16 v32, v7

    .line 378
    .line 379
    :goto_6
    const/4 v7, 0x0

    .line 380
    :goto_7
    if-eqz v7, :cond_a

    .line 381
    .line 382
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 383
    .line 384
    .line 385
    goto :goto_8

    .line 386
    :cond_9
    move-wide/from16 v30, v5

    .line 387
    .line 388
    move-object/from16 v32, v7

    .line 389
    .line 390
    const-string v5, "BoxParsers"

    .line 391
    .line 392
    const-string v6, "Skipped metadata with unknown key index: "

    .line 393
    .line 394
    invoke-static {v14, v6, v5}, Lqt0;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 395
    .line 396
    .line 397
    :cond_a
    :goto_8
    add-int/2addr v8, v12

    .line 398
    invoke-virtual {v1, v8}, Lij0;->F(I)V

    .line 399
    .line 400
    .line 401
    move-wide/from16 v5, v30

    .line 402
    .line 403
    move-object/from16 v7, v32

    .line 404
    .line 405
    const/16 v9, 0x8

    .line 406
    .line 407
    goto :goto_4

    .line 408
    :cond_b
    move-wide/from16 v30, v5

    .line 409
    .line 410
    move-object/from16 v32, v7

    .line 411
    .line 412
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 413
    .line 414
    .line 415
    move-result v1

    .line 416
    if-eqz v1, :cond_c

    .line 417
    .line 418
    goto :goto_a

    .line 419
    :cond_c
    new-instance v1, Ldf0;

    .line 420
    .line 421
    invoke-direct {v1, v4}, Ldf0;-><init>(Ljava/util/ArrayList;)V

    .line 422
    .line 423
    .line 424
    goto :goto_b

    .line 425
    :cond_d
    :goto_9
    move-wide/from16 v30, v5

    .line 426
    .line 427
    move-object/from16 v32, v7

    .line 428
    .line 429
    :goto_a
    const/4 v1, 0x0

    .line 430
    :goto_b
    new-instance v4, Lex;

    .line 431
    .line 432
    invoke-direct {v4}, Lex;-><init>()V

    .line 433
    .line 434
    .line 435
    const v5, 0x75647461

    .line 436
    .line 437
    .line 438
    invoke-virtual {v3, v5}, Ldg0;->f(I)Leg0;

    .line 439
    .line 440
    .line 441
    move-result-object v5

    .line 442
    iget v6, v0, Lyw;->b:I

    .line 443
    .line 444
    if-eqz v5, :cond_57

    .line 445
    .line 446
    and-int/lit16 v7, v6, 0x400

    .line 447
    .line 448
    if-eqz v7, :cond_e

    .line 449
    .line 450
    move/from16 v7, v18

    .line 451
    .line 452
    goto :goto_c

    .line 453
    :cond_e
    const/4 v7, 0x0

    .line 454
    :goto_c
    sget-object v8, Lsd;->a:[B

    .line 455
    .line 456
    iget-object v5, v5, Leg0;->k:Lij0;

    .line 457
    .line 458
    const/16 v8, 0x8

    .line 459
    .line 460
    invoke-virtual {v5, v8}, Lij0;->F(I)V

    .line 461
    .line 462
    .line 463
    new-instance v9, Ldf0;

    .line 464
    .line 465
    const/4 v12, 0x0

    .line 466
    new-array v13, v12, [Lcf0;

    .line 467
    .line 468
    invoke-direct {v9, v13}, Ldf0;-><init>([Lcf0;)V

    .line 469
    .line 470
    .line 471
    :goto_d
    invoke-virtual {v5}, Lij0;->a()I

    .line 472
    .line 473
    .line 474
    move-result v12

    .line 475
    if-lt v12, v8, :cond_56

    .line 476
    .line 477
    iget v12, v5, Lij0;->b:I

    .line 478
    .line 479
    invoke-virtual {v5}, Lij0;->l()I

    .line 480
    .line 481
    .line 482
    move-result v13

    .line 483
    invoke-virtual {v5}, Lij0;->l()I

    .line 484
    .line 485
    .line 486
    move-result v14

    .line 487
    const v11, 0x6d657461

    .line 488
    .line 489
    .line 490
    if-ne v14, v11, :cond_41

    .line 491
    .line 492
    invoke-virtual {v5, v12}, Lij0;->F(I)V

    .line 493
    .line 494
    .line 495
    add-int v14, v12, v13

    .line 496
    .line 497
    invoke-virtual {v5, v8}, Lij0;->G(I)V

    .line 498
    .line 499
    .line 500
    iget v8, v5, Lij0;->b:I

    .line 501
    .line 502
    const/4 v11, 0x4

    .line 503
    invoke-virtual {v5, v11}, Lij0;->G(I)V

    .line 504
    .line 505
    .line 506
    invoke-virtual {v5}, Lij0;->l()I

    .line 507
    .line 508
    .line 509
    move-result v11

    .line 510
    const v10, 0x68646c72    # 4.3148E24f

    .line 511
    .line 512
    .line 513
    if-eq v11, v10, :cond_f

    .line 514
    .line 515
    add-int/lit8 v8, v8, 0x4

    .line 516
    .line 517
    :cond_f
    invoke-virtual {v5, v8}, Lij0;->F(I)V

    .line 518
    .line 519
    .line 520
    :goto_e
    iget v8, v5, Lij0;->b:I

    .line 521
    .line 522
    if-ge v8, v14, :cond_40

    .line 523
    .line 524
    invoke-virtual {v5}, Lij0;->l()I

    .line 525
    .line 526
    .line 527
    move-result v11

    .line 528
    invoke-virtual {v5}, Lij0;->l()I

    .line 529
    .line 530
    .line 531
    move-result v10

    .line 532
    move/from16 v33, v6

    .line 533
    .line 534
    const v6, 0x696c7374

    .line 535
    .line 536
    .line 537
    if-ne v10, v6, :cond_3f

    .line 538
    .line 539
    invoke-virtual {v5, v8}, Lij0;->F(I)V

    .line 540
    .line 541
    .line 542
    add-int/2addr v8, v11

    .line 543
    const/16 v10, 0x8

    .line 544
    .line 545
    invoke-virtual {v5, v10}, Lij0;->G(I)V

    .line 546
    .line 547
    .line 548
    new-instance v11, Ljava/util/ArrayList;

    .line 549
    .line 550
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 551
    .line 552
    .line 553
    :goto_f
    iget v14, v5, Lij0;->b:I

    .line 554
    .line 555
    if-ge v14, v8, :cond_3d

    .line 556
    .line 557
    const-string v6, "Skipped unknown metadata entry: "

    .line 558
    .line 559
    move/from16 v34, v7

    .line 560
    .line 561
    const-string v7, "Skipped empty metadata entry: "

    .line 562
    .line 563
    move/from16 v35, v8

    .line 564
    .line 565
    invoke-virtual {v5}, Lij0;->l()I

    .line 566
    .line 567
    .line 568
    move-result v8

    .line 569
    if-ge v8, v10, :cond_10

    .line 570
    .line 571
    const-string v6, "Skipped empty metadata entry"

    .line 572
    .line 573
    invoke-static {v15, v6}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    .line 575
    .line 576
    move-object/from16 v37, v2

    .line 577
    .line 578
    move/from16 v36, v13

    .line 579
    .line 580
    :goto_10
    const/4 v8, 0x0

    .line 581
    :goto_11
    const v10, 0x64617461

    .line 582
    .line 583
    .line 584
    goto/16 :goto_1d

    .line 585
    .line 586
    :cond_10
    add-int/2addr v14, v8

    .line 587
    invoke-virtual {v5}, Lij0;->l()I

    .line 588
    .line 589
    .line 590
    move-result v8

    .line 591
    shr-int/lit8 v10, v8, 0x18

    .line 592
    .line 593
    and-int/lit16 v10, v10, 0xff

    .line 594
    .line 595
    move/from16 v36, v13

    .line 596
    .line 597
    :try_start_1
    iget v13, v5, Lij0;->b:I

    .line 598
    .line 599
    sub-int v13, v14, v13

    .line 600
    .line 601
    move-object/from16 v37, v2

    .line 602
    .line 603
    const/16 v2, 0x8

    .line 604
    .line 605
    if-ge v13, v2, :cond_11

    .line 606
    .line 607
    invoke-static {v8}, Lwd;->b(I)Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v2

    .line 611
    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 612
    .line 613
    .line 614
    move-result-object v2

    .line 615
    invoke-static {v15, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 616
    .line 617
    .line 618
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 619
    .line 620
    .line 621
    goto :goto_10

    .line 622
    :catchall_0
    move-exception v0

    .line 623
    goto/16 :goto_1e

    .line 624
    .line 625
    :cond_11
    const/16 v2, 0xa9

    .line 626
    .line 627
    const-string v7, "TCON"

    .line 628
    .line 629
    if-eq v10, v2, :cond_2c

    .line 630
    .line 631
    const/16 v2, 0xfd

    .line 632
    .line 633
    if-ne v10, v2, :cond_12

    .line 634
    .line 635
    goto/16 :goto_18

    .line 636
    .line 637
    :cond_12
    const v2, 0x676e7265

    .line 638
    .line 639
    .line 640
    if-ne v8, v2, :cond_14

    .line 641
    .line 642
    :try_start_2
    invoke-static {v5}, Lb42;->c(Lij0;)I

    .line 643
    .line 644
    .line 645
    move-result v2

    .line 646
    add-int/lit8 v2, v2, -0x1

    .line 647
    .line 648
    invoke-static {v2}, Ld40;->a(I)Ljava/lang/String;

    .line 649
    .line 650
    .line 651
    move-result-object v2

    .line 652
    if-eqz v2, :cond_13

    .line 653
    .line 654
    new-instance v6, Ljx0;

    .line 655
    .line 656
    invoke-static {v2}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    .line 657
    .line 658
    .line 659
    move-result-object v2

    .line 660
    const/4 v8, 0x0

    .line 661
    invoke-direct {v6, v7, v8, v2}, Ljx0;-><init>(Ljava/lang/String;Ljava/lang/String;Lzn0;)V

    .line 662
    .line 663
    .line 664
    goto :goto_12

    .line 665
    :cond_13
    const-string v2, "Failed to parse standard genre code"

    .line 666
    .line 667
    invoke-static {v15, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 668
    .line 669
    .line 670
    const/4 v6, 0x0

    .line 671
    :goto_12
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 672
    .line 673
    .line 674
    move-object v8, v6

    .line 675
    goto :goto_11

    .line 676
    :cond_14
    const v2, 0x6469736b

    .line 677
    .line 678
    .line 679
    if-ne v8, v2, :cond_15

    .line 680
    .line 681
    :try_start_3
    const-string v2, "TPOS"

    .line 682
    .line 683
    invoke-static {v8, v5, v2}, Lb42;->b(ILij0;Ljava/lang/String;)Ljx0;

    .line 684
    .line 685
    .line 686
    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 687
    :goto_13
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 688
    .line 689
    .line 690
    goto :goto_11

    .line 691
    :cond_15
    const v2, 0x74726b6e

    .line 692
    .line 693
    .line 694
    if-ne v8, v2, :cond_16

    .line 695
    .line 696
    :try_start_4
    const-string v2, "TRCK"

    .line 697
    .line 698
    invoke-static {v8, v5, v2}, Lb42;->b(ILij0;Ljava/lang/String;)Ljx0;

    .line 699
    .line 700
    .line 701
    move-result-object v8

    .line 702
    goto :goto_13

    .line 703
    :cond_16
    const v2, 0x746d706f

    .line 704
    .line 705
    .line 706
    if-ne v8, v2, :cond_17

    .line 707
    .line 708
    const-string v2, "TBPM"

    .line 709
    .line 710
    move/from16 v6, v18

    .line 711
    .line 712
    const/4 v7, 0x0

    .line 713
    invoke-static {v8, v2, v5, v6, v7}, Lb42;->d(ILjava/lang/String;Lij0;ZZ)Lc40;

    .line 714
    .line 715
    .line 716
    move-result-object v8

    .line 717
    goto :goto_13

    .line 718
    :cond_17
    const v2, 0x6370696c

    .line 719
    .line 720
    .line 721
    if-ne v8, v2, :cond_18

    .line 722
    .line 723
    const-string v2, "TCMP"

    .line 724
    .line 725
    const/4 v6, 0x1

    .line 726
    invoke-static {v8, v2, v5, v6, v6}, Lb42;->d(ILjava/lang/String;Lij0;ZZ)Lc40;

    .line 727
    .line 728
    .line 729
    move-result-object v8

    .line 730
    goto :goto_13

    .line 731
    :cond_18
    const v2, 0x636f7672

    .line 732
    .line 733
    .line 734
    if-ne v8, v2, :cond_1b

    .line 735
    .line 736
    if-eqz v34, :cond_1a

    .line 737
    .line 738
    :cond_19
    :goto_14
    const/4 v8, 0x0

    .line 739
    goto :goto_13

    .line 740
    :cond_1a
    invoke-static {v5}, Lb42;->a(Lij0;)Lp4;

    .line 741
    .line 742
    .line 743
    move-result-object v8

    .line 744
    goto :goto_13

    .line 745
    :cond_1b
    const v2, 0x61415254

    .line 746
    .line 747
    .line 748
    if-ne v8, v2, :cond_1c

    .line 749
    .line 750
    const-string v2, "TPE2"

    .line 751
    .line 752
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 753
    .line 754
    .line 755
    move-result-object v8

    .line 756
    goto :goto_13

    .line 757
    :cond_1c
    const v2, 0x736f6e6d

    .line 758
    .line 759
    .line 760
    if-ne v8, v2, :cond_1d

    .line 761
    .line 762
    const-string v2, "TSOT"

    .line 763
    .line 764
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 765
    .line 766
    .line 767
    move-result-object v8

    .line 768
    goto :goto_13

    .line 769
    :cond_1d
    const v2, 0x736f616c

    .line 770
    .line 771
    .line 772
    if-ne v8, v2, :cond_1e

    .line 773
    .line 774
    const-string v2, "TSOA"

    .line 775
    .line 776
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 777
    .line 778
    .line 779
    move-result-object v8

    .line 780
    goto :goto_13

    .line 781
    :cond_1e
    const v2, 0x736f6172

    .line 782
    .line 783
    .line 784
    if-ne v8, v2, :cond_1f

    .line 785
    .line 786
    const-string v2, "TSOP"

    .line 787
    .line 788
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 789
    .line 790
    .line 791
    move-result-object v8

    .line 792
    goto :goto_13

    .line 793
    :cond_1f
    const v2, 0x736f6161

    .line 794
    .line 795
    .line 796
    if-ne v8, v2, :cond_20

    .line 797
    .line 798
    const-string v2, "TSO2"

    .line 799
    .line 800
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 801
    .line 802
    .line 803
    move-result-object v8

    .line 804
    goto :goto_13

    .line 805
    :cond_20
    const v2, 0x736f636f

    .line 806
    .line 807
    .line 808
    if-ne v8, v2, :cond_21

    .line 809
    .line 810
    const-string v2, "TSOC"

    .line 811
    .line 812
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 813
    .line 814
    .line 815
    move-result-object v8

    .line 816
    goto/16 :goto_13

    .line 817
    .line 818
    :cond_21
    const v2, 0x72746e67

    .line 819
    .line 820
    .line 821
    if-ne v8, v2, :cond_22

    .line 822
    .line 823
    const-string v2, "ITUNESADVISORY"

    .line 824
    .line 825
    const/4 v7, 0x0

    .line 826
    invoke-static {v8, v2, v5, v7, v7}, Lb42;->d(ILjava/lang/String;Lij0;ZZ)Lc40;

    .line 827
    .line 828
    .line 829
    move-result-object v8

    .line 830
    goto/16 :goto_13

    .line 831
    .line 832
    :cond_22
    const v2, 0x70676170

    .line 833
    .line 834
    .line 835
    if-ne v8, v2, :cond_23

    .line 836
    .line 837
    const-string v2, "ITUNESGAPLESS"

    .line 838
    .line 839
    const/4 v6, 0x1

    .line 840
    const/4 v7, 0x0

    .line 841
    invoke-static {v8, v2, v5, v7, v6}, Lb42;->d(ILjava/lang/String;Lij0;ZZ)Lc40;

    .line 842
    .line 843
    .line 844
    move-result-object v8

    .line 845
    goto/16 :goto_13

    .line 846
    .line 847
    :cond_23
    const v2, 0x736f736e

    .line 848
    .line 849
    .line 850
    if-ne v8, v2, :cond_24

    .line 851
    .line 852
    const-string v2, "TVSHOWSORT"

    .line 853
    .line 854
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 855
    .line 856
    .line 857
    move-result-object v8

    .line 858
    goto/16 :goto_13

    .line 859
    .line 860
    :cond_24
    const v2, 0x74767368

    .line 861
    .line 862
    .line 863
    if-ne v8, v2, :cond_25

    .line 864
    .line 865
    const-string v2, "TVSHOW"

    .line 866
    .line 867
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 868
    .line 869
    .line 870
    move-result-object v8

    .line 871
    goto/16 :goto_13

    .line 872
    .line 873
    :cond_25
    const v2, 0x2d2d2d2d

    .line 874
    .line 875
    .line 876
    if-ne v8, v2, :cond_2b

    .line 877
    .line 878
    const/4 v2, 0x0

    .line 879
    const/4 v6, -0x1

    .line 880
    const/4 v7, -0x1

    .line 881
    const/4 v8, 0x0

    .line 882
    :goto_15
    iget v10, v5, Lij0;->b:I

    .line 883
    .line 884
    if-ge v10, v14, :cond_29

    .line 885
    .line 886
    invoke-virtual {v5}, Lij0;->l()I

    .line 887
    .line 888
    .line 889
    move-result v13

    .line 890
    move/from16 v38, v7

    .line 891
    .line 892
    invoke-virtual {v5}, Lij0;->l()I

    .line 893
    .line 894
    .line 895
    move-result v7

    .line 896
    move/from16 v39, v10

    .line 897
    .line 898
    const/4 v10, 0x4

    .line 899
    invoke-virtual {v5, v10}, Lij0;->G(I)V

    .line 900
    .line 901
    .line 902
    const v10, 0x6d65616e

    .line 903
    .line 904
    .line 905
    if-ne v7, v10, :cond_26

    .line 906
    .line 907
    add-int/lit8 v13, v13, -0xc

    .line 908
    .line 909
    invoke-virtual {v5, v13}, Lij0;->p(I)Ljava/lang/String;

    .line 910
    .line 911
    .line 912
    move-result-object v7

    .line 913
    move-object v8, v7

    .line 914
    :goto_16
    move/from16 v7, v38

    .line 915
    .line 916
    goto :goto_15

    .line 917
    :cond_26
    const v10, 0x6e616d65

    .line 918
    .line 919
    .line 920
    if-ne v7, v10, :cond_27

    .line 921
    .line 922
    add-int/lit8 v13, v13, -0xc

    .line 923
    .line 924
    invoke-virtual {v5, v13}, Lij0;->p(I)Ljava/lang/String;

    .line 925
    .line 926
    .line 927
    move-result-object v2

    .line 928
    goto :goto_16

    .line 929
    :cond_27
    const v10, 0x64617461

    .line 930
    .line 931
    .line 932
    if-ne v7, v10, :cond_28

    .line 933
    .line 934
    move v7, v13

    .line 935
    move/from16 v6, v39

    .line 936
    .line 937
    goto :goto_17

    .line 938
    :cond_28
    move/from16 v7, v38

    .line 939
    .line 940
    :goto_17
    add-int/lit8 v13, v13, -0xc

    .line 941
    .line 942
    invoke-virtual {v5, v13}, Lij0;->G(I)V

    .line 943
    .line 944
    .line 945
    goto :goto_15

    .line 946
    :cond_29
    move/from16 v38, v7

    .line 947
    .line 948
    if-eqz v8, :cond_19

    .line 949
    .line 950
    if-eqz v2, :cond_19

    .line 951
    .line 952
    const/4 v7, -0x1

    .line 953
    if-ne v6, v7, :cond_2a

    .line 954
    .line 955
    goto/16 :goto_14

    .line 956
    .line 957
    :cond_2a
    invoke-virtual {v5, v6}, Lij0;->F(I)V

    .line 958
    .line 959
    .line 960
    const/16 v6, 0x10

    .line 961
    .line 962
    invoke-virtual {v5, v6}, Lij0;->G(I)V

    .line 963
    .line 964
    .line 965
    add-int/lit8 v7, v38, -0x10

    .line 966
    .line 967
    invoke-virtual {v5, v7}, Lij0;->p(I)Ljava/lang/String;

    .line 968
    .line 969
    .line 970
    move-result-object v6

    .line 971
    new-instance v7, Lq50;

    .line 972
    .line 973
    invoke-direct {v7, v8, v2, v6}, Lq50;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    .line 975
    .line 976
    move-object v8, v7

    .line 977
    goto/16 :goto_13

    .line 978
    .line 979
    :cond_2b
    const v10, 0x64617461

    .line 980
    .line 981
    .line 982
    goto/16 :goto_1a

    .line 983
    .line 984
    :cond_2c
    :goto_18
    const v2, 0xffffff

    .line 985
    .line 986
    .line 987
    and-int/2addr v2, v8

    .line 988
    const v10, 0x636d74

    .line 989
    .line 990
    .line 991
    if-ne v2, v10, :cond_2e

    .line 992
    .line 993
    invoke-virtual {v5}, Lij0;->l()I

    .line 994
    .line 995
    .line 996
    move-result v2

    .line 997
    invoke-virtual {v5}, Lij0;->l()I

    .line 998
    .line 999
    .line 1000
    move-result v6

    .line 1001
    const v10, 0x64617461

    .line 1002
    .line 1003
    .line 1004
    if-ne v6, v10, :cond_2d

    .line 1005
    .line 1006
    const/16 v6, 0x8

    .line 1007
    .line 1008
    invoke-virtual {v5, v6}, Lij0;->G(I)V

    .line 1009
    .line 1010
    .line 1011
    const/16 v23, 0x10

    .line 1012
    .line 1013
    add-int/lit8 v2, v2, -0x10

    .line 1014
    .line 1015
    invoke-virtual {v5, v2}, Lij0;->p(I)Ljava/lang/String;

    .line 1016
    .line 1017
    .line 1018
    move-result-object v2

    .line 1019
    new-instance v8, Lvh;

    .line 1020
    .line 1021
    const-string v6, "und"

    .line 1022
    .line 1023
    invoke-direct {v8, v6, v2, v2}, Lvh;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1024
    .line 1025
    .line 1026
    goto :goto_19

    .line 1027
    :cond_2d
    invoke-static {v8}, Lwd;->b(I)Ljava/lang/String;

    .line 1028
    .line 1029
    .line 1030
    move-result-object v2

    .line 1031
    const-string v6, "Failed to parse comment attribute: "

    .line 1032
    .line 1033
    invoke-virtual {v6, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v2

    .line 1037
    invoke-static {v15, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1038
    .line 1039
    .line 1040
    const/4 v8, 0x0

    .line 1041
    :goto_19
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 1042
    .line 1043
    .line 1044
    goto/16 :goto_1d

    .line 1045
    .line 1046
    :cond_2e
    const v10, 0x64617461

    .line 1047
    .line 1048
    .line 1049
    const v13, 0x6e616d

    .line 1050
    .line 1051
    .line 1052
    if-eq v2, v13, :cond_3b

    .line 1053
    .line 1054
    const v13, 0x74726b

    .line 1055
    .line 1056
    .line 1057
    if-ne v2, v13, :cond_2f

    .line 1058
    .line 1059
    goto/16 :goto_1c

    .line 1060
    .line 1061
    :cond_2f
    const v13, 0x636f6d

    .line 1062
    .line 1063
    .line 1064
    if-eq v2, v13, :cond_3a

    .line 1065
    .line 1066
    const v13, 0x777274

    .line 1067
    .line 1068
    .line 1069
    if-ne v2, v13, :cond_30

    .line 1070
    .line 1071
    goto/16 :goto_1b

    .line 1072
    .line 1073
    :cond_30
    const v13, 0x646179

    .line 1074
    .line 1075
    .line 1076
    if-ne v2, v13, :cond_31

    .line 1077
    .line 1078
    :try_start_5
    const-string v2, "TDRC"

    .line 1079
    .line 1080
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1081
    .line 1082
    .line 1083
    move-result-object v8

    .line 1084
    goto :goto_19

    .line 1085
    :cond_31
    const v13, 0x415254

    .line 1086
    .line 1087
    .line 1088
    if-ne v2, v13, :cond_32

    .line 1089
    .line 1090
    const-string v2, "TPE1"

    .line 1091
    .line 1092
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1093
    .line 1094
    .line 1095
    move-result-object v8

    .line 1096
    goto :goto_19

    .line 1097
    :cond_32
    const v13, 0x746f6f

    .line 1098
    .line 1099
    .line 1100
    if-ne v2, v13, :cond_33

    .line 1101
    .line 1102
    const-string v2, "TSSE"

    .line 1103
    .line 1104
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v8

    .line 1108
    goto :goto_19

    .line 1109
    :cond_33
    const v13, 0x616c62

    .line 1110
    .line 1111
    .line 1112
    if-ne v2, v13, :cond_34

    .line 1113
    .line 1114
    const-string v2, "TALB"

    .line 1115
    .line 1116
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1117
    .line 1118
    .line 1119
    move-result-object v8

    .line 1120
    goto :goto_19

    .line 1121
    :cond_34
    const v13, 0x6c7972

    .line 1122
    .line 1123
    .line 1124
    if-ne v2, v13, :cond_35

    .line 1125
    .line 1126
    const-string v2, "USLT"

    .line 1127
    .line 1128
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v8

    .line 1132
    goto :goto_19

    .line 1133
    :cond_35
    const v13, 0x67656e

    .line 1134
    .line 1135
    .line 1136
    if-ne v2, v13, :cond_36

    .line 1137
    .line 1138
    invoke-static {v8, v5, v7}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1139
    .line 1140
    .line 1141
    move-result-object v8

    .line 1142
    goto :goto_19

    .line 1143
    :cond_36
    const v7, 0x677270

    .line 1144
    .line 1145
    .line 1146
    if-ne v2, v7, :cond_37

    .line 1147
    .line 1148
    const-string v2, "TIT1"

    .line 1149
    .line 1150
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v8

    .line 1154
    goto :goto_19

    .line 1155
    :cond_37
    const v7, 0x6d766e

    .line 1156
    .line 1157
    .line 1158
    if-ne v2, v7, :cond_38

    .line 1159
    .line 1160
    const-string v2, "MVNM"

    .line 1161
    .line 1162
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v8

    .line 1166
    goto :goto_19

    .line 1167
    :cond_38
    const v7, 0x6d7669

    .line 1168
    .line 1169
    .line 1170
    if-ne v2, v7, :cond_39

    .line 1171
    .line 1172
    const-string v2, "MVIN"

    .line 1173
    .line 1174
    const/4 v6, 0x1

    .line 1175
    const/4 v7, 0x0

    .line 1176
    invoke-static {v8, v2, v5, v6, v7}, Lb42;->d(ILjava/lang/String;Lij0;ZZ)Lc40;

    .line 1177
    .line 1178
    .line 1179
    move-result-object v8

    .line 1180
    goto/16 :goto_19

    .line 1181
    .line 1182
    :cond_39
    :goto_1a
    invoke-static {v8}, Lwd;->b(I)Ljava/lang/String;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v2

    .line 1186
    invoke-virtual {v6, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1187
    .line 1188
    .line 1189
    move-result-object v2

    .line 1190
    invoke-static {v15, v2}, Lou1;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1191
    .line 1192
    .line 1193
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 1194
    .line 1195
    .line 1196
    const/4 v8, 0x0

    .line 1197
    goto :goto_1d

    .line 1198
    :cond_3a
    :goto_1b
    :try_start_6
    const-string v2, "TCOM"

    .line 1199
    .line 1200
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v8

    .line 1204
    goto/16 :goto_19

    .line 1205
    .line 1206
    :cond_3b
    :goto_1c
    const-string v2, "TIT2"

    .line 1207
    .line 1208
    invoke-static {v8, v5, v2}, Lb42;->e(ILij0;Ljava/lang/String;)Ljx0;

    .line 1209
    .line 1210
    .line 1211
    move-result-object v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1212
    goto/16 :goto_19

    .line 1213
    .line 1214
    :goto_1d
    if-eqz v8, :cond_3c

    .line 1215
    .line 1216
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1217
    .line 1218
    .line 1219
    :cond_3c
    move/from16 v7, v34

    .line 1220
    .line 1221
    move/from16 v8, v35

    .line 1222
    .line 1223
    move/from16 v13, v36

    .line 1224
    .line 1225
    move-object/from16 v2, v37

    .line 1226
    .line 1227
    const v6, 0x696c7374

    .line 1228
    .line 1229
    .line 1230
    const/16 v10, 0x8

    .line 1231
    .line 1232
    const/16 v18, 0x1

    .line 1233
    .line 1234
    goto/16 :goto_f

    .line 1235
    .line 1236
    :goto_1e
    invoke-virtual {v5, v14}, Lij0;->F(I)V

    .line 1237
    .line 1238
    .line 1239
    throw v0

    .line 1240
    :cond_3d
    move-object/from16 v37, v2

    .line 1241
    .line 1242
    move/from16 v34, v7

    .line 1243
    .line 1244
    move/from16 v36, v13

    .line 1245
    .line 1246
    const v10, 0x64617461

    .line 1247
    .line 1248
    .line 1249
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1250
    .line 1251
    .line 1252
    move-result v2

    .line 1253
    if-eqz v2, :cond_3e

    .line 1254
    .line 1255
    :goto_1f
    const/4 v8, 0x0

    .line 1256
    goto :goto_20

    .line 1257
    :cond_3e
    new-instance v8, Ldf0;

    .line 1258
    .line 1259
    invoke-direct {v8, v11}, Ldf0;-><init>(Ljava/util/ArrayList;)V

    .line 1260
    .line 1261
    .line 1262
    goto :goto_20

    .line 1263
    :cond_3f
    move-object/from16 v37, v2

    .line 1264
    .line 1265
    move/from16 v34, v7

    .line 1266
    .line 1267
    move/from16 v36, v13

    .line 1268
    .line 1269
    const v10, 0x64617461

    .line 1270
    .line 1271
    .line 1272
    add-int/2addr v8, v11

    .line 1273
    invoke-virtual {v5, v8}, Lij0;->F(I)V

    .line 1274
    .line 1275
    .line 1276
    move/from16 v6, v33

    .line 1277
    .line 1278
    const v10, 0x68646c72    # 4.3148E24f

    .line 1279
    .line 1280
    .line 1281
    const/16 v18, 0x1

    .line 1282
    .line 1283
    goto/16 :goto_e

    .line 1284
    .line 1285
    :cond_40
    move-object/from16 v37, v2

    .line 1286
    .line 1287
    move/from16 v33, v6

    .line 1288
    .line 1289
    move/from16 v34, v7

    .line 1290
    .line 1291
    move/from16 v36, v13

    .line 1292
    .line 1293
    const v10, 0x64617461

    .line 1294
    .line 1295
    .line 1296
    goto :goto_1f

    .line 1297
    :goto_20
    invoke-virtual {v9, v8}, Ldf0;->b(Ldf0;)Ldf0;

    .line 1298
    .line 1299
    .line 1300
    move-result-object v2

    .line 1301
    move-object v9, v2

    .line 1302
    const/4 v11, 0x0

    .line 1303
    const/16 v24, 0xc

    .line 1304
    .line 1305
    goto/16 :goto_2e

    .line 1306
    .line 1307
    :cond_41
    move-object/from16 v37, v2

    .line 1308
    .line 1309
    move/from16 v33, v6

    .line 1310
    .line 1311
    move/from16 v34, v7

    .line 1312
    .line 1313
    move/from16 v36, v13

    .line 1314
    .line 1315
    const v10, 0x64617461

    .line 1316
    .line 1317
    .line 1318
    const v2, 0x736d7461

    .line 1319
    .line 1320
    .line 1321
    if-ne v14, v2, :cond_51

    .line 1322
    .line 1323
    invoke-virtual {v5, v12}, Lij0;->F(I)V

    .line 1324
    .line 1325
    .line 1326
    add-int v13, v12, v36

    .line 1327
    .line 1328
    const/16 v2, 0xc

    .line 1329
    .line 1330
    invoke-virtual {v5, v2}, Lij0;->G(I)V

    .line 1331
    .line 1332
    .line 1333
    :goto_21
    iget v2, v5, Lij0;->b:I

    .line 1334
    .line 1335
    if-ge v2, v13, :cond_4f

    .line 1336
    .line 1337
    invoke-virtual {v5}, Lij0;->l()I

    .line 1338
    .line 1339
    .line 1340
    move-result v6

    .line 1341
    invoke-virtual {v5}, Lij0;->l()I

    .line 1342
    .line 1343
    .line 1344
    move-result v7

    .line 1345
    const v8, 0x73617574

    .line 1346
    .line 1347
    .line 1348
    if-ne v7, v8, :cond_4e

    .line 1349
    .line 1350
    const/16 v7, 0x10

    .line 1351
    .line 1352
    if-ge v6, v7, :cond_42

    .line 1353
    .line 1354
    const/16 v7, 0x8

    .line 1355
    .line 1356
    const/4 v8, 0x0

    .line 1357
    const/4 v11, 0x4

    .line 1358
    const/16 v14, 0xc

    .line 1359
    .line 1360
    goto/16 :goto_28

    .line 1361
    .line 1362
    :cond_42
    const/4 v11, 0x4

    .line 1363
    invoke-virtual {v5, v11}, Lij0;->G(I)V

    .line 1364
    .line 1365
    .line 1366
    const/4 v2, -0x1

    .line 1367
    const/4 v6, 0x0

    .line 1368
    const/4 v8, 0x0

    .line 1369
    :goto_22
    const/4 v14, 0x2

    .line 1370
    if-ge v6, v14, :cond_45

    .line 1371
    .line 1372
    invoke-virtual {v5}, Lij0;->t()I

    .line 1373
    .line 1374
    .line 1375
    move-result v14

    .line 1376
    invoke-virtual {v5}, Lij0;->t()I

    .line 1377
    .line 1378
    .line 1379
    move-result v23

    .line 1380
    if-nez v14, :cond_43

    .line 1381
    .line 1382
    move/from16 v2, v23

    .line 1383
    .line 1384
    goto :goto_23

    .line 1385
    :cond_43
    const/4 v7, 0x1

    .line 1386
    if-ne v14, v7, :cond_44

    .line 1387
    .line 1388
    move/from16 v8, v23

    .line 1389
    .line 1390
    :cond_44
    :goto_23
    add-int/lit8 v6, v6, 0x1

    .line 1391
    .line 1392
    const/16 v7, 0x10

    .line 1393
    .line 1394
    goto :goto_22

    .line 1395
    :cond_45
    const v6, -0x7fffffff

    .line 1396
    .line 1397
    .line 1398
    const/16 v7, 0xc

    .line 1399
    .line 1400
    if-ne v2, v7, :cond_46

    .line 1401
    .line 1402
    const/16 v2, 0xf0

    .line 1403
    .line 1404
    :goto_24
    const/16 v7, 0x8

    .line 1405
    .line 1406
    const/16 v14, 0xc

    .line 1407
    .line 1408
    goto :goto_26

    .line 1409
    :cond_46
    const/16 v7, 0xd

    .line 1410
    .line 1411
    if-ne v2, v7, :cond_47

    .line 1412
    .line 1413
    const/16 v2, 0x78

    .line 1414
    .line 1415
    goto :goto_24

    .line 1416
    :cond_47
    const/16 v7, 0x15

    .line 1417
    .line 1418
    if-eq v2, v7, :cond_48

    .line 1419
    .line 1420
    move v2, v6

    .line 1421
    goto :goto_24

    .line 1422
    :cond_48
    invoke-virtual {v5}, Lij0;->a()I

    .line 1423
    .line 1424
    .line 1425
    move-result v2

    .line 1426
    const/16 v7, 0x8

    .line 1427
    .line 1428
    if-lt v2, v7, :cond_49

    .line 1429
    .line 1430
    iget v2, v5, Lij0;->b:I

    .line 1431
    .line 1432
    add-int/2addr v2, v7

    .line 1433
    if-le v2, v13, :cond_4a

    .line 1434
    .line 1435
    :cond_49
    const/16 v14, 0xc

    .line 1436
    .line 1437
    goto :goto_25

    .line 1438
    :cond_4a
    invoke-virtual {v5}, Lij0;->l()I

    .line 1439
    .line 1440
    .line 1441
    move-result v2

    .line 1442
    invoke-virtual {v5}, Lij0;->l()I

    .line 1443
    .line 1444
    .line 1445
    move-result v13

    .line 1446
    const/16 v14, 0xc

    .line 1447
    .line 1448
    if-lt v2, v14, :cond_4c

    .line 1449
    .line 1450
    const v2, 0x73726672

    .line 1451
    .line 1452
    .line 1453
    if-eq v13, v2, :cond_4b

    .line 1454
    .line 1455
    goto :goto_25

    .line 1456
    :cond_4b
    invoke-virtual {v5}, Lij0;->u()I

    .line 1457
    .line 1458
    .line 1459
    move-result v2

    .line 1460
    goto :goto_26

    .line 1461
    :cond_4c
    :goto_25
    move v2, v6

    .line 1462
    :goto_26
    if-ne v2, v6, :cond_4d

    .line 1463
    .line 1464
    :goto_27
    const/4 v8, 0x0

    .line 1465
    goto :goto_28

    .line 1466
    :cond_4d
    new-instance v6, Ldf0;

    .line 1467
    .line 1468
    new-instance v13, Let0;

    .line 1469
    .line 1470
    int-to-float v2, v2

    .line 1471
    invoke-direct {v13, v2, v8}, Let0;-><init>(FI)V

    .line 1472
    .line 1473
    .line 1474
    const/4 v2, 0x1

    .line 1475
    new-array v8, v2, [Lcf0;

    .line 1476
    .line 1477
    const/16 v20, 0x0

    .line 1478
    .line 1479
    aput-object v13, v8, v20

    .line 1480
    .line 1481
    invoke-direct {v6, v8}, Ldf0;-><init>([Lcf0;)V

    .line 1482
    .line 1483
    .line 1484
    move-object v8, v6

    .line 1485
    goto :goto_28

    .line 1486
    :cond_4e
    const/16 v7, 0x8

    .line 1487
    .line 1488
    const/4 v11, 0x4

    .line 1489
    const/16 v14, 0xc

    .line 1490
    .line 1491
    add-int/2addr v2, v6

    .line 1492
    invoke-virtual {v5, v2}, Lij0;->F(I)V

    .line 1493
    .line 1494
    .line 1495
    goto/16 :goto_21

    .line 1496
    .line 1497
    :cond_4f
    const/16 v7, 0x8

    .line 1498
    .line 1499
    const/4 v11, 0x4

    .line 1500
    const/16 v14, 0xc

    .line 1501
    .line 1502
    goto :goto_27

    .line 1503
    :goto_28
    invoke-virtual {v9, v8}, Ldf0;->b(Ldf0;)Ldf0;

    .line 1504
    .line 1505
    .line 1506
    move-result-object v2

    .line 1507
    move-object v9, v2

    .line 1508
    move/from16 v24, v14

    .line 1509
    .line 1510
    :cond_50
    :goto_29
    const/4 v11, 0x0

    .line 1511
    goto/16 :goto_2e

    .line 1512
    .line 1513
    :cond_51
    const/16 v7, 0x8

    .line 1514
    .line 1515
    const/4 v11, 0x4

    .line 1516
    const/16 v24, 0xc

    .line 1517
    .line 1518
    const v2, -0x56878686

    .line 1519
    .line 1520
    .line 1521
    if-ne v14, v2, :cond_52

    .line 1522
    .line 1523
    invoke-virtual {v5}, Lij0;->q()S

    .line 1524
    .line 1525
    .line 1526
    move-result v2

    .line 1527
    const/4 v14, 0x2

    .line 1528
    invoke-virtual {v5, v14}, Lij0;->G(I)V

    .line 1529
    .line 1530
    .line 1531
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1532
    .line 1533
    invoke-virtual {v5, v2, v6}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v2

    .line 1537
    const/16 v6, 0x2b

    .line 1538
    .line 1539
    invoke-virtual {v2, v6}, Ljava/lang/String;->lastIndexOf(I)I

    .line 1540
    .line 1541
    .line 1542
    move-result v6

    .line 1543
    const/16 v8, 0x2d

    .line 1544
    .line 1545
    invoke-virtual {v2, v8}, Ljava/lang/String;->lastIndexOf(I)I

    .line 1546
    .line 1547
    .line 1548
    move-result v8

    .line 1549
    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    .line 1550
    .line 1551
    .line 1552
    move-result v6

    .line 1553
    const/4 v8, 0x0

    .line 1554
    :try_start_7
    invoke-virtual {v2, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1555
    .line 1556
    .line 1557
    move-result-object v13

    .line 1558
    invoke-static {v13}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1559
    .line 1560
    .line 1561
    move-result v8

    .line 1562
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 1563
    .line 1564
    .line 1565
    move-result v13

    .line 1566
    const/4 v14, 0x1

    .line 1567
    sub-int/2addr v13, v14

    .line 1568
    invoke-virtual {v2, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1569
    .line 1570
    .line 1571
    move-result-object v2

    .line 1572
    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1573
    .line 1574
    .line 1575
    move-result v2

    .line 1576
    new-instance v6, Ldf0;

    .line 1577
    .line 1578
    new-instance v13, Lfg0;

    .line 1579
    .line 1580
    invoke-direct {v13, v8, v2}, Lfg0;-><init>(FF)V

    .line 1581
    .line 1582
    .line 1583
    new-array v2, v14, [Lcf0;

    .line 1584
    .line 1585
    const/16 v20, 0x0

    .line 1586
    .line 1587
    aput-object v13, v2, v20

    .line 1588
    .line 1589
    invoke-direct {v6, v2}, Ldf0;-><init>([Lcf0;)V
    :try_end_7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_1

    .line 1590
    .line 1591
    .line 1592
    move-object v8, v6

    .line 1593
    goto :goto_2a

    .line 1594
    :catch_1
    const/4 v8, 0x0

    .line 1595
    :goto_2a
    invoke-virtual {v9, v8}, Ldf0;->b(Ldf0;)Ldf0;

    .line 1596
    .line 1597
    .line 1598
    move-result-object v2

    .line 1599
    move-object v9, v2

    .line 1600
    goto :goto_29

    .line 1601
    :cond_52
    const v2, 0x6368706c

    .line 1602
    .line 1603
    .line 1604
    if-ne v14, v2, :cond_50

    .line 1605
    .line 1606
    const/4 v2, 0x5

    .line 1607
    :try_start_8
    invoke-virtual {v5, v2}, Lij0;->G(I)V

    .line 1608
    .line 1609
    .line 1610
    invoke-virtual {v5}, Lij0;->l()I

    .line 1611
    .line 1612
    .line 1613
    move-result v2

    .line 1614
    new-instance v6, Ljava/util/ArrayList;

    .line 1615
    .line 1616
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1617
    .line 1618
    .line 1619
    const/4 v8, 0x0

    .line 1620
    :goto_2b
    if-ge v8, v2, :cond_54

    .line 1621
    .line 1622
    invoke-virtual {v5}, Lij0;->n()J

    .line 1623
    .line 1624
    .line 1625
    move-result-wide v13

    .line 1626
    const-wide/16 v27, 0x2710

    .line 1627
    .line 1628
    div-long v13, v13, v27

    .line 1629
    .line 1630
    const-wide/16 v27, 0x0

    .line 1631
    .line 1632
    cmp-long v23, v13, v27

    .line 1633
    .line 1634
    if-gez v23, :cond_53

    .line 1635
    .line 1636
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    :cond_53
    invoke-virtual {v5}, Lij0;->t()I

    .line 1642
    .line 1643
    .line 1644
    move-result v7

    .line 1645
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1646
    .line 1647
    invoke-virtual {v5, v7, v10}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 1648
    .line 1649
    .line 1650
    move-result-object v7

    .line 1651
    new-instance v10, Lv60;
    :try_end_8
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_8 .. :try_end_8} :catch_2

    .line 1652
    .line 1653
    const/4 v11, 0x0

    .line 1654
    :try_start_9
    invoke-direct {v10, v11, v7}, Lv60;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1655
    .line 1656
    .line 1657
    new-instance v7, Ljg;

    .line 1658
    .line 1659
    invoke-direct {v7, v13, v14, v10}, Ljg;-><init>(JLv60;)V

    .line 1660
    .line 1661
    .line 1662
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1663
    .line 1664
    .line 1665
    add-int/lit8 v8, v8, 0x1

    .line 1666
    .line 1667
    const/16 v7, 0x8

    .line 1668
    .line 1669
    const v10, 0x64617461

    .line 1670
    .line 1671
    .line 1672
    const/4 v11, 0x4

    .line 1673
    goto :goto_2b

    .line 1674
    :catch_2
    const/4 v11, 0x0

    .line 1675
    goto :goto_2c

    .line 1676
    :cond_54
    const/4 v11, 0x0

    .line 1677
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1678
    .line 1679
    .line 1680
    move-result v2

    .line 1681
    if-eqz v2, :cond_55

    .line 1682
    .line 1683
    :catch_3
    :goto_2c
    move-object v8, v11

    .line 1684
    goto :goto_2d

    .line 1685
    :cond_55
    new-instance v8, Ldf0;

    .line 1686
    .line 1687
    invoke-direct {v8, v6}, Ldf0;-><init>(Ljava/util/ArrayList;)V
    :try_end_9
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9 .. :try_end_9} :catch_3

    .line 1688
    .line 1689
    .line 1690
    :goto_2d
    invoke-virtual {v9, v8}, Ldf0;->b(Ldf0;)Ldf0;

    .line 1691
    .line 1692
    .line 1693
    move-result-object v2

    .line 1694
    move-object v9, v2

    .line 1695
    :goto_2e
    add-int v12, v12, v36

    .line 1696
    .line 1697
    invoke-virtual {v5, v12}, Lij0;->F(I)V

    .line 1698
    .line 1699
    .line 1700
    move/from16 v6, v33

    .line 1701
    .line 1702
    move/from16 v7, v34

    .line 1703
    .line 1704
    move-object/from16 v2, v37

    .line 1705
    .line 1706
    const/16 v8, 0x8

    .line 1707
    .line 1708
    const/16 v18, 0x1

    .line 1709
    .line 1710
    goto/16 :goto_d

    .line 1711
    .line 1712
    :cond_56
    move-object/from16 v37, v2

    .line 1713
    .line 1714
    move/from16 v33, v6

    .line 1715
    .line 1716
    const/4 v11, 0x0

    .line 1717
    invoke-virtual {v4, v9}, Lex;->b(Ldf0;)V

    .line 1718
    .line 1719
    .line 1720
    move-object v2, v9

    .line 1721
    goto :goto_2f

    .line 1722
    :cond_57
    move-object/from16 v37, v2

    .line 1723
    .line 1724
    move/from16 v33, v6

    .line 1725
    .line 1726
    const/4 v11, 0x0

    .line 1727
    move-object v2, v11

    .line 1728
    :goto_2f
    new-instance v10, Ldf0;

    .line 1729
    .line 1730
    const v5, 0x6d766864

    .line 1731
    .line 1732
    .line 1733
    invoke-virtual {v3, v5}, Ldg0;->f(I)Leg0;

    .line 1734
    .line 1735
    .line 1736
    move-result-object v5

    .line 1737
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1738
    .line 1739
    .line 1740
    iget-object v5, v5, Leg0;->k:Lij0;

    .line 1741
    .line 1742
    invoke-static {v5}, Lsd;->e(Lij0;)Lgg0;

    .line 1743
    .line 1744
    .line 1745
    move-result-object v5

    .line 1746
    const/4 v6, 0x1

    .line 1747
    new-array v7, v6, [Lcf0;

    .line 1748
    .line 1749
    const/16 v20, 0x0

    .line 1750
    .line 1751
    aput-object v5, v7, v20

    .line 1752
    .line 1753
    invoke-direct {v10, v7}, Ldf0;-><init>([Lcf0;)V

    .line 1754
    .line 1755
    .line 1756
    and-int/lit8 v5, v33, 0x10

    .line 1757
    .line 1758
    if-eqz v5, :cond_58

    .line 1759
    .line 1760
    const/4 v8, 0x1

    .line 1761
    goto :goto_30

    .line 1762
    :cond_58
    const/4 v8, 0x0

    .line 1763
    :goto_30
    new-instance v9, Lsm;

    .line 1764
    .line 1765
    invoke-direct {v9, v0}, Lsm;-><init>(Lyw;)V

    .line 1766
    .line 1767
    .line 1768
    move-wide/from16 v5, v30

    .line 1769
    .line 1770
    move-object/from16 v7, v32

    .line 1771
    .line 1772
    invoke-static/range {v3 .. v9}, Lsd;->h(Ldg0;Lex;JLgq;ZLsm;)Ljava/util/ArrayList;

    .line 1773
    .line 1774
    .line 1775
    move-result-object v3

    .line 1776
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1777
    .line 1778
    .line 1779
    move-result v5

    .line 1780
    iget-object v6, v0, Lyw;->d:Landroid/util/SparseArray;

    .line 1781
    .line 1782
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 1783
    .line 1784
    .line 1785
    move-result v7

    .line 1786
    if-nez v7, :cond_6e

    .line 1787
    .line 1788
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1789
    .line 1790
    .line 1791
    move-result v7

    .line 1792
    const/4 v8, 0x0

    .line 1793
    const/4 v9, 0x0

    .line 1794
    :cond_59
    :goto_31
    if-ge v9, v7, :cond_5d

    .line 1795
    .line 1796
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1797
    .line 1798
    .line 1799
    move-result-object v12

    .line 1800
    add-int/lit8 v9, v9, 0x1

    .line 1801
    .line 1802
    check-cast v12, Lcz0;

    .line 1803
    .line 1804
    iget-object v12, v12, Lcz0;->a:Lvy0;

    .line 1805
    .line 1806
    iget-object v12, v12, Lvy0;->g:Llw;

    .line 1807
    .line 1808
    iget-object v12, v12, Llw;->o:Ljava/lang/String;

    .line 1809
    .line 1810
    invoke-static {v12}, Lnf0;->l(Ljava/lang/String;)Z

    .line 1811
    .line 1812
    .line 1813
    move-result v13

    .line 1814
    if-eqz v13, :cond_5a

    .line 1815
    .line 1816
    const-string v11, "video/mp4"

    .line 1817
    .line 1818
    goto :goto_32

    .line 1819
    :cond_5a
    invoke-static {v12}, Lnf0;->h(Ljava/lang/String;)Z

    .line 1820
    .line 1821
    .line 1822
    move-result v13

    .line 1823
    if-eqz v13, :cond_5b

    .line 1824
    .line 1825
    const/4 v8, 0x1

    .line 1826
    goto :goto_31

    .line 1827
    :cond_5b
    invoke-static {v12}, Lnf0;->j(Ljava/lang/String;)Z

    .line 1828
    .line 1829
    .line 1830
    move-result v13

    .line 1831
    if-eqz v13, :cond_59

    .line 1832
    .line 1833
    const-string v13, "image/heic"

    .line 1834
    .line 1835
    invoke-static {v12, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1836
    .line 1837
    .line 1838
    move-result v13

    .line 1839
    if-eqz v13, :cond_5c

    .line 1840
    .line 1841
    const-string v11, "image/heif"

    .line 1842
    .line 1843
    goto :goto_31

    .line 1844
    :cond_5c
    const-string v13, "image/avif"

    .line 1845
    .line 1846
    invoke-static {v12, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1847
    .line 1848
    .line 1849
    move-result v12

    .line 1850
    if-eqz v12, :cond_59

    .line 1851
    .line 1852
    move-object v11, v13

    .line 1853
    goto :goto_31

    .line 1854
    :cond_5d
    if-eqz v8, :cond_5e

    .line 1855
    .line 1856
    const-string v11, "audio/mp4"

    .line 1857
    .line 1858
    goto :goto_32

    .line 1859
    :cond_5e
    if-eqz v11, :cond_5f

    .line 1860
    .line 1861
    goto :goto_32

    .line 1862
    :cond_5f
    const-string v11, "application/mp4"

    .line 1863
    .line 1864
    :goto_32
    const/4 v7, 0x0

    .line 1865
    :goto_33
    if-ge v7, v5, :cond_6d

    .line 1866
    .line 1867
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1868
    .line 1869
    .line 1870
    move-result-object v8

    .line 1871
    check-cast v8, Lcz0;

    .line 1872
    .line 1873
    iget-object v9, v8, Lcz0;->a:Lvy0;

    .line 1874
    .line 1875
    iget-boolean v12, v9, Lvy0;->m:Z

    .line 1876
    .line 1877
    iget v13, v9, Lvy0;->a:I

    .line 1878
    .line 1879
    iget-object v14, v9, Lvy0;->g:Llw;

    .line 1880
    .line 1881
    iget v15, v9, Lvy0;->b:I

    .line 1882
    .line 1883
    if-nez v12, :cond_60

    .line 1884
    .line 1885
    move-object/from16 v22, v1

    .line 1886
    .line 1887
    move-object/from16 v23, v2

    .line 1888
    .line 1889
    move-object/from16 v19, v3

    .line 1890
    .line 1891
    move-object/from16 v26, v4

    .line 1892
    .line 1893
    move/from16 v21, v5

    .line 1894
    .line 1895
    move/from16 v16, v7

    .line 1896
    .line 1897
    move-object/from16 v17, v11

    .line 1898
    .line 1899
    move-object/from16 v2, v37

    .line 1900
    .line 1901
    const/4 v14, 0x2

    .line 1902
    goto/16 :goto_3a

    .line 1903
    .line 1904
    :cond_60
    iget-object v12, v0, Lyw;->G:Ldv;

    .line 1905
    .line 1906
    invoke-interface {v12, v7, v15}, Ldv;->n(II)Lbz0;

    .line 1907
    .line 1908
    .line 1909
    move-result-object v12

    .line 1910
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1911
    .line 1912
    .line 1913
    move/from16 v16, v7

    .line 1914
    .line 1915
    invoke-virtual {v14}, Llw;->a()Lkw;

    .line 1916
    .line 1917
    .line 1918
    move-result-object v7

    .line 1919
    move-object/from16 v17, v11

    .line 1920
    .line 1921
    invoke-static/range {v17 .. v17}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 1922
    .line 1923
    .line 1924
    move-result-object v11

    .line 1925
    iput-object v11, v7, Lkw;->m:Ljava/lang/String;

    .line 1926
    .line 1927
    const/4 v11, 0x1

    .line 1928
    if-ne v15, v11, :cond_61

    .line 1929
    .line 1930
    iget v11, v4, Lex;->a:I

    .line 1931
    .line 1932
    move-object/from16 v19, v3

    .line 1933
    .line 1934
    const/4 v3, -0x1

    .line 1935
    move/from16 v21, v5

    .line 1936
    .line 1937
    if-eq v11, v3, :cond_62

    .line 1938
    .line 1939
    iget v5, v4, Lex;->b:I

    .line 1940
    .line 1941
    if-eq v5, v3, :cond_62

    .line 1942
    .line 1943
    iput v11, v7, Lkw;->L:I

    .line 1944
    .line 1945
    iput v5, v7, Lkw;->M:I

    .line 1946
    .line 1947
    goto :goto_34

    .line 1948
    :cond_61
    move-object/from16 v19, v3

    .line 1949
    .line 1950
    move/from16 v21, v5

    .line 1951
    .line 1952
    const/4 v3, -0x1

    .line 1953
    :cond_62
    :goto_34
    iget-object v5, v14, Llw;->l:Ldf0;

    .line 1954
    .line 1955
    filled-new-array {v2, v10}, [Ldf0;

    .line 1956
    .line 1957
    .line 1958
    move-result-object v11

    .line 1959
    if-eqz v5, :cond_63

    .line 1960
    .line 1961
    goto :goto_35

    .line 1962
    :cond_63
    new-instance v5, Ldf0;

    .line 1963
    .line 1964
    const/4 v14, 0x0

    .line 1965
    new-array v3, v14, [Lcf0;

    .line 1966
    .line 1967
    invoke-direct {v5, v3}, Ldf0;-><init>([Lcf0;)V

    .line 1968
    .line 1969
    .line 1970
    :goto_35
    if-eqz v1, :cond_68

    .line 1971
    .line 1972
    invoke-static {}, Lv40;->i()Lr40;

    .line 1973
    .line 1974
    .line 1975
    move-result-object v3

    .line 1976
    iget-object v14, v1, Ldf0;->a:[Lcf0;

    .line 1977
    .line 1978
    move-object/from16 v22, v1

    .line 1979
    .line 1980
    array-length v1, v14

    .line 1981
    move-object/from16 v23, v2

    .line 1982
    .line 1983
    const/4 v2, 0x0

    .line 1984
    :goto_36
    if-ge v2, v1, :cond_65

    .line 1985
    .line 1986
    move/from16 v24, v1

    .line 1987
    .line 1988
    aget-object v1, v14, v2

    .line 1989
    .line 1990
    move/from16 v25, v2

    .line 1991
    .line 1992
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1993
    .line 1994
    .line 1995
    move-result-object v2

    .line 1996
    move-object/from16 v26, v4

    .line 1997
    .line 1998
    const-class v4, Lvb0;

    .line 1999
    .line 2000
    invoke-virtual {v4, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 2001
    .line 2002
    .line 2003
    move-result v2

    .line 2004
    if-eqz v2, :cond_64

    .line 2005
    .line 2006
    invoke-virtual {v4, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2007
    .line 2008
    .line 2009
    move-result-object v1

    .line 2010
    check-cast v1, Lcf0;

    .line 2011
    .line 2012
    invoke-virtual {v3, v1}, Ln40;->b(Ljava/lang/Object;)V

    .line 2013
    .line 2014
    .line 2015
    :cond_64
    add-int/lit8 v2, v25, 0x1

    .line 2016
    .line 2017
    move/from16 v1, v24

    .line 2018
    .line 2019
    move-object/from16 v4, v26

    .line 2020
    .line 2021
    goto :goto_36

    .line 2022
    :cond_65
    move-object/from16 v26, v4

    .line 2023
    .line 2024
    invoke-virtual {v3}, Lr40;->f()Lzn0;

    .line 2025
    .line 2026
    .line 2027
    move-result-object v1

    .line 2028
    const/4 v14, 0x0

    .line 2029
    invoke-virtual {v1, v14}, Lv40;->l(I)Ls40;

    .line 2030
    .line 2031
    .line 2032
    move-result-object v1

    .line 2033
    :cond_66
    :goto_37
    invoke-virtual {v1}, Ls40;->hasNext()Z

    .line 2034
    .line 2035
    .line 2036
    move-result v2

    .line 2037
    if-eqz v2, :cond_69

    .line 2038
    .line 2039
    invoke-virtual {v1}, Ls40;->next()Ljava/lang/Object;

    .line 2040
    .line 2041
    .line 2042
    move-result-object v2

    .line 2043
    check-cast v2, Lvb0;

    .line 2044
    .line 2045
    iget-object v3, v2, Lvb0;->a:Ljava/lang/String;

    .line 2046
    .line 2047
    const-string v4, "com.android.capture.fps"

    .line 2048
    .line 2049
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 2050
    .line 2051
    .line 2052
    move-result v3

    .line 2053
    if-eqz v3, :cond_67

    .line 2054
    .line 2055
    const/4 v14, 0x2

    .line 2056
    if-ne v15, v14, :cond_66

    .line 2057
    .line 2058
    :cond_67
    const/4 v14, 0x1

    .line 2059
    new-array v3, v14, [Lcf0;

    .line 2060
    .line 2061
    const/16 v20, 0x0

    .line 2062
    .line 2063
    aput-object v2, v3, v20

    .line 2064
    .line 2065
    invoke-virtual {v5, v3}, Ldf0;->a([Lcf0;)Ldf0;

    .line 2066
    .line 2067
    .line 2068
    move-result-object v2

    .line 2069
    move-object v5, v2

    .line 2070
    goto :goto_37

    .line 2071
    :cond_68
    move-object/from16 v22, v1

    .line 2072
    .line 2073
    move-object/from16 v23, v2

    .line 2074
    .line 2075
    move-object/from16 v26, v4

    .line 2076
    .line 2077
    :cond_69
    const/4 v1, 0x0

    .line 2078
    const/4 v14, 0x2

    .line 2079
    :goto_38
    if-ge v1, v14, :cond_6a

    .line 2080
    .line 2081
    aget-object v2, v11, v1

    .line 2082
    .line 2083
    invoke-virtual {v5, v2}, Ldf0;->b(Ldf0;)Ldf0;

    .line 2084
    .line 2085
    .line 2086
    move-result-object v5

    .line 2087
    add-int/lit8 v1, v1, 0x1

    .line 2088
    .line 2089
    goto :goto_38

    .line 2090
    :cond_6a
    iget-object v1, v5, Ldf0;->a:[Lcf0;

    .line 2091
    .line 2092
    array-length v1, v1

    .line 2093
    if-lez v1, :cond_6b

    .line 2094
    .line 2095
    iput-object v5, v7, Lkw;->k:Ldf0;

    .line 2096
    .line 2097
    :cond_6b
    new-instance v1, Lxw;

    .line 2098
    .line 2099
    invoke-virtual/range {v37 .. v37}, Landroid/util/SparseArray;->size()I

    .line 2100
    .line 2101
    .line 2102
    move-result v2

    .line 2103
    const/4 v11, 0x1

    .line 2104
    if-ne v2, v11, :cond_6c

    .line 2105
    .line 2106
    move-object/from16 v2, v37

    .line 2107
    .line 2108
    const/4 v3, 0x0

    .line 2109
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 2110
    .line 2111
    .line 2112
    move-result-object v4

    .line 2113
    check-cast v4, Lyn;

    .line 2114
    .line 2115
    goto :goto_39

    .line 2116
    :cond_6c
    move-object/from16 v2, v37

    .line 2117
    .line 2118
    invoke-virtual {v2, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 2119
    .line 2120
    .line 2121
    move-result-object v3

    .line 2122
    move-object v4, v3

    .line 2123
    check-cast v4, Lyn;

    .line 2124
    .line 2125
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2126
    .line 2127
    .line 2128
    :goto_39
    new-instance v3, Llw;

    .line 2129
    .line 2130
    invoke-direct {v3, v7}, Llw;-><init>(Lkw;)V

    .line 2131
    .line 2132
    .line 2133
    invoke-direct {v1, v12, v8, v4, v3}, Lxw;-><init>(Lbz0;Lcz0;Lyn;Llw;)V

    .line 2134
    .line 2135
    .line 2136
    invoke-virtual {v6, v13, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2137
    .line 2138
    .line 2139
    iget-wide v3, v0, Lyw;->y:J

    .line 2140
    .line 2141
    iget-wide v7, v9, Lvy0;->e:J

    .line 2142
    .line 2143
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    .line 2144
    .line 2145
    .line 2146
    move-result-wide v3

    .line 2147
    iput-wide v3, v0, Lyw;->y:J

    .line 2148
    .line 2149
    :goto_3a
    add-int/lit8 v7, v16, 0x1

    .line 2150
    .line 2151
    move-object/from16 v37, v2

    .line 2152
    .line 2153
    move-object/from16 v11, v17

    .line 2154
    .line 2155
    move-object/from16 v3, v19

    .line 2156
    .line 2157
    move/from16 v5, v21

    .line 2158
    .line 2159
    move-object/from16 v1, v22

    .line 2160
    .line 2161
    move-object/from16 v2, v23

    .line 2162
    .line 2163
    move-object/from16 v4, v26

    .line 2164
    .line 2165
    goto/16 :goto_33

    .line 2166
    .line 2167
    :cond_6d
    iget-object v1, v0, Lyw;->G:Ldv;

    .line 2168
    .line 2169
    invoke-interface {v1}, Ldv;->b()V

    .line 2170
    .line 2171
    .line 2172
    goto/16 :goto_0

    .line 2173
    .line 2174
    :cond_6e
    move-object/from16 v19, v3

    .line 2175
    .line 2176
    move-object/from16 v2, v37

    .line 2177
    .line 2178
    move v3, v5

    .line 2179
    const/4 v1, 0x0

    .line 2180
    const/4 v7, 0x0

    .line 2181
    :goto_3b
    if-ge v7, v3, :cond_70

    .line 2182
    .line 2183
    move-object/from16 v4, v19

    .line 2184
    .line 2185
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 2186
    .line 2187
    .line 2188
    move-result-object v5

    .line 2189
    check-cast v5, Lcz0;

    .line 2190
    .line 2191
    iget-object v5, v5, Lcz0;->a:Lvy0;

    .line 2192
    .line 2193
    iget-boolean v5, v5, Lvy0;->m:Z

    .line 2194
    .line 2195
    if-eqz v5, :cond_6f

    .line 2196
    .line 2197
    add-int/lit8 v1, v1, 0x1

    .line 2198
    .line 2199
    :cond_6f
    add-int/lit8 v7, v7, 0x1

    .line 2200
    .line 2201
    move-object/from16 v19, v4

    .line 2202
    .line 2203
    goto :goto_3b

    .line 2204
    :cond_70
    move-object/from16 v4, v19

    .line 2205
    .line 2206
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 2207
    .line 2208
    .line 2209
    move-result v5

    .line 2210
    if-ne v5, v1, :cond_71

    .line 2211
    .line 2212
    const/4 v7, 0x1

    .line 2213
    goto :goto_3c

    .line 2214
    :cond_71
    const/4 v7, 0x0

    .line 2215
    :goto_3c
    invoke-static {v7}, Lza2;->p(Z)V

    .line 2216
    .line 2217
    .line 2218
    const/4 v7, 0x0

    .line 2219
    :goto_3d
    if-ge v7, v3, :cond_0

    .line 2220
    .line 2221
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 2222
    .line 2223
    .line 2224
    move-result-object v1

    .line 2225
    check-cast v1, Lcz0;

    .line 2226
    .line 2227
    iget-object v5, v1, Lcz0;->a:Lvy0;

    .line 2228
    .line 2229
    iget-boolean v8, v5, Lvy0;->m:Z

    .line 2230
    .line 2231
    iget v5, v5, Lvy0;->a:I

    .line 2232
    .line 2233
    if-nez v8, :cond_72

    .line 2234
    .line 2235
    const/4 v12, 0x0

    .line 2236
    const/4 v14, 0x1

    .line 2237
    goto :goto_3f

    .line 2238
    :cond_72
    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 2239
    .line 2240
    .line 2241
    move-result-object v8

    .line 2242
    check-cast v8, Lxw;

    .line 2243
    .line 2244
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 2245
    .line 2246
    .line 2247
    move-result v9

    .line 2248
    const/4 v14, 0x1

    .line 2249
    if-ne v9, v14, :cond_73

    .line 2250
    .line 2251
    const/4 v12, 0x0

    .line 2252
    invoke-virtual {v2, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 2253
    .line 2254
    .line 2255
    move-result-object v5

    .line 2256
    check-cast v5, Lyn;

    .line 2257
    .line 2258
    goto :goto_3e

    .line 2259
    :cond_73
    const/4 v12, 0x0

    .line 2260
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 2261
    .line 2262
    .line 2263
    move-result-object v5

    .line 2264
    check-cast v5, Lyn;

    .line 2265
    .line 2266
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2267
    .line 2268
    .line 2269
    :goto_3e
    iput-object v1, v8, Lxw;->d:Lcz0;

    .line 2270
    .line 2271
    iput-object v5, v8, Lxw;->e:Lyn;

    .line 2272
    .line 2273
    iget-object v1, v8, Lxw;->l:Llw;

    .line 2274
    .line 2275
    if-nez v1, :cond_74

    .line 2276
    .line 2277
    iget-object v1, v8, Lxw;->a:Lbz0;

    .line 2278
    .line 2279
    iget-object v5, v8, Lxw;->m:Llw;

    .line 2280
    .line 2281
    invoke-interface {v1, v5}, Lbz0;->d(Llw;)V

    .line 2282
    .line 2283
    .line 2284
    :cond_74
    invoke-virtual {v8}, Lxw;->e()V

    .line 2285
    .line 2286
    .line 2287
    :goto_3f
    add-int/lit8 v7, v7, 0x1

    .line 2288
    .line 2289
    goto :goto_3d

    .line 2290
    :cond_75
    const v4, 0x6d6f6f66

    .line 2291
    .line 2292
    .line 2293
    if-ne v2, v4, :cond_76

    .line 2294
    .line 2295
    invoke-virtual {v0, v3}, Lyw;->h(Ldg0;)V

    .line 2296
    .line 2297
    .line 2298
    goto/16 :goto_0

    .line 2299
    .line 2300
    :cond_76
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 2301
    .line 2302
    .line 2303
    move-result v2

    .line 2304
    if-nez v2, :cond_0

    .line 2305
    .line 2306
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 2307
    .line 2308
    .line 2309
    move-result-object v1

    .line 2310
    check-cast v1, Ldg0;

    .line 2311
    .line 2312
    iget-object v1, v1, Ldg0;->m:Ljava/util/ArrayList;

    .line 2313
    .line 2314
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2315
    .line 2316
    .line 2317
    goto/16 :goto_0

    .line 2318
    .line 2319
    :cond_77
    invoke-virtual {v0}, Lyw;->e()V

    .line 2320
    .line 2321
    .line 2322
    return-void
.end method

.method public final l(Lin;)Z
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v2, v1, Lin;->c:J

    .line 6
    .line 7
    iget v4, v0, Lyw;->t:I

    .line 8
    .line 9
    iget-object v5, v0, Lyw;->l:Lij0;

    .line 10
    .line 11
    const/4 v6, 0x1

    .line 12
    const/16 v7, 0x8

    .line 13
    .line 14
    const/4 v8, 0x0

    .line 15
    if-nez v4, :cond_1

    .line 16
    .line 17
    iget-object v4, v5, Lij0;->a:[B

    .line 18
    .line 19
    invoke-virtual {v1, v4, v8, v7, v6}, Lin;->g([BIIZ)Z

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    if-nez v4, :cond_0

    .line 24
    .line 25
    return v8

    .line 26
    :cond_0
    iput v7, v0, Lyw;->t:I

    .line 27
    .line 28
    invoke-virtual {v5, v8}, Lij0;->F(I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v5}, Lij0;->v()J

    .line 32
    .line 33
    .line 34
    move-result-wide v9

    .line 35
    iput-wide v9, v0, Lyw;->s:J

    .line 36
    .line 37
    invoke-virtual {v5}, Lij0;->l()I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    iput v4, v0, Lyw;->r:I

    .line 42
    .line 43
    :cond_1
    iget-wide v9, v0, Lyw;->s:J

    .line 44
    .line 45
    const-wide/16 v11, 0x1

    .line 46
    .line 47
    cmp-long v4, v9, v11

    .line 48
    .line 49
    iget-object v11, v0, Lyw;->m:Ljava/util/ArrayDeque;

    .line 50
    .line 51
    const-wide/16 v12, -0x1

    .line 52
    .line 53
    if-nez v4, :cond_2

    .line 54
    .line 55
    iget-object v4, v5, Lij0;->a:[B

    .line 56
    .line 57
    invoke-virtual {v1, v4, v7, v7, v8}, Lin;->g([BIIZ)Z

    .line 58
    .line 59
    .line 60
    iget v4, v0, Lyw;->t:I

    .line 61
    .line 62
    add-int/2addr v4, v7

    .line 63
    iput v4, v0, Lyw;->t:I

    .line 64
    .line 65
    invoke-virtual {v5}, Lij0;->z()J

    .line 66
    .line 67
    .line 68
    move-result-wide v9

    .line 69
    iput-wide v9, v0, Lyw;->s:J

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_2
    const-wide/16 v14, 0x0

    .line 73
    .line 74
    cmp-long v4, v9, v14

    .line 75
    .line 76
    if-nez v4, :cond_4

    .line 77
    .line 78
    cmp-long v4, v2, v12

    .line 79
    .line 80
    if-nez v4, :cond_3

    .line 81
    .line 82
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    if-nez v4, :cond_3

    .line 87
    .line 88
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    check-cast v4, Ldg0;

    .line 93
    .line 94
    iget-wide v9, v4, Ldg0;->k:J

    .line 95
    .line 96
    goto :goto_0

    .line 97
    :cond_3
    move-wide v9, v2

    .line 98
    :goto_0
    cmp-long v4, v9, v12

    .line 99
    .line 100
    if-eqz v4, :cond_4

    .line 101
    .line 102
    iget-wide v14, v1, Lin;->d:J

    .line 103
    .line 104
    sub-long/2addr v9, v14

    .line 105
    iget v4, v0, Lyw;->t:I

    .line 106
    .line 107
    int-to-long v14, v4

    .line 108
    add-long/2addr v9, v14

    .line 109
    iput-wide v9, v0, Lyw;->s:J

    .line 110
    .line 111
    :cond_4
    :goto_1
    iget-wide v9, v0, Lyw;->s:J

    .line 112
    .line 113
    iget v4, v0, Lyw;->t:I

    .line 114
    .line 115
    int-to-long v14, v4

    .line 116
    cmp-long v9, v9, v14

    .line 117
    .line 118
    if-gez v9, :cond_6

    .line 119
    .line 120
    iget v9, v0, Lyw;->r:I

    .line 121
    .line 122
    const v10, 0x66726565

    .line 123
    .line 124
    .line 125
    if-ne v9, v10, :cond_5

    .line 126
    .line 127
    if-ne v4, v7, :cond_5

    .line 128
    .line 129
    iput-wide v14, v0, Lyw;->s:J

    .line 130
    .line 131
    goto :goto_2

    .line 132
    :cond_5
    const-string v0, "Atom size less than header length (unsupported)."

    .line 133
    .line 134
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    throw v0

    .line 139
    :cond_6
    :goto_2
    iget-wide v9, v0, Lyw;->L:J

    .line 140
    .line 141
    cmp-long v4, v9, v12

    .line 142
    .line 143
    const v9, 0x73696478

    .line 144
    .line 145
    .line 146
    iget-object v10, v0, Lyw;->i:Lij0;

    .line 147
    .line 148
    if-eqz v4, :cond_8

    .line 149
    .line 150
    iget v2, v0, Lyw;->r:I

    .line 151
    .line 152
    iget-wide v3, v0, Lyw;->s:J

    .line 153
    .line 154
    if-ne v2, v9, :cond_7

    .line 155
    .line 156
    long-to-int v2, v3

    .line 157
    invoke-virtual {v10, v2}, Lij0;->C(I)V

    .line 158
    .line 159
    .line 160
    iget-object v2, v5, Lij0;->a:[B

    .line 161
    .line 162
    iget-object v3, v10, Lij0;->a:[B

    .line 163
    .line 164
    invoke-static {v2, v8, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 165
    .line 166
    .line 167
    iget-object v2, v10, Lij0;->a:[B

    .line 168
    .line 169
    iget-wide v3, v0, Lyw;->s:J

    .line 170
    .line 171
    iget v5, v0, Lyw;->t:I

    .line 172
    .line 173
    int-to-long v11, v5

    .line 174
    sub-long/2addr v3, v11

    .line 175
    long-to-int v3, v3

    .line 176
    invoke-virtual {v1, v2, v7, v3, v8}, Lin;->g([BIIZ)Z

    .line 177
    .line 178
    .line 179
    iget-wide v2, v1, Lin;->d:J

    .line 180
    .line 181
    iget v1, v1, Lin;->f:I

    .line 182
    .line 183
    int-to-long v4, v1

    .line 184
    add-long/2addr v2, v4

    .line 185
    invoke-static {v2, v3, v10}, Lyw;->j(JLij0;)Landroid/util/Pair;

    .line 186
    .line 187
    .line 188
    move-result-object v1

    .line 189
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 190
    .line 191
    check-cast v1, Log;

    .line 192
    .line 193
    iget-object v2, v0, Lyw;->p:Ly31;

    .line 194
    .line 195
    invoke-virtual {v2, v1}, Ly31;->e(Log;)V

    .line 196
    .line 197
    .line 198
    goto :goto_3

    .line 199
    :cond_7
    sub-long/2addr v3, v14

    .line 200
    long-to-int v2, v3

    .line 201
    invoke-virtual {v1, v2, v6}, Lin;->h(IZ)V

    .line 202
    .line 203
    .line 204
    :goto_3
    invoke-virtual {v0}, Lyw;->e()V

    .line 205
    .line 206
    .line 207
    return v6

    .line 208
    :cond_8
    move-wide/from16 v16, v12

    .line 209
    .line 210
    iget-wide v12, v1, Lin;->d:J

    .line 211
    .line 212
    sub-long/2addr v12, v14

    .line 213
    iget v4, v0, Lyw;->r:I

    .line 214
    .line 215
    const v14, 0x6d646174

    .line 216
    .line 217
    .line 218
    const v15, 0x6d6f6f66

    .line 219
    .line 220
    .line 221
    if-eq v4, v15, :cond_a

    .line 222
    .line 223
    if-ne v4, v14, :cond_9

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_9
    move-object/from16 v16, v10

    .line 227
    .line 228
    goto :goto_5

    .line 229
    :cond_a
    :goto_4
    iget-boolean v4, v0, Lyw;->J:Z

    .line 230
    .line 231
    if-nez v4, :cond_9

    .line 232
    .line 233
    cmp-long v2, v2, v16

    .line 234
    .line 235
    if-eqz v2, :cond_b

    .line 236
    .line 237
    iget-wide v2, v0, Lyw;->M:J

    .line 238
    .line 239
    cmp-long v2, v2, v16

    .line 240
    .line 241
    if-nez v2, :cond_b

    .line 242
    .line 243
    iget v2, v0, Lyw;->b:I

    .line 244
    .line 245
    and-int/lit16 v2, v2, 0x200

    .line 246
    .line 247
    if-eqz v2, :cond_b

    .line 248
    .line 249
    iput-wide v12, v0, Lyw;->M:J

    .line 250
    .line 251
    const/4 v1, 0x5

    .line 252
    iput v1, v0, Lyw;->q:I

    .line 253
    .line 254
    return v6

    .line 255
    :cond_b
    iget-object v2, v0, Lyw;->G:Ldv;

    .line 256
    .line 257
    new-instance v3, Lvr0;

    .line 258
    .line 259
    move-object/from16 v16, v10

    .line 260
    .line 261
    iget-wide v9, v0, Lyw;->y:J

    .line 262
    .line 263
    invoke-direct {v3, v9, v10, v8}, Lvr0;-><init>(JI)V

    .line 264
    .line 265
    .line 266
    invoke-interface {v2, v3}, Ldv;->s(Lwr0;)V

    .line 267
    .line 268
    .line 269
    iput-boolean v6, v0, Lyw;->J:Z

    .line 270
    .line 271
    :goto_5
    iget v2, v0, Lyw;->r:I

    .line 272
    .line 273
    if-ne v2, v15, :cond_c

    .line 274
    .line 275
    iget-object v2, v0, Lyw;->d:Landroid/util/SparseArray;

    .line 276
    .line 277
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 278
    .line 279
    .line 280
    move-result v3

    .line 281
    move v9, v8

    .line 282
    :goto_6
    if-ge v9, v3, :cond_c

    .line 283
    .line 284
    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 285
    .line 286
    .line 287
    move-result-object v10

    .line 288
    check-cast v10, Lxw;

    .line 289
    .line 290
    iget-object v10, v10, Lxw;->b:Lxy0;

    .line 291
    .line 292
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 293
    .line 294
    .line 295
    iput-wide v12, v10, Lxy0;->c:J

    .line 296
    .line 297
    iput-wide v12, v10, Lxy0;->b:J

    .line 298
    .line 299
    add-int/lit8 v9, v9, 0x1

    .line 300
    .line 301
    goto :goto_6

    .line 302
    :cond_c
    iget v2, v0, Lyw;->r:I

    .line 303
    .line 304
    const/4 v3, 0x0

    .line 305
    if-ne v2, v14, :cond_d

    .line 306
    .line 307
    iput-object v3, v0, Lyw;->A:Lxw;

    .line 308
    .line 309
    iget-wide v1, v0, Lyw;->s:J

    .line 310
    .line 311
    add-long/2addr v12, v1

    .line 312
    iput-wide v12, v0, Lyw;->v:J

    .line 313
    .line 314
    const/4 v1, 0x2

    .line 315
    iput v1, v0, Lyw;->q:I

    .line 316
    .line 317
    return v6

    .line 318
    :cond_d
    const v9, 0x6d6f6f76

    .line 319
    .line 320
    .line 321
    const v10, 0x68646c72    # 4.3148E24f

    .line 322
    .line 323
    .line 324
    const v12, 0x6d657461

    .line 325
    .line 326
    .line 327
    if-eq v2, v9, :cond_14

    .line 328
    .line 329
    const v9, 0x7472616b

    .line 330
    .line 331
    .line 332
    if-eq v2, v9, :cond_14

    .line 333
    .line 334
    const v9, 0x6d646961

    .line 335
    .line 336
    .line 337
    if-eq v2, v9, :cond_14

    .line 338
    .line 339
    const v9, 0x6d696e66

    .line 340
    .line 341
    .line 342
    if-eq v2, v9, :cond_14

    .line 343
    .line 344
    const v9, 0x7374626c

    .line 345
    .line 346
    .line 347
    if-eq v2, v9, :cond_14

    .line 348
    .line 349
    if-eq v2, v15, :cond_14

    .line 350
    .line 351
    const v9, 0x74726166

    .line 352
    .line 353
    .line 354
    if-eq v2, v9, :cond_14

    .line 355
    .line 356
    const v9, 0x6d766578

    .line 357
    .line 358
    .line 359
    if-eq v2, v9, :cond_14

    .line 360
    .line 361
    const v9, 0x65647473

    .line 362
    .line 363
    .line 364
    if-eq v2, v9, :cond_14

    .line 365
    .line 366
    if-ne v2, v12, :cond_e

    .line 367
    .line 368
    goto/16 :goto_8

    .line 369
    .line 370
    :cond_e
    const-wide/32 v11, 0x7fffffff

    .line 371
    .line 372
    .line 373
    if-eq v2, v10, :cond_11

    .line 374
    .line 375
    const v1, 0x6d646864

    .line 376
    .line 377
    .line 378
    if-eq v2, v1, :cond_11

    .line 379
    .line 380
    const v1, 0x6d766864

    .line 381
    .line 382
    .line 383
    if-eq v2, v1, :cond_11

    .line 384
    .line 385
    const v4, 0x73696478

    .line 386
    .line 387
    .line 388
    if-eq v2, v4, :cond_11

    .line 389
    .line 390
    const v1, 0x73747364

    .line 391
    .line 392
    .line 393
    if-eq v2, v1, :cond_11

    .line 394
    .line 395
    const v1, 0x73747473

    .line 396
    .line 397
    .line 398
    if-eq v2, v1, :cond_11

    .line 399
    .line 400
    const v1, 0x63747473

    .line 401
    .line 402
    .line 403
    if-eq v2, v1, :cond_11

    .line 404
    .line 405
    const v1, 0x73747363

    .line 406
    .line 407
    .line 408
    if-eq v2, v1, :cond_11

    .line 409
    .line 410
    const v1, 0x7374737a

    .line 411
    .line 412
    .line 413
    if-eq v2, v1, :cond_11

    .line 414
    .line 415
    const v1, 0x73747a32

    .line 416
    .line 417
    .line 418
    if-eq v2, v1, :cond_11

    .line 419
    .line 420
    const v1, 0x7374636f

    .line 421
    .line 422
    .line 423
    if-eq v2, v1, :cond_11

    .line 424
    .line 425
    const v1, 0x636f3634

    .line 426
    .line 427
    .line 428
    if-eq v2, v1, :cond_11

    .line 429
    .line 430
    const v1, 0x73747373

    .line 431
    .line 432
    .line 433
    if-eq v2, v1, :cond_11

    .line 434
    .line 435
    const v1, 0x74666474

    .line 436
    .line 437
    .line 438
    if-eq v2, v1, :cond_11

    .line 439
    .line 440
    const v1, 0x74666864

    .line 441
    .line 442
    .line 443
    if-eq v2, v1, :cond_11

    .line 444
    .line 445
    const v1, 0x746b6864

    .line 446
    .line 447
    .line 448
    if-eq v2, v1, :cond_11

    .line 449
    .line 450
    const v1, 0x74726578

    .line 451
    .line 452
    .line 453
    if-eq v2, v1, :cond_11

    .line 454
    .line 455
    const v1, 0x7472756e

    .line 456
    .line 457
    .line 458
    if-eq v2, v1, :cond_11

    .line 459
    .line 460
    const v1, 0x70737368    # 3.013775E29f

    .line 461
    .line 462
    .line 463
    if-eq v2, v1, :cond_11

    .line 464
    .line 465
    const v1, 0x7361697a

    .line 466
    .line 467
    .line 468
    if-eq v2, v1, :cond_11

    .line 469
    .line 470
    const v1, 0x7361696f

    .line 471
    .line 472
    .line 473
    if-eq v2, v1, :cond_11

    .line 474
    .line 475
    const v1, 0x73656e63

    .line 476
    .line 477
    .line 478
    if-eq v2, v1, :cond_11

    .line 479
    .line 480
    const v1, 0x75756964

    .line 481
    .line 482
    .line 483
    if-eq v2, v1, :cond_11

    .line 484
    .line 485
    const v1, 0x73626770

    .line 486
    .line 487
    .line 488
    if-eq v2, v1, :cond_11

    .line 489
    .line 490
    const v1, 0x73677064

    .line 491
    .line 492
    .line 493
    if-eq v2, v1, :cond_11

    .line 494
    .line 495
    const v1, 0x656c7374

    .line 496
    .line 497
    .line 498
    if-eq v2, v1, :cond_11

    .line 499
    .line 500
    const v1, 0x6d656864

    .line 501
    .line 502
    .line 503
    if-eq v2, v1, :cond_11

    .line 504
    .line 505
    const v1, 0x656d7367

    .line 506
    .line 507
    .line 508
    if-eq v2, v1, :cond_11

    .line 509
    .line 510
    const v1, 0x75647461

    .line 511
    .line 512
    .line 513
    if-eq v2, v1, :cond_11

    .line 514
    .line 515
    const v1, 0x6b657973

    .line 516
    .line 517
    .line 518
    if-eq v2, v1, :cond_11

    .line 519
    .line 520
    const v1, 0x696c7374

    .line 521
    .line 522
    .line 523
    if-ne v2, v1, :cond_f

    .line 524
    .line 525
    goto :goto_7

    .line 526
    :cond_f
    iget-wide v1, v0, Lyw;->s:J

    .line 527
    .line 528
    cmp-long v1, v1, v11

    .line 529
    .line 530
    if-gtz v1, :cond_10

    .line 531
    .line 532
    iput-object v3, v0, Lyw;->u:Lij0;

    .line 533
    .line 534
    iput v6, v0, Lyw;->q:I

    .line 535
    .line 536
    return v6

    .line 537
    :cond_10
    const-string v0, "Skipping atom with length > 2147483647 (unsupported)."

    .line 538
    .line 539
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 540
    .line 541
    .line 542
    move-result-object v0

    .line 543
    throw v0

    .line 544
    :cond_11
    :goto_7
    iget v1, v0, Lyw;->t:I

    .line 545
    .line 546
    if-ne v1, v7, :cond_13

    .line 547
    .line 548
    iget-wide v1, v0, Lyw;->s:J

    .line 549
    .line 550
    cmp-long v1, v1, v11

    .line 551
    .line 552
    if-gtz v1, :cond_12

    .line 553
    .line 554
    new-instance v1, Lij0;

    .line 555
    .line 556
    iget-wide v2, v0, Lyw;->s:J

    .line 557
    .line 558
    long-to-int v2, v2

    .line 559
    invoke-direct {v1, v2}, Lij0;-><init>(I)V

    .line 560
    .line 561
    .line 562
    iget-object v2, v5, Lij0;->a:[B

    .line 563
    .line 564
    iget-object v3, v1, Lij0;->a:[B

    .line 565
    .line 566
    invoke-static {v2, v8, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 567
    .line 568
    .line 569
    iput-object v1, v0, Lyw;->u:Lij0;

    .line 570
    .line 571
    iput v6, v0, Lyw;->q:I

    .line 572
    .line 573
    return v6

    .line 574
    :cond_12
    const-string v0, "Leaf atom with length > 2147483647 (unsupported)."

    .line 575
    .line 576
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 577
    .line 578
    .line 579
    move-result-object v0

    .line 580
    throw v0

    .line 581
    :cond_13
    const-string v0, "Leaf atom defines extended atom size (unsupported)."

    .line 582
    .line 583
    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    throw v0

    .line 588
    :cond_14
    :goto_8
    iget-wide v3, v1, Lin;->d:J

    .line 589
    .line 590
    iget-wide v13, v0, Lyw;->s:J

    .line 591
    .line 592
    add-long/2addr v3, v13

    .line 593
    const-wide/16 v17, 0x8

    .line 594
    .line 595
    sub-long v3, v3, v17

    .line 596
    .line 597
    iget v5, v0, Lyw;->t:I

    .line 598
    .line 599
    move-object v9, v11

    .line 600
    int-to-long v10, v5

    .line 601
    cmp-long v5, v13, v10

    .line 602
    .line 603
    if-eqz v5, :cond_16

    .line 604
    .line 605
    if-ne v2, v12, :cond_16

    .line 606
    .line 607
    move-object/from16 v2, v16

    .line 608
    .line 609
    invoke-virtual {v2, v7}, Lij0;->C(I)V

    .line 610
    .line 611
    .line 612
    iget-object v5, v2, Lij0;->a:[B

    .line 613
    .line 614
    invoke-virtual {v1, v5, v8, v7, v8}, Lin;->e([BIIZ)Z

    .line 615
    .line 616
    .line 617
    sget-object v5, Lsd;->a:[B

    .line 618
    .line 619
    iget v5, v2, Lij0;->b:I

    .line 620
    .line 621
    const/4 v7, 0x4

    .line 622
    invoke-virtual {v2, v7}, Lij0;->G(I)V

    .line 623
    .line 624
    .line 625
    invoke-virtual {v2}, Lij0;->l()I

    .line 626
    .line 627
    .line 628
    move-result v7

    .line 629
    const v15, 0x68646c72    # 4.3148E24f

    .line 630
    .line 631
    .line 632
    if-eq v7, v15, :cond_15

    .line 633
    .line 634
    add-int/lit8 v5, v5, 0x4

    .line 635
    .line 636
    :cond_15
    invoke-virtual {v2, v5}, Lij0;->F(I)V

    .line 637
    .line 638
    .line 639
    iget v2, v2, Lij0;->b:I

    .line 640
    .line 641
    invoke-virtual {v1, v2, v8}, Lin;->h(IZ)V

    .line 642
    .line 643
    .line 644
    iput v8, v1, Lin;->f:I

    .line 645
    .line 646
    :cond_16
    new-instance v1, Ldg0;

    .line 647
    .line 648
    iget v2, v0, Lyw;->r:I

    .line 649
    .line 650
    invoke-direct {v1, v2, v3, v4}, Ldg0;-><init>(IJ)V

    .line 651
    .line 652
    .line 653
    invoke-virtual {v9, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 654
    .line 655
    .line 656
    iget-wide v1, v0, Lyw;->s:J

    .line 657
    .line 658
    iget v5, v0, Lyw;->t:I

    .line 659
    .line 660
    int-to-long v7, v5

    .line 661
    cmp-long v1, v1, v7

    .line 662
    .line 663
    if-nez v1, :cond_17

    .line 664
    .line 665
    invoke-virtual {v0, v3, v4}, Lyw;->k(J)V

    .line 666
    .line 667
    .line 668
    return v6

    .line 669
    :cond_17
    invoke-virtual {v0}, Lyw;->e()V

    .line 670
    .line 671
    .line 672
    return v6
.end method
