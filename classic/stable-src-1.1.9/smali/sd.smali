.class public abstract Lsd;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 2
    .line 3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 4
    .line 5
    const-string v1, "OpusHead"

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lsd;->a:[B

    .line 12
    .line 13
    return-void
.end method

.method public static a(Lij0;IIIILjava/lang/String;Lgq;Lb6;I)V
    .locals 45

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    add-int/lit8 v7, v2, 0x10

    .line 1
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    const/16 v7, 0x8

    .line 2
    invoke-virtual {v0, v7}, Lij0;->G(I)V

    .line 3
    invoke-virtual {v0}, Lij0;->A()I

    move-result v8

    const/4 v9, 0x6

    .line 4
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    .line 5
    invoke-virtual {v0}, Lij0;->u()I

    move-result v10

    .line 6
    iget v11, v0, Lij0;->b:I

    const/4 v12, 0x4

    sub-int/2addr v11, v12

    .line 7
    invoke-virtual {v0, v11}, Lij0;->F(I)V

    .line 8
    invoke-virtual {v0}, Lij0;->l()I

    move-result v11

    const v13, 0x73617762

    const v14, 0x73616d72

    const v15, 0x69616d66

    if-ne v1, v15, :cond_0

    const/4 v8, -0x1

    const/4 v10, -0x1

    goto :goto_1

    :cond_0
    if-ne v1, v14, :cond_1

    const/16 v10, 0x1f40

    :goto_0
    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    if-ne v1, v13, :cond_2

    const/16 v10, 0x3e80

    goto :goto_0

    .line 9
    :cond_2
    :goto_1
    iget v7, v0, Lij0;->b:I

    const v12, 0x656e6361

    if-ne v1, v12, :cond_5

    .line 10
    invoke-static {v0, v2, v3}, Lsd;->f(Lij0;II)Landroid/util/Pair;

    move-result-object v12

    if-eqz v12, :cond_4

    .line 11
    iget-object v1, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v5, :cond_3

    const/4 v9, 0x0

    goto :goto_2

    .line 12
    :cond_3
    iget-object v9, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Lwy0;

    iget-object v9, v9, Lwy0;->b:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lgq;->a(Ljava/lang/String;)Lgq;

    move-result-object v5

    move-object v9, v5

    .line 13
    :goto_2
    iget-object v5, v6, Lb6;->c:Ljava/lang/Object;

    check-cast v5, [Lwy0;

    iget-object v12, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Lwy0;

    aput-object v12, v5, p8

    goto :goto_3

    :cond_4
    move-object v9, v5

    .line 14
    :goto_3
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    goto :goto_4

    :cond_5
    move-object v9, v5

    :goto_4
    const v5, 0x61632d33

    .line 15
    const-string v15, "audio/mhm1"

    const-string v20, "audio/ac4"

    const-string v21, "audio/eac3"

    const-string v22, "audio/ac3"

    const-string v23, "audio/raw"

    if-ne v1, v5, :cond_6

    move-object/from16 v13, v22

    :goto_5
    const/4 v5, -0x1

    goto/16 :goto_a

    :cond_6
    const v5, 0x65632d33

    if-ne v1, v5, :cond_7

    move-object/from16 v13, v21

    goto :goto_5

    :cond_7
    const v5, 0x61632d34

    if-ne v1, v5, :cond_8

    move-object/from16 v13, v20

    goto :goto_5

    :cond_8
    const v5, 0x64747363

    if-ne v1, v5, :cond_9

    .line 16
    const-string v5, "audio/vnd.dts"

    :goto_6
    move-object v13, v5

    goto :goto_5

    :cond_9
    const v5, 0x64747368

    if-eq v1, v5, :cond_1d

    const v5, 0x6474736c

    if-ne v1, v5, :cond_a

    goto/16 :goto_9

    :cond_a
    const v5, 0x64747365

    if-ne v1, v5, :cond_b

    .line 17
    const-string v5, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_6

    :cond_b
    const v5, 0x64747378

    if-ne v1, v5, :cond_c

    .line 18
    const-string v5, "audio/vnd.dts.uhd;profile=p2"

    goto :goto_6

    :cond_c
    if-ne v1, v14, :cond_d

    .line 19
    const-string v5, "audio/3gpp"

    goto :goto_6

    :cond_d
    if-ne v1, v13, :cond_e

    .line 20
    const-string v5, "audio/amr-wb"

    goto :goto_6

    :cond_e
    const v5, 0x736f7774

    if-ne v1, v5, :cond_f

    :goto_7
    move-object/from16 v13, v23

    const/4 v5, 0x2

    goto/16 :goto_a

    :cond_f
    const v5, 0x74776f73

    if-ne v1, v5, :cond_10

    const/high16 v5, 0x10000000

    move-object/from16 v13, v23

    goto/16 :goto_a

    :cond_10
    const v5, 0x6c70636d

    if-ne v1, v5, :cond_11

    goto :goto_7

    :cond_11
    const v5, 0x2e6d7032

    if-eq v1, v5, :cond_1c

    const v5, 0x2e6d7033

    if-ne v1, v5, :cond_12

    goto :goto_8

    :cond_12
    const v5, 0x6d686131

    if-ne v1, v5, :cond_13

    .line 21
    const-string v5, "audio/mha1"

    goto :goto_6

    :cond_13
    const v5, 0x6d686d31

    if-ne v1, v5, :cond_14

    move-object v13, v15

    goto :goto_5

    :cond_14
    const v5, 0x616c6163

    if-ne v1, v5, :cond_15

    .line 22
    const-string v5, "audio/alac"

    goto :goto_6

    :cond_15
    const v5, 0x616c6177

    if-ne v1, v5, :cond_16

    .line 23
    const-string v5, "audio/g711-alaw"

    goto :goto_6

    :cond_16
    const v5, 0x756c6177

    if-ne v1, v5, :cond_17

    .line 24
    const-string v5, "audio/g711-mlaw"

    goto :goto_6

    :cond_17
    const v5, 0x4f707573

    if-ne v1, v5, :cond_18

    .line 25
    const-string v5, "audio/opus"

    goto :goto_6

    :cond_18
    const v5, 0x664c6143

    if-ne v1, v5, :cond_19

    .line 26
    const-string v5, "audio/flac"

    goto/16 :goto_6

    :cond_19
    const v5, 0x6d6c7061

    if-ne v1, v5, :cond_1a

    .line 27
    const-string v5, "audio/true-hd"

    goto/16 :goto_6

    :cond_1a
    const v5, 0x69616d66

    if-ne v1, v5, :cond_1b

    .line 28
    const-string v5, "audio/iamf"

    goto/16 :goto_6

    :cond_1b
    const/4 v5, -0x1

    const/4 v13, 0x0

    goto :goto_a

    .line 29
    :cond_1c
    :goto_8
    const-string v5, "audio/mpeg"

    goto/16 :goto_6

    .line 30
    :cond_1d
    :goto_9
    const-string v5, "audio/vnd.dts.hd"

    goto/16 :goto_6

    :goto_a
    const/16 p8, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v24, 0x0

    :goto_b
    sub-int v2, v7, p2

    if-ge v2, v3, :cond_93

    .line 31
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 32
    invoke-virtual {v0}, Lij0;->l()I

    move-result v2

    if-lez v2, :cond_1e

    const/4 v3, 0x1

    :goto_c
    move/from16 v25, v5

    goto :goto_d

    :cond_1e
    const/4 v3, 0x0

    goto :goto_c

    .line 33
    :goto_d
    const-string v5, "childAtomSize must be positive"

    invoke-static {v5, v3}, La12;->a(Ljava/lang/String;Z)V

    .line 34
    invoke-virtual {v0}, Lij0;->l()I

    move-result v3

    move-object/from16 v26, v14

    const v14, 0x6d686143

    if-ne v3, v14, :cond_21

    add-int/lit8 v3, v7, 0x8

    .line 35
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    const/4 v3, 0x1

    .line 36
    invoke-virtual {v0, v3}, Lij0;->G(I)V

    .line 37
    invoke-virtual {v0}, Lij0;->t()I

    move-result v5

    .line 38
    invoke-virtual {v0, v3}, Lij0;->G(I)V

    .line 39
    invoke-static {v13, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 40
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "mhm1.%02X"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_e
    move-object v14, v3

    goto :goto_f

    .line 41
    :cond_1f
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "mha1.%02X"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_e

    .line 42
    :goto_f
    invoke-virtual {v0}, Lij0;->A()I

    move-result v3

    .line 43
    new-array v5, v3, [B

    move-object/from16 v27, v13

    const/4 v13, 0x0

    .line 44
    invoke-virtual {v0, v5, v13, v3}, Lij0;->j([BII)V

    if-nez v12, :cond_20

    .line 45
    invoke-static {v5}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v3

    :goto_10
    move-object v12, v3

    goto :goto_11

    .line 46
    :cond_20
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v5, v3}, Lv40;->p(Ljava/lang/Object;Ljava/lang/Object;)Lzn0;

    move-result-object v3

    goto :goto_10

    :goto_11
    move v3, v2

    move/from16 v39, v7

    move-object/from16 v33, v15

    move/from16 v5, v25

    :goto_12
    move-object/from16 v13, v27

    const/16 v16, 0x6

    const/16 v17, 0x8

    move-object/from16 v2, p8

    :goto_13
    move v7, v1

    goto/16 :goto_5c

    :cond_21
    move-object/from16 v27, v13

    const v13, 0x6d686150

    if-ne v3, v13, :cond_24

    add-int/lit8 v3, v7, 0x8

    .line 47
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 48
    invoke-virtual {v0}, Lij0;->t()I

    move-result v3

    if-lez v3, :cond_23

    .line 49
    new-array v5, v3, [B

    const/4 v13, 0x0

    .line 50
    invoke-virtual {v0, v5, v13, v3}, Lij0;->j([BII)V

    if-nez v12, :cond_22

    .line 51
    invoke-static {v5}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v12

    goto :goto_14

    .line 52
    :cond_22
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v3, v5}, Lv40;->p(Ljava/lang/Object;Ljava/lang/Object;)Lzn0;

    move-result-object v12

    :cond_23
    :goto_14
    move v3, v2

    move/from16 v39, v7

    move-object/from16 v33, v15

    move/from16 v5, v25

    move-object/from16 v14, v26

    goto :goto_12

    :cond_24
    const v14, 0x65736473

    if-eq v3, v14, :cond_86

    const v5, 0x62747274

    if-ne v3, v5, :cond_25

    add-int/lit8 v3, v7, 0x8

    .line 53
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    const/4 v3, 0x4

    .line 54
    invoke-virtual {v0, v3}, Lij0;->G(I)V

    .line 55
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v13

    move/from16 v28, v2

    .line 56
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v2

    .line 57
    new-instance v5, Lnd;

    invoke-direct {v5, v2, v3, v13, v14}, Lnd;-><init>(JJ)V

    move-object/from16 v2, p8

    move-object/from16 v24, v5

    move/from16 v39, v7

    move-object/from16 v33, v15

    move/from16 v5, v25

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    move/from16 v3, v28

    const/16 v16, 0x6

    const/16 v17, 0x8

    goto :goto_13

    :cond_25
    move/from16 v28, v2

    const v2, 0x64616333

    .line 58
    sget-object v5, Lmd;->d:[I

    sget-object v14, Lmd;->b:[I

    if-ne v3, v2, :cond_27

    add-int/lit8 v2, v7, 0x8

    .line 59
    invoke-virtual {v0, v2}, Lij0;->F(I)V

    .line 60
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 61
    new-instance v3, Lag;

    invoke-direct {v3}, Lag;-><init>()V

    .line 62
    invoke-virtual {v3, v0}, Lag;->l(Lij0;)V

    const/4 v13, 0x2

    .line 63
    invoke-virtual {v3, v13}, Lag;->g(I)I

    move-result v19

    .line 64
    aget v13, v14, v19

    const/16 v14, 0x8

    .line 65
    invoke-virtual {v3, v14}, Lag;->o(I)V

    const/4 v14, 0x3

    .line 66
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v14

    aget v5, v5, v14

    const/4 v14, 0x1

    .line 67
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v19

    if-eqz v19, :cond_26

    add-int/lit8 v5, v5, 0x1

    :cond_26
    const/4 v14, 0x5

    .line 68
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v14

    .line 69
    sget-object v19, Lmd;->e:[I

    aget v14, v19, v14

    mul-int/lit16 v14, v14, 0x3e8

    .line 70
    invoke-virtual {v3}, Lag;->c()V

    .line 71
    invoke-virtual {v3}, Lag;->d()I

    move-result v3

    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 72
    new-instance v3, Lkw;

    invoke-direct {v3}, Lkw;-><init>()V

    .line 73
    iput-object v2, v3, Lkw;->a:Ljava/lang/String;

    .line 74
    invoke-static/range {v22 .. v22}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lkw;->n:Ljava/lang/String;

    .line 75
    iput v5, v3, Lkw;->H:I

    .line 76
    iput v13, v3, Lkw;->J:I

    .line 77
    iput-object v9, v3, Lkw;->r:Lgq;

    .line 78
    iput-object v4, v3, Lkw;->d:Ljava/lang/String;

    .line 79
    iput v14, v3, Lkw;->h:I

    .line 80
    iput v14, v3, Lkw;->i:I

    .line 81
    new-instance v2, Llw;

    invoke-direct {v2, v3}, Llw;-><init>(Lkw;)V

    .line 82
    iput-object v2, v6, Lb6;->d:Ljava/lang/Object;

    move/from16 v39, v7

    move-object/from16 v34, v12

    move-object/from16 v33, v15

    :goto_15
    const/4 v13, 0x4

    const/16 v16, 0x6

    const/16 v17, 0x8

    move v7, v1

    goto/16 :goto_4e

    :cond_27
    const v2, 0x64656333

    if-ne v3, v2, :cond_2c

    add-int/lit8 v2, v7, 0x8

    .line 83
    invoke-virtual {v0, v2}, Lij0;->F(I)V

    .line 84
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 85
    new-instance v3, Lag;

    invoke-direct {v3}, Lag;-><init>()V

    .line 86
    invoke-virtual {v3, v0}, Lag;->l(Lij0;)V

    const/16 v13, 0xd

    .line 87
    invoke-virtual {v3, v13}, Lag;->g(I)I

    move-result v13

    mul-int/lit16 v13, v13, 0x3e8

    move-object/from16 v31, v5

    const/4 v5, 0x3

    .line 88
    invoke-virtual {v3, v5}, Lag;->o(I)V

    const/4 v5, 0x2

    .line 89
    invoke-virtual {v3, v5}, Lag;->g(I)I

    move-result v19

    .line 90
    aget v5, v14, v19

    const/16 v14, 0xa

    .line 91
    invoke-virtual {v3, v14}, Lag;->o(I)V

    const/4 v14, 0x3

    .line 92
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v19

    aget v19, v31, v19

    const/4 v14, 0x1

    .line 93
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v18

    if-eqz v18, :cond_28

    add-int/lit8 v19, v19, 0x1

    :cond_28
    const/4 v14, 0x3

    .line 94
    invoke-virtual {v3, v14}, Lag;->o(I)V

    const/4 v14, 0x4

    .line 95
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v29

    const/4 v14, 0x1

    .line 96
    invoke-virtual {v3, v14}, Lag;->o(I)V

    move-object/from16 v33, v15

    if-lez v29, :cond_2a

    const/4 v15, 0x6

    .line 97
    invoke-virtual {v3, v15}, Lag;->o(I)V

    .line 98
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v15

    if-eqz v15, :cond_29

    add-int/lit8 v19, v19, 0x2

    .line 99
    :cond_29
    invoke-virtual {v3, v14}, Lag;->o(I)V

    :cond_2a
    move/from16 v15, v19

    .line 100
    invoke-virtual {v3}, Lag;->b()I

    move-result v14

    move-object/from16 v34, v12

    const/4 v12, 0x7

    if-le v14, v12, :cond_2b

    .line 101
    invoke-virtual {v3, v12}, Lag;->o(I)V

    const/4 v14, 0x1

    .line 102
    invoke-virtual {v3, v14}, Lag;->g(I)I

    move-result v12

    if-eqz v12, :cond_2b

    .line 103
    const-string v12, "audio/eac3-joc"

    goto :goto_16

    :cond_2b
    move-object/from16 v12, v21

    .line 104
    :goto_16
    invoke-virtual {v3}, Lag;->c()V

    .line 105
    invoke-virtual {v3}, Lag;->d()I

    move-result v3

    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 106
    new-instance v3, Lkw;

    invoke-direct {v3}, Lkw;-><init>()V

    .line 107
    iput-object v2, v3, Lkw;->a:Ljava/lang/String;

    .line 108
    invoke-static {v12}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lkw;->n:Ljava/lang/String;

    .line 109
    iput v15, v3, Lkw;->H:I

    .line 110
    iput v5, v3, Lkw;->J:I

    .line 111
    iput-object v9, v3, Lkw;->r:Lgq;

    .line 112
    iput-object v4, v3, Lkw;->d:Ljava/lang/String;

    .line 113
    iput v13, v3, Lkw;->i:I

    .line 114
    new-instance v2, Llw;

    invoke-direct {v2, v3}, Llw;-><init>(Lkw;)V

    .line 115
    iput-object v2, v6, Lb6;->d:Ljava/lang/Object;

    move/from16 v39, v7

    goto/16 :goto_15

    :cond_2c
    move-object/from16 v34, v12

    move-object/from16 v33, v15

    const v2, 0x64616334

    const/16 v15, 0x9

    if-ne v3, v2, :cond_67

    add-int/lit8 v2, v7, 0x8

    .line 116
    invoke-virtual {v0, v2}, Lij0;->F(I)V

    .line 117
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 118
    new-instance v3, Lag;

    invoke-direct {v3}, Lag;-><init>()V

    .line 119
    invoke-virtual {v3, v0}, Lag;->l(Lij0;)V

    .line 120
    invoke-virtual {v3}, Lag;->b()I

    move-result v35

    const/4 v13, 0x3

    .line 121
    invoke-virtual {v3, v13}, Lag;->g(I)I

    move-result v12

    const/4 v13, 0x1

    if-gt v12, v13, :cond_66

    const/4 v5, 0x7

    .line 122
    invoke-virtual {v3, v5}, Lag;->g(I)I

    move-result v14

    .line 123
    invoke-virtual {v3}, Lag;->f()Z

    move-result v5

    if-eqz v5, :cond_2d

    const v5, 0xbb80

    :goto_17
    const/4 v13, 0x4

    goto :goto_18

    :cond_2d
    const v5, 0xac44

    goto :goto_17

    .line 124
    :goto_18
    invoke-virtual {v3, v13}, Lag;->o(I)V

    .line 125
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v13

    const/4 v15, 0x1

    if-le v14, v15, :cond_2f

    if-eqz v12, :cond_2e

    .line 126
    invoke-virtual {v3}, Lag;->f()Z

    move-result v15

    if-eqz v15, :cond_2f

    const/16 v15, 0x10

    .line 127
    invoke-virtual {v3, v15}, Lag;->o(I)V

    .line 128
    invoke-virtual {v3}, Lag;->f()Z

    move-result v15

    if-eqz v15, :cond_2f

    const/16 v15, 0x80

    .line 129
    invoke-virtual {v3, v15}, Lag;->o(I)V

    goto :goto_19

    .line 130
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid AC-4 DSI version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    :cond_2f
    :goto_19
    const/4 v15, 0x1

    if-ne v12, v15, :cond_31

    .line 131
    invoke-virtual {v3}, Lag;->b()I

    move-result v15

    move/from16 v38, v14

    const/16 v14, 0x42

    if-lt v15, v14, :cond_30

    .line 132
    invoke-virtual {v3, v14}, Lag;->o(I)V

    .line 133
    invoke-virtual {v3}, Lag;->c()V

    goto :goto_1a

    .line 134
    :cond_30
    const-string v0, "Invalid AC-4 DSI bitrate."

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    :cond_31
    move/from16 v38, v14

    .line 135
    :goto_1a
    new-instance v14, Lh1;

    .line 136
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    const/4 v15, 0x1

    .line 137
    iput-boolean v15, v14, Lh1;->a:Z

    const/4 v15, -0x1

    .line 138
    iput v15, v14, Lh1;->b:I

    .line 139
    iput v15, v14, Lh1;->c:I

    const/4 v15, 0x1

    .line 140
    iput-boolean v15, v14, Lh1;->d:Z

    move/from16 v39, v7

    const/4 v7, 0x2

    .line 141
    iput v7, v14, Lh1;->e:I

    .line 142
    iput v15, v14, Lh1;->f:I

    const/4 v7, 0x0

    .line 143
    iput v7, v14, Lh1;->g:I

    const/4 v7, 0x0

    :goto_1b
    if-ge v7, v13, :cond_57

    if-nez v12, :cond_32

    .line 144
    invoke-virtual {v3}, Lag;->f()Z

    move-result v13

    const/4 v15, 0x5

    .line 145
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v29

    .line 146
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v37

    move/from16 v41, v10

    move/from16 v40, v13

    move/from16 v10, v29

    move/from16 v13, v37

    const/4 v15, 0x0

    const/16 v29, 0x0

    const/16 v37, 0x0

    goto :goto_1d

    :cond_32
    move/from16 v40, v13

    const/16 v15, 0x8

    .line 147
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v13

    move/from16 v41, v10

    .line 148
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v10

    const/16 v15, 0xff

    if-ne v10, v15, :cond_33

    const/16 v15, 0x10

    .line 149
    invoke-virtual {v3, v15}, Lag;->g(I)I

    move-result v42

    add-int v42, v42, v10

    move/from16 v10, v42

    :cond_33
    const/4 v15, 0x2

    if-le v13, v15, :cond_34

    mul-int/lit8 v10, v10, 0x8

    .line 150
    invoke-virtual {v3, v10}, Lag;->o(I)V

    add-int/lit8 v7, v7, 0x1

    move/from16 v13, v40

    move/from16 v10, v41

    goto :goto_1b

    .line 151
    :cond_34
    invoke-virtual {v3}, Lag;->b()I

    move-result v15

    sub-int v15, v35, v15

    const/16 v17, 0x8

    div-int/lit8 v15, v15, 0x8

    move/from16 v40, v10

    move/from16 v42, v13

    const/4 v10, 0x5

    .line 152
    invoke-virtual {v3, v10}, Lag;->g(I)I

    move-result v13

    const/16 v10, 0x1f

    if-ne v13, v10, :cond_35

    const/4 v10, 0x1

    goto :goto_1c

    :cond_35
    const/4 v10, 0x0

    :goto_1c
    move/from16 v37, v10

    move v10, v13

    move/from16 v29, v15

    move/from16 v15, v40

    move/from16 v13, v42

    const/16 v40, 0x0

    .line 153
    :goto_1d
    iput v13, v14, Lh1;->f:I

    move/from16 v42, v8

    if-nez v40, :cond_36

    if-nez v37, :cond_36

    const/4 v8, 0x6

    if-ne v10, v8, :cond_36

    move/from16 v43, v1

    move/from16 v44, v13

    const/4 v1, 0x1

    goto/16 :goto_30

    :cond_36
    move/from16 v43, v1

    const/4 v8, 0x3

    .line 154
    invoke-virtual {v3, v8}, Lag;->g(I)I

    move-result v1

    iput v1, v14, Lh1;->g:I

    .line 155
    invoke-virtual {v3}, Lag;->f()Z

    move-result v1

    if-eqz v1, :cond_37

    const/4 v1, 0x5

    .line 156
    invoke-virtual {v3, v1}, Lag;->o(I)V

    :cond_37
    const/4 v1, 0x2

    .line 157
    invoke-virtual {v3, v1}, Lag;->o(I)V

    const/4 v8, 0x1

    if-ne v12, v8, :cond_38

    if-eq v13, v8, :cond_39

    if-ne v13, v1, :cond_38

    goto :goto_1f

    :cond_38
    :goto_1e
    const/4 v1, 0x5

    goto :goto_20

    .line 158
    :cond_39
    :goto_1f
    invoke-virtual {v3, v1}, Lag;->o(I)V

    goto :goto_1e

    .line 159
    :goto_20
    invoke-virtual {v3, v1}, Lag;->o(I)V

    const/16 v1, 0xa

    .line 160
    invoke-virtual {v3, v1}, Lag;->o(I)V

    if-ne v12, v8, :cond_40

    if-lez v13, :cond_3a

    .line 161
    invoke-virtual {v3}, Lag;->f()Z

    move-result v1

    iput-boolean v1, v14, Lh1;->a:Z

    .line 162
    :cond_3a
    iget-boolean v1, v14, Lh1;->a:Z

    if-eqz v1, :cond_3f

    if-eq v13, v8, :cond_3b

    const/4 v1, 0x2

    if-ne v13, v1, :cond_3c

    :cond_3b
    const/4 v1, 0x5

    goto :goto_22

    :cond_3c
    :goto_21
    const/16 v8, 0x18

    goto :goto_23

    .line 163
    :goto_22
    invoke-virtual {v3, v1}, Lag;->g(I)I

    move-result v8

    if-ltz v8, :cond_3d

    const/16 v1, 0xf

    if-gt v8, v1, :cond_3d

    .line 164
    iput v8, v14, Lh1;->b:I

    :cond_3d
    const/16 v1, 0xb

    if-lt v8, v1, :cond_3e

    const/16 v1, 0xe

    if-gt v8, v1, :cond_3e

    .line 165
    invoke-virtual {v3}, Lag;->f()Z

    move-result v1

    iput-boolean v1, v14, Lh1;->d:Z

    const/4 v1, 0x2

    .line 166
    invoke-virtual {v3, v1}, Lag;->g(I)I

    move-result v8

    iput v8, v14, Lh1;->e:I

    goto :goto_21

    :cond_3e
    const/4 v1, 0x2

    goto :goto_21

    .line 167
    :goto_23
    invoke-virtual {v3, v8}, Lag;->o(I)V

    const/4 v8, 0x1

    goto :goto_24

    :cond_3f
    const/4 v1, 0x2

    :goto_24
    if-eq v13, v8, :cond_41

    if-ne v13, v1, :cond_40

    goto :goto_25

    :cond_40
    move/from16 v44, v13

    goto :goto_27

    .line 168
    :cond_41
    :goto_25
    invoke-virtual {v3}, Lag;->f()Z

    move-result v8

    if-eqz v8, :cond_42

    .line 169
    invoke-virtual {v3}, Lag;->f()Z

    move-result v8

    if-eqz v8, :cond_42

    .line 170
    invoke-virtual {v3, v1}, Lag;->o(I)V

    .line 171
    :cond_42
    invoke-virtual {v3}, Lag;->f()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 172
    invoke-virtual {v3}, Lag;->n()V

    const/16 v1, 0x8

    .line 173
    invoke-virtual {v3, v1}, Lag;->g(I)I

    move-result v8

    move/from16 v44, v13

    const/4 v13, 0x0

    :goto_26
    if-ge v13, v8, :cond_43

    .line 174
    invoke-virtual {v3, v1}, Lag;->o(I)V

    add-int/lit8 v13, v13, 0x1

    const/16 v1, 0x8

    goto :goto_26

    :cond_43
    :goto_27
    if-nez v40, :cond_4b

    if-eqz v37, :cond_44

    goto/16 :goto_2e

    .line 175
    :cond_44
    invoke-virtual {v3}, Lag;->n()V

    if-eqz v10, :cond_49

    const/4 v8, 0x1

    if-eq v10, v8, :cond_49

    const/4 v1, 0x2

    if-eq v10, v1, :cond_49

    const/4 v8, 0x3

    if-eq v10, v8, :cond_47

    const/4 v13, 0x4

    if-eq v10, v13, :cond_47

    const/4 v1, 0x5

    if-eq v10, v1, :cond_45

    const/4 v1, 0x7

    .line 176
    invoke-virtual {v3, v1}, Lag;->g(I)I

    move-result v8

    const/4 v1, 0x0

    :goto_28
    if-ge v1, v8, :cond_4d

    const/16 v10, 0x8

    .line 177
    invoke-virtual {v3, v10}, Lag;->o(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    :cond_45
    if-nez v44, :cond_46

    .line 178
    invoke-static {v3, v14}, Lpk;->b(Lag;Lh1;)V

    goto :goto_2f

    :cond_46
    const/4 v8, 0x3

    .line 179
    invoke-virtual {v3, v8}, Lag;->g(I)I

    move-result v1

    const/4 v8, 0x0

    :goto_29
    const/4 v13, 0x2

    add-int/lit8 v10, v1, 0x2

    if-ge v8, v10, :cond_4d

    .line 180
    invoke-static {v3, v14}, Lpk;->c(Lag;Lh1;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_29

    :cond_47
    if-nez v44, :cond_48

    const/4 v1, 0x0

    const/4 v8, 0x3

    :goto_2a
    if-ge v1, v8, :cond_4d

    .line 181
    invoke-static {v3, v14}, Lpk;->b(Lag;Lh1;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_48
    const/4 v1, 0x0

    :goto_2b
    const/4 v8, 0x3

    if-ge v1, v8, :cond_4d

    .line 182
    invoke-static {v3, v14}, Lpk;->c(Lag;Lh1;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_49
    if-nez v44, :cond_4a

    const/4 v1, 0x0

    const/4 v13, 0x2

    :goto_2c
    if-ge v1, v13, :cond_4d

    .line 183
    invoke-static {v3, v14}, Lpk;->b(Lag;Lh1;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    :cond_4a
    const/4 v1, 0x0

    :goto_2d
    const/4 v13, 0x2

    if-ge v1, v13, :cond_4d

    .line 184
    invoke-static {v3, v14}, Lpk;->c(Lag;Lh1;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_4b
    :goto_2e
    if-nez v44, :cond_4c

    .line 185
    invoke-static {v3, v14}, Lpk;->b(Lag;Lh1;)V

    goto :goto_2f

    .line 186
    :cond_4c
    invoke-static {v3, v14}, Lpk;->c(Lag;Lh1;)V

    .line 187
    :cond_4d
    :goto_2f
    invoke-virtual {v3}, Lag;->n()V

    .line 188
    invoke-virtual {v3}, Lag;->f()Z

    move-result v1

    :goto_30
    if-eqz v1, :cond_4e

    const/4 v1, 0x7

    .line 189
    invoke-virtual {v3, v1}, Lag;->g(I)I

    move-result v8

    const/4 v10, 0x0

    :goto_31
    if-ge v10, v8, :cond_4f

    const/16 v13, 0xf

    .line 190
    invoke-virtual {v3, v13}, Lag;->o(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_31

    :cond_4e
    const/4 v1, 0x7

    :cond_4f
    if-lez v44, :cond_53

    .line 191
    invoke-virtual {v3}, Lag;->f()Z

    move-result v8

    if-eqz v8, :cond_52

    .line 192
    invoke-virtual {v3}, Lag;->b()I

    move-result v8

    const/16 v10, 0x42

    if-ge v8, v10, :cond_50

    const/4 v8, 0x0

    goto :goto_32

    .line 193
    :cond_50
    invoke-virtual {v3, v10}, Lag;->o(I)V

    const/4 v8, 0x1

    :goto_32
    if-eqz v8, :cond_51

    goto :goto_33

    .line 194
    :cond_51
    const-string v0, "Can\'t parse bitrate DSI."

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    .line 195
    :cond_52
    :goto_33
    invoke-virtual {v3}, Lag;->f()Z

    move-result v8

    if-eqz v8, :cond_53

    .line 196
    invoke-virtual {v3}, Lag;->c()V

    const/16 v8, 0x10

    .line 197
    invoke-virtual {v3, v8}, Lag;->g(I)I

    move-result v8

    .line 198
    invoke-virtual {v3, v8}, Lag;->p(I)V

    const/4 v10, 0x5

    .line 199
    invoke-virtual {v3, v10}, Lag;->g(I)I

    move-result v8

    const/4 v10, 0x0

    :goto_34
    if-ge v10, v8, :cond_53

    const/4 v13, 0x3

    .line 200
    invoke-virtual {v3, v13}, Lag;->o(I)V

    const/16 v13, 0x8

    .line 201
    invoke-virtual {v3, v13}, Lag;->o(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_34

    :cond_53
    const/16 v13, 0x8

    .line 202
    invoke-virtual {v3}, Lag;->c()V

    const/4 v8, 0x1

    if-ne v12, v8, :cond_55

    .line 203
    invoke-virtual {v3}, Lag;->b()I

    move-result v8

    sub-int v35, v35, v8

    div-int/lit8 v35, v35, 0x8

    sub-int v8, v35, v29

    if-lt v15, v8, :cond_54

    sub-int/2addr v15, v8

    .line 204
    invoke-virtual {v3, v15}, Lag;->p(I)V

    goto :goto_35

    .line 205
    :cond_54
    const-string v0, "pres_bytes is smaller than presentation bytes read."

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    .line 206
    :cond_55
    :goto_35
    iget-boolean v3, v14, Lh1;->a:Z

    if-eqz v3, :cond_58

    iget v3, v14, Lh1;->b:I

    const/4 v15, -0x1

    if-eq v3, v15, :cond_56

    goto :goto_36

    .line 207
    :cond_56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t determine channel mode of presentation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    :cond_57
    move/from16 v43, v1

    move/from16 v42, v8

    move/from16 v41, v10

    const/4 v1, 0x7

    .line 208
    :cond_58
    :goto_36
    iget-boolean v3, v14, Lh1;->a:Z

    const/16 v7, 0xc

    if-eqz v3, :cond_5d

    .line 209
    iget v3, v14, Lh1;->b:I

    iget-boolean v8, v14, Lh1;->d:Z

    iget v10, v14, Lh1;->e:I

    packed-switch v3, :pswitch_data_0

    const/4 v1, -0x1

    :goto_37
    :pswitch_0
    const/16 v12, 0xb

    goto :goto_38

    :pswitch_1
    const/16 v1, 0x18

    goto :goto_37

    :pswitch_2
    const/16 v1, 0xe

    goto :goto_37

    :pswitch_3
    const/16 v1, 0xd

    goto :goto_37

    :pswitch_4
    move v1, v7

    goto :goto_37

    :pswitch_5
    const/16 v1, 0xb

    goto :goto_37

    :pswitch_6
    const/16 v1, 0x8

    goto :goto_37

    :pswitch_7
    const/4 v1, 0x6

    goto :goto_37

    :pswitch_8
    const/4 v1, 0x5

    goto :goto_37

    :pswitch_9
    const/4 v1, 0x3

    goto :goto_37

    :pswitch_a
    const/4 v1, 0x2

    goto :goto_37

    :pswitch_b
    const/4 v1, 0x1

    goto :goto_37

    :goto_38
    if-eq v3, v12, :cond_59

    if-eq v3, v7, :cond_59

    const/16 v13, 0xd

    if-eq v3, v13, :cond_59

    const/16 v7, 0xe

    if-ne v3, v7, :cond_64

    :cond_59
    if-nez v8, :cond_5a

    add-int/lit8 v1, v1, -0x2

    :cond_5a
    if-eqz v10, :cond_5c

    const/4 v8, 0x1

    if-eq v10, v8, :cond_5b

    goto :goto_39

    :cond_5b
    add-int/lit8 v1, v1, -0x2

    goto :goto_39

    :cond_5c
    add-int/lit8 v1, v1, -0x4

    goto :goto_39

    .line 210
    :cond_5d
    iget v1, v14, Lh1;->c:I

    .line 211
    iget v3, v14, Lh1;->g:I

    if-lez v1, :cond_5e

    add-int/lit8 v1, v1, 0x1

    const/4 v13, 0x4

    if-ne v3, v13, :cond_64

    const/16 v3, 0x11

    if-ne v1, v3, :cond_64

    const/16 v1, 0x15

    goto :goto_39

    :cond_5e
    if-eqz v3, :cond_5f

    const/4 v8, 0x1

    if-eq v3, v8, :cond_63

    const/4 v1, 0x2

    if-eq v3, v1, :cond_62

    const/4 v8, 0x3

    if-eq v3, v8, :cond_61

    const/4 v13, 0x4

    if-eq v3, v13, :cond_60

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AC-4 level "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v14, Lh1;->g:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " has not been defined."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Ac4Util"

    invoke-static {v3, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5f
    const/4 v1, 0x2

    goto :goto_39

    :cond_60
    move v1, v7

    goto :goto_39

    :cond_61
    const/16 v1, 0xa

    goto :goto_39

    :cond_62
    const/16 v1, 0x8

    goto :goto_39

    :cond_63
    const/4 v1, 0x6

    :cond_64
    :goto_39
    if-lez v1, :cond_65

    .line 213
    iget v3, v14, Lh1;->f:I

    iget v7, v14, Lh1;->g:I

    .line 214
    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v8, v3, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 215
    sget-object v7, Lb11;->a:Ljava/lang/String;

    .line 216
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "ac-4.%02d.%02d.%02d"

    invoke-static {v7, v8, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 217
    new-instance v7, Lkw;

    invoke-direct {v7}, Lkw;-><init>()V

    .line 218
    iput-object v2, v7, Lkw;->a:Ljava/lang/String;

    .line 219
    invoke-static/range {v20 .. v20}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lkw;->n:Ljava/lang/String;

    .line 220
    iput v1, v7, Lkw;->H:I

    .line 221
    iput v5, v7, Lkw;->J:I

    .line 222
    iput-object v9, v7, Lkw;->r:Lgq;

    .line 223
    iput-object v4, v7, Lkw;->d:Ljava/lang/String;

    .line 224
    iput-object v3, v7, Lkw;->j:Ljava/lang/String;

    .line 225
    new-instance v1, Llw;

    invoke-direct {v1, v7}, Llw;-><init>(Lkw;)V

    .line 226
    iput-object v1, v6, Lb6;->d:Ljava/lang/Object;

    move/from16 v10, v41

    move/from16 v8, v42

    move/from16 v7, v43

    const/4 v13, 0x4

    const/16 v16, 0x6

    const/16 v17, 0x8

    goto/16 :goto_4e

    .line 227
    :cond_65
    const-string v0, "Cannot determine channel count of presentation."

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    .line 228
    :cond_66
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported AC-4 DSI version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkj0;->d(Ljava/lang/String;)Lkj0;

    move-result-object v0

    throw v0

    :cond_67
    move/from16 v43, v1

    move/from16 v39, v7

    move/from16 v42, v8

    move/from16 v41, v10

    const v1, 0x646d6c70

    if-ne v3, v1, :cond_69

    if-lez v11, :cond_68

    move-object/from16 v2, p8

    move v10, v11

    move/from16 v5, v25

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    move/from16 v3, v28

    move-object/from16 v12, v34

    move/from16 v7, v43

    const/4 v8, 0x2

    const/16 v16, 0x6

    const/16 v17, 0x8

    goto/16 :goto_5c

    .line 229
    :cond_68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid sample rate for Dolby TrueHD MLP stream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    move-result-object v0

    throw v0

    :cond_69
    const v1, 0x64647473

    if-eq v3, v1, :cond_6a

    const v1, 0x75647473

    if-ne v3, v1, :cond_6b

    :cond_6a
    move/from16 v7, v43

    const/4 v13, 0x4

    const/16 v16, 0x6

    const/16 v17, 0x8

    goto/16 :goto_4d

    :cond_6b
    const v1, 0x644f7073

    if-ne v3, v1, :cond_6c

    add-int/lit8 v2, v28, -0x8

    .line 230
    sget-object v1, Lsd;->a:[B

    array-length v3, v1

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    add-int/lit8 v7, v39, 0x8

    .line 231
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 232
    array-length v1, v1

    invoke-virtual {v0, v3, v1, v2}, Lij0;->j([BII)V

    const/16 v36, 0xb

    .line 233
    aget-byte v1, v3, v36

    const/16 v15, 0xff

    and-int/2addr v1, v15

    const/16 v17, 0x8

    shl-int/lit8 v1, v1, 0x8

    const/16 v32, 0xa

    aget-byte v2, v3, v32

    and-int/2addr v2, v15

    or-int/2addr v1, v2

    int-to-long v1, v1

    const-wide/32 v7, 0x3b9aca00

    mul-long/2addr v1, v7

    const-wide/32 v7, 0xbb80

    .line 234
    div-long/2addr v1, v7

    .line 235
    new-instance v12, Ljava/util/ArrayList;

    const/4 v8, 0x3

    invoke-direct {v12, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 236
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v17, 0x8

    .line 237
    invoke-static/range {v17 .. v17}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 238
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    invoke-static/range {v17 .. v17}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    const-wide/32 v2, 0x4c4b400

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 240
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3a
    move-object/from16 v2, p8

    move/from16 v5, v25

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    move/from16 v3, v28

    move/from16 v10, v41

    move/from16 v8, v42

    move/from16 v7, v43

    const/16 v16, 0x6

    goto/16 :goto_5c

    :cond_6c
    const/16 v17, 0x8

    const v1, 0x64664c61

    if-ne v3, v1, :cond_6d

    add-int/lit8 v2, v28, -0xc

    add-int/lit8 v1, v28, -0x8

    .line 241
    new-array v1, v1, [B

    const/16 v3, 0x66

    const/16 v19, 0x0

    .line 242
    aput-byte v3, v1, v19

    const/16 v3, 0x4c

    const/16 v18, 0x1

    .line 243
    aput-byte v3, v1, v18

    const/16 v3, 0x61

    const/4 v13, 0x2

    .line 244
    aput-byte v3, v1, v13

    const/16 v3, 0x43

    const/16 v30, 0x3

    .line 245
    aput-byte v3, v1, v30

    add-int/lit8 v7, v39, 0xc

    .line 246
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    const/4 v13, 0x4

    .line 247
    invoke-virtual {v0, v1, v13, v2}, Lij0;->j([BII)V

    .line 248
    invoke-static {v1}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v12

    goto :goto_3a

    :cond_6d
    const v1, 0x616c6163

    if-ne v3, v1, :cond_6f

    add-int/lit8 v2, v28, -0xc

    .line 249
    new-array v3, v2, [B

    add-int/lit8 v7, v39, 0xc

    .line 250
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    const/4 v13, 0x0

    .line 251
    invoke-virtual {v0, v3, v13, v2}, Lij0;->j([BII)V

    .line 252
    sget-object v2, Ljh;->a:[B

    .line 253
    new-instance v2, Lij0;

    invoke-direct {v2, v3}, Lij0;-><init>([B)V

    const/4 v10, 0x5

    .line 254
    invoke-virtual {v2, v10}, Lij0;->F(I)V

    .line 255
    invoke-virtual {v2}, Lij0;->t()I

    move-result v5

    .line 256
    invoke-virtual {v2, v15}, Lij0;->F(I)V

    .line 257
    invoke-virtual {v2}, Lij0;->t()I

    move-result v7

    const/16 v8, 0x14

    .line 258
    invoke-virtual {v2, v8}, Lij0;->F(I)V

    .line 259
    invoke-virtual {v2}, Lij0;->x()I

    move-result v2

    .line 260
    filled-new-array {v2, v7, v5}, [I

    move-result-object v2

    const/16 v19, 0x0

    .line 261
    aget v5, v2, v19

    const/16 v18, 0x1

    .line 262
    aget v7, v2, v18

    const/4 v13, 0x2

    .line 263
    aget v2, v2, v13

    .line 264
    sget-object v8, Lb11;->a:Ljava/lang/String;

    .line 265
    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {v2, v8}, Lb11;->z(ILjava/nio/ByteOrder;)I

    move-result v2

    if-nez v2, :cond_6e

    const/4 v2, -0x1

    .line 266
    :cond_6e
    invoke-static {v3}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v12

    move v10, v5

    move v8, v7

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    move/from16 v3, v28

    move/from16 v7, v43

    const/16 v16, 0x6

    move v5, v2

    move-object/from16 v2, p8

    goto/16 :goto_5c

    :cond_6f
    const v2, 0x69616362

    if-ne v3, v2, :cond_7f

    add-int/lit8 v7, v39, 0x9

    .line 267
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 268
    invoke-virtual {v0}, Lij0;->y()I

    move-result v2

    .line 269
    new-array v3, v2, [B

    const/4 v13, 0x0

    .line 270
    invoke-virtual {v0, v3, v13, v2}, Lij0;->j([BII)V

    .line 271
    sget-object v2, Ljh;->a:[B

    .line 272
    new-instance v2, Lij0;

    invoke-direct {v2, v3}, Lij0;-><init>([B)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 273
    :goto_3b
    invoke-virtual {v2}, Lij0;->a()I

    move-result v8

    if-lez v8, :cond_70

    if-eqz v5, :cond_71

    if-nez v7, :cond_70

    goto :goto_3c

    :cond_70
    const/4 v13, 0x4

    const/16 v16, 0x6

    goto/16 :goto_46

    .line 274
    :cond_71
    :goto_3c
    invoke-virtual {v2}, Lij0;->t()I

    move-result v8

    shr-int/lit8 v10, v8, 0x3

    and-int/lit8 v12, v8, 0x2

    if-eqz v12, :cond_72

    const/4 v12, 0x1

    goto :goto_3d

    :cond_72
    const/4 v12, 0x0

    :goto_3d
    and-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_73

    const/4 v8, 0x1

    goto :goto_3e

    :cond_73
    const/4 v8, 0x0

    .line 275
    :goto_3e
    invoke-virtual {v2}, Lij0;->y()I

    move-result v13

    const/4 v14, 0x4

    if-le v10, v14, :cond_75

    const/16 v14, 0x18

    if-ge v10, v14, :cond_76

    if-eqz v12, :cond_76

    .line 276
    :goto_3f
    invoke-virtual {v2}, Lij0;->t()I

    move-result v12

    const/16 v15, 0x80

    and-int/2addr v12, v15

    if-eqz v12, :cond_74

    goto :goto_3f

    .line 277
    :cond_74
    :goto_40
    invoke-virtual {v2}, Lij0;->t()I

    move-result v12

    and-int/2addr v12, v15

    if-eqz v12, :cond_76

    const/16 v15, 0x80

    goto :goto_40

    :cond_75
    const/16 v14, 0x18

    :cond_76
    if-eqz v8, :cond_77

    .line 278
    invoke-virtual {v2}, Lij0;->y()I

    move-result v8

    .line 279
    invoke-virtual {v2, v8}, Lij0;->G(I)V

    .line 280
    :cond_77
    iget v8, v2, Lij0;->b:I

    add-int/2addr v8, v13

    const/16 v12, 0x1f

    if-ne v10, v12, :cond_79

    const/4 v13, 0x4

    .line 281
    invoke-virtual {v2, v13}, Lij0;->G(I)V

    .line 282
    invoke-virtual {v2}, Lij0;->t()I

    move-result v5

    .line 283
    invoke-virtual {v2}, Lij0;->t()I

    move-result v10

    .line 284
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v5, v10}, [Ljava/lang/Object;

    move-result-object v5

    sget-object v10, Lb11;->a:Ljava/lang/String;

    .line 285
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "iamf.%03X.%03X"

    invoke-static {v10, v12, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :cond_78
    const/16 v1, 0x1f

    const/4 v13, 0x4

    const/16 v15, 0x80

    :goto_41
    const/16 v16, 0x6

    goto :goto_45

    :cond_79
    if-nez v10, :cond_78

    .line 286
    :goto_42
    invoke-virtual {v2}, Lij0;->t()I

    move-result v7

    const/16 v15, 0x80

    and-int/2addr v7, v15

    if-eqz v7, :cond_7a

    goto :goto_42

    .line 287
    :cond_7a
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v13, 0x4

    invoke-virtual {v2, v13, v7}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v7

    .line 288
    const-string v10, "mp4a"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7d

    .line 289
    :goto_43
    invoke-virtual {v2}, Lij0;->t()I

    move-result v10

    and-int/2addr v10, v15

    if-eqz v10, :cond_7b

    goto :goto_43

    :cond_7b
    const/4 v10, 0x2

    .line 290
    invoke-virtual {v2, v10}, Lij0;->G(I)V

    .line 291
    new-instance v12, Lag;

    invoke-direct {v12}, Lag;-><init>()V

    .line 292
    invoke-virtual {v12, v2}, Lag;->l(Lij0;)V

    const/4 v1, 0x5

    .line 293
    invoke-virtual {v12, v1}, Lag;->g(I)I

    move-result v10

    const/16 v1, 0x1f

    if-ne v10, v1, :cond_7c

    const/4 v10, 0x6

    .line 294
    invoke-virtual {v12, v10}, Lag;->g(I)I

    move-result v12

    add-int/lit8 v12, v12, 0x20

    move/from16 v16, v10

    move v10, v12

    goto :goto_44

    :cond_7c
    const/16 v16, 0x6

    .line 295
    :goto_44
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".40."

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_45

    :cond_7d
    const/16 v1, 0x1f

    goto :goto_41

    .line 296
    :goto_45
    invoke-virtual {v2, v8}, Lij0;->F(I)V

    const v1, 0x616c6163

    goto/16 :goto_3b

    :goto_46
    if-eqz v5, :cond_7e

    if-eqz v7, :cond_7e

    .line 297
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v14, v1

    goto :goto_47

    :cond_7e
    const/4 v14, 0x0

    .line 298
    :goto_47
    invoke-static {v3}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v12

    move-object/from16 v2, p8

    move/from16 v5, v25

    move-object/from16 v13, v27

    move/from16 v3, v28

    move/from16 v10, v41

    move/from16 v8, v42

    move/from16 v7, v43

    goto/16 :goto_5c

    :cond_7f
    const/4 v13, 0x4

    const/16 v16, 0x6

    const v1, 0x70636d43

    if-ne v3, v1, :cond_85

    add-int/lit8 v7, v39, 0xc

    .line 299
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 300
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    const/16 v18, 0x1

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_80

    .line 301
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_48

    :cond_80
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 302
    :goto_48
    invoke-virtual {v0}, Lij0;->t()I

    move-result v2

    const v3, 0x6970636d

    move/from16 v7, v43

    if-ne v7, v3, :cond_81

    .line 303
    invoke-static {v2, v1}, Lb11;->z(ILjava/nio/ByteOrder;)I

    move-result v1

    goto :goto_49

    :cond_81
    const v3, 0x6670636d

    if-ne v7, v3, :cond_82

    .line 304
    invoke-static {v2, v1}, Lb11;->x(ILjava/nio/ByteOrder;)I

    move-result v1

    goto :goto_49

    :cond_82
    move/from16 v1, v25

    :goto_49
    if-nez v1, :cond_83

    const/4 v15, -0x1

    :goto_4a
    const/4 v1, -0x1

    goto :goto_4b

    :cond_83
    move v15, v1

    goto :goto_4a

    :goto_4b
    move-object/from16 v2, p8

    move v5, v15

    if-eq v15, v1, :cond_84

    move-object/from16 v13, v23

    move-object/from16 v14, v26

    :goto_4c
    move/from16 v3, v28

    move-object/from16 v12, v34

    move/from16 v10, v41

    move/from16 v8, v42

    goto/16 :goto_5c

    :cond_84
    move-object/from16 v14, v26

    move-object/from16 v13, v27

    goto :goto_4c

    :cond_85
    move/from16 v7, v43

    move/from16 v10, v41

    move/from16 v8, v42

    goto :goto_4e

    .line 305
    :goto_4d
    new-instance v1, Lkw;

    invoke-direct {v1}, Lkw;-><init>()V

    .line 306
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkw;->a:Ljava/lang/String;

    .line 307
    invoke-static/range {v27 .. v27}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkw;->n:Ljava/lang/String;

    move/from16 v8, v42

    .line 308
    iput v8, v1, Lkw;->H:I

    move/from16 v10, v41

    .line 309
    iput v10, v1, Lkw;->J:I

    .line 310
    iput-object v9, v1, Lkw;->r:Lgq;

    .line 311
    iput-object v4, v1, Lkw;->d:Ljava/lang/String;

    .line 312
    new-instance v2, Llw;

    invoke-direct {v2, v1}, Llw;-><init>(Lkw;)V

    .line 313
    iput-object v2, v6, Lb6;->d:Ljava/lang/Object;

    :goto_4e
    move-object/from16 v2, p8

    move/from16 v5, v25

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    move/from16 v3, v28

    move-object/from16 v12, v34

    goto/16 :goto_5c

    :cond_86
    move/from16 v28, v2

    move/from16 v39, v7

    move-object/from16 v34, v12

    move-object/from16 v33, v15

    const/4 v13, 0x4

    const/16 v16, 0x6

    const/16 v17, 0x8

    move v7, v1

    if-ne v3, v14, :cond_87

    move/from16 v3, v28

    move/from16 v2, v39

    move v15, v2

    :goto_4f
    const/4 v1, -0x1

    goto :goto_54

    .line 314
    :cond_87
    iget v1, v0, Lij0;->b:I

    move/from16 v2, v39

    if-lt v1, v2, :cond_88

    const/4 v3, 0x1

    :goto_50
    const/4 v12, 0x0

    goto :goto_51

    :cond_88
    const/4 v3, 0x0

    goto :goto_50

    .line 315
    :goto_51
    invoke-static {v12, v3}, La12;->a(Ljava/lang/String;Z)V

    move v15, v1

    :goto_52
    sub-int v1, v15, v2

    move/from16 v3, v28

    if-ge v1, v3, :cond_8b

    .line 316
    invoke-virtual {v0, v15}, Lij0;->F(I)V

    .line 317
    invoke-virtual {v0}, Lij0;->l()I

    move-result v1

    if-lez v1, :cond_89

    const/4 v12, 0x1

    goto :goto_53

    :cond_89
    const/4 v12, 0x0

    .line 318
    :goto_53
    invoke-static {v5, v12}, La12;->a(Ljava/lang/String;Z)V

    .line 319
    invoke-virtual {v0}, Lij0;->l()I

    move-result v12

    if-ne v12, v14, :cond_8a

    goto :goto_4f

    :cond_8a
    add-int/2addr v15, v1

    move/from16 v28, v3

    const/4 v12, 0x0

    goto :goto_52

    :cond_8b
    const/4 v15, -0x1

    goto :goto_4f

    :goto_54
    if-eq v15, v1, :cond_92

    .line 320
    invoke-static {v15, v0}, Lsd;->b(ILij0;)Lpd;

    move-result-object v5

    .line 321
    iget-object v12, v5, Lpd;->c:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    .line 322
    iget-object v14, v5, Lpd;->d:Ljava/lang/Object;

    check-cast v14, [B

    if-eqz v14, :cond_91

    .line 323
    const-string v15, "audio/vorbis"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_8f

    .line 324
    sget-object v15, Lo31;->a:Lq40;

    .line 325
    new-instance v15, Lij0;

    invoke-direct {v15, v14}, Lij0;-><init>([B)V

    const/4 v1, 0x1

    .line 326
    invoke-virtual {v15, v1}, Lij0;->G(I)V

    const/4 v13, 0x0

    .line 327
    :goto_55
    invoke-virtual {v15}, Lij0;->a()I

    move-result v18

    if-lez v18, :cond_8c

    invoke-virtual {v15}, Lij0;->i()I

    move-result v1

    const/16 v0, 0xff

    if-ne v1, v0, :cond_8c

    add-int/lit16 v13, v13, 0xff

    const/4 v1, 0x1

    .line 328
    invoke-virtual {v15, v1}, Lij0;->G(I)V

    move-object/from16 v0, p0

    goto :goto_55

    .line 329
    :cond_8c
    invoke-virtual {v15}, Lij0;->t()I

    move-result v0

    add-int/2addr v0, v13

    const/4 v13, 0x0

    .line 330
    :goto_56
    invoke-virtual {v15}, Lij0;->a()I

    move-result v1

    if-lez v1, :cond_8e

    invoke-virtual {v15}, Lij0;->i()I

    move-result v1

    move/from16 v39, v2

    const/16 v2, 0xff

    if-ne v1, v2, :cond_8d

    add-int/lit16 v13, v13, 0xff

    const/4 v1, 0x1

    .line 331
    invoke-virtual {v15, v1}, Lij0;->G(I)V

    move/from16 v2, v39

    goto :goto_56

    :cond_8d
    :goto_57
    const/4 v1, 0x1

    goto :goto_58

    :cond_8e
    move/from16 v39, v2

    goto :goto_57

    .line 332
    :goto_58
    invoke-virtual {v15}, Lij0;->t()I

    move-result v2

    add-int/2addr v2, v13

    .line 333
    new-array v13, v0, [B

    .line 334
    iget v15, v15, Lij0;->b:I

    const/4 v1, 0x0

    .line 335
    invoke-static {v14, v15, v13, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v15, v0

    add-int/2addr v15, v2

    .line 336
    array-length v0, v14

    sub-int/2addr v0, v15

    .line 337
    new-array v2, v0, [B

    .line 338
    invoke-static {v14, v15, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 339
    invoke-static {v13, v2}, Lv40;->p(Ljava/lang/Object;Ljava/lang/Object;)Lzn0;

    move-result-object v0

    :goto_59
    move-object v2, v5

    move-object v13, v12

    move-object/from16 v14, v26

    move-object v12, v0

    goto :goto_5b

    :cond_8f
    move/from16 v39, v2

    const/4 v1, 0x0

    .line 340
    const-string v0, "audio/mp4a-latm"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 341
    new-instance v0, Lag;

    .line 342
    array-length v2, v14

    invoke-direct {v0, v14, v2}, Lag;-><init>([BI)V

    .line 343
    invoke-static {v0, v1}, Lo8;->c(Lag;Z)Ldi0;

    move-result-object v0

    .line 344
    iget v10, v0, Ldi0;->a:I

    .line 345
    iget v8, v0, Ldi0;->b:I

    .line 346
    iget-object v0, v0, Ldi0;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object/from16 v26, v0

    .line 347
    :cond_90
    invoke-static {v14}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v0

    goto :goto_59

    :cond_91
    move/from16 v39, v2

    move-object v2, v5

    move-object v13, v12

    move-object/from16 v14, v26

    :goto_5a
    move-object/from16 v12, v34

    goto :goto_5b

    :cond_92
    move/from16 v39, v2

    move-object/from16 v2, p8

    move-object/from16 v14, v26

    move-object/from16 v13, v27

    goto :goto_5a

    :goto_5b
    move/from16 v5, v25

    :goto_5c
    add-int v0, v39, v3

    move/from16 v3, p3

    move-object/from16 p8, v2

    move v1, v7

    move-object/from16 v15, v33

    move v7, v0

    move-object/from16 v0, p0

    goto/16 :goto_b

    :cond_93
    move/from16 v25, v5

    move-object/from16 v34, v12

    move-object/from16 v27, v13

    move-object/from16 v26, v14

    .line 348
    iget-object v0, v6, Lb6;->d:Ljava/lang/Object;

    check-cast v0, Llw;

    if-nez v0, :cond_96

    if-eqz v27, :cond_96

    .line 349
    new-instance v0, Lkw;

    invoke-direct {v0}, Lkw;-><init>()V

    .line 350
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lkw;->a:Ljava/lang/String;

    .line 351
    invoke-static/range {v27 .. v27}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lkw;->n:Ljava/lang/String;

    move-object/from16 v14, v26

    .line 352
    iput-object v14, v0, Lkw;->j:Ljava/lang/String;

    .line 353
    iput v8, v0, Lkw;->H:I

    .line 354
    iput v10, v0, Lkw;->J:I

    move/from16 v5, v25

    .line 355
    iput v5, v0, Lkw;->K:I

    move-object/from16 v12, v34

    .line 356
    iput-object v12, v0, Lkw;->q:Ljava/util/List;

    .line 357
    iput-object v9, v0, Lkw;->r:Lgq;

    .line 358
    iput-object v4, v0, Lkw;->d:Ljava/lang/String;

    if-eqz p8, :cond_94

    move-object/from16 v2, p8

    .line 359
    iget-wide v3, v2, Lpd;->a:J

    .line 360
    invoke-static {v3, v4}, Ld22;->e(J)I

    move-result v1

    .line 361
    iput v1, v0, Lkw;->h:I

    .line 362
    iget-wide v1, v2, Lpd;->b:J

    .line 363
    invoke-static {v1, v2}, Ld22;->e(J)I

    move-result v1

    .line 364
    iput v1, v0, Lkw;->i:I

    goto :goto_5d

    :cond_94
    move-object/from16 v1, v24

    if-eqz v1, :cond_95

    .line 365
    iget-wide v2, v1, Lnd;->a:J

    .line 366
    invoke-static {v2, v3}, Ld22;->e(J)I

    move-result v2

    .line 367
    iput v2, v0, Lkw;->h:I

    .line 368
    iget-wide v1, v1, Lnd;->b:J

    .line 369
    invoke-static {v1, v2}, Ld22;->e(J)I

    move-result v1

    .line 370
    iput v1, v0, Lkw;->i:I

    .line 371
    :cond_95
    :goto_5d
    new-instance v1, Llw;

    invoke-direct {v1, v0}, Llw;-><init>(Lkw;)V

    .line 372
    iput-object v1, v6, Lb6;->d:Ljava/lang/Object;

    :cond_96
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static b(ILij0;)Lpd;
    .locals 10

    .line 1
    add-int/lit8 p0, p0, 0xc

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Lij0;->F(I)V

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    invoke-virtual {p1, p0}, Lij0;->G(I)V

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Lsd;->c(Lij0;)I

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-virtual {p1, v0}, Lij0;->G(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Lij0;->t()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    and-int/lit16 v2, v1, 0x80

    .line 22
    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lij0;->G(I)V

    .line 26
    .line 27
    .line 28
    :cond_0
    and-int/lit8 v2, v1, 0x40

    .line 29
    .line 30
    if-eqz v2, :cond_1

    .line 31
    .line 32
    invoke-virtual {p1}, Lij0;->t()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-virtual {p1, v2}, Lij0;->G(I)V

    .line 37
    .line 38
    .line 39
    :cond_1
    and-int/lit8 v1, v1, 0x20

    .line 40
    .line 41
    if-eqz v1, :cond_2

    .line 42
    .line 43
    invoke-virtual {p1, v0}, Lij0;->G(I)V

    .line 44
    .line 45
    .line 46
    :cond_2
    invoke-virtual {p1, p0}, Lij0;->G(I)V

    .line 47
    .line 48
    .line 49
    invoke-static {p1}, Lsd;->c(Lij0;)I

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Lij0;->t()I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    invoke-static {v0}, Lnf0;->d(I)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    const-string v0, "audio/mpeg"

    .line 61
    .line 62
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-nez v0, :cond_6

    .line 67
    .line 68
    const-string v0, "audio/vnd.dts"

    .line 69
    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-nez v0, :cond_6

    .line 75
    .line 76
    const-string v0, "audio/vnd.dts.hd"

    .line 77
    .line 78
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_3

    .line 83
    .line 84
    goto :goto_2

    .line 85
    :cond_3
    const/4 v0, 0x4

    .line 86
    invoke-virtual {p1, v0}, Lij0;->G(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Lij0;->v()J

    .line 90
    .line 91
    .line 92
    move-result-wide v0

    .line 93
    invoke-virtual {p1}, Lij0;->v()J

    .line 94
    .line 95
    .line 96
    move-result-wide v3

    .line 97
    invoke-virtual {p1, p0}, Lij0;->G(I)V

    .line 98
    .line 99
    .line 100
    invoke-static {p1}, Lsd;->c(Lij0;)I

    .line 101
    .line 102
    .line 103
    move-result p0

    .line 104
    move-wide v4, v3

    .line 105
    new-array v3, p0, [B

    .line 106
    .line 107
    const/4 v6, 0x0

    .line 108
    invoke-virtual {p1, v3, v6, p0}, Lij0;->j([BII)V

    .line 109
    .line 110
    .line 111
    move-wide p0, v0

    .line 112
    new-instance v1, Lpd;

    .line 113
    .line 114
    const-wide/16 v6, 0x0

    .line 115
    .line 116
    cmp-long v0, v4, v6

    .line 117
    .line 118
    const-wide/16 v8, -0x1

    .line 119
    .line 120
    if-lez v0, :cond_4

    .line 121
    .line 122
    goto :goto_0

    .line 123
    :cond_4
    move-wide v4, v8

    .line 124
    :goto_0
    cmp-long v0, p0, v6

    .line 125
    .line 126
    if-lez v0, :cond_5

    .line 127
    .line 128
    move-wide v6, p0

    .line 129
    goto :goto_1

    .line 130
    :cond_5
    move-wide v6, v8

    .line 131
    :goto_1
    invoke-direct/range {v1 .. v7}, Lpd;-><init>(Ljava/lang/String;[BJJ)V

    .line 132
    .line 133
    .line 134
    return-object v1

    .line 135
    :cond_6
    :goto_2
    new-instance v1, Lpd;

    .line 136
    .line 137
    const-wide/16 v4, -0x1

    .line 138
    .line 139
    const-wide/16 v6, -0x1

    .line 140
    .line 141
    const/4 v3, 0x0

    .line 142
    invoke-direct/range {v1 .. v7}, Lpd;-><init>(Ljava/lang/String;[BJJ)V

    .line 143
    .line 144
    .line 145
    return-object v1
.end method

.method public static c(Lij0;)I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lij0;->t()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    and-int/lit8 v1, v0, 0x7f

    .line 6
    .line 7
    :goto_0
    const/16 v2, 0x80

    .line 8
    .line 9
    and-int/2addr v0, v2

    .line 10
    if-ne v0, v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0}, Lij0;->t()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    shl-int/lit8 v1, v1, 0x7

    .line 17
    .line 18
    and-int/lit8 v2, v0, 0x7f

    .line 19
    .line 20
    or-int/2addr v1, v2

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    return v1
.end method

.method public static d(I)I
    .locals 0

    .line 1
    shr-int/lit8 p0, p0, 0x18

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0xff

    .line 4
    .line 5
    return p0
.end method

.method public static e(Lij0;)Lgg0;
    .locals 11

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lij0;->F(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lij0;->l()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    invoke-static {v0}, Lsd;->d(I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0}, Lij0;->v()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    invoke-virtual {p0}, Lij0;->v()J

    .line 21
    .line 22
    .line 23
    move-result-wide v2

    .line 24
    :goto_0
    move-wide v5, v0

    .line 25
    move-wide v7, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    invoke-virtual {p0}, Lij0;->n()J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-virtual {p0}, Lij0;->n()J

    .line 32
    .line 33
    .line 34
    move-result-wide v2

    .line 35
    goto :goto_0

    .line 36
    :goto_1
    invoke-virtual {p0}, Lij0;->v()J

    .line 37
    .line 38
    .line 39
    move-result-wide v9

    .line 40
    new-instance v4, Lgg0;

    .line 41
    .line 42
    invoke-direct/range {v4 .. v10}, Lgg0;-><init>(JJJ)V

    .line 43
    .line 44
    .line 45
    return-object v4
.end method

.method public static f(Lij0;II)Landroid/util/Pair;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lij0;->b:I

    .line 4
    .line 5
    :goto_0
    sub-int v2, v1, p1

    .line 6
    .line 7
    move/from16 v4, p2

    .line 8
    .line 9
    if-ge v2, v4, :cond_10

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lij0;->F(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lij0;->l()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const/4 v5, 0x0

    .line 19
    const/4 v6, 0x1

    .line 20
    if-lez v2, :cond_0

    .line 21
    .line 22
    move v7, v6

    .line 23
    goto :goto_1

    .line 24
    :cond_0
    move v7, v5

    .line 25
    :goto_1
    const-string v8, "childAtomSize must be positive"

    .line 26
    .line 27
    invoke-static {v8, v7}, La12;->a(Ljava/lang/String;Z)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lij0;->l()I

    .line 31
    .line 32
    .line 33
    move-result v7

    .line 34
    const v8, 0x73696e66

    .line 35
    .line 36
    .line 37
    if-ne v7, v8, :cond_f

    .line 38
    .line 39
    add-int/lit8 v7, v1, 0x8

    .line 40
    .line 41
    const/4 v8, -0x1

    .line 42
    move v12, v5

    .line 43
    move v9, v8

    .line 44
    const/4 v10, 0x0

    .line 45
    const/4 v11, 0x0

    .line 46
    :goto_2
    sub-int v13, v7, v1

    .line 47
    .line 48
    const/4 v14, 0x4

    .line 49
    if-ge v13, v2, :cond_4

    .line 50
    .line 51
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Lij0;->l()I

    .line 55
    .line 56
    .line 57
    move-result v13

    .line 58
    invoke-virtual {v0}, Lij0;->l()I

    .line 59
    .line 60
    .line 61
    move-result v15

    .line 62
    const/16 v16, 0x0

    .line 63
    .line 64
    const v3, 0x66726d61

    .line 65
    .line 66
    .line 67
    if-ne v15, v3, :cond_1

    .line 68
    .line 69
    invoke-virtual {v0}, Lij0;->l()I

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v10

    .line 77
    goto :goto_3

    .line 78
    :cond_1
    const v3, 0x7363686d

    .line 79
    .line 80
    .line 81
    if-ne v15, v3, :cond_2

    .line 82
    .line 83
    invoke-virtual {v0, v14}, Lij0;->G(I)V

    .line 84
    .line 85
    .line 86
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 87
    .line 88
    invoke-virtual {v0, v14, v3}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v11

    .line 92
    goto :goto_3

    .line 93
    :cond_2
    const v3, 0x73636869

    .line 94
    .line 95
    .line 96
    if-ne v15, v3, :cond_3

    .line 97
    .line 98
    move v9, v7

    .line 99
    move v12, v13

    .line 100
    :cond_3
    :goto_3
    add-int/2addr v7, v13

    .line 101
    goto :goto_2

    .line 102
    :cond_4
    const/16 v16, 0x0

    .line 103
    .line 104
    const-string v3, "cenc"

    .line 105
    .line 106
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    if-nez v3, :cond_6

    .line 111
    .line 112
    const-string v3, "cbc1"

    .line 113
    .line 114
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v3

    .line 118
    if-nez v3, :cond_6

    .line 119
    .line 120
    const-string v3, "cens"

    .line 121
    .line 122
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v3

    .line 126
    if-nez v3, :cond_6

    .line 127
    .line 128
    const-string v3, "cbcs"

    .line 129
    .line 130
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    if-eqz v3, :cond_5

    .line 135
    .line 136
    goto :goto_4

    .line 137
    :cond_5
    move-object/from16 v3, v16

    .line 138
    .line 139
    goto/16 :goto_b

    .line 140
    .line 141
    :cond_6
    :goto_4
    if-eqz v10, :cond_7

    .line 142
    .line 143
    move v3, v6

    .line 144
    goto :goto_5

    .line 145
    :cond_7
    move v3, v5

    .line 146
    :goto_5
    const-string v7, "frma atom is mandatory"

    .line 147
    .line 148
    invoke-static {v7, v3}, La12;->a(Ljava/lang/String;Z)V

    .line 149
    .line 150
    .line 151
    if-eq v9, v8, :cond_8

    .line 152
    .line 153
    move v3, v6

    .line 154
    goto :goto_6

    .line 155
    :cond_8
    move v3, v5

    .line 156
    :goto_6
    const-string v7, "schi atom is mandatory"

    .line 157
    .line 158
    invoke-static {v7, v3}, La12;->a(Ljava/lang/String;Z)V

    .line 159
    .line 160
    .line 161
    add-int/lit8 v3, v9, 0x8

    .line 162
    .line 163
    :goto_7
    sub-int v7, v3, v9

    .line 164
    .line 165
    if-ge v7, v12, :cond_d

    .line 166
    .line 167
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {v0}, Lij0;->l()I

    .line 171
    .line 172
    .line 173
    move-result v7

    .line 174
    invoke-virtual {v0}, Lij0;->l()I

    .line 175
    .line 176
    .line 177
    move-result v8

    .line 178
    const v13, 0x74656e63

    .line 179
    .line 180
    .line 181
    if-ne v8, v13, :cond_c

    .line 182
    .line 183
    invoke-virtual {v0}, Lij0;->l()I

    .line 184
    .line 185
    .line 186
    move-result v3

    .line 187
    invoke-static {v3}, Lsd;->d(I)I

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    invoke-virtual {v0, v6}, Lij0;->G(I)V

    .line 192
    .line 193
    .line 194
    if-nez v3, :cond_9

    .line 195
    .line 196
    invoke-virtual {v0, v6}, Lij0;->G(I)V

    .line 197
    .line 198
    .line 199
    move v14, v5

    .line 200
    move v15, v14

    .line 201
    goto :goto_8

    .line 202
    :cond_9
    invoke-virtual {v0}, Lij0;->t()I

    .line 203
    .line 204
    .line 205
    move-result v3

    .line 206
    and-int/lit16 v7, v3, 0xf0

    .line 207
    .line 208
    shr-int/2addr v7, v14

    .line 209
    and-int/lit8 v3, v3, 0xf

    .line 210
    .line 211
    move v15, v3

    .line 212
    move v14, v7

    .line 213
    :goto_8
    invoke-virtual {v0}, Lij0;->t()I

    .line 214
    .line 215
    .line 216
    move-result v3

    .line 217
    if-ne v3, v6, :cond_a

    .line 218
    .line 219
    move-object v3, v10

    .line 220
    move v10, v6

    .line 221
    goto :goto_9

    .line 222
    :cond_a
    move-object v3, v10

    .line 223
    move v10, v5

    .line 224
    :goto_9
    invoke-virtual {v0}, Lij0;->t()I

    .line 225
    .line 226
    .line 227
    move-result v12

    .line 228
    const/16 v7, 0x10

    .line 229
    .line 230
    new-array v13, v7, [B

    .line 231
    .line 232
    invoke-virtual {v0, v13, v5, v7}, Lij0;->j([BII)V

    .line 233
    .line 234
    .line 235
    if-eqz v10, :cond_b

    .line 236
    .line 237
    if-nez v12, :cond_b

    .line 238
    .line 239
    invoke-virtual {v0}, Lij0;->t()I

    .line 240
    .line 241
    .line 242
    move-result v7

    .line 243
    new-array v8, v7, [B

    .line 244
    .line 245
    invoke-virtual {v0, v8, v5, v7}, Lij0;->j([BII)V

    .line 246
    .line 247
    .line 248
    move-object/from16 v16, v8

    .line 249
    .line 250
    :cond_b
    new-instance v9, Lwy0;

    .line 251
    .line 252
    move-object v8, v3

    .line 253
    invoke-direct/range {v9 .. v16}, Lwy0;-><init>(ZLjava/lang/String;I[BII[B)V

    .line 254
    .line 255
    .line 256
    move-object v3, v9

    .line 257
    goto :goto_a

    .line 258
    :cond_c
    move-object v8, v10

    .line 259
    add-int/2addr v3, v7

    .line 260
    goto :goto_7

    .line 261
    :cond_d
    move-object v8, v10

    .line 262
    move-object/from16 v3, v16

    .line 263
    .line 264
    :goto_a
    if-eqz v3, :cond_e

    .line 265
    .line 266
    move v5, v6

    .line 267
    :cond_e
    const-string v6, "tenc atom is mandatory"

    .line 268
    .line 269
    invoke-static {v6, v5}, La12;->a(Ljava/lang/String;Z)V

    .line 270
    .line 271
    .line 272
    sget-object v5, Lb11;->a:Ljava/lang/String;

    .line 273
    .line 274
    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 275
    .line 276
    .line 277
    move-result-object v3

    .line 278
    :goto_b
    if-eqz v3, :cond_f

    .line 279
    .line 280
    return-object v3

    .line 281
    :cond_f
    add-int/2addr v1, v2

    .line 282
    goto/16 :goto_0

    .line 283
    .line 284
    :cond_10
    const/16 v16, 0x0

    .line 285
    .line 286
    return-object v16
.end method

.method public static g(Lvy0;Ldg0;Lex;)Lcz0;
    .locals 48

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iget-object v3, v1, Lvy0;->g:Llw;

    .line 6
    .line 7
    const v4, 0x7374737a

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v4}, Ldg0;->f(I)Leg0;

    .line 11
    .line 12
    .line 13
    move-result-object v4

    .line 14
    const-string v5, "audio/raw"

    .line 15
    .line 16
    const-string v6, "BoxParsers"

    .line 17
    .line 18
    const/16 v7, 0xc

    .line 19
    .line 20
    const/4 v9, -0x1

    .line 21
    if-eqz v4, :cond_2

    .line 22
    .line 23
    new-instance v10, Ldi0;

    .line 24
    .line 25
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    iget-object v4, v4, Leg0;->k:Lij0;

    .line 29
    .line 30
    iput-object v4, v10, Ldi0;->c:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-virtual {v4, v7}, Lij0;->F(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v4}, Lij0;->x()I

    .line 36
    .line 37
    .line 38
    move-result v11

    .line 39
    iget-object v12, v3, Llw;->o:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v12

    .line 45
    if-eqz v12, :cond_0

    .line 46
    .line 47
    iget v12, v3, Llw;->L:I

    .line 48
    .line 49
    iget v13, v3, Llw;->I:I

    .line 50
    .line 51
    invoke-static {v12}, Lb11;->q(I)I

    .line 52
    .line 53
    .line 54
    move-result v12

    .line 55
    mul-int/2addr v12, v13

    .line 56
    rem-int v13, v11, v12

    .line 57
    .line 58
    if-eqz v13, :cond_0

    .line 59
    .line 60
    new-instance v13, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v14, "Audio sample size mismatch. stsd sample size: "

    .line 63
    .line 64
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v14, ", stsz sample size: "

    .line 71
    .line 72
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v11

    .line 82
    invoke-static {v6, v11}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    move v11, v12

    .line 86
    :cond_0
    if-nez v11, :cond_1

    .line 87
    .line 88
    move v11, v9

    .line 89
    :cond_1
    iput v11, v10, Ldi0;->a:I

    .line 90
    .line 91
    invoke-virtual {v4}, Lij0;->x()I

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    iput v4, v10, Ldi0;->b:I

    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_2
    const v4, 0x73747a32

    .line 99
    .line 100
    .line 101
    invoke-virtual {v0, v4}, Ldg0;->f(I)Leg0;

    .line 102
    .line 103
    .line 104
    move-result-object v4

    .line 105
    if-eqz v4, :cond_42

    .line 106
    .line 107
    new-instance v10, Lmb;

    .line 108
    .line 109
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 110
    .line 111
    .line 112
    iget-object v4, v4, Leg0;->k:Lij0;

    .line 113
    .line 114
    iput-object v4, v10, Lmb;->e:Ljava/lang/Object;

    .line 115
    .line 116
    invoke-virtual {v4, v7}, Lij0;->F(I)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v4}, Lij0;->x()I

    .line 120
    .line 121
    .line 122
    move-result v11

    .line 123
    and-int/lit16 v11, v11, 0xff

    .line 124
    .line 125
    iput v11, v10, Lmb;->b:I

    .line 126
    .line 127
    invoke-virtual {v4}, Lij0;->x()I

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    iput v4, v10, Lmb;->a:I

    .line 132
    .line 133
    :goto_0
    invoke-interface {v10}, Lqd;->b()I

    .line 134
    .line 135
    .line 136
    move-result v4

    .line 137
    const/4 v11, 0x0

    .line 138
    if-nez v4, :cond_3

    .line 139
    .line 140
    new-instance v0, Lcz0;

    .line 141
    .line 142
    new-array v2, v11, [J

    .line 143
    .line 144
    new-array v3, v11, [I

    .line 145
    .line 146
    new-array v4, v11, [J

    .line 147
    .line 148
    new-array v5, v11, [I

    .line 149
    .line 150
    const-wide/16 v6, 0x0

    .line 151
    .line 152
    const/4 v8, 0x0

    .line 153
    invoke-direct/range {v0 .. v8}, Lcz0;-><init>(Lvy0;[J[I[J[IJI)V

    .line 154
    .line 155
    .line 156
    return-object v0

    .line 157
    :cond_3
    iget v12, v1, Lvy0;->b:I

    .line 158
    .line 159
    const/4 v13, 0x2

    .line 160
    const-wide/16 v16, 0x0

    .line 161
    .line 162
    if-ne v12, v13, :cond_4

    .line 163
    .line 164
    iget-wide v14, v1, Lvy0;->f:J

    .line 165
    .line 166
    cmp-long v12, v14, v16

    .line 167
    .line 168
    if-lez v12, :cond_4

    .line 169
    .line 170
    int-to-float v12, v4

    .line 171
    long-to-float v14, v14

    .line 172
    const v15, 0x49742400    # 1000000.0f

    .line 173
    .line 174
    .line 175
    div-float/2addr v14, v15

    .line 176
    div-float/2addr v12, v14

    .line 177
    invoke-virtual {v3}, Llw;->a()Lkw;

    .line 178
    .line 179
    .line 180
    move-result-object v3

    .line 181
    invoke-virtual {v3, v12}, Lkw;->b(F)V

    .line 182
    .line 183
    .line 184
    new-instance v12, Llw;

    .line 185
    .line 186
    invoke-direct {v12, v3}, Llw;-><init>(Lkw;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v1}, Lvy0;->a()Luy0;

    .line 190
    .line 191
    .line 192
    move-result-object v1

    .line 193
    iput-object v12, v1, Luy0;->g:Llw;

    .line 194
    .line 195
    new-instance v3, Lvy0;

    .line 196
    .line 197
    invoke-direct {v3, v1}, Lvy0;-><init>(Luy0;)V

    .line 198
    .line 199
    .line 200
    move-object v1, v3

    .line 201
    :cond_4
    iget-object v3, v1, Lvy0;->g:Llw;

    .line 202
    .line 203
    const v12, 0x7374636f

    .line 204
    .line 205
    .line 206
    invoke-virtual {v0, v12}, Ldg0;->f(I)Leg0;

    .line 207
    .line 208
    .line 209
    move-result-object v12

    .line 210
    if-nez v12, :cond_5

    .line 211
    .line 212
    const v12, 0x636f3634

    .line 213
    .line 214
    .line 215
    invoke-virtual {v0, v12}, Ldg0;->f(I)Leg0;

    .line 216
    .line 217
    .line 218
    move-result-object v12

    .line 219
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 220
    .line 221
    .line 222
    const/4 v15, 0x1

    .line 223
    goto :goto_1

    .line 224
    :cond_5
    move v15, v11

    .line 225
    :goto_1
    iget-object v12, v12, Leg0;->k:Lij0;

    .line 226
    .line 227
    const v8, 0x73747363

    .line 228
    .line 229
    .line 230
    invoke-virtual {v0, v8}, Ldg0;->f(I)Leg0;

    .line 231
    .line 232
    .line 233
    move-result-object v8

    .line 234
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 235
    .line 236
    .line 237
    iget-object v8, v8, Leg0;->k:Lij0;

    .line 238
    .line 239
    const v11, 0x73747473

    .line 240
    .line 241
    .line 242
    invoke-virtual {v0, v11}, Ldg0;->f(I)Leg0;

    .line 243
    .line 244
    .line 245
    move-result-object v11

    .line 246
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 247
    .line 248
    .line 249
    iget-object v11, v11, Leg0;->k:Lij0;

    .line 250
    .line 251
    const v13, 0x73747373

    .line 252
    .line 253
    .line 254
    invoke-virtual {v0, v13}, Ldg0;->f(I)Leg0;

    .line 255
    .line 256
    .line 257
    move-result-object v13

    .line 258
    if-eqz v13, :cond_6

    .line 259
    .line 260
    iget-object v13, v13, Leg0;->k:Lij0;

    .line 261
    .line 262
    :goto_2
    const/16 p0, 0x1

    .line 263
    .line 264
    goto :goto_3

    .line 265
    :cond_6
    const/4 v13, 0x0

    .line 266
    goto :goto_2

    .line 267
    :goto_3
    const v14, 0x63747473

    .line 268
    .line 269
    .line 270
    invoke-virtual {v0, v14}, Ldg0;->f(I)Leg0;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    if-eqz v0, :cond_7

    .line 275
    .line 276
    iget-object v0, v0, Leg0;->k:Lij0;

    .line 277
    .line 278
    goto :goto_4

    .line 279
    :cond_7
    const/4 v0, 0x0

    .line 280
    :goto_4
    new-instance v14, Lod;

    .line 281
    .line 282
    invoke-direct {v14, v8, v12, v15}, Lod;-><init>(Lij0;Lij0;Z)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v11, v7}, Lij0;->F(I)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v11}, Lij0;->x()I

    .line 289
    .line 290
    .line 291
    move-result v8

    .line 292
    add-int/lit8 v8, v8, -0x1

    .line 293
    .line 294
    invoke-virtual {v11}, Lij0;->x()I

    .line 295
    .line 296
    .line 297
    move-result v12

    .line 298
    invoke-virtual {v11}, Lij0;->x()I

    .line 299
    .line 300
    .line 301
    move-result v15

    .line 302
    if-eqz v0, :cond_8

    .line 303
    .line 304
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 305
    .line 306
    .line 307
    invoke-virtual {v0}, Lij0;->x()I

    .line 308
    .line 309
    .line 310
    move-result v21

    .line 311
    goto :goto_5

    .line 312
    :cond_8
    const/16 v21, 0x0

    .line 313
    .line 314
    :goto_5
    if-eqz v13, :cond_a

    .line 315
    .line 316
    invoke-virtual {v13, v7}, Lij0;->F(I)V

    .line 317
    .line 318
    .line 319
    invoke-virtual {v13}, Lij0;->x()I

    .line 320
    .line 321
    .line 322
    move-result v7

    .line 323
    if-lez v7, :cond_9

    .line 324
    .line 325
    invoke-virtual {v13}, Lij0;->x()I

    .line 326
    .line 327
    .line 328
    move-result v18

    .line 329
    add-int/lit8 v18, v18, -0x1

    .line 330
    .line 331
    move-object/from16 p1, v0

    .line 332
    .line 333
    goto :goto_6

    .line 334
    :cond_9
    move-object/from16 p1, v0

    .line 335
    .line 336
    move/from16 v18, v9

    .line 337
    .line 338
    const/4 v13, 0x0

    .line 339
    goto :goto_6

    .line 340
    :cond_a
    move-object/from16 p1, v0

    .line 341
    .line 342
    move/from16 v18, v9

    .line 343
    .line 344
    const/4 v7, 0x0

    .line 345
    :goto_6
    invoke-interface {v10}, Lqd;->a()I

    .line 346
    .line 347
    .line 348
    move-result v0

    .line 349
    move/from16 v22, v7

    .line 350
    .line 351
    iget-object v7, v3, Llw;->o:Ljava/lang/String;

    .line 352
    .line 353
    if-eq v0, v9, :cond_c

    .line 354
    .line 355
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    move-result v5

    .line 359
    if-nez v5, :cond_b

    .line 360
    .line 361
    const-string v5, "audio/g711-mlaw"

    .line 362
    .line 363
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 364
    .line 365
    .line 366
    move-result v5

    .line 367
    if-nez v5, :cond_b

    .line 368
    .line 369
    const-string v5, "audio/g711-alaw"

    .line 370
    .line 371
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    move-result v5

    .line 375
    if-eqz v5, :cond_c

    .line 376
    .line 377
    :cond_b
    if-nez v8, :cond_c

    .line 378
    .line 379
    if-nez v21, :cond_c

    .line 380
    .line 381
    if-nez v22, :cond_c

    .line 382
    .line 383
    move/from16 v5, p0

    .line 384
    .line 385
    goto :goto_7

    .line 386
    :cond_c
    const/4 v5, 0x0

    .line 387
    :goto_7
    new-instance v7, Ljava/util/ArrayList;

    .line 388
    .line 389
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 390
    .line 391
    .line 392
    if-nez v13, :cond_d

    .line 393
    .line 394
    move/from16 v9, p0

    .line 395
    .line 396
    goto :goto_8

    .line 397
    :cond_d
    const/4 v9, 0x0

    .line 398
    :goto_8
    if-eqz v5, :cond_12

    .line 399
    .line 400
    iget v4, v14, Lod;->a:I

    .line 401
    .line 402
    new-array v5, v4, [J

    .line 403
    .line 404
    new-array v6, v4, [I

    .line 405
    .line 406
    :goto_9
    invoke-virtual {v14}, Lod;->a()Z

    .line 407
    .line 408
    .line 409
    move-result v8

    .line 410
    if-eqz v8, :cond_e

    .line 411
    .line 412
    iget v8, v14, Lod;->b:I

    .line 413
    .line 414
    iget-wide v10, v14, Lod;->d:J

    .line 415
    .line 416
    aput-wide v10, v5, v8

    .line 417
    .line 418
    iget v10, v14, Lod;->c:I

    .line 419
    .line 420
    aput v10, v6, v8

    .line 421
    .line 422
    goto :goto_9

    .line 423
    :cond_e
    int-to-long v10, v15

    .line 424
    const/16 v8, 0x2000

    .line 425
    .line 426
    div-int/2addr v8, v0

    .line 427
    const/4 v12, 0x0

    .line 428
    const/4 v13, 0x0

    .line 429
    :goto_a
    if-ge v12, v4, :cond_f

    .line 430
    .line 431
    aget v14, v6, v12

    .line 432
    .line 433
    invoke-static {v14, v8}, Lb11;->f(II)I

    .line 434
    .line 435
    .line 436
    move-result v14

    .line 437
    add-int/2addr v13, v14

    .line 438
    add-int/lit8 v12, v12, 0x1

    .line 439
    .line 440
    goto :goto_a

    .line 441
    :cond_f
    new-array v12, v13, [J

    .line 442
    .line 443
    new-array v14, v13, [I

    .line 444
    .line 445
    new-array v15, v13, [J

    .line 446
    .line 447
    move/from16 v23, v0

    .line 448
    .line 449
    new-array v0, v13, [I

    .line 450
    .line 451
    move-object/from16 v18, v0

    .line 452
    .line 453
    move-object/from16 v24, v3

    .line 454
    .line 455
    move-object/from16 v22, v5

    .line 456
    .line 457
    const/4 v0, 0x0

    .line 458
    const/4 v3, 0x0

    .line 459
    const/4 v5, 0x0

    .line 460
    const/16 v21, 0x0

    .line 461
    .line 462
    const/16 v25, 0x0

    .line 463
    .line 464
    :goto_b
    if-ge v0, v4, :cond_11

    .line 465
    .line 466
    aget v26, v6, v0

    .line 467
    .line 468
    aget-wide v27, v22, v0

    .line 469
    .line 470
    move/from16 v46, v25

    .line 471
    .line 472
    move/from16 v25, v0

    .line 473
    .line 474
    move/from16 v0, v21

    .line 475
    .line 476
    move/from16 v21, v46

    .line 477
    .line 478
    move/from16 v46, v26

    .line 479
    .line 480
    move/from16 v26, v4

    .line 481
    .line 482
    move/from16 v4, v46

    .line 483
    .line 484
    :goto_c
    if-lez v4, :cond_10

    .line 485
    .line 486
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    .line 487
    .line 488
    .line 489
    move-result v29

    .line 490
    aput-wide v27, v12, v21

    .line 491
    .line 492
    move/from16 p1, v4

    .line 493
    .line 494
    mul-int v4, v23, v29

    .line 495
    .line 496
    aput v4, v14, v21

    .line 497
    .line 498
    add-int/2addr v5, v4

    .line 499
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    .line 500
    .line 501
    .line 502
    move-result v0

    .line 503
    move/from16 v30, v5

    .line 504
    .line 505
    int-to-long v4, v3

    .line 506
    mul-long/2addr v4, v10

    .line 507
    aput-wide v4, v15, v21

    .line 508
    .line 509
    aput p0, v18, v21

    .line 510
    .line 511
    aget v4, v14, v21

    .line 512
    .line 513
    int-to-long v4, v4

    .line 514
    add-long v27, v27, v4

    .line 515
    .line 516
    add-int v3, v3, v29

    .line 517
    .line 518
    sub-int v4, p1, v29

    .line 519
    .line 520
    add-int/lit8 v21, v21, 0x1

    .line 521
    .line 522
    move/from16 v5, v30

    .line 523
    .line 524
    goto :goto_c

    .line 525
    :cond_10
    add-int/lit8 v4, v25, 0x1

    .line 526
    .line 527
    move/from16 v25, v21

    .line 528
    .line 529
    move/from16 v21, v0

    .line 530
    .line 531
    move v0, v4

    .line 532
    move/from16 v4, v26

    .line 533
    .line 534
    goto :goto_b

    .line 535
    :cond_11
    int-to-long v3, v3

    .line 536
    mul-long/2addr v10, v3

    .line 537
    int-to-long v3, v5

    .line 538
    move-object v8, v1

    .line 539
    move-object/from16 v29, v12

    .line 540
    .line 541
    move/from16 v35, v13

    .line 542
    .line 543
    move-object v2, v15

    .line 544
    move-object/from16 v32, v18

    .line 545
    .line 546
    move/from16 v18, v9

    .line 547
    .line 548
    move-object/from16 v30, v14

    .line 549
    .line 550
    move-wide v9, v10

    .line 551
    goto/16 :goto_18

    .line 552
    .line 553
    :cond_12
    move-object/from16 v24, v3

    .line 554
    .line 555
    new-array v0, v4, [J

    .line 556
    .line 557
    new-array v3, v4, [I

    .line 558
    .line 559
    new-array v5, v4, [J

    .line 560
    .line 561
    move/from16 v23, v8

    .line 562
    .line 563
    new-array v8, v4, [I

    .line 564
    .line 565
    move-object/from16 v29, v11

    .line 566
    .line 567
    move-object/from16 v30, v13

    .line 568
    .line 569
    move-wide/from16 v25, v16

    .line 570
    .line 571
    move-wide/from16 v27, v25

    .line 572
    .line 573
    move/from16 v11, v18

    .line 574
    .line 575
    move/from16 v34, v21

    .line 576
    .line 577
    move/from16 v32, v23

    .line 578
    .line 579
    const/4 v2, 0x0

    .line 580
    const/4 v13, 0x0

    .line 581
    const/16 v31, 0x0

    .line 582
    .line 583
    const/16 v33, 0x0

    .line 584
    .line 585
    move/from16 v18, v9

    .line 586
    .line 587
    move-object/from16 v21, v10

    .line 588
    .line 589
    move v9, v12

    .line 590
    move v10, v15

    .line 591
    move/from16 v12, v22

    .line 592
    .line 593
    const/4 v15, 0x0

    .line 594
    move-wide/from16 v22, v27

    .line 595
    .line 596
    :goto_d
    if-ge v13, v4, :cond_1c

    .line 597
    .line 598
    move-wide/from16 v35, v27

    .line 599
    .line 600
    move/from16 v27, p0

    .line 601
    .line 602
    :goto_e
    if-nez v31, :cond_13

    .line 603
    .line 604
    invoke-virtual {v14}, Lod;->a()Z

    .line 605
    .line 606
    .line 607
    move-result v27

    .line 608
    if-eqz v27, :cond_13

    .line 609
    .line 610
    move-object/from16 v28, v1

    .line 611
    .line 612
    move/from16 v37, v2

    .line 613
    .line 614
    iget-wide v1, v14, Lod;->d:J

    .line 615
    .line 616
    move-wide/from16 v35, v1

    .line 617
    .line 618
    iget v1, v14, Lod;->c:I

    .line 619
    .line 620
    move/from16 v31, v1

    .line 621
    .line 622
    move-object/from16 v1, v28

    .line 623
    .line 624
    move/from16 v2, v37

    .line 625
    .line 626
    goto :goto_e

    .line 627
    :cond_13
    move-object/from16 v28, v1

    .line 628
    .line 629
    move/from16 v37, v2

    .line 630
    .line 631
    if-nez v27, :cond_14

    .line 632
    .line 633
    const-string v1, "Unexpected end of chunk data"

    .line 634
    .line 635
    invoke-static {v6, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    .line 637
    .line 638
    invoke-static {v0, v13}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 639
    .line 640
    .line 641
    move-result-object v0

    .line 642
    invoke-static {v3, v13}, Ljava/util/Arrays;->copyOf([II)[I

    .line 643
    .line 644
    .line 645
    move-result-object v1

    .line 646
    invoke-static {v5, v13}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 647
    .line 648
    .line 649
    move-result-object v2

    .line 650
    invoke-static {v8, v13}, Ljava/util/Arrays;->copyOf([II)[I

    .line 651
    .line 652
    .line 653
    move-result-object v3

    .line 654
    move-object/from16 v39, v0

    .line 655
    .line 656
    move-object v14, v1

    .line 657
    move-object v0, v3

    .line 658
    move v4, v13

    .line 659
    move/from16 v3, v37

    .line 660
    .line 661
    :goto_f
    move/from16 v1, v31

    .line 662
    .line 663
    goto/16 :goto_12

    .line 664
    .line 665
    :cond_14
    move/from16 v2, v37

    .line 666
    .line 667
    if-eqz p1, :cond_16

    .line 668
    .line 669
    :goto_10
    if-nez v33, :cond_15

    .line 670
    .line 671
    if-lez v34, :cond_15

    .line 672
    .line 673
    invoke-virtual/range {p1 .. p1}, Lij0;->x()I

    .line 674
    .line 675
    .line 676
    move-result v33

    .line 677
    invoke-virtual/range {p1 .. p1}, Lij0;->l()I

    .line 678
    .line 679
    .line 680
    move-result v2

    .line 681
    add-int/lit8 v34, v34, -0x1

    .line 682
    .line 683
    goto :goto_10

    .line 684
    :cond_15
    add-int/lit8 v33, v33, -0x1

    .line 685
    .line 686
    :cond_16
    invoke-interface/range {v21 .. v21}, Lqd;->c()I

    .line 687
    .line 688
    .line 689
    move-result v1

    .line 690
    move-object/from16 v38, v3

    .line 691
    .line 692
    move/from16 v27, v4

    .line 693
    .line 694
    int-to-long v3, v1

    .line 695
    add-long v25, v25, v3

    .line 696
    .line 697
    if-le v1, v15, :cond_17

    .line 698
    .line 699
    move v15, v1

    .line 700
    :cond_17
    aput-wide v35, v0, v13

    .line 701
    .line 702
    aput v1, v38, v13

    .line 703
    .line 704
    move-object/from16 v39, v0

    .line 705
    .line 706
    int-to-long v0, v2

    .line 707
    add-long v0, v22, v0

    .line 708
    .line 709
    aput-wide v0, v5, v13

    .line 710
    .line 711
    if-nez v30, :cond_18

    .line 712
    .line 713
    move/from16 v0, p0

    .line 714
    .line 715
    goto :goto_11

    .line 716
    :cond_18
    const/4 v0, 0x0

    .line 717
    :goto_11
    aput v0, v8, v13

    .line 718
    .line 719
    if-ne v13, v11, :cond_19

    .line 720
    .line 721
    aput p0, v8, v13

    .line 722
    .line 723
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 724
    .line 725
    .line 726
    move-result-object v0

    .line 727
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 728
    .line 729
    .line 730
    :cond_19
    if-eqz v30, :cond_1a

    .line 731
    .line 732
    if-ne v13, v11, :cond_1a

    .line 733
    .line 734
    add-int/lit8 v12, v12, -0x1

    .line 735
    .line 736
    if-lez v12, :cond_1a

    .line 737
    .line 738
    invoke-virtual/range {v30 .. v30}, Lij0;->x()I

    .line 739
    .line 740
    .line 741
    move-result v0

    .line 742
    add-int/lit8 v0, v0, -0x1

    .line 743
    .line 744
    move v11, v0

    .line 745
    :cond_1a
    int-to-long v0, v10

    .line 746
    add-long v22, v22, v0

    .line 747
    .line 748
    add-int/lit8 v9, v9, -0x1

    .line 749
    .line 750
    if-nez v9, :cond_1b

    .line 751
    .line 752
    if-lez v32, :cond_1b

    .line 753
    .line 754
    invoke-virtual/range {v29 .. v29}, Lij0;->x()I

    .line 755
    .line 756
    .line 757
    move-result v0

    .line 758
    invoke-virtual/range {v29 .. v29}, Lij0;->l()I

    .line 759
    .line 760
    .line 761
    move-result v1

    .line 762
    add-int/lit8 v32, v32, -0x1

    .line 763
    .line 764
    move v9, v0

    .line 765
    move v10, v1

    .line 766
    :cond_1b
    add-long v0, v35, v3

    .line 767
    .line 768
    add-int/lit8 v31, v31, -0x1

    .line 769
    .line 770
    add-int/lit8 v13, v13, 0x1

    .line 771
    .line 772
    move/from16 v4, v27

    .line 773
    .line 774
    move-object/from16 v3, v38

    .line 775
    .line 776
    move-wide/from16 v46, v0

    .line 777
    .line 778
    move-object/from16 v1, v28

    .line 779
    .line 780
    move-wide/from16 v27, v46

    .line 781
    .line 782
    move-object/from16 v0, v39

    .line 783
    .line 784
    goto/16 :goto_d

    .line 785
    .line 786
    :cond_1c
    move-object/from16 v39, v0

    .line 787
    .line 788
    move-object/from16 v28, v1

    .line 789
    .line 790
    move-object/from16 v38, v3

    .line 791
    .line 792
    move/from16 v27, v4

    .line 793
    .line 794
    move v3, v2

    .line 795
    move-object v2, v5

    .line 796
    move-object v0, v8

    .line 797
    move-object/from16 v14, v38

    .line 798
    .line 799
    goto/16 :goto_f

    .line 800
    .line 801
    :goto_12
    int-to-long v10, v3

    .line 802
    add-long v10, v22, v10

    .line 803
    .line 804
    if-eqz p1, :cond_1e

    .line 805
    .line 806
    :goto_13
    if-lez v34, :cond_1e

    .line 807
    .line 808
    invoke-virtual/range {p1 .. p1}, Lij0;->x()I

    .line 809
    .line 810
    .line 811
    move-result v3

    .line 812
    if-eqz v3, :cond_1d

    .line 813
    .line 814
    const/4 v3, 0x0

    .line 815
    goto :goto_14

    .line 816
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lij0;->l()I

    .line 817
    .line 818
    .line 819
    add-int/lit8 v34, v34, -0x1

    .line 820
    .line 821
    goto :goto_13

    .line 822
    :cond_1e
    move/from16 v3, p0

    .line 823
    .line 824
    :goto_14
    if-nez v12, :cond_20

    .line 825
    .line 826
    if-nez v9, :cond_20

    .line 827
    .line 828
    if-nez v1, :cond_20

    .line 829
    .line 830
    if-nez v32, :cond_20

    .line 831
    .line 832
    if-nez v33, :cond_20

    .line 833
    .line 834
    if-nez v3, :cond_1f

    .line 835
    .line 836
    goto :goto_15

    .line 837
    :cond_1f
    move-object/from16 v8, v28

    .line 838
    .line 839
    goto :goto_17

    .line 840
    :cond_20
    :goto_15
    new-instance v5, Ljava/lang/StringBuilder;

    .line 841
    .line 842
    const-string v8, "Inconsistent stbl box for track "

    .line 843
    .line 844
    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 845
    .line 846
    .line 847
    move-object/from16 v8, v28

    .line 848
    .line 849
    iget v13, v8, Lvy0;->a:I

    .line 850
    .line 851
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 852
    .line 853
    .line 854
    const-string v13, ": remainingSynchronizationSamples "

    .line 855
    .line 856
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    .line 858
    .line 859
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 860
    .line 861
    .line 862
    const-string v12, ", remainingSamplesAtTimestampDelta "

    .line 863
    .line 864
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 865
    .line 866
    .line 867
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 868
    .line 869
    .line 870
    const-string v9, ", remainingSamplesInChunk "

    .line 871
    .line 872
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 873
    .line 874
    .line 875
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 876
    .line 877
    .line 878
    const-string v1, ", remainingTimestampDeltaChanges "

    .line 879
    .line 880
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    .line 882
    .line 883
    move/from16 v1, v32

    .line 884
    .line 885
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 886
    .line 887
    .line 888
    const-string v1, ", remainingSamplesAtTimestampOffset "

    .line 889
    .line 890
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 891
    .line 892
    .line 893
    move/from16 v1, v33

    .line 894
    .line 895
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 896
    .line 897
    .line 898
    if-nez v3, :cond_21

    .line 899
    .line 900
    const-string v1, ", ctts invalid"

    .line 901
    .line 902
    goto :goto_16

    .line 903
    :cond_21
    const-string v1, ""

    .line 904
    .line 905
    :goto_16
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 906
    .line 907
    .line 908
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 909
    .line 910
    .line 911
    move-result-object v1

    .line 912
    invoke-static {v6, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 913
    .line 914
    .line 915
    :goto_17
    move-object/from16 v32, v0

    .line 916
    .line 917
    move/from16 v35, v4

    .line 918
    .line 919
    move/from16 v21, v15

    .line 920
    .line 921
    move-wide/from16 v3, v25

    .line 922
    .line 923
    move-object/from16 v29, v39

    .line 924
    .line 925
    move-wide v9, v10

    .line 926
    move-object/from16 v30, v14

    .line 927
    .line 928
    :goto_18
    iget-wide v0, v8, Lvy0;->f:J

    .line 929
    .line 930
    cmp-long v5, v0, v16

    .line 931
    .line 932
    const-wide/32 v22, 0x7fffffff

    .line 933
    .line 934
    .line 935
    if-lez v5, :cond_22

    .line 936
    .line 937
    const-wide/16 v5, 0x8

    .line 938
    .line 939
    mul-long v36, v3, v5

    .line 940
    .line 941
    const-wide/32 v38, 0xf4240

    .line 942
    .line 943
    .line 944
    sget-object v42, Ljava/math/RoundingMode;->HALF_DOWN:Ljava/math/RoundingMode;

    .line 945
    .line 946
    move-wide/from16 v40, v0

    .line 947
    .line 948
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 949
    .line 950
    .line 951
    move-result-wide v0

    .line 952
    cmp-long v3, v0, v16

    .line 953
    .line 954
    if-lez v3, :cond_22

    .line 955
    .line 956
    cmp-long v3, v0, v22

    .line 957
    .line 958
    if-gez v3, :cond_22

    .line 959
    .line 960
    invoke-virtual/range {v24 .. v24}, Llw;->a()Lkw;

    .line 961
    .line 962
    .line 963
    move-result-object v3

    .line 964
    long-to-int v0, v0

    .line 965
    iput v0, v3, Lkw;->h:I

    .line 966
    .line 967
    new-instance v0, Llw;

    .line 968
    .line 969
    invoke-direct {v0, v3}, Llw;-><init>(Lkw;)V

    .line 970
    .line 971
    .line 972
    invoke-virtual {v8}, Lvy0;->a()Luy0;

    .line 973
    .line 974
    .line 975
    move-result-object v1

    .line 976
    iput-object v0, v1, Luy0;->g:Llw;

    .line 977
    .line 978
    new-instance v0, Lvy0;

    .line 979
    .line 980
    invoke-direct {v0, v1}, Lvy0;-><init>(Luy0;)V

    .line 981
    .line 982
    .line 983
    move-object v1, v0

    .line 984
    goto :goto_19

    .line 985
    :cond_22
    move-object v1, v8

    .line 986
    :goto_19
    iget v0, v1, Lvy0;->b:I

    .line 987
    .line 988
    iget-wide v13, v1, Lvy0;->c:J

    .line 989
    .line 990
    iget-object v3, v1, Lvy0;->g:Llw;

    .line 991
    .line 992
    iget-object v4, v1, Lvy0;->j:Lw40;

    .line 993
    .line 994
    iget-object v5, v1, Lvy0;->i:Lw40;

    .line 995
    .line 996
    sget-object v42, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 997
    .line 998
    const-wide/32 v11, 0xf4240

    .line 999
    .line 1000
    .line 1001
    move-object/from16 v15, v42

    .line 1002
    .line 1003
    invoke-static/range {v9 .. v15}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1004
    .line 1005
    .line 1006
    move-result-wide v33

    .line 1007
    invoke-static {v7}, Ld22;->f(Ljava/util/AbstractCollection;)[I

    .line 1008
    .line 1009
    .line 1010
    if-nez v5, :cond_23

    .line 1011
    .line 1012
    invoke-static {v2, v13, v14}, Lb11;->O([JJ)V

    .line 1013
    .line 1014
    .line 1015
    new-instance v27, Lcz0;

    .line 1016
    .line 1017
    move-object/from16 v28, v1

    .line 1018
    .line 1019
    move-object/from16 v31, v2

    .line 1020
    .line 1021
    invoke-direct/range {v27 .. v35}, Lcz0;-><init>(Lvy0;[J[I[J[IJI)V

    .line 1022
    .line 1023
    .line 1024
    return-object v27

    .line 1025
    :cond_23
    move-object v8, v1

    .line 1026
    move-object v15, v2

    .line 1027
    iget v1, v5, Lw40;->j:I

    .line 1028
    .line 1029
    move/from16 v2, p0

    .line 1030
    .line 1031
    if-ne v1, v2, :cond_28

    .line 1032
    .line 1033
    if-ne v0, v2, :cond_28

    .line 1034
    .line 1035
    array-length v6, v15

    .line 1036
    const/4 v11, 0x2

    .line 1037
    if-lt v6, v11, :cond_28

    .line 1038
    .line 1039
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1040
    .line 1041
    .line 1042
    const/4 v6, 0x0

    .line 1043
    invoke-virtual {v4, v6}, Lw40;->a(I)J

    .line 1044
    .line 1045
    .line 1046
    move-result-wide v11

    .line 1047
    invoke-virtual {v5, v6}, Lw40;->a(I)J

    .line 1048
    .line 1049
    .line 1050
    move-result-wide v36

    .line 1051
    move/from16 p0, v2

    .line 1052
    .line 1053
    move-object/from16 v20, v3

    .line 1054
    .line 1055
    iget-wide v2, v8, Lvy0;->c:J

    .line 1056
    .line 1057
    move-object/from16 p1, v7

    .line 1058
    .line 1059
    iget-wide v6, v8, Lvy0;->d:J

    .line 1060
    .line 1061
    move-wide/from16 v38, v2

    .line 1062
    .line 1063
    move-wide/from16 v40, v6

    .line 1064
    .line 1065
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1066
    .line 1067
    .line 1068
    move-result-wide v2

    .line 1069
    add-long/2addr v2, v11

    .line 1070
    array-length v6, v15

    .line 1071
    add-int/lit8 v6, v6, -0x1

    .line 1072
    .line 1073
    const/4 v7, 0x4

    .line 1074
    move-wide/from16 v24, v2

    .line 1075
    .line 1076
    const/4 v2, 0x0

    .line 1077
    invoke-static {v7, v2, v6}, Lb11;->h(III)I

    .line 1078
    .line 1079
    .line 1080
    move-result v3

    .line 1081
    move/from16 v19, v7

    .line 1082
    .line 1083
    array-length v7, v15

    .line 1084
    add-int/lit8 v7, v7, -0x4

    .line 1085
    .line 1086
    invoke-static {v7, v2, v6}, Lb11;->h(III)I

    .line 1087
    .line 1088
    .line 1089
    move-result v6

    .line 1090
    aget-wide v26, v15, v2

    .line 1091
    .line 1092
    cmp-long v2, v26, v11

    .line 1093
    .line 1094
    if-gtz v2, :cond_24

    .line 1095
    .line 1096
    aget-wide v2, v15, v3

    .line 1097
    .line 1098
    cmp-long v2, v11, v2

    .line 1099
    .line 1100
    if-gez v2, :cond_24

    .line 1101
    .line 1102
    aget-wide v2, v15, v6

    .line 1103
    .line 1104
    cmp-long v2, v2, v24

    .line 1105
    .line 1106
    if-gez v2, :cond_24

    .line 1107
    .line 1108
    const-wide/16 v2, 0x2

    .line 1109
    .line 1110
    add-long/2addr v2, v9

    .line 1111
    cmp-long v2, v24, v2

    .line 1112
    .line 1113
    if-gtz v2, :cond_24

    .line 1114
    .line 1115
    const/4 v2, 0x1

    .line 1116
    goto :goto_1a

    .line 1117
    :cond_24
    const/4 v2, 0x0

    .line 1118
    :goto_1a
    if-eqz v2, :cond_27

    .line 1119
    .line 1120
    sub-long v2, v9, v24

    .line 1121
    .line 1122
    move-wide/from16 v6, v16

    .line 1123
    .line 1124
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 1125
    .line 1126
    .line 1127
    move-result-wide v2

    .line 1128
    const/16 v19, 0x0

    .line 1129
    .line 1130
    aget-wide v16, v15, v19

    .line 1131
    .line 1132
    sub-long v36, v11, v16

    .line 1133
    .line 1134
    move-object/from16 v11, v20

    .line 1135
    .line 1136
    iget v12, v11, Llw;->K:I

    .line 1137
    .line 1138
    move-wide/from16 v16, v6

    .line 1139
    .line 1140
    int-to-long v6, v12

    .line 1141
    move-wide/from16 v24, v2

    .line 1142
    .line 1143
    iget-wide v2, v8, Lvy0;->c:J

    .line 1144
    .line 1145
    move-wide/from16 v40, v2

    .line 1146
    .line 1147
    move-wide/from16 v38, v6

    .line 1148
    .line 1149
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1150
    .line 1151
    .line 1152
    move-result-wide v2

    .line 1153
    iget v6, v11, Llw;->K:I

    .line 1154
    .line 1155
    int-to-long v6, v6

    .line 1156
    move-wide/from16 v38, v6

    .line 1157
    .line 1158
    iget-wide v6, v8, Lvy0;->c:J

    .line 1159
    .line 1160
    move-wide/from16 v40, v6

    .line 1161
    .line 1162
    move-wide/from16 v36, v24

    .line 1163
    .line 1164
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1165
    .line 1166
    .line 1167
    move-result-wide v6

    .line 1168
    cmp-long v12, v2, v16

    .line 1169
    .line 1170
    if-nez v12, :cond_26

    .line 1171
    .line 1172
    cmp-long v12, v6, v16

    .line 1173
    .line 1174
    if-eqz v12, :cond_25

    .line 1175
    .line 1176
    goto :goto_1c

    .line 1177
    :cond_25
    :goto_1b
    const/4 v2, 0x1

    .line 1178
    goto :goto_1d

    .line 1179
    :cond_26
    :goto_1c
    cmp-long v12, v2, v22

    .line 1180
    .line 1181
    if-gtz v12, :cond_25

    .line 1182
    .line 1183
    cmp-long v12, v6, v22

    .line 1184
    .line 1185
    if-gtz v12, :cond_25

    .line 1186
    .line 1187
    long-to-int v0, v2

    .line 1188
    move-object/from16 v2, p2

    .line 1189
    .line 1190
    iput v0, v2, Lex;->a:I

    .line 1191
    .line 1192
    long-to-int v0, v6

    .line 1193
    iput v0, v2, Lex;->b:I

    .line 1194
    .line 1195
    invoke-static {v15, v13, v14}, Lb11;->O([JJ)V

    .line 1196
    .line 1197
    .line 1198
    const/4 v2, 0x0

    .line 1199
    invoke-virtual {v5, v2}, Lw40;->a(I)J

    .line 1200
    .line 1201
    .line 1202
    move-result-wide v36

    .line 1203
    const-wide/32 v38, 0xf4240

    .line 1204
    .line 1205
    .line 1206
    iget-wide v0, v8, Lvy0;->d:J

    .line 1207
    .line 1208
    move-wide/from16 v40, v0

    .line 1209
    .line 1210
    invoke-static/range {v36 .. v42}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1211
    .line 1212
    .line 1213
    move-result-wide v33

    .line 1214
    new-instance v27, Lcz0;

    .line 1215
    .line 1216
    move-object/from16 v28, v8

    .line 1217
    .line 1218
    move-object/from16 v31, v15

    .line 1219
    .line 1220
    invoke-direct/range {v27 .. v35}, Lcz0;-><init>(Lvy0;[J[I[J[IJI)V

    .line 1221
    .line 1222
    .line 1223
    return-object v27

    .line 1224
    :cond_27
    move-object/from16 v11, v20

    .line 1225
    .line 1226
    goto :goto_1b

    .line 1227
    :cond_28
    move-object v11, v3

    .line 1228
    move-object/from16 p1, v7

    .line 1229
    .line 1230
    :goto_1d
    if-ne v1, v2, :cond_2a

    .line 1231
    .line 1232
    const/4 v2, 0x0

    .line 1233
    invoke-virtual {v5, v2}, Lw40;->a(I)J

    .line 1234
    .line 1235
    .line 1236
    move-result-wide v6

    .line 1237
    const-wide/16 v16, 0x0

    .line 1238
    .line 1239
    cmp-long v3, v6, v16

    .line 1240
    .line 1241
    if-nez v3, :cond_2a

    .line 1242
    .line 1243
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1244
    .line 1245
    .line 1246
    invoke-virtual {v4, v2}, Lw40;->a(I)J

    .line 1247
    .line 1248
    .line 1249
    move-result-wide v0

    .line 1250
    const/4 v11, 0x0

    .line 1251
    :goto_1e
    array-length v2, v15

    .line 1252
    if-ge v11, v2, :cond_29

    .line 1253
    .line 1254
    aget-wide v2, v15, v11

    .line 1255
    .line 1256
    sub-long v16, v2, v0

    .line 1257
    .line 1258
    iget-wide v2, v8, Lvy0;->c:J

    .line 1259
    .line 1260
    sget-object v22, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1261
    .line 1262
    const-wide/32 v18, 0xf4240

    .line 1263
    .line 1264
    .line 1265
    move-wide/from16 v20, v2

    .line 1266
    .line 1267
    invoke-static/range {v16 .. v22}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1268
    .line 1269
    .line 1270
    move-result-wide v2

    .line 1271
    aput-wide v2, v15, v11

    .line 1272
    .line 1273
    add-int/lit8 v11, v11, 0x1

    .line 1274
    .line 1275
    goto :goto_1e

    .line 1276
    :cond_29
    sub-long v16, v9, v0

    .line 1277
    .line 1278
    iget-wide v0, v8, Lvy0;->c:J

    .line 1279
    .line 1280
    sget-object v22, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1281
    .line 1282
    const-wide/32 v18, 0xf4240

    .line 1283
    .line 1284
    .line 1285
    move-wide/from16 v20, v0

    .line 1286
    .line 1287
    invoke-static/range {v16 .. v22}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1288
    .line 1289
    .line 1290
    move-result-wide v33

    .line 1291
    new-instance v27, Lcz0;

    .line 1292
    .line 1293
    move-object/from16 v28, v8

    .line 1294
    .line 1295
    move-object/from16 v31, v15

    .line 1296
    .line 1297
    invoke-direct/range {v27 .. v35}, Lcz0;-><init>(Lvy0;[J[I[J[IJI)V

    .line 1298
    .line 1299
    .line 1300
    return-object v27

    .line 1301
    :cond_2a
    move-object/from16 v12, v29

    .line 1302
    .line 1303
    move-object/from16 v14, v30

    .line 1304
    .line 1305
    move-object/from16 v2, v32

    .line 1306
    .line 1307
    move/from16 v13, v35

    .line 1308
    .line 1309
    const/4 v3, 0x1

    .line 1310
    if-ne v0, v3, :cond_2b

    .line 1311
    .line 1312
    const/4 v0, 0x1

    .line 1313
    goto :goto_1f

    .line 1314
    :cond_2b
    const/4 v0, 0x0

    .line 1315
    :goto_1f
    new-array v3, v1, [I

    .line 1316
    .line 1317
    new-array v6, v1, [I

    .line 1318
    .line 1319
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1320
    .line 1321
    .line 1322
    move-object/from16 v20, v3

    .line 1323
    .line 1324
    const/4 v3, 0x0

    .line 1325
    const/4 v7, 0x0

    .line 1326
    const/4 v9, 0x0

    .line 1327
    const/4 v10, 0x0

    .line 1328
    :goto_20
    if-ge v7, v1, :cond_34

    .line 1329
    .line 1330
    move/from16 v22, v1

    .line 1331
    .line 1332
    move-object/from16 v32, v2

    .line 1333
    .line 1334
    invoke-virtual {v4, v7}, Lw40;->a(I)J

    .line 1335
    .line 1336
    .line 1337
    move-result-wide v1

    .line 1338
    const-wide/16 v23, -0x1

    .line 1339
    .line 1340
    cmp-long v23, v1, v23

    .line 1341
    .line 1342
    if-eqz v23, :cond_33

    .line 1343
    .line 1344
    invoke-virtual {v5, v7}, Lw40;->a(I)J

    .line 1345
    .line 1346
    .line 1347
    move-result-wide v24

    .line 1348
    move-object/from16 v23, v6

    .line 1349
    .line 1350
    move/from16 v31, v7

    .line 1351
    .line 1352
    iget-wide v6, v8, Lvy0;->c:J

    .line 1353
    .line 1354
    move-wide/from16 v26, v6

    .line 1355
    .line 1356
    iget-wide v6, v8, Lvy0;->d:J

    .line 1357
    .line 1358
    sget-object v30, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1359
    .line 1360
    move-wide/from16 v28, v6

    .line 1361
    .line 1362
    invoke-static/range {v24 .. v30}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1363
    .line 1364
    .line 1365
    move-result-wide v6

    .line 1366
    add-long/2addr v6, v1

    .line 1367
    move/from16 p2, v9

    .line 1368
    .line 1369
    const/4 v9, 0x1

    .line 1370
    invoke-static {v15, v1, v2, v9}, Lb11;->e([JJZ)I

    .line 1371
    .line 1372
    .line 1373
    move-result v1

    .line 1374
    aput v1, v20, v31

    .line 1375
    .line 1376
    invoke-static {v15, v6, v7, v0}, Lb11;->b([JJZ)I

    .line 1377
    .line 1378
    .line 1379
    move-result v1

    .line 1380
    add-int/lit8 v2, v1, -0x1

    .line 1381
    .line 1382
    move/from16 v24, v0

    .line 1383
    .line 1384
    const/4 v9, 0x0

    .line 1385
    :goto_21
    array-length v0, v15

    .line 1386
    if-ge v1, v0, :cond_2e

    .line 1387
    .line 1388
    aget-wide v25, v15, v1

    .line 1389
    .line 1390
    cmp-long v0, v25, v6

    .line 1391
    .line 1392
    if-gez v0, :cond_2c

    .line 1393
    .line 1394
    move v2, v1

    .line 1395
    goto :goto_22

    .line 1396
    :cond_2c
    add-int/lit8 v9, v9, 0x1

    .line 1397
    .line 1398
    iget v0, v11, Llw;->q:I

    .line 1399
    .line 1400
    if-le v9, v0, :cond_2d

    .line 1401
    .line 1402
    goto :goto_23

    .line 1403
    :cond_2d
    :goto_22
    add-int/lit8 v1, v1, 0x1

    .line 1404
    .line 1405
    goto :goto_21

    .line 1406
    :cond_2e
    :goto_23
    add-int/lit8 v2, v2, 0x1

    .line 1407
    .line 1408
    aput v2, v23, v31

    .line 1409
    .line 1410
    aget v0, v20, v31

    .line 1411
    .line 1412
    :goto_24
    aget v1, v20, v31

    .line 1413
    .line 1414
    if-lez v1, :cond_2f

    .line 1415
    .line 1416
    aget v2, v32, v1

    .line 1417
    .line 1418
    const/4 v9, 0x1

    .line 1419
    and-int/2addr v2, v9

    .line 1420
    if-nez v2, :cond_30

    .line 1421
    .line 1422
    add-int/lit8 v1, v1, -0x1

    .line 1423
    .line 1424
    aput v1, v20, v31

    .line 1425
    .line 1426
    goto :goto_24

    .line 1427
    :cond_2f
    const/4 v9, 0x1

    .line 1428
    :cond_30
    const/16 v19, 0x0

    .line 1429
    .line 1430
    if-nez v1, :cond_31

    .line 1431
    .line 1432
    aget v1, v32, v19

    .line 1433
    .line 1434
    and-int/2addr v1, v9

    .line 1435
    if-nez v1, :cond_31

    .line 1436
    .line 1437
    aput v0, v20, v31

    .line 1438
    .line 1439
    :goto_25
    aget v0, v20, v31

    .line 1440
    .line 1441
    aget v1, v23, v31

    .line 1442
    .line 1443
    if-ge v0, v1, :cond_31

    .line 1444
    .line 1445
    aget v1, v32, v0

    .line 1446
    .line 1447
    and-int/2addr v1, v9

    .line 1448
    if-nez v1, :cond_31

    .line 1449
    .line 1450
    add-int/lit8 v0, v0, 0x1

    .line 1451
    .line 1452
    aput v0, v20, v31

    .line 1453
    .line 1454
    const/4 v9, 0x1

    .line 1455
    goto :goto_25

    .line 1456
    :cond_31
    aget v0, v23, v31

    .line 1457
    .line 1458
    aget v1, v20, v31

    .line 1459
    .line 1460
    sub-int v2, v0, v1

    .line 1461
    .line 1462
    add-int/2addr v2, v10

    .line 1463
    if-eq v3, v1, :cond_32

    .line 1464
    .line 1465
    const/4 v1, 0x1

    .line 1466
    goto :goto_26

    .line 1467
    :cond_32
    move/from16 v1, v19

    .line 1468
    .line 1469
    :goto_26
    or-int v1, p2, v1

    .line 1470
    .line 1471
    move v3, v0

    .line 1472
    move v9, v1

    .line 1473
    move v10, v2

    .line 1474
    goto :goto_27

    .line 1475
    :cond_33
    move/from16 v24, v0

    .line 1476
    .line 1477
    move-object/from16 v23, v6

    .line 1478
    .line 1479
    move/from16 v31, v7

    .line 1480
    .line 1481
    move/from16 p2, v9

    .line 1482
    .line 1483
    const/16 v19, 0x0

    .line 1484
    .line 1485
    :goto_27
    add-int/lit8 v7, v31, 0x1

    .line 1486
    .line 1487
    move/from16 v1, v22

    .line 1488
    .line 1489
    move-object/from16 v6, v23

    .line 1490
    .line 1491
    move/from16 v0, v24

    .line 1492
    .line 1493
    move-object/from16 v2, v32

    .line 1494
    .line 1495
    goto/16 :goto_20

    .line 1496
    .line 1497
    :cond_34
    move/from16 v22, v1

    .line 1498
    .line 1499
    move-object/from16 v32, v2

    .line 1500
    .line 1501
    move-object/from16 v23, v6

    .line 1502
    .line 1503
    move/from16 p2, v9

    .line 1504
    .line 1505
    const/16 v19, 0x0

    .line 1506
    .line 1507
    if-eq v10, v13, :cond_35

    .line 1508
    .line 1509
    const/4 v0, 0x1

    .line 1510
    goto :goto_28

    .line 1511
    :cond_35
    move/from16 v0, v19

    .line 1512
    .line 1513
    :goto_28
    or-int v0, p2, v0

    .line 1514
    .line 1515
    if-eqz v0, :cond_36

    .line 1516
    .line 1517
    new-array v1, v10, [J

    .line 1518
    .line 1519
    goto :goto_29

    .line 1520
    :cond_36
    move-object v1, v12

    .line 1521
    :goto_29
    if-eqz v0, :cond_37

    .line 1522
    .line 1523
    new-array v2, v10, [I

    .line 1524
    .line 1525
    goto :goto_2a

    .line 1526
    :cond_37
    move-object v2, v14

    .line 1527
    :goto_2a
    if-eqz v0, :cond_38

    .line 1528
    .line 1529
    move/from16 v21, v19

    .line 1530
    .line 1531
    :cond_38
    if-eqz v0, :cond_39

    .line 1532
    .line 1533
    new-array v3, v10, [I

    .line 1534
    .line 1535
    goto :goto_2b

    .line 1536
    :cond_39
    move-object/from16 v3, v32

    .line 1537
    .line 1538
    :goto_2b
    if-eqz v0, :cond_3a

    .line 1539
    .line 1540
    new-instance v7, Ljava/util/ArrayList;

    .line 1541
    .line 1542
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1543
    .line 1544
    .line 1545
    goto :goto_2c

    .line 1546
    :cond_3a
    move-object/from16 v7, p1

    .line 1547
    .line 1548
    :goto_2c
    new-array v6, v10, [J

    .line 1549
    .line 1550
    move/from16 v9, v19

    .line 1551
    .line 1552
    move v10, v9

    .line 1553
    move/from16 v13, v22

    .line 1554
    .line 1555
    const-wide/16 v24, 0x0

    .line 1556
    .line 1557
    :goto_2d
    if-ge v9, v13, :cond_40

    .line 1558
    .line 1559
    invoke-virtual {v4, v9}, Lw40;->a(I)J

    .line 1560
    .line 1561
    .line 1562
    move-result-wide v33

    .line 1563
    move/from16 p1, v0

    .line 1564
    .line 1565
    aget v0, v20, v9

    .line 1566
    .line 1567
    move-object/from16 v22, v4

    .line 1568
    .line 1569
    aget v4, v23, v9

    .line 1570
    .line 1571
    if-eqz p1, :cond_3b

    .line 1572
    .line 1573
    move-object/from16 v37, v6

    .line 1574
    .line 1575
    sub-int v6, v4, v0

    .line 1576
    .line 1577
    invoke-static {v12, v0, v1, v10, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1578
    .line 1579
    .line 1580
    invoke-static {v14, v0, v2, v10, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1581
    .line 1582
    .line 1583
    move-object/from16 v36, v2

    .line 1584
    .line 1585
    move-object/from16 v2, v32

    .line 1586
    .line 1587
    invoke-static {v2, v0, v3, v10, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1588
    .line 1589
    .line 1590
    goto :goto_2e

    .line 1591
    :cond_3b
    move-object/from16 v36, v2

    .line 1592
    .line 1593
    move-object/from16 v37, v6

    .line 1594
    .line 1595
    move-object/from16 v2, v32

    .line 1596
    .line 1597
    :goto_2e
    move/from16 v6, v21

    .line 1598
    .line 1599
    :goto_2f
    if-ge v0, v4, :cond_3f

    .line 1600
    .line 1601
    move-object/from16 v32, v2

    .line 1602
    .line 1603
    move-object/from16 v38, v3

    .line 1604
    .line 1605
    iget-wide v2, v8, Lvy0;->d:J

    .line 1606
    .line 1607
    sget-object v45, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1608
    .line 1609
    const-wide/32 v26, 0xf4240

    .line 1610
    .line 1611
    .line 1612
    move-wide/from16 v28, v2

    .line 1613
    .line 1614
    move-object/from16 v30, v45

    .line 1615
    .line 1616
    invoke-static/range {v24 .. v30}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1617
    .line 1618
    .line 1619
    move-result-wide v2

    .line 1620
    aget-wide v26, v15, v0

    .line 1621
    .line 1622
    sub-long v39, v26, v33

    .line 1623
    .line 1624
    const-wide/32 v41, 0xf4240

    .line 1625
    .line 1626
    .line 1627
    move-wide/from16 v26, v2

    .line 1628
    .line 1629
    iget-wide v2, v8, Lvy0;->c:J

    .line 1630
    .line 1631
    move-wide/from16 v43, v2

    .line 1632
    .line 1633
    invoke-static/range {v39 .. v45}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1634
    .line 1635
    .line 1636
    move-result-wide v2

    .line 1637
    const-wide/16 v16, 0x0

    .line 1638
    .line 1639
    cmp-long v21, v2, v16

    .line 1640
    .line 1641
    if-gez v21, :cond_3c

    .line 1642
    .line 1643
    const/16 v19, 0x1

    .line 1644
    .line 1645
    :cond_3c
    add-long v2, v26, v2

    .line 1646
    .line 1647
    aput-wide v2, v37, v10

    .line 1648
    .line 1649
    if-eqz p1, :cond_3d

    .line 1650
    .line 1651
    aget v2, v36, v10

    .line 1652
    .line 1653
    if-le v2, v6, :cond_3d

    .line 1654
    .line 1655
    aget v6, v14, v0

    .line 1656
    .line 1657
    :cond_3d
    if-eqz p1, :cond_3e

    .line 1658
    .line 1659
    if-nez v18, :cond_3e

    .line 1660
    .line 1661
    aget v2, v38, v10

    .line 1662
    .line 1663
    const/4 v3, 0x1

    .line 1664
    and-int/2addr v2, v3

    .line 1665
    if-eqz v2, :cond_3e

    .line 1666
    .line 1667
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1668
    .line 1669
    .line 1670
    move-result-object v2

    .line 1671
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1672
    .line 1673
    .line 1674
    :cond_3e
    add-int/lit8 v10, v10, 0x1

    .line 1675
    .line 1676
    add-int/lit8 v0, v0, 0x1

    .line 1677
    .line 1678
    move-object/from16 v2, v32

    .line 1679
    .line 1680
    move-object/from16 v3, v38

    .line 1681
    .line 1682
    goto :goto_2f

    .line 1683
    :cond_3f
    move-object/from16 v32, v2

    .line 1684
    .line 1685
    move-object/from16 v38, v3

    .line 1686
    .line 1687
    const-wide/16 v16, 0x0

    .line 1688
    .line 1689
    invoke-virtual {v5, v9}, Lw40;->a(I)J

    .line 1690
    .line 1691
    .line 1692
    move-result-wide v2

    .line 1693
    add-long v24, v2, v24

    .line 1694
    .line 1695
    add-int/lit8 v9, v9, 0x1

    .line 1696
    .line 1697
    move/from16 v0, p1

    .line 1698
    .line 1699
    move/from16 v21, v6

    .line 1700
    .line 1701
    move-object/from16 v4, v22

    .line 1702
    .line 1703
    move-object/from16 v2, v36

    .line 1704
    .line 1705
    move-object/from16 v6, v37

    .line 1706
    .line 1707
    move-object/from16 v3, v38

    .line 1708
    .line 1709
    goto/16 :goto_2d

    .line 1710
    .line 1711
    :cond_40
    move-object/from16 v36, v2

    .line 1712
    .line 1713
    move-object/from16 v38, v3

    .line 1714
    .line 1715
    move-object/from16 v37, v6

    .line 1716
    .line 1717
    iget-wide v2, v8, Lvy0;->d:J

    .line 1718
    .line 1719
    sget-object v30, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1720
    .line 1721
    const-wide/32 v26, 0xf4240

    .line 1722
    .line 1723
    .line 1724
    move-wide/from16 v28, v2

    .line 1725
    .line 1726
    invoke-static/range {v24 .. v30}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    .line 1727
    .line 1728
    .line 1729
    move-result-wide v39

    .line 1730
    if-eqz v19, :cond_41

    .line 1731
    .line 1732
    invoke-virtual {v11}, Llw;->a()Lkw;

    .line 1733
    .line 1734
    .line 1735
    move-result-object v0

    .line 1736
    const/4 v2, 0x1

    .line 1737
    iput-boolean v2, v0, Lkw;->t:Z

    .line 1738
    .line 1739
    new-instance v2, Llw;

    .line 1740
    .line 1741
    invoke-direct {v2, v0}, Llw;-><init>(Lkw;)V

    .line 1742
    .line 1743
    .line 1744
    invoke-virtual {v8}, Lvy0;->a()Luy0;

    .line 1745
    .line 1746
    .line 1747
    move-result-object v0

    .line 1748
    iput-object v2, v0, Luy0;->g:Llw;

    .line 1749
    .line 1750
    new-instance v2, Lvy0;

    .line 1751
    .line 1752
    invoke-direct {v2, v0}, Lvy0;-><init>(Luy0;)V

    .line 1753
    .line 1754
    .line 1755
    move-object/from16 v34, v2

    .line 1756
    .line 1757
    goto :goto_30

    .line 1758
    :cond_41
    move-object/from16 v34, v8

    .line 1759
    .line 1760
    :goto_30
    new-instance v33, Lcz0;

    .line 1761
    .line 1762
    invoke-static {v7}, Ld22;->f(Ljava/util/AbstractCollection;)[I

    .line 1763
    .line 1764
    .line 1765
    array-length v0, v1

    .line 1766
    move/from16 v41, v0

    .line 1767
    .line 1768
    move-object/from16 v35, v1

    .line 1769
    .line 1770
    invoke-direct/range {v33 .. v41}, Lcz0;-><init>(Lvy0;[J[I[J[IJI)V

    .line 1771
    .line 1772
    .line 1773
    return-object v33

    .line 1774
    :cond_42
    const-string v0, "Track has no sample table size information"

    .line 1775
    .line 1776
    const/4 v1, 0x0

    .line 1777
    invoke-static {v0, v1}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 1778
    .line 1779
    .line 1780
    move-result-object v0

    .line 1781
    throw v0
.end method

.method public static h(Ldg0;Lex;JLgq;ZLsm;)Ljava/util/ArrayList;
    .locals 49

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Ldg0;->m:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 2
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_51

    .line 3
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldg0;

    .line 4
    iget v6, v5, Lwd;->j:I

    const v7, 0x7472616b

    if-eq v6, v7, :cond_0

    move-object/from16 v30, v1

    move/from16 v46, v4

    const/16 v19, 0x0

    move-object/from16 v1, p1

    move-object v4, v2

    goto/16 :goto_3c

    :cond_0
    const v6, 0x6d766864

    .line 5
    invoke-virtual {v0, v6}, Ldg0;->f(I)Leg0;

    move-result-object v6

    .line 6
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x6d646961

    .line 7
    invoke-virtual {v5, v7}, Ldg0;->d(I)Ldg0;

    move-result-object v8

    .line 8
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v9, 0x68646c72    # 4.3148E24f

    .line 9
    invoke-virtual {v8, v9}, Ldg0;->f(I)Leg0;

    move-result-object v9

    .line 10
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v9, v9, Leg0;->k:Lij0;

    const/16 v10, 0x10

    .line 12
    invoke-virtual {v9, v10}, Lij0;->F(I)V

    .line 13
    invoke-virtual {v9}, Lij0;->l()I

    move-result v9

    const v11, 0x736f756e

    const v15, 0x74657874

    const/4 v7, -0x1

    if-ne v9, v11, :cond_1

    const/4 v9, 0x1

    goto :goto_2

    :cond_1
    const v11, 0x76696465

    if-ne v9, v11, :cond_2

    const/4 v9, 0x2

    goto :goto_2

    :cond_2
    if-eq v9, v15, :cond_5

    const v11, 0x7362746c

    if-eq v9, v11, :cond_5

    const v11, 0x73756274

    if-eq v9, v11, :cond_5

    const v11, 0x636c6370

    if-eq v9, v11, :cond_5

    const v11, 0x73756270

    if-ne v9, v11, :cond_3

    goto :goto_1

    :cond_3
    const v11, 0x6d657461

    if-ne v9, v11, :cond_4

    const/4 v9, 0x5

    goto :goto_2

    :cond_4
    move v9, v7

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v9, 0x3

    :goto_2
    const/16 v16, 0x0

    const/16 v17, 0x1

    if-ne v9, v7, :cond_6

    move-object/from16 v30, v1

    move-object/from16 v25, v2

    move/from16 v46, v4

    move-object/from16 v18, v5

    :goto_3
    move-object/from16 v11, v16

    const/16 v19, 0x0

    goto/16 :goto_3b

    :cond_6
    const v15, 0x746b6864

    .line 14
    invoke-virtual {v5, v15}, Ldg0;->f(I)Leg0;

    move-result-object v15

    .line 15
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    iget-object v15, v15, Leg0;->k:Lij0;

    const/16 v19, 0x0

    const/16 v3, 0x8

    .line 17
    invoke-virtual {v15, v3}, Lij0;->F(I)V

    .line 18
    invoke-virtual {v15}, Lij0;->l()I

    move-result v20

    .line 19
    invoke-static/range {v20 .. v20}, Lsd;->d(I)I

    move-result v20

    if-nez v20, :cond_7

    move v13, v3

    goto :goto_4

    :cond_7
    move v13, v10

    .line 20
    :goto_4
    invoke-virtual {v15, v13}, Lij0;->G(I)V

    .line 21
    invoke-virtual {v15}, Lij0;->l()I

    move-result v23

    const/4 v13, 0x4

    .line 22
    invoke-virtual {v15, v13}, Lij0;->G(I)V

    .line 23
    iget v3, v15, Lij0;->b:I

    if-nez v20, :cond_8

    move v11, v13

    goto :goto_5

    :cond_8
    const/16 v11, 0x8

    :goto_5
    move/from16 v14, v19

    :goto_6
    const-wide/16 v32, 0x0

    const-wide v34, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v14, v11, :cond_c

    .line 24
    iget-object v12, v15, Lij0;->a:[B

    add-int v22, v3, v14

    .line 25
    aget-byte v12, v12, v22

    if-eq v12, v7, :cond_b

    if-nez v20, :cond_9

    .line 26
    invoke-virtual {v15}, Lij0;->v()J

    move-result-wide v11

    goto :goto_7

    :cond_9
    invoke-virtual {v15}, Lij0;->z()J

    move-result-wide v11

    :goto_7
    cmp-long v3, v11, v32

    if-nez v3, :cond_a

    :goto_8
    move-wide/from16 v24, v34

    goto :goto_9

    :cond_a
    move-wide/from16 v24, v11

    goto :goto_9

    :cond_b
    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    .line 27
    :cond_c
    invoke-virtual {v15, v11}, Lij0;->G(I)V

    goto :goto_8

    :goto_9
    const/16 v3, 0xa

    .line 28
    invoke-virtual {v15, v3}, Lij0;->G(I)V

    .line 29
    invoke-virtual {v15}, Lij0;->A()I

    move-result v26

    .line 30
    invoke-virtual {v15, v13}, Lij0;->G(I)V

    .line 31
    invoke-virtual {v15}, Lij0;->l()I

    move-result v3

    .line 32
    invoke-virtual {v15}, Lij0;->l()I

    move-result v11

    .line 33
    invoke-virtual {v15, v13}, Lij0;->G(I)V

    .line 34
    invoke-virtual {v15}, Lij0;->l()I

    move-result v12

    .line 35
    invoke-virtual {v15}, Lij0;->l()I

    move-result v14

    const/high16 v13, -0x10000

    const/high16 v7, 0x10000

    if-nez v3, :cond_e

    if-ne v11, v7, :cond_e

    if-eq v12, v13, :cond_d

    if-ne v12, v7, :cond_e

    :cond_d
    if-nez v14, :cond_e

    const/16 v7, 0x5a

    :goto_a
    move/from16 v27, v7

    goto :goto_b

    :cond_e
    if-nez v3, :cond_10

    if-ne v11, v13, :cond_10

    if-eq v12, v7, :cond_f

    if-ne v12, v13, :cond_10

    :cond_f
    if-nez v14, :cond_10

    const/16 v7, 0x10e

    goto :goto_a

    :cond_10
    if-eq v3, v13, :cond_11

    if-ne v3, v7, :cond_12

    :cond_11
    if-nez v11, :cond_12

    if-nez v12, :cond_12

    if-ne v14, v13, :cond_12

    const/16 v7, 0xb4

    goto :goto_a

    :cond_12
    move/from16 v27, v19

    .line 36
    :goto_b
    invoke-virtual {v15, v10}, Lij0;->G(I)V

    .line 37
    invoke-virtual {v15}, Lij0;->q()S

    move-result v29

    const/4 v7, 0x2

    .line 38
    invoke-virtual {v15, v7}, Lij0;->G(I)V

    .line 39
    invoke-virtual {v15}, Lij0;->q()S

    move-result v30

    move v13, v11

    int-to-long v10, v3

    int-to-long v14, v14

    mul-long/2addr v10, v14

    int-to-long v13, v13

    move-object v3, v8

    int-to-long v7, v12

    mul-long/2addr v13, v7

    sub-long/2addr v10, v13

    cmp-long v7, v10, v32

    if-gez v7, :cond_13

    move/from16 v28, v17

    goto :goto_c

    :cond_13
    move/from16 v28, v19

    .line 40
    :goto_c
    new-instance v41, Lrd;

    move-object/from16 v22, v41

    invoke-direct/range {v22 .. v30}, Lrd;-><init>(IJIIZII)V

    move-object/from16 v10, v22

    move/from16 v8, v23

    cmp-long v7, p2, v34

    if-nez v7, :cond_14

    move-wide/from16 v37, v24

    goto :goto_d

    :cond_14
    move-wide/from16 v37, p2

    .line 41
    :goto_d
    iget-object v6, v6, Leg0;->k:Lij0;

    invoke-static {v6}, Lsd;->e(Lij0;)Lgg0;

    move-result-object v6

    iget-wide v6, v6, Lgg0;->c:J

    cmp-long v11, v37, v34

    if-nez v11, :cond_15

    move-wide v11, v6

    move-wide/from16 v13, v34

    :goto_e
    const v6, 0x6d696e66

    goto :goto_f

    .line 42
    :cond_15
    sget-object v11, Lb11;->a:Ljava/lang/String;

    .line 43
    sget-object v43, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v39, 0xf4240

    move-wide/from16 v41, v6

    invoke-static/range {v37 .. v43}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    move-result-wide v6

    move-wide/from16 v11, v41

    move-wide v13, v6

    goto :goto_e

    .line 44
    :goto_f
    invoke-virtual {v3, v6}, Ldg0;->d(I)Ldg0;

    move-result-object v7

    .line 45
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v6, 0x7374626c

    .line 46
    invoke-virtual {v7, v6}, Ldg0;->d(I)Ldg0;

    move-result-object v7

    .line 47
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v6, 0x6d646864

    .line 48
    invoke-virtual {v3, v6}, Ldg0;->f(I)Leg0;

    move-result-object v3

    .line 49
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    iget-object v3, v3, Leg0;->k:Lij0;

    const/16 v6, 0x8

    .line 51
    invoke-virtual {v3, v6}, Lij0;->F(I)V

    .line 52
    invoke-virtual {v3}, Lij0;->l()I

    move-result v6

    .line 53
    invoke-static {v6}, Lsd;->d(I)I

    move-result v6

    if-nez v6, :cond_16

    const/16 v15, 0x8

    goto :goto_10

    :cond_16
    const/16 v15, 0x10

    .line 54
    :goto_10
    invoke-virtual {v3, v15}, Lij0;->G(I)V

    .line 55
    invoke-virtual {v3}, Lij0;->v()J

    move-result-wide v27

    .line 56
    iget v15, v3, Lij0;->b:I

    if-nez v6, :cond_17

    const/4 v0, 0x4

    goto :goto_11

    :cond_17
    const/16 v0, 0x8

    :goto_11
    move-object/from16 v30, v1

    move/from16 v1, v19

    :goto_12
    if-ge v1, v0, :cond_1b

    move/from16 v23, v1

    .line 57
    iget-object v1, v3, Lij0;->a:[B

    add-int v24, v15, v23

    .line 58
    aget-byte v1, v1, v24

    move/from16 v46, v4

    const/4 v4, -0x1

    if-eq v1, v4, :cond_1a

    if-nez v6, :cond_18

    .line 59
    invoke-virtual {v3}, Lij0;->v()J

    move-result-wide v0

    :goto_13
    move-wide/from16 v23, v0

    goto :goto_14

    :cond_18
    invoke-virtual {v3}, Lij0;->z()J

    move-result-wide v0

    goto :goto_13

    :goto_14
    cmp-long v0, v23, v32

    if-nez v0, :cond_19

    :goto_15
    move-object v6, v2

    move-object v0, v3

    move-wide/from16 v1, v27

    :goto_16
    move-wide/from16 v3, v34

    goto :goto_17

    .line 60
    :cond_19
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 61
    sget-object v29, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v25, 0xf4240

    invoke-static/range {v23 .. v29}, Lb11;->P(JJJLjava/math/RoundingMode;)J

    move-result-wide v34

    goto :goto_15

    :cond_1a
    move-object v4, v2

    move-wide/from16 v1, v27

    add-int/lit8 v23, v23, 0x1

    move-object v2, v4

    move/from16 v1, v23

    move/from16 v4, v46

    goto :goto_12

    :cond_1b
    move/from16 v46, v4

    move-object v4, v2

    move-wide/from16 v1, v27

    .line 62
    invoke-virtual {v3, v0}, Lij0;->G(I)V

    move-object v0, v3

    move-object v6, v4

    goto :goto_16

    .line 63
    :goto_17
    invoke-virtual {v0}, Lij0;->A()I

    move-result v0

    shr-int/lit8 v15, v0, 0xa

    and-int/lit8 v15, v15, 0x1f

    add-int/lit8 v15, v15, 0x60

    int-to-char v15, v15

    shr-int/lit8 v23, v0, 0x5

    and-int/lit8 v23, v23, 0x1f

    move/from16 v24, v0

    add-int/lit8 v0, v23, 0x60

    int-to-char v0, v0

    and-int/lit8 v23, v24, 0x1f

    move/from16 v24, v0

    add-int/lit8 v0, v23, 0x60

    int-to-char v0, v0

    move/from16 v23, v0

    move-object/from16 v25, v6

    const/4 v0, 0x3

    .line 64
    new-array v6, v0, [C

    aput-char v15, v6, v19

    aput-char v24, v6, v17

    const/16 v36, 0x2

    aput-char v23, v6, v36

    move/from16 v15, v19

    :goto_18
    if-ge v15, v0, :cond_1e

    .line 65
    aget-char v0, v6, v15

    move/from16 v23, v15

    const/16 v15, 0x61

    if-lt v0, v15, :cond_1d

    const/16 v15, 0x7a

    if-le v0, v15, :cond_1c

    goto :goto_19

    :cond_1c
    add-int/lit8 v15, v23, 0x1

    const/4 v0, 0x3

    goto :goto_18

    :cond_1d
    :goto_19
    move-object/from16 v0, v16

    goto :goto_1a

    .line 66
    :cond_1e
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v6}, Ljava/lang/String;-><init>([C)V

    :goto_1a
    const v6, 0x73747364

    .line 67
    invoke-virtual {v7, v6}, Ldg0;->f(I)Leg0;

    move-result-object v6

    if-nez v6, :cond_1f

    .line 68
    const-string v0, "BoxParsers"

    const-string v1, "Ignoring track where sample table (stbl) box is missing a sample description (stsd)."

    invoke-static {v0, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v18, v5

    move-object/from16 v11, v16

    goto/16 :goto_3b

    .line 69
    :cond_1f
    iget-object v6, v6, Leg0;->k:Lij0;

    const/16 v7, 0xc

    .line 70
    invoke-virtual {v6, v7}, Lij0;->F(I)V

    .line 71
    invoke-virtual {v6}, Lij0;->l()I

    move-result v15

    .line 72
    new-instance v7, Lb6;

    .line 73
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    move-wide/from16 v23, v3

    .line 74
    new-array v3, v15, [Lwy0;

    iput-object v3, v7, Lb6;->c:Ljava/lang/Object;

    move/from16 v3, v19

    .line 75
    iput v3, v7, Lb6;->b:I

    const/4 v3, 0x0

    .line 76
    :goto_1b
    const-string v4, "text/x-unknown"

    if-ge v3, v15, :cond_38

    move/from16 v45, v3

    .line 77
    iget v3, v6, Lij0;->b:I

    .line 78
    invoke-virtual {v6}, Lij0;->l()I

    move-result v40

    move/from16 v39, v3

    if-lez v40, :cond_20

    move/from16 v3, v17

    :goto_1c
    move/from16 v26, v15

    goto :goto_1d

    :cond_20
    const/4 v3, 0x0

    goto :goto_1c

    .line 79
    :goto_1d
    const-string v15, "childAtomSize must be positive"

    invoke-static {v15, v3}, La12;->a(Ljava/lang/String;Z)V

    .line 80
    invoke-virtual {v6}, Lij0;->l()I

    move-result v3

    const v15, 0x61766331

    if-eq v3, v15, :cond_37

    const v15, 0x61766333

    if-eq v3, v15, :cond_37

    const v15, 0x656e6376

    if-eq v3, v15, :cond_37

    const v15, 0x6d317620

    if-eq v3, v15, :cond_37

    const v15, 0x6d703476

    if-eq v3, v15, :cond_37

    const v15, 0x68766331

    if-eq v3, v15, :cond_37

    const v15, 0x68657631

    if-eq v3, v15, :cond_37

    const v15, 0x76766331

    if-eq v3, v15, :cond_37

    const v15, 0x76766931

    if-eq v3, v15, :cond_37

    const v15, 0x73323633

    if-eq v3, v15, :cond_37

    const v15, 0x48323633

    if-eq v3, v15, :cond_37

    const v15, 0x68323633

    if-eq v3, v15, :cond_37

    const v15, 0x76703038

    if-eq v3, v15, :cond_37

    const v15, 0x76703039

    if-eq v3, v15, :cond_37

    const v15, 0x61763031

    if-eq v3, v15, :cond_37

    const v15, 0x64766176

    if-eq v3, v15, :cond_37

    const v15, 0x64766131

    if-eq v3, v15, :cond_37

    const v15, 0x64766865

    if-eq v3, v15, :cond_37

    const v15, 0x64766831

    if-eq v3, v15, :cond_37

    const v15, 0x61707631

    if-eq v3, v15, :cond_37

    const v15, 0x64617631

    if-ne v3, v15, :cond_21

    move-object/from16 v43, p4

    move-object/from16 v42, v0

    move/from16 v38, v3

    move-object/from16 v37, v6

    move-object/from16 v44, v7

    move-object/from16 v41, v10

    move-wide/from16 v47, v13

    const/16 v21, 0x3

    const/16 v27, 0x10

    goto/16 :goto_2b

    :cond_21
    const v15, 0x6d703461

    if-eq v3, v15, :cond_22

    const v15, 0x656e6361

    if-eq v3, v15, :cond_22

    const v15, 0x61632d33

    if-eq v3, v15, :cond_22

    const v15, 0x65632d33

    if-eq v3, v15, :cond_22

    const v15, 0x61632d34

    if-eq v3, v15, :cond_22

    const v15, 0x6d6c7061

    if-eq v3, v15, :cond_22

    const v15, 0x64747363

    if-eq v3, v15, :cond_22

    const v15, 0x64747365

    if-eq v3, v15, :cond_22

    const v15, 0x64747368

    if-eq v3, v15, :cond_22

    const v15, 0x6474736c

    if-eq v3, v15, :cond_22

    const v15, 0x64747378

    if-eq v3, v15, :cond_22

    const v15, 0x73616d72

    if-eq v3, v15, :cond_22

    const v15, 0x73617762

    if-eq v3, v15, :cond_22

    const v15, 0x6c70636d

    if-eq v3, v15, :cond_22

    const v15, 0x736f7774

    if-eq v3, v15, :cond_22

    const v15, 0x74776f73

    if-eq v3, v15, :cond_22

    const v15, 0x2e6d7032

    if-eq v3, v15, :cond_22

    const v15, 0x2e6d7033

    if-eq v3, v15, :cond_22

    const v15, 0x6d686131

    if-eq v3, v15, :cond_22

    const v15, 0x6d686d31

    if-eq v3, v15, :cond_22

    const v15, 0x616c6163

    if-eq v3, v15, :cond_22

    const v15, 0x616c6177

    if-eq v3, v15, :cond_22

    const v15, 0x756c6177

    if-eq v3, v15, :cond_22

    const v15, 0x4f707573

    if-eq v3, v15, :cond_22

    const v15, 0x664c6143

    if-eq v3, v15, :cond_22

    const v15, 0x69616d66

    if-eq v3, v15, :cond_22

    const v15, 0x6970636d

    if-eq v3, v15, :cond_22

    const v15, 0x6670636d

    if-ne v3, v15, :cond_23

    :cond_22
    move-object/from16 v29, v6

    move-wide/from16 v47, v13

    const/16 v21, 0x3

    const/16 v27, 0x10

    move-object v13, v7

    goto/16 :goto_2a

    :cond_23
    const v15, 0x74783367

    move-wide/from16 v47, v13

    const v13, 0x54544d4c

    if-eq v3, v13, :cond_29

    if-eq v3, v15, :cond_29

    const v14, 0x77767474

    if-eq v3, v14, :cond_29

    const v14, 0x73747070

    if-eq v3, v14, :cond_29

    const v14, 0x63363038

    if-eq v3, v14, :cond_29

    const v14, 0x6d703473

    if-eq v3, v14, :cond_29

    const v14, 0x74657874

    if-ne v3, v14, :cond_24

    goto/16 :goto_20

    :cond_24
    const v4, 0x69743335

    const v13, 0x6d657474

    if-eq v3, v13, :cond_27

    if-ne v3, v4, :cond_25

    goto :goto_1f

    :cond_25
    const v4, 0x63616d6d

    if-ne v3, v4, :cond_26

    .line 81
    new-instance v3, Lkw;

    invoke-direct {v3}, Lkw;-><init>()V

    .line 82
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lkw;->a:Ljava/lang/String;

    .line 83
    const-string v4, "application/x-camera-motion"

    .line 84
    invoke-static {v4}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lkw;->n:Ljava/lang/String;

    .line 85
    new-instance v4, Llw;

    invoke-direct {v4, v3}, Llw;-><init>(Lkw;)V

    .line 86
    iput-object v4, v7, Lb6;->d:Ljava/lang/Object;

    :cond_26
    :goto_1e
    move-object/from16 v42, v0

    move-object v0, v6

    move-object v13, v7

    const/16 v21, 0x3

    const/16 v27, 0x10

    goto/16 :goto_2c

    :cond_27
    :goto_1f
    add-int/lit8 v14, v39, 0x10

    .line 87
    invoke-virtual {v6, v14}, Lij0;->F(I)V

    if-ne v3, v13, :cond_28

    .line 88
    invoke-virtual {v6}, Lij0;->o()Ljava/lang/String;

    .line 89
    invoke-virtual {v6}, Lij0;->o()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26

    .line 90
    new-instance v4, Lkw;

    invoke-direct {v4}, Lkw;-><init>()V

    .line 91
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v4, Lkw;->a:Ljava/lang/String;

    .line 92
    invoke-static {v3}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lkw;->n:Ljava/lang/String;

    .line 93
    new-instance v3, Llw;

    invoke-direct {v3, v4}, Llw;-><init>(Lkw;)V

    .line 94
    iput-object v3, v7, Lb6;->d:Ljava/lang/Object;

    goto :goto_1e

    :cond_28
    if-ne v3, v4, :cond_26

    .line 95
    invoke-virtual {v6}, Lij0;->t()I

    move-result v3

    .line 96
    new-array v4, v3, [B

    const/4 v13, 0x0

    .line 97
    invoke-virtual {v6, v4, v13, v3}, Lij0;->j([BII)V

    .line 98
    new-instance v3, Lkw;

    invoke-direct {v3}, Lkw;-><init>()V

    .line 99
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Lkw;->a:Ljava/lang/String;

    .line 100
    const-string v13, "application/x-itut-t35"

    .line 101
    invoke-static {v13}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Lkw;->n:Ljava/lang/String;

    .line 102
    invoke-static {v4}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v4

    .line 103
    iput-object v4, v3, Lkw;->q:Ljava/util/List;

    .line 104
    new-instance v4, Llw;

    invoke-direct {v4, v3}, Llw;-><init>(Lkw;)V

    .line 105
    iput-object v4, v7, Lb6;->d:Ljava/lang/Object;

    goto :goto_1e

    :cond_29
    :goto_20
    add-int/lit8 v14, v39, 0x10

    .line 106
    invoke-virtual {v6, v14}, Lij0;->F(I)V

    .line 107
    const-string v14, "application/ttml+xml"

    const-wide v37, 0x7fffffffffffffffL

    if-ne v3, v13, :cond_2a

    move-object/from16 v29, v6

    move-object v13, v7

    move-object v4, v14

    :goto_21
    move-object/from16 v3, v16

    :goto_22
    move-wide/from16 v6, v37

    :goto_23
    const v14, 0x74657874

    const/16 v21, 0x3

    const/16 v27, 0x10

    goto/16 :goto_28

    :cond_2a
    if-ne v3, v15, :cond_2b

    add-int/lit8 v3, v40, -0x10

    .line 108
    new-array v4, v3, [B

    const/4 v13, 0x0

    .line 109
    invoke-virtual {v6, v4, v13, v3}, Lij0;->j([BII)V

    .line 110
    invoke-static {v4}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v3

    .line 111
    const-string v4, "application/x-quicktime-tx3g"

    move-object/from16 v29, v6

    move-object v13, v7

    goto :goto_22

    :cond_2b
    const v13, 0x77767474

    if-ne v3, v13, :cond_2c

    .line 112
    const-string v4, "application/x-mp4-vtt"

    :goto_24
    move-object/from16 v29, v6

    move-object v13, v7

    goto :goto_21

    :cond_2c
    const v13, 0x73747070

    if-ne v3, v13, :cond_2d

    move-object/from16 v29, v6

    move-object v13, v7

    move-object v4, v14

    move-object/from16 v3, v16

    move-wide/from16 v6, v32

    goto :goto_23

    :cond_2d
    const v14, 0x63363038

    if-ne v3, v14, :cond_2e

    move/from16 v13, v17

    .line 113
    iput v13, v7, Lb6;->b:I

    const-string v4, "application/x-mp4-cea-608"

    goto :goto_24

    :cond_2e
    const v14, 0x6d703473

    if-ne v3, v14, :cond_34

    .line 114
    iget v3, v6, Lij0;->b:I

    const/4 v4, 0x4

    .line 115
    invoke-virtual {v6, v4}, Lij0;->G(I)V

    .line 116
    invoke-virtual {v6}, Lij0;->l()I

    move-result v4

    const v13, 0x65736473

    if-ne v4, v13, :cond_33

    .line 117
    invoke-static {v3, v6}, Lsd;->b(ILij0;)Lpd;

    move-result-object v3

    .line 118
    iget-object v3, v3, Lpd;->d:Ljava/lang/Object;

    check-cast v3, [B

    if-eqz v3, :cond_2f

    .line 119
    array-length v4, v3

    const/16 v13, 0x40

    if-eq v4, v13, :cond_30

    :cond_2f
    move-object/from16 v29, v6

    move-object v13, v7

    const/16 v21, 0x3

    const/16 v27, 0x10

    goto/16 :goto_29

    .line 120
    :cond_30
    array-length v4, v3

    if-ne v4, v13, :cond_31

    const/4 v4, 0x1

    goto :goto_25

    :cond_31
    const/4 v4, 0x0

    :goto_25
    invoke-static {v4}, Lza2;->p(Z)V

    .line 121
    new-instance v4, Ljava/util/ArrayList;

    const/16 v15, 0x10

    invoke-direct {v4, v15}, Ljava/util/ArrayList;-><init>(I)V

    move-object v13, v7

    const/4 v14, 0x0

    .line 122
    :goto_26
    array-length v15, v3

    const/16 v21, 0x3

    add-int/lit8 v15, v15, -0x3

    if-ge v14, v15, :cond_32

    .line 123
    aget-byte v15, v3, v14

    add-int/lit8 v22, v14, 0x1

    aget-byte v7, v3, v22

    add-int/lit8 v22, v14, 0x2

    move-object/from16 v28, v3

    aget-byte v3, v28, v22

    add-int/lit8 v22, v14, 0x3

    move-object/from16 v29, v6

    aget-byte v6, v28, v22

    invoke-static {v15, v7, v3, v6}, Ld22;->c(BBBB)I

    move-result v3

    shr-int/lit8 v6, v3, 0x10

    const/16 v7, 0xff

    and-int/2addr v6, v7

    shr-int/lit8 v15, v3, 0x8

    and-int/2addr v15, v7

    and-int/2addr v3, v7

    add-int/lit8 v15, v15, -0x80

    mul-int/lit16 v7, v15, 0x36fb

    .line 124
    div-int/lit16 v7, v7, 0x2710

    add-int/2addr v7, v6

    add-int/lit8 v3, v3, -0x80

    move/from16 v34, v6

    mul-int/lit16 v6, v3, 0xd7f

    .line 125
    div-int/lit16 v6, v6, 0x2710

    sub-int v6, v34, v6

    mul-int/lit16 v15, v15, 0x1c01

    div-int/lit16 v15, v15, 0x2710

    sub-int/2addr v6, v15

    mul-int/lit16 v3, v3, 0x457e

    .line 126
    div-int/lit16 v3, v3, 0x2710

    add-int v3, v3, v34

    move/from16 v22, v14

    const/16 v14, 0xff

    const/4 v15, 0x0

    .line 127
    invoke-static {v7, v15, v14}, Lb11;->h(III)I

    move-result v7

    const/16 v27, 0x10

    shl-int/lit8 v7, v7, 0x10

    .line 128
    invoke-static {v6, v15, v14}, Lb11;->h(III)I

    move-result v6

    const/16 v31, 0x8

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    .line 129
    invoke-static {v3, v15, v14}, Lb11;->h(III)I

    move-result v3

    or-int/2addr v3, v6

    .line 130
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v6, "%06x"

    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v22, 0x4

    move-object/from16 v3, v28

    move-object/from16 v6, v29

    goto :goto_26

    :cond_32
    move-object/from16 v29, v6

    const/16 v27, 0x10

    .line 131
    const-string v3, "x"

    const-string v6, "\npalette: "

    .line 132
    iget v7, v10, Lrd;->e:I

    const-string v14, "size: "

    iget v15, v10, Lrd;->f:I

    invoke-static {v7, v14, v3, v6, v15}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 133
    new-instance v6, Ld60;

    const-string v7, ", "

    const/4 v15, 0x0

    invoke-direct {v6, v7, v15}, Ld60;-><init>(Ljava/lang/String;I)V

    .line 134
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 135
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7, v4}, Ld60;->a(Ljava/lang/StringBuilder;Ljava/util/Iterator;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 136
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 137
    sget-object v4, Lb11;->a:Ljava/lang/String;

    .line 138
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 139
    invoke-static {v3}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v3

    const-string v4, "application/vobsub"

    goto :goto_27

    :cond_33
    move-object/from16 v29, v6

    move-object v13, v7

    const/16 v21, 0x3

    const/16 v27, 0x10

    move-object/from16 v3, v16

    move-object v4, v3

    :goto_27
    move-wide/from16 v6, v37

    const v14, 0x74657874

    goto :goto_28

    :cond_34
    move-object/from16 v29, v6

    move-object v13, v7

    const v14, 0x74657874

    const/16 v21, 0x3

    const/16 v27, 0x10

    if-ne v3, v14, :cond_36

    move-object/from16 v3, v16

    move-wide/from16 v6, v37

    :goto_28
    if-eqz v4, :cond_35

    .line 140
    new-instance v15, Lkw;

    invoke-direct {v15}, Lkw;-><init>()V

    .line 141
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v15, Lkw;->a:Ljava/lang/String;

    .line 142
    invoke-static {v4}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v15, Lkw;->n:Ljava/lang/String;

    .line 143
    iput-object v0, v15, Lkw;->d:Ljava/lang/String;

    .line 144
    iput-wide v6, v15, Lkw;->s:J

    .line 145
    iput-object v3, v15, Lkw;->q:Ljava/util/List;

    .line 146
    new-instance v3, Llw;

    invoke-direct {v3, v15}, Llw;-><init>(Lkw;)V

    .line 147
    iput-object v3, v13, Lb6;->d:Ljava/lang/Object;

    :cond_35
    :goto_29
    move-object/from16 v42, v0

    move-object/from16 v0, v29

    goto :goto_2c

    .line 148
    :cond_36
    invoke-static {}, Lyf0;->n()V

    return-object v16

    .line 149
    :goto_2a
    iget v4, v10, Lrd;->a:I

    move-object/from16 v43, p4

    move-object/from16 v42, v0

    move/from16 v38, v3

    move/from16 v41, v4

    move-object/from16 v44, v13

    move-object/from16 v37, v29

    .line 150
    invoke-static/range {v37 .. v45}, Lsd;->a(Lij0;IIIILjava/lang/String;Lgq;Lb6;I)V

    move-object/from16 v0, v37

    goto :goto_2c

    :cond_37
    move-wide/from16 v47, v13

    const/16 v21, 0x3

    const/16 v27, 0x10

    move-object/from16 v43, p4

    move-object/from16 v42, v0

    move/from16 v38, v3

    move-object/from16 v37, v6

    move-object/from16 v44, v7

    move-object/from16 v41, v10

    .line 151
    :goto_2b
    invoke-static/range {v37 .. v45}, Lsd;->i(Lij0;IIILrd;Ljava/lang/String;Lgq;Lb6;I)V

    move-object/from16 v0, v37

    move-object/from16 v10, v41

    move-object/from16 v13, v44

    :goto_2c
    add-int v3, v39, v40

    .line 152
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    add-int/lit8 v3, v45, 0x1

    move-object v6, v0

    move-object v7, v13

    move/from16 v15, v26

    move-object/from16 v0, v42

    move-wide/from16 v13, v47

    const/16 v17, 0x1

    goto/16 :goto_1b

    :cond_38
    move-wide/from16 v47, v13

    move-object v13, v7

    const v0, 0x74726566

    .line 153
    invoke-virtual {v5, v0}, Ldg0;->d(I)Ldg0;

    move-result-object v0

    if-eqz v0, :cond_39

    const v3, 0x63686170

    .line 154
    invoke-virtual {v0, v3}, Ldg0;->f(I)Leg0;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 155
    iget-object v0, v0, Leg0;->k:Lij0;

    const/16 v6, 0x8

    .line 156
    invoke-virtual {v0, v6}, Lij0;->F(I)V

    .line 157
    invoke-virtual {v0}, Lij0;->a()I

    move-result v3

    const/4 v6, 0x4

    if-lt v3, v6, :cond_39

    .line 158
    invoke-virtual {v0}, Lij0;->l()I

    move-result v0

    goto :goto_2d

    :cond_39
    const/4 v0, -0x1

    :goto_2d
    if-nez p5, :cond_4b

    const v3, 0x65647473

    .line 159
    invoke-virtual {v5, v3}, Ldg0;->d(I)Ldg0;

    move-result-object v3

    if-eqz v3, :cond_4b

    const v6, 0x656c7374

    .line 160
    invoke-virtual {v3, v6}, Ldg0;->f(I)Leg0;

    move-result-object v3

    if-nez v3, :cond_3a

    move/from16 v20, v0

    move-object/from16 v18, v5

    move-wide/from16 v41, v11

    move-object/from16 v0, v16

    goto/16 :goto_37

    .line 161
    :cond_3a
    iget-object v3, v3, Leg0;->k:Lij0;

    const/16 v6, 0x8

    .line 162
    invoke-virtual {v3, v6}, Lij0;->F(I)V

    .line 163
    invoke-virtual {v3}, Lij0;->l()I

    move-result v6

    .line 164
    invoke-static {v6}, Lsd;->d(I)I

    move-result v6

    .line 165
    invoke-virtual {v3}, Lij0;->x()I

    move-result v7

    if-ltz v7, :cond_3b

    const/4 v14, 0x1

    goto :goto_2e

    :cond_3b
    const/4 v14, 0x0

    .line 166
    :goto_2e
    const-string v15, "Invalid initialCapacity: %s"

    invoke-static {v15, v7, v14}, Lza2;->d(Ljava/lang/String;IZ)V

    .line 167
    new-array v14, v7, [J

    move-object/from16 v18, v14

    if-ltz v7, :cond_3c

    const/4 v14, 0x1

    goto :goto_2f

    :cond_3c
    const/4 v14, 0x0

    .line 168
    :goto_2f
    invoke-static {v15, v7, v14}, Lza2;->d(Ljava/lang/String;IZ)V

    .line 169
    new-array v14, v7, [J

    move/from16 v20, v0

    move-wide/from16 v41, v11

    move-object v11, v14

    move-object/from16 v0, v18

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    :goto_30
    if-ge v14, v7, :cond_48

    const/4 v12, 0x1

    if-ne v6, v12, :cond_3d

    .line 170
    invoke-virtual {v3}, Lij0;->z()J

    move-result-wide v21

    goto :goto_31

    :cond_3d
    invoke-virtual {v3}, Lij0;->v()J

    move-result-wide v21

    :goto_31
    add-int/lit8 v12, v15, 0x1

    move/from16 v26, v7

    .line 171
    array-length v7, v0

    const-string v27, "cannot store more than MAX_VALUE elements"

    const v28, 0x7fffffff

    if-le v12, v7, :cond_41

    .line 172
    array-length v7, v0

    if-ltz v12, :cond_40

    shr-int/lit8 v29, v7, 0x1

    add-int v7, v7, v29

    const/16 v17, 0x1

    add-int/lit8 v7, v7, 0x1

    if-ge v7, v12, :cond_3e

    .line 173
    invoke-static {v15}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v7

    shl-int/lit8 v7, v7, 0x1

    :cond_3e
    if-gez v7, :cond_3f

    move/from16 v7, v28

    .line 174
    :cond_3f
    invoke-static {v0, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    goto :goto_32

    .line 175
    :cond_40
    invoke-static/range {v27 .. v27}, Loy;->f(Ljava/lang/Object;)V

    return-object v16

    .line 176
    :cond_41
    :goto_32
    aput-wide v21, v0, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v12, 0x1

    if-ne v6, v12, :cond_42

    .line 177
    invoke-virtual {v3}, Lij0;->n()J

    move-result-wide v21

    move v12, v6

    goto :goto_33

    :cond_42
    invoke-virtual {v3}, Lij0;->l()I

    move-result v7

    move v12, v6

    int-to-long v6, v7

    move-wide/from16 v21, v6

    :goto_33
    add-int/lit8 v6, v5, 0x1

    .line 178
    array-length v7, v11

    if-le v6, v7, :cond_46

    .line 179
    array-length v7, v11

    if-ltz v6, :cond_45

    shr-int/lit8 v27, v7, 0x1

    add-int v7, v7, v27

    const/16 v17, 0x1

    add-int/lit8 v7, v7, 0x1

    if-ge v7, v6, :cond_43

    .line 180
    invoke-static {v5}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v6

    shl-int/lit8 v7, v6, 0x1

    :cond_43
    if-gez v7, :cond_44

    move/from16 v7, v28

    .line 181
    :cond_44
    invoke-static {v11, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v6

    move-object v11, v6

    goto :goto_34

    .line 182
    :cond_45
    invoke-static/range {v27 .. v27}, Loy;->f(Ljava/lang/Object;)V

    return-object v16

    .line 183
    :cond_46
    :goto_34
    aput-wide v21, v11, v5

    add-int/lit8 v5, v5, 0x1

    .line 184
    invoke-virtual {v3}, Lij0;->q()S

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_47

    const/4 v7, 0x2

    .line 185
    invoke-virtual {v3, v7}, Lij0;->G(I)V

    add-int/lit8 v14, v14, 0x1

    move v6, v12

    move/from16 v7, v26

    goto/16 :goto_30

    .line 186
    :cond_47
    const-string v0, "Unsupported media rate."

    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    return-object v16

    .line 187
    :cond_48
    sget-object v3, Lw40;->k:Lw40;

    if-nez v15, :cond_49

    move-object v6, v3

    goto :goto_35

    :cond_49
    new-instance v6, Lw40;

    .line 188
    invoke-direct {v6, v0, v15}, Lw40;-><init>([JI)V

    :goto_35
    if-nez v5, :cond_4a

    goto :goto_36

    .line 189
    :cond_4a
    new-instance v3, Lw40;

    .line 190
    invoke-direct {v3, v11, v5}, Lw40;-><init>([JI)V

    .line 191
    :goto_36
    invoke-static {v6, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    :goto_37
    if-eqz v0, :cond_4c

    .line 192
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lw40;

    .line 193
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lw40;

    goto :goto_38

    :cond_4b
    move/from16 v20, v0

    move-object/from16 v18, v5

    move-wide/from16 v41, v11

    :cond_4c
    move-object/from16 v0, v16

    move-object v3, v0

    .line 194
    :goto_38
    iget-object v5, v13, Lb6;->d:Ljava/lang/Object;

    check-cast v5, Llw;

    if-nez v5, :cond_4d

    goto/16 :goto_3

    .line 195
    :cond_4d
    iget v6, v10, Lrd;->b:I

    if-eqz v6, :cond_4f

    .line 196
    new-instance v7, Lcg0;

    .line 197
    invoke-direct {v7, v6}, Lcg0;-><init>(I)V

    .line 198
    invoke-virtual {v5}, Llw;->a()Lkw;

    move-result-object v5

    .line 199
    iget-object v6, v13, Lb6;->d:Ljava/lang/Object;

    check-cast v6, Llw;

    iget-object v6, v6, Llw;->l:Ldf0;

    if-eqz v6, :cond_4e

    const/4 v12, 0x1

    .line 200
    new-array v10, v12, [Lcf0;

    const/16 v19, 0x0

    aput-object v7, v10, v19

    invoke-virtual {v6, v10}, Ldf0;->a([Lcf0;)Ldf0;

    move-result-object v6

    goto :goto_39

    :cond_4e
    const/4 v12, 0x1

    const/16 v19, 0x0

    .line 201
    new-instance v6, Ldf0;

    new-array v10, v12, [Lcf0;

    aput-object v7, v10, v19

    invoke-direct {v6, v10}, Ldf0;-><init>([Lcf0;)V

    .line 202
    :goto_39
    iput-object v6, v5, Lkw;->k:Ldf0;

    .line 203
    new-instance v6, Llw;

    invoke-direct {v6, v5}, Llw;-><init>(Lkw;)V

    move-object v5, v6

    goto :goto_3a

    :cond_4f
    const/4 v12, 0x1

    const/16 v19, 0x0

    .line 204
    :goto_3a
    iget-object v6, v5, Llw;->o:Ljava/lang/String;

    invoke-static {v6, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v12

    .line 205
    new-instance v6, Luy0;

    .line 206
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 207
    iput-boolean v12, v6, Luy0;->m:Z

    const/4 v7, -0x1

    .line 208
    iput v7, v6, Luy0;->n:I

    .line 209
    iput v8, v6, Luy0;->a:I

    .line 210
    iput v9, v6, Luy0;->b:I

    .line 211
    iput-wide v1, v6, Luy0;->c:J

    move-wide/from16 v11, v41

    .line 212
    iput-wide v11, v6, Luy0;->d:J

    move-wide/from16 v1, v47

    .line 213
    iput-wide v1, v6, Luy0;->e:J

    move-wide/from16 v1, v23

    .line 214
    iput-wide v1, v6, Luy0;->f:J

    .line 215
    iput-object v5, v6, Luy0;->g:Llw;

    .line 216
    iget v1, v13, Lb6;->b:I

    .line 217
    iput v1, v6, Luy0;->h:I

    .line 218
    iget-object v1, v13, Lb6;->c:Ljava/lang/Object;

    check-cast v1, [Lwy0;

    .line 219
    invoke-virtual {v1}, [Lwy0;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lwy0;

    iput-object v1, v6, Luy0;->i:[Lwy0;

    .line 220
    iget v1, v13, Lb6;->a:I

    .line 221
    iput v1, v6, Luy0;->j:I

    .line 222
    iput-object v3, v6, Luy0;->k:Lw40;

    .line 223
    iput-object v0, v6, Luy0;->l:Lw40;

    .line 224
    iput-boolean v4, v6, Luy0;->m:Z

    move/from16 v0, v20

    .line 225
    iput v0, v6, Luy0;->n:I

    .line 226
    iget-object v0, v6, Luy0;->g:Llw;

    .line 227
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 228
    new-instance v11, Lvy0;

    invoke-direct {v11, v6}, Lvy0;-><init>(Luy0;)V

    :goto_3b
    if-nez v11, :cond_50

    move-object/from16 v1, p1

    move-object/from16 v4, v25

    goto :goto_3c

    :cond_50
    move-object/from16 v5, v18

    const v0, 0x6d646961

    .line 229
    invoke-virtual {v5, v0}, Ldg0;->d(I)Ldg0;

    move-result-object v0

    .line 230
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v6, 0x6d696e66

    .line 231
    invoke-virtual {v0, v6}, Ldg0;->d(I)Ldg0;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v6, 0x7374626c

    .line 233
    invoke-virtual {v0, v6}, Ldg0;->d(I)Ldg0;

    move-result-object v0

    .line 234
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v1, p1

    .line 235
    invoke-static {v11, v0, v1}, Lsd;->g(Lvy0;Ldg0;Lex;)Lcz0;

    move-result-object v0

    move-object/from16 v4, v25

    .line 236
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3c
    add-int/lit8 v0, v46, 0x1

    move-object v2, v4

    move-object/from16 v1, v30

    move v4, v0

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_51
    move-object v4, v2

    return-object v4
.end method

.method public static i(Lij0;IIILrd;Ljava/lang/String;Lgq;Lb6;I)V
    .locals 56

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    add-int/lit8 v6, v1, 0x10

    .line 1
    invoke-virtual {v0, v6}, Lij0;->F(I)V

    const/16 v6, 0x10

    .line 2
    invoke-virtual {v0, v6}, Lij0;->G(I)V

    .line 3
    invoke-virtual {v0}, Lij0;->A()I

    move-result v7

    .line 4
    invoke-virtual {v0}, Lij0;->A()I

    move-result v8

    const/16 v9, 0x32

    .line 5
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    .line 6
    iget v9, v0, Lij0;->b:I

    const v10, 0x656e6376

    move/from16 v12, p1

    if-ne v12, v10, :cond_2

    .line 7
    invoke-static {v0, v1, v2}, Lsd;->f(Lij0;II)Landroid/util/Pair;

    move-result-object v10

    if-eqz v10, :cond_1

    .line 8
    iget-object v12, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    .line 9
    :cond_0
    iget-object v13, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Lwy0;

    iget-object v13, v13, Lwy0;->b:Ljava/lang/String;

    invoke-virtual {v4, v13}, Lgq;->a(Ljava/lang/String;)Lgq;

    move-result-object v4

    .line 10
    :goto_0
    iget-object v13, v5, Lb6;->c:Ljava/lang/Object;

    check-cast v13, [Lwy0;

    iget-object v10, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Lwy0;

    aput-object v10, v13, p8

    .line 11
    :cond_1
    invoke-virtual {v0, v9}, Lij0;->F(I)V

    :cond_2
    const v10, 0x6d317620

    .line 12
    const-string v13, "video/3gpp"

    if-ne v12, v10, :cond_3

    .line 13
    const-string v10, "video/mpeg"

    goto :goto_1

    :cond_3
    const v10, 0x48323633

    if-ne v12, v10, :cond_4

    move-object v10, v13

    goto :goto_1

    :cond_4
    const/4 v10, 0x0

    :goto_1
    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v18, v16

    const/16 p1, 0x8

    const/4 v6, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v33, -0x1

    const/16 v34, -0x1

    const/16 v35, -0x1

    const/16 v36, 0x8

    const/16 v37, 0x8

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    :goto_2
    sub-int v14, v9, v1

    if-ge v14, v2, :cond_7e

    .line 14
    invoke-virtual {v0, v9}, Lij0;->F(I)V

    .line 15
    iget v14, v0, Lij0;->b:I

    .line 16
    invoke-virtual {v0}, Lij0;->l()I

    move-result v15

    if-nez v15, :cond_5

    .line 17
    iget v11, v0, Lij0;->b:I

    sub-int/2addr v11, v1

    if-ne v11, v2, :cond_5

    move-object/from16 v41, v4

    move/from16 v49, v7

    move/from16 v48, v8

    move-object/from16 v43, v10

    move-object/from16 v0, v17

    move/from16 v3, v21

    move/from16 v4, v33

    move/from16 v33, v34

    move/from16 v11, v35

    move/from16 v34, v36

    move/from16 v32, v37

    goto/16 :goto_57

    :cond_5
    if-lez v15, :cond_6

    const/4 v11, 0x1

    :goto_3
    const/16 v29, 0x1

    goto :goto_4

    :cond_6
    const/4 v11, 0x0

    goto :goto_3

    .line 18
    :goto_4
    const-string v1, "childAtomSize must be positive"

    invoke-static {v1, v11}, La12;->a(Ljava/lang/String;Z)V

    .line 19
    invoke-virtual {v0}, Lij0;->l()I

    move-result v11

    const v2, 0x61766343

    move/from16 v30, v9

    const/4 v9, 0x3

    if-ne v11, v2, :cond_d

    if-nez v10, :cond_7

    move/from16 v1, v29

    :goto_5
    const/4 v2, 0x0

    goto :goto_6

    :cond_7
    const/4 v1, 0x0

    goto :goto_5

    .line 20
    :goto_6
    invoke-static {v2, v1}, La12;->a(Ljava/lang/String;Z)V

    add-int/lit8 v14, v14, 0x8

    .line 21
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    const/4 v1, 0x4

    .line 22
    :try_start_0
    invoke-virtual {v0, v1}, Lij0;->G(I)V

    .line 23
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    and-int/2addr v1, v9

    add-int/lit8 v1, v1, 0x1

    if-eq v1, v9, :cond_c

    .line 24
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 25
    invoke-virtual {v0}, Lij0;->t()I

    move-result v2

    and-int/lit8 v2, v2, 0x1f

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v2, :cond_8

    .line 26
    invoke-virtual {v0}, Lij0;->A()I

    move-result v10

    .line 27
    iget v11, v0, Lij0;->b:I

    .line 28
    invoke-virtual {v0, v10}, Lij0;->G(I)V

    .line 29
    iget-object v14, v0, Lij0;->a:[B

    move/from16 v19, v2

    .line 30
    sget-object v2, Ljh;->a:[B

    move/from16 v22, v9

    add-int/lit8 v9, v10, 0x4

    new-array v9, v9, [B

    move-object/from16 v41, v4

    move-object/from16 v32, v13

    const/4 v4, 0x0

    const/4 v13, 0x4

    .line 31
    invoke-static {v2, v4, v9, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 32
    invoke-static {v14, v11, v9, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 33
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v22, 0x1

    move/from16 v2, v19

    move-object/from16 v13, v32

    move-object/from16 v4, v41

    goto :goto_7

    :cond_8
    move/from16 v19, v2

    move-object/from16 v41, v4

    move-object/from16 v32, v13

    .line 34
    invoke-virtual {v0}, Lij0;->t()I

    move-result v2

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_9

    .line 35
    invoke-virtual {v0}, Lij0;->A()I

    move-result v9

    .line 36
    iget v10, v0, Lij0;->b:I

    .line 37
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    .line 38
    iget-object v11, v0, Lij0;->a:[B

    .line 39
    sget-object v13, Ljh;->a:[B

    add-int/lit8 v14, v9, 0x4

    new-array v14, v14, [B

    move/from16 v22, v2

    move/from16 v29, v4

    const/4 v2, 0x4

    const/4 v4, 0x0

    .line 40
    invoke-static {v13, v4, v14, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 41
    invoke-static {v11, v10, v14, v2, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 42
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v29, 0x1

    move/from16 v2, v22

    goto :goto_8

    :cond_9
    if-lez v19, :cond_a

    const/4 v4, 0x0

    .line 43
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 44
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    array-length v2, v2

    const/4 v13, 0x4

    .line 45
    invoke-static {v9, v13, v2}, Luu1;->i([BII)Lah0;

    move-result-object v2

    .line 46
    iget v4, v2, Lah0;->h:I

    add-int/lit8 v4, v4, 0x8

    .line 47
    iget v9, v2, Lah0;->i:I

    add-int/lit8 v9, v9, 0x8

    .line 48
    iget v10, v2, Lah0;->p:I

    .line 49
    iget v11, v2, Lah0;->q:I

    .line 50
    iget v13, v2, Lah0;->r:I

    .line 51
    iget v14, v2, Lah0;->s:I

    move/from16 v19, v4

    .line 52
    iget v4, v2, Lah0;->g:F

    move/from16 v22, v4

    .line 53
    iget v4, v2, Lah0;->a:I

    move/from16 v29, v4

    iget v4, v2, Lah0;->b:I

    iget v2, v2, Lah0;->c:I

    .line 54
    sget-object v31, Ljh;->a:[B

    move/from16 v31, v2

    .line 55
    const-string v2, "avc1.%02X%02X%02X"

    move/from16 v33, v4

    .line 56
    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v29, v6

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move/from16 v33, v9

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v4, v6, v9}, [Ljava/lang/Object;

    move-result-object v4

    .line 57
    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move/from16 v34, v11

    move/from16 v35, v13

    move/from16 v36, v19

    move/from16 v4, v22

    move/from16 v37, v33

    move-object/from16 v19, v2

    move/from16 v33, v10

    move/from16 v22, v14

    goto :goto_9

    :cond_a
    move-object/from16 v29, v6

    move/from16 v4, v16

    const/16 v19, 0x0

    const/16 v22, 0x10

    const/16 v33, -0x1

    const/16 v34, -0x1

    const/16 v35, -0x1

    const/16 v36, -0x1

    const/16 v37, -0x1

    .line 58
    :goto_9
    iput v1, v5, Lb6;->a:I

    if-nez v27, :cond_b

    move/from16 v18, v4

    .line 59
    :cond_b
    const-string v1, "video/avc"

    move/from16 v13, p1

    move-object v10, v1

    move/from16 v49, v7

    move/from16 v48, v8

    move/from16 v47, v12

    move-object/from16 v6, v29

    move/from16 v42, v35

    const/4 v2, -0x1

    const/4 v9, 0x0

    move-object/from16 v35, v32

    goto/16 :goto_56

    .line 60
    :cond_c
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    .line 61
    const-string v1, "Error parsing AVC config"

    invoke-static {v1, v0}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    move-result-object v0

    throw v0

    :cond_d
    move-object/from16 v41, v4

    move-object/from16 v32, v13

    const v2, 0x68766343

    .line 62
    const-string v4, "video/hevc"

    if-ne v11, v2, :cond_11

    if-nez v10, :cond_e

    move/from16 v1, v29

    :goto_a
    const/4 v2, 0x0

    goto :goto_b

    :cond_e
    const/4 v1, 0x0

    goto :goto_a

    .line 63
    :goto_b
    invoke-static {v2, v1}, La12;->a(Ljava/lang/String;Z)V

    add-int/lit8 v14, v14, 0x8

    .line 64
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    const/4 v1, 0x0

    .line 65
    invoke-static {v0, v1, v2}, La10;->a(Lij0;ZLk9;)La10;

    move-result-object v6

    .line 66
    iget-object v1, v6, La10;->a:Ljava/util/List;

    .line 67
    iget v2, v6, La10;->b:I

    iput v2, v5, Lb6;->a:I

    if-nez v27, :cond_f

    .line 68
    iget v2, v6, La10;->l:F

    move/from16 v18, v2

    .line 69
    :cond_f
    iget v2, v6, La10;->m:I

    .line 70
    iget v9, v6, La10;->c:I

    .line 71
    iget-object v10, v6, La10;->n:Ljava/lang/String;

    .line 72
    iget v11, v6, La10;->k:I

    const/4 v13, -0x1

    if-eq v11, v13, :cond_10

    move/from16 v21, v11

    .line 73
    :cond_10
    iget v11, v6, La10;->d:I

    .line 74
    iget v13, v6, La10;->e:I

    .line 75
    iget v14, v6, La10;->h:I

    move-object/from16 v19, v1

    .line 76
    iget v1, v6, La10;->i:I

    move/from16 v22, v1

    .line 77
    iget v1, v6, La10;->j:I

    move/from16 v23, v1

    .line 78
    iget v1, v6, La10;->f:I

    move/from16 v24, v1

    .line 79
    iget v1, v6, La10;->g:I

    .line 80
    iget-object v6, v6, La10;->o:Lk9;

    move/from16 v37, v1

    move-object/from16 v40, v6

    move/from16 v49, v7

    move/from16 v48, v8

    move/from16 v47, v12

    move/from16 v25, v13

    move/from16 v33, v14

    move-object/from16 v6, v19

    move/from16 v34, v22

    move/from16 v42, v23

    move/from16 v36, v24

    move-object/from16 v35, v32

    move/from16 v13, p1

    move/from16 v22, v2

    move/from16 v23, v9

    move-object/from16 v19, v10

    move/from16 v24, v11

    const/4 v2, -0x1

    const/4 v9, 0x0

    :goto_c
    move-object v10, v4

    goto/16 :goto_56

    :cond_11
    const v2, 0x6c687643

    const/4 v13, 0x2

    if-ne v11, v2, :cond_1d

    .line 81
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "lhvC must follow hvcC atom"

    .line 82
    invoke-static {v2, v1}, La12;->a(Ljava/lang/String;Z)V

    move-object/from16 v2, v40

    if-eqz v2, :cond_12

    .line 83
    iget-object v1, v2, Lk9;->j:Ljava/lang/Object;

    check-cast v1, Lv40;

    .line 84
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    if-lt v1, v13, :cond_12

    move/from16 v1, v29

    goto :goto_d

    :cond_12
    const/4 v1, 0x0

    :goto_d
    const-string v4, "must have at least two layers"

    .line 85
    invoke-static {v4, v1}, La12;->a(Ljava/lang/String;Z)V

    add-int/lit8 v14, v14, 0x8

    .line 86
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    .line 87
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move/from16 v1, v29

    .line 88
    invoke-static {v0, v1, v2}, La10;->a(Lij0;ZLk9;)La10;

    move-result-object v4

    .line 89
    iget v1, v5, Lb6;->a:I

    iget v9, v4, La10;->b:I

    if-ne v1, v9, :cond_13

    const/4 v1, 0x1

    goto :goto_e

    :cond_13
    const/4 v1, 0x0

    :goto_e
    const-string v9, "nalUnitLengthFieldLength must be same for both hvcC and lhvC atoms"

    invoke-static {v9, v1}, La12;->a(Ljava/lang/String;Z)V

    .line 90
    iget v1, v4, La10;->h:I

    const/4 v13, -0x1

    move/from16 v9, v33

    if-eq v1, v13, :cond_15

    if-ne v9, v1, :cond_14

    const/4 v1, 0x1

    goto :goto_f

    :cond_14
    const/4 v1, 0x0

    .line 91
    :goto_f
    const-string v10, "colorSpace must be the same for both views"

    invoke-static {v10, v1}, La12;->a(Ljava/lang/String;Z)V

    .line 92
    :cond_15
    iget v1, v4, La10;->i:I

    move/from16 v10, v34

    if-eq v1, v13, :cond_17

    if-ne v10, v1, :cond_16

    const/4 v1, 0x1

    goto :goto_10

    :cond_16
    const/4 v1, 0x0

    .line 93
    :goto_10
    const-string v11, "colorRange must be the same for both views"

    invoke-static {v11, v1}, La12;->a(Ljava/lang/String;Z)V

    .line 94
    :cond_17
    iget v1, v4, La10;->j:I

    move/from16 v11, v35

    if-eq v1, v13, :cond_19

    if-ne v11, v1, :cond_18

    const/4 v1, 0x1

    goto :goto_11

    :cond_18
    const/4 v1, 0x0

    .line 95
    :goto_11
    const-string v13, "colorTransfer must be the same for both views"

    invoke-static {v13, v1}, La12;->a(Ljava/lang/String;Z)V

    .line 96
    :cond_19
    iget v1, v4, La10;->f:I

    move/from16 v13, v36

    if-ne v13, v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_12

    :cond_1a
    const/4 v1, 0x0

    :goto_12
    const-string v14, "bitdepthLuma must be the same for both views"

    invoke-static {v14, v1}, La12;->a(Ljava/lang/String;Z)V

    .line 97
    iget v1, v4, La10;->g:I

    move/from16 v14, v37

    if-ne v14, v1, :cond_1b

    const/4 v1, 0x1

    :goto_13
    move/from16 v19, v9

    goto :goto_14

    :cond_1b
    const/4 v1, 0x0

    goto :goto_13

    :goto_14
    const-string v9, "bitdepthChroma must be the same for both views"

    invoke-static {v9, v1}, La12;->a(Ljava/lang/String;Z)V

    if-eqz v6, :cond_1c

    .line 98
    invoke-static {}, Lv40;->i()Lr40;

    move-result-object v1

    .line 99
    invoke-virtual {v1, v6}, Ln40;->c(Ljava/lang/Iterable;)V

    .line 100
    iget-object v6, v4, La10;->a:Ljava/util/List;

    .line 101
    invoke-virtual {v1, v6}, Ln40;->c(Ljava/lang/Iterable;)V

    .line 102
    invoke-virtual {v1}, Lr40;->f()Lzn0;

    move-result-object v6

    goto :goto_15

    .line 103
    :cond_1c
    const-string v1, "initializationData must be already set from hvcC atom"

    const/4 v9, 0x0

    invoke-static {v1, v9}, La12;->a(Ljava/lang/String;Z)V

    .line 104
    :goto_15
    iget-object v1, v4, La10;->n:Ljava/lang/String;

    .line 105
    const-string v4, "video/mv-hevc"

    move-object/from16 v40, v2

    move/from16 v49, v7

    move/from16 v48, v8

    move/from16 v34, v10

    move/from16 v42, v11

    move/from16 v47, v12

    move/from16 v36, v13

    move/from16 v37, v14

    move/from16 v33, v19

    move-object/from16 v35, v32

    const/4 v2, -0x1

    const/4 v9, 0x0

    move/from16 v13, p1

    move-object/from16 v19, v1

    goto/16 :goto_c

    :cond_1d
    move/from16 v4, v33

    move/from16 v33, v34

    move/from16 v42, v35

    move/from16 v34, v36

    move-object/from16 v2, v40

    move/from16 v36, v9

    move-object/from16 v35, v32

    move/from16 v32, v37

    const v9, 0x76766343

    const/16 v43, 0x7f

    const/16 v45, 0x5

    const/16 v46, 0x7

    if-ne v11, v9, :cond_2b

    if-nez v10, :cond_1e

    const/4 v1, 0x1

    :goto_16
    const/4 v6, 0x0

    goto :goto_17

    :cond_1e
    const/4 v1, 0x0

    goto :goto_16

    .line 106
    :goto_17
    invoke-static {v6, v1}, La12;->a(Ljava/lang/String;Z)V

    add-int/lit8 v14, v14, 0x8

    .line 107
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    .line 108
    :try_start_2
    invoke-virtual {v0}, Lij0;->l()I

    move-result v1

    if-nez v1, :cond_2a

    .line 109
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    shr-int/lit8 v6, v1, 0x1

    and-int/lit8 v6, v6, 0x3

    const/4 v9, 0x1

    and-int/2addr v1, v9

    if-eqz v1, :cond_1f

    move v1, v9

    goto :goto_18

    :cond_1f
    const/4 v1, 0x0

    :goto_18
    add-int/2addr v6, v9

    .line 110
    const-string v10, "L"

    if-eqz v1, :cond_23

    .line 111
    :try_start_3
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    .line 112
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    const/16 v31, 0x4

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 v1, v1, 0x7

    .line 113
    invoke-virtual {v0}, Lij0;->t()I

    move-result v9

    shr-int/lit8 v9, v9, 0x5

    and-int/lit8 v9, v9, 0x7

    .line 114
    invoke-virtual {v0}, Lij0;->t()I

    move-result v11

    and-int/lit8 v11, v11, 0x3f

    .line 115
    invoke-virtual {v0}, Lij0;->t()I

    move-result v14

    shr-int/lit8 v19, v14, 0x1

    and-int/lit8 v19, v19, 0x7f

    const/16 v29, 0x1

    and-int/lit8 v14, v14, 0x1

    if-eqz v14, :cond_20

    .line 116
    const-string v10, "H"

    .line 117
    :cond_20
    invoke-virtual {v0}, Lij0;->t()I

    move-result v14

    .line 118
    invoke-virtual {v0, v11}, Lij0;->G(I)V

    const/4 v11, 0x1

    if-le v1, v11, :cond_22

    .line 119
    invoke-virtual {v0}, Lij0;->t()I

    move-result v22

    const/4 v13, 0x0

    :goto_19
    move/from16 v29, v11

    add-int/lit8 v11, v1, -0x1

    if-ge v13, v11, :cond_22

    rsub-int/lit8 v11, v13, 0x7

    shr-int v11, v22, v11

    and-int/lit8 v11, v11, 0x1

    if-eqz v11, :cond_21

    move/from16 v11, v29

    .line 120
    invoke-virtual {v0, v11}, Lij0;->G(I)V

    :cond_21
    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x1

    goto :goto_19

    .line 121
    :cond_22
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    const/16 v31, 0x4

    mul-int/lit8 v1, v1, 0x4

    .line 122
    invoke-virtual {v0, v1}, Lij0;->G(I)V

    const/4 v1, 0x6

    .line 123
    invoke-virtual {v0, v1}, Lij0;->G(I)V

    move/from16 v1, v19

    goto :goto_1a

    :cond_23
    const/4 v1, 0x0

    const/4 v9, 0x0

    const/4 v14, 0x0

    .line 124
    :goto_1a
    invoke-virtual {v0}, Lij0;->t()I

    move-result v11

    .line 125
    iget v13, v0, Lij0;->b:I

    move/from16 v48, v8

    move/from16 v19, v9

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1b
    if-ge v9, v11, :cond_26

    .line 126
    invoke-virtual {v0}, Lij0;->t()I

    move-result v22

    move/from16 v32, v9

    and-int/lit8 v9, v22, 0x1f

    move/from16 v49, v7

    const/16 v7, 0xd

    if-eq v9, v7, :cond_24

    const/16 v7, 0xc

    if-eq v9, v7, :cond_24

    .line 127
    invoke-virtual {v0}, Lij0;->A()I

    move-result v7

    goto :goto_1c

    :cond_24
    const/4 v7, 0x1

    :goto_1c
    move v9, v8

    const/4 v8, 0x0

    :goto_1d
    if-ge v8, v7, :cond_25

    move/from16 v22, v7

    .line 128
    invoke-virtual {v0}, Lij0;->A()I

    move-result v7

    add-int/lit8 v34, v7, 0x4

    add-int v9, v34, v9

    .line 129
    invoke-virtual {v0, v7}, Lij0;->G(I)V

    add-int/lit8 v8, v8, 0x1

    move/from16 v7, v22

    goto :goto_1d

    :cond_25
    add-int/lit8 v7, v32, 0x1

    move v8, v9

    move v9, v7

    move/from16 v7, v49

    goto :goto_1b

    :cond_26
    move/from16 v49, v7

    .line 130
    invoke-virtual {v0, v13}, Lij0;->F(I)V

    .line 131
    new-array v7, v8, [B

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1e
    if-ge v8, v11, :cond_29

    .line 132
    invoke-virtual {v0}, Lij0;->t()I

    move-result v13

    and-int/lit8 v13, v13, 0x1f

    move/from16 v22, v8

    const/16 v8, 0xd

    if-eq v13, v8, :cond_27

    const/16 v8, 0xc

    if-eq v13, v8, :cond_27

    .line 133
    invoke-virtual {v0}, Lij0;->A()I

    move-result v8

    goto :goto_1f

    :cond_27
    const/4 v8, 0x1

    :goto_1f
    move v13, v9

    const/4 v9, 0x0

    :goto_20
    if-ge v9, v8, :cond_28

    move/from16 v32, v8

    .line 134
    invoke-virtual {v0}, Lij0;->A()I

    move-result v8

    move/from16 v34, v9

    .line 135
    sget-object v9, Luu1;->a:[B

    move/from16 v36, v11

    const/4 v3, 0x0

    const/4 v11, 0x4

    invoke-static {v9, v3, v7, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v13, v13, 0x4

    .line 136
    invoke-virtual {v0, v7, v13, v8}, Lij0;->j([BII)V

    add-int/2addr v13, v8

    add-int/lit8 v9, v34, 0x1

    move/from16 v8, v32

    move/from16 v11, v36

    goto :goto_20

    :cond_28
    move/from16 v36, v11

    add-int/lit8 v8, v22, 0x1

    move v9, v13

    goto :goto_1e

    .line 137
    :cond_29
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "vvc1."

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {v7}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v3
    :try_end_3
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_1

    add-int/lit8 v36, v19, 0x8

    .line 139
    iput v6, v5, Lb6;->a:I

    .line 140
    const-string v6, "video/vvc"

    move/from16 v13, p1

    move-object/from16 v19, v1

    move-object/from16 v40, v2

    move-object v10, v6

    move/from16 v47, v12

    move/from16 v34, v33

    move/from16 v37, v36

    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v22, 0x10

    move-object v6, v3

    :goto_21
    move/from16 v33, v4

    goto/16 :goto_56

    .line 141
    :cond_2a
    :try_start_4
    const-string v0, "Unsupported VVC version"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    move-result-object v0

    throw v0
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    .line 142
    const-string v1, "Error parsing VVC configuration"

    invoke-static {v1, v0}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    move-result-object v0

    throw v0

    :cond_2b
    move/from16 v49, v7

    move/from16 v48, v8

    const v3, 0x76657875

    if-ne v11, v3, :cond_3b

    add-int/lit8 v3, v14, 0x8

    .line 143
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 144
    iget v3, v0, Lij0;->b:I

    const/4 v7, 0x0

    :goto_22
    sub-int v8, v3, v14

    if-ge v8, v15, :cond_34

    .line 145
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 146
    invoke-virtual {v0}, Lij0;->l()I

    move-result v8

    if-lez v8, :cond_2c

    const/4 v9, 0x1

    goto :goto_23

    :cond_2c
    const/4 v9, 0x0

    .line 147
    :goto_23
    invoke-static {v1, v9}, La12;->a(Ljava/lang/String;Z)V

    .line 148
    invoke-virtual {v0}, Lij0;->l()I

    move-result v9

    const v11, 0x65796573

    if-ne v9, v11, :cond_33

    add-int/lit8 v7, v3, 0x8

    .line 149
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 150
    iget v7, v0, Lij0;->b:I

    :goto_24
    sub-int v9, v7, v3

    if-ge v9, v8, :cond_32

    .line 151
    invoke-virtual {v0, v7}, Lij0;->F(I)V

    .line 152
    invoke-virtual {v0}, Lij0;->l()I

    move-result v9

    if-lez v9, :cond_2d

    const/4 v11, 0x1

    goto :goto_25

    :cond_2d
    const/4 v11, 0x0

    .line 153
    :goto_25
    invoke-static {v1, v11}, La12;->a(Ljava/lang/String;Z)V

    .line 154
    invoke-virtual {v0}, Lij0;->l()I

    move-result v11

    const v13, 0x73747269

    if-ne v11, v13, :cond_31

    const/4 v13, 0x4

    .line 155
    invoke-virtual {v0, v13}, Lij0;->G(I)V

    .line 156
    invoke-virtual {v0}, Lij0;->t()I

    move-result v7

    .line 157
    new-instance v9, Ly31;

    new-instance v11, Lp8;

    and-int/lit8 v13, v7, 0x1

    move-object/from16 v50, v1

    const/4 v1, 0x1

    if-ne v13, v1, :cond_2e

    const/4 v1, 0x1

    goto :goto_26

    :cond_2e
    const/4 v1, 0x0

    :goto_26
    and-int/lit8 v13, v7, 0x2

    move/from16 v43, v3

    const/4 v3, 0x2

    if-ne v13, v3, :cond_2f

    const/4 v3, 0x1

    goto :goto_27

    :cond_2f
    const/4 v3, 0x0

    :goto_27
    and-int/lit8 v7, v7, 0x8

    move/from16 v13, p1

    if-ne v7, v13, :cond_30

    const/4 v7, 0x1

    goto :goto_28

    :cond_30
    const/4 v7, 0x0

    .line 158
    :goto_28
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 159
    iput-boolean v1, v11, Lp8;->a:Z

    .line 160
    iput-boolean v3, v11, Lp8;->b:Z

    .line 161
    iput-boolean v7, v11, Lp8;->c:Z

    const/4 v1, 0x6

    .line 162
    invoke-direct {v9, v11, v1}, Ly31;-><init>(Ljava/lang/Object;I)V

    goto :goto_29

    :cond_31
    move-object/from16 v50, v1

    move/from16 v43, v3

    add-int/2addr v7, v9

    const/16 p1, 0x8

    goto :goto_24

    :cond_32
    move-object/from16 v50, v1

    move/from16 v43, v3

    const/4 v9, 0x0

    :goto_29
    move-object v7, v9

    goto :goto_2a

    :cond_33
    move-object/from16 v50, v1

    move/from16 v43, v3

    :goto_2a
    add-int v3, v43, v8

    move-object/from16 v1, v50

    const/16 p1, 0x8

    goto/16 :goto_22

    :cond_34
    if-nez v7, :cond_35

    const/4 v1, 0x0

    goto :goto_2b

    .line 163
    :cond_35
    new-instance v1, Lor1;

    move/from16 v3, v36

    invoke-direct {v1, v7, v3}, Lor1;-><init>(Ljava/lang/Object;I)V

    :goto_2b
    if-eqz v1, :cond_37

    .line 164
    iget-object v1, v1, Lor1;->j:Ljava/lang/Object;

    check-cast v1, Ly31;

    iget-object v1, v1, Ly31;->j:Ljava/lang/Object;

    check-cast v1, Lp8;

    if-eqz v2, :cond_38

    .line 165
    iget-object v3, v2, Lk9;->j:Ljava/lang/Object;

    check-cast v3, Lv40;

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    const/4 v7, 0x2

    if-lt v3, v7, :cond_38

    .line 166
    iget-boolean v3, v1, Lp8;->a:Z

    if-eqz v3, :cond_36

    .line 167
    iget-boolean v3, v1, Lp8;->b:Z

    if-eqz v3, :cond_36

    const/4 v3, 0x1

    goto :goto_2c

    :cond_36
    const/4 v3, 0x0

    .line 168
    :goto_2c
    const-string v7, "both eye views must be marked as available"

    .line 169
    invoke-static {v7, v3}, La12;->a(Ljava/lang/String;Z)V

    .line 170
    iget-boolean v1, v1, Lp8;->c:Z

    const/16 v29, 0x1

    xor-int/lit8 v1, v1, 0x1

    .line 171
    const-string v3, "for MV-HEVC, eye_views_reversed must be set to false"

    .line 172
    invoke-static {v3, v1}, La12;->a(Ljava/lang/String;Z)V

    :cond_37
    move/from16 v3, v21

    goto :goto_2d

    :cond_38
    move/from16 v3, v21

    const/4 v13, -0x1

    if-ne v3, v13, :cond_3a

    .line 173
    iget-boolean v1, v1, Lp8;->c:Z

    if-eqz v1, :cond_39

    move/from16 v21, v45

    goto :goto_2e

    :cond_39
    const/16 v21, 0x4

    goto :goto_2e

    :cond_3a
    :goto_2d
    move/from16 v21, v3

    :goto_2e
    move-object/from16 v40, v2

    :goto_2f
    move/from16 v47, v12

    move/from16 v37, v32

    move/from16 v36, v34

    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    :goto_30
    move/from16 v34, v33

    goto/16 :goto_21

    :cond_3b
    move/from16 v3, v21

    const v1, 0x64766343

    if-eq v11, v1, :cond_3c

    const v1, 0x64767643

    if-eq v11, v1, :cond_3c

    const v1, 0x64767743

    if-ne v11, v1, :cond_3d

    :cond_3c
    move-object/from16 v21, v2

    move-object/from16 v43, v10

    move/from16 v47, v12

    move/from16 v11, v42

    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    goto/16 :goto_55

    :cond_3d
    const v1, 0x76706343

    const/16 v7, 0xb

    const/16 v8, 0xa

    if-ne v11, v1, :cond_43

    if-nez v10, :cond_3e

    const/4 v1, 0x1

    :goto_31
    const/4 v4, 0x0

    goto :goto_32

    :cond_3e
    const/4 v1, 0x0

    goto :goto_31

    .line 174
    :goto_32
    invoke-static {v4, v1}, La12;->a(Ljava/lang/String;Z)V

    const v1, 0x76703038

    .line 175
    const-string v4, "video/x-vnd.on2.vp9"

    if-ne v12, v1, :cond_3f

    const-string v1, "video/x-vnd.on2.vp8"

    goto :goto_33

    :cond_3f
    move-object v1, v4

    :goto_33
    add-int/lit8 v14, v14, 0xc

    .line 176
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    .line 177
    invoke-virtual {v0}, Lij0;->t()I

    move-result v9

    int-to-byte v9, v9

    .line 178
    invoke-virtual {v0}, Lij0;->t()I

    move-result v10

    int-to-byte v10, v10

    .line 179
    invoke-virtual {v0}, Lij0;->t()I

    move-result v11

    shr-int/lit8 v13, v11, 0x4

    shr-int/lit8 v14, v11, 0x1

    and-int/lit8 v14, v14, 0x7

    int-to-byte v14, v14

    .line 180
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_40

    int-to-byte v4, v13

    .line 181
    sget-object v6, Ljh;->a:[B

    const/16 v6, 0xc

    .line 182
    new-array v6, v6, [B

    const/16 v21, 0x0

    const/16 v29, 0x1

    aput-byte v29, v6, v21

    aput-byte v29, v6, v29

    const/16 v37, 0x2

    aput-byte v9, v6, v37

    const/16 v36, 0x3

    aput-byte v37, v6, v36

    const/16 v31, 0x4

    aput-byte v29, v6, v31

    aput-byte v10, v6, v45

    const/16 v40, 0x6

    aput-byte v36, v6, v40

    aput-byte v29, v6, v46

    const/16 v9, 0x8

    aput-byte v4, v6, v9

    const/16 v4, 0x9

    aput-byte v31, v6, v4

    aput-byte v29, v6, v8

    aput-byte v14, v6, v7

    invoke-static {v6}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v6

    :cond_40
    and-int/lit8 v4, v11, 0x1

    if-eqz v4, :cond_41

    const/4 v4, 0x1

    goto :goto_34

    :cond_41
    const/4 v4, 0x0

    .line 183
    :goto_34
    invoke-virtual {v0}, Lij0;->t()I

    move-result v7

    .line 184
    invoke-virtual {v0}, Lij0;->t()I

    move-result v8

    .line 185
    invoke-static {v7}, Lnh;->f(I)I

    move-result v33

    if-eqz v4, :cond_42

    const/16 v34, 0x1

    goto :goto_35

    :cond_42
    const/16 v34, 0x2

    .line 186
    :goto_35
    invoke-static {v8}, Lnh;->g(I)I

    move-result v4

    move-object v10, v1

    move-object/from16 v40, v2

    move/from16 v21, v3

    move/from16 v42, v4

    move/from16 v47, v12

    move/from16 v36, v13

    move/from16 v37, v36

    :goto_36
    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    goto/16 :goto_56

    :cond_43
    const v1, 0x61763143

    if-ne v11, v1, :cond_5c

    add-int/lit8 v1, v15, -0x8

    .line 187
    new-array v6, v1, [B

    const/4 v9, 0x0

    .line 188
    invoke-virtual {v0, v6, v9, v1}, Lij0;->j([BII)V

    .line 189
    invoke-static {v6}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v7

    .line 190
    const-string v9, "Unsupported obu_type: "

    const-string v10, "Unsupported av1C version: "

    :try_start_5
    new-instance v11, Lag;

    .line 191
    invoke-direct {v11, v6, v1}, Lag;-><init>([BI)V

    .line 192
    invoke-virtual {v11}, Lag;->n()V

    move/from16 v1, v46

    .line 193
    invoke-virtual {v11, v1}, Lag;->g(I)I

    move-result v6
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2

    .line 194
    const-string v1, "Av1Config"

    const/4 v13, 0x1

    if-eq v6, v13, :cond_44

    .line 195
    :try_start_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    goto/16 :goto_40

    :cond_44
    const/4 v6, 0x3

    .line 196
    invoke-virtual {v11, v6}, Lag;->g(I)I

    move-result v10

    move/from16 v6, v45

    .line 197
    invoke-virtual {v11, v6}, Lag;->g(I)I

    move-result v13

    .line 198
    invoke-virtual {v11}, Lag;->f()Z

    move-result v6

    .line 199
    invoke-virtual {v11}, Lag;->f()Z

    move-result v14

    .line 200
    invoke-virtual {v11}, Lag;->f()Z

    move-result v21

    if-eqz v14, :cond_46

    if-eqz v21, :cond_45

    const/16 v8, 0xc

    :cond_45
    :goto_37
    const/16 v14, 0xd

    goto :goto_38

    :cond_46
    const/16 v8, 0x8

    goto :goto_37

    .line 201
    :goto_38
    invoke-virtual {v11, v14}, Lag;->o(I)V

    .line 202
    invoke-static {v10, v13, v8, v6}, Lmb;->e(IIIZ)Ljava/lang/String;

    move-result-object v6

    .line 203
    invoke-virtual {v11}, Lag;->b()I

    move-result v10

    if-gtz v10, :cond_47

    .line 204
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    .line 205
    :cond_47
    invoke-virtual {v11}, Lag;->n()V

    const/4 v13, 0x4

    .line 206
    invoke-virtual {v11, v13}, Lag;->g(I)I

    move-result v10

    const/4 v13, 0x1

    if-eq v10, v13, :cond_48

    .line 207
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    .line 209
    :cond_48
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-eqz v9, :cond_49

    .line 210
    const-string v9, "Unsupported obu_extension_flag"

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    .line 212
    :cond_49
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    .line 213
    invoke-virtual {v11}, Lag;->n()V

    if-eqz v9, :cond_4a

    const/16 v9, 0x8

    .line 214
    invoke-virtual {v11, v9}, Lag;->g(I)I

    move-result v10

    move/from16 v9, v43

    if-le v10, v9, :cond_4a

    .line 215
    const-string v9, "Excessive obu_size"

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    :cond_4a
    const/4 v9, 0x3

    .line 217
    invoke-virtual {v11, v9}, Lag;->g(I)I

    move-result v10

    .line 218
    invoke-virtual {v11}, Lag;->n()V

    .line 219
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-eqz v9, :cond_4b

    .line 220
    const-string v9, "Unsupported reduced_still_picture_header"

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    .line 222
    :cond_4b
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-eqz v9, :cond_4c

    .line 223
    const-string v9, "Unsupported timing_info_present_flag"

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    .line 225
    :cond_4c
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-eqz v9, :cond_4d

    .line 226
    const-string v9, "Unsupported initial_display_delay_present_flag"

    invoke-static {v1, v9}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto/16 :goto_40

    :cond_4d
    const/4 v1, 0x5

    .line 228
    invoke-virtual {v11, v1}, Lag;->g(I)I

    move-result v9

    const/4 v13, 0x0

    :goto_39
    if-gt v13, v9, :cond_4f

    const/16 v14, 0xc

    .line 229
    invoke-virtual {v11, v14}, Lag;->o(I)V

    .line 230
    invoke-virtual {v11, v1}, Lag;->g(I)I

    move-result v14

    const/4 v1, 0x7

    if-le v14, v1, :cond_4e

    .line 231
    invoke-virtual {v11}, Lag;->n()V

    :cond_4e
    add-int/lit8 v13, v13, 0x1

    const/4 v1, 0x5

    goto :goto_39

    :cond_4f
    const/4 v13, 0x4

    .line 232
    invoke-virtual {v11, v13}, Lag;->g(I)I

    move-result v1

    .line 233
    invoke-virtual {v11, v13}, Lag;->g(I)I

    move-result v9

    const/16 v29, 0x1

    add-int/lit8 v1, v1, 0x1

    .line 234
    invoke-virtual {v11, v1}, Lag;->o(I)V

    add-int/lit8 v9, v9, 0x1

    .line 235
    invoke-virtual {v11, v9}, Lag;->o(I)V

    .line 236
    invoke-virtual {v11}, Lag;->f()Z

    move-result v1

    if-eqz v1, :cond_50

    const/4 v1, 0x7

    .line 237
    invoke-virtual {v11, v1}, Lag;->o(I)V

    goto :goto_3a

    :cond_50
    const/4 v1, 0x7

    .line 238
    :goto_3a
    invoke-virtual {v11, v1}, Lag;->o(I)V

    .line 239
    invoke-virtual {v11}, Lag;->f()Z

    move-result v1

    if-eqz v1, :cond_51

    const/4 v9, 0x2

    .line 240
    invoke-virtual {v11, v9}, Lag;->o(I)V

    .line 241
    :cond_51
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-eqz v9, :cond_52

    const/4 v9, 0x2

    const/4 v13, 0x1

    goto :goto_3b

    :cond_52
    const/4 v13, 0x1

    .line 242
    invoke-virtual {v11, v13}, Lag;->g(I)I

    move-result v9

    :goto_3b
    if-lez v9, :cond_53

    .line 243
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-nez v9, :cond_53

    .line 244
    invoke-virtual {v11, v13}, Lag;->o(I)V

    :cond_53
    if-eqz v1, :cond_54

    const/4 v9, 0x3

    .line 245
    invoke-virtual {v11, v9}, Lag;->o(I)V

    goto :goto_3c

    :cond_54
    const/4 v9, 0x3

    .line 246
    :goto_3c
    invoke-virtual {v11, v9}, Lag;->o(I)V

    .line 247
    invoke-virtual {v11}, Lag;->f()Z

    move-result v1

    const/4 v9, 0x2

    if-ne v10, v9, :cond_55

    if-eqz v1, :cond_55

    .line 248
    invoke-virtual {v11}, Lag;->n()V

    :cond_55
    const/4 v13, 0x1

    if-eq v10, v13, :cond_56

    .line 249
    invoke-virtual {v11}, Lag;->f()Z

    move-result v1

    if-eqz v1, :cond_56

    const/4 v1, 0x1

    goto :goto_3d

    :cond_56
    const/4 v1, 0x0

    .line 250
    :goto_3d
    invoke-virtual {v11}, Lag;->f()Z

    move-result v9

    if-nez v9, :cond_57

    .line 251
    new-instance v1, Lmb;

    invoke-direct {v1, v8, v6}, Lmb;-><init>(ILjava/lang/String;)V

    goto :goto_40

    :cond_57
    const/16 v9, 0x8

    .line 252
    invoke-virtual {v11, v9}, Lag;->g(I)I

    move-result v10

    .line 253
    invoke-virtual {v11, v9}, Lag;->g(I)I

    move-result v13

    .line 254
    invoke-virtual {v11, v9}, Lag;->g(I)I

    move-result v14

    if-nez v1, :cond_58

    const/4 v1, 0x1

    if-ne v10, v1, :cond_59

    const/16 v9, 0xd

    if-ne v13, v9, :cond_59

    if-nez v14, :cond_59

    move v9, v1

    goto :goto_3e

    :cond_58
    const/4 v1, 0x1

    .line 255
    :cond_59
    invoke-virtual {v11, v1}, Lag;->g(I)I

    move-result v29

    move/from16 v9, v29

    .line 256
    :goto_3e
    invoke-static {v10}, Lnh;->f(I)I

    move-result v53

    if-ne v9, v1, :cond_5a

    const/16 v54, 0x1

    goto :goto_3f

    :cond_5a
    const/16 v54, 0x2

    .line 257
    :goto_3f
    invoke-static {v13}, Lnh;->g(I)I

    move-result v55

    .line 258
    new-instance v50, Lmb;

    move-object/from16 v52, v6

    move/from16 v51, v8

    invoke-direct/range {v50 .. v55}, Lmb;-><init>(ILjava/lang/String;III)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2

    move-object/from16 v1, v50

    :goto_40
    if-eqz v1, :cond_5b

    .line 259
    iget v4, v1, Lmb;->a:I

    .line 260
    iget v6, v1, Lmb;->b:I

    .line 261
    iget v8, v1, Lmb;->c:I

    .line 262
    iget v9, v1, Lmb;->d:I

    .line 263
    iget-object v1, v1, Lmb;->e:Ljava/lang/Object;

    move-object/from16 v19, v1

    check-cast v19, Ljava/lang/String;

    move/from16 v36, v4

    move/from16 v37, v36

    move/from16 v33, v6

    move/from16 v34, v8

    goto :goto_41

    :cond_5b
    move/from16 v37, v32

    move/from16 v36, v34

    move/from16 v9, v42

    move/from16 v34, v33

    move/from16 v33, v4

    .line 264
    :goto_41
    const-string v1, "video/av01"

    move-object v10, v1

    move-object/from16 v40, v2

    move/from16 v21, v3

    move-object v6, v7

    move/from16 v42, v9

    move/from16 v47, v12

    goto/16 :goto_36

    :catch_2
    move-exception v0

    .line 265
    const-string v1, "Error parsing AV1 config"

    invoke-static {v1, v0}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    move-result-object v0

    throw v0

    :cond_5c
    const v1, 0x636c6c69

    const/16 v8, 0x19

    if-ne v11, v1, :cond_5e

    if-nez v26, :cond_5d

    .line 266
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_42

    :cond_5d
    move-object/from16 v1, v26

    :goto_42
    const/16 v7, 0x15

    .line 267
    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 268
    invoke-virtual {v0}, Lij0;->q()S

    move-result v7

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 269
    invoke-virtual {v0}, Lij0;->q()S

    move-result v7

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v26, v1

    move-object/from16 v40, v2

    move/from16 v21, v3

    goto/16 :goto_2f

    :cond_5e
    const v1, 0x6d646376

    if-ne v11, v1, :cond_60

    if-nez v26, :cond_5f

    .line 270
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_43

    :cond_5f
    move-object/from16 v1, v26

    .line 271
    :goto_43
    invoke-virtual {v0}, Lij0;->q()S

    move-result v7

    .line 272
    invoke-virtual {v0}, Lij0;->q()S

    move-result v8

    .line 273
    invoke-virtual {v0}, Lij0;->q()S

    move-result v9

    .line 274
    invoke-virtual {v0}, Lij0;->q()S

    move-result v11

    .line 275
    invoke-virtual {v0}, Lij0;->q()S

    move-result v13

    .line 276
    invoke-virtual {v0}, Lij0;->q()S

    move-result v14

    move-object/from16 v21, v2

    .line 277
    invoke-virtual {v0}, Lij0;->q()S

    move-result v2

    move-object/from16 v43, v10

    .line 278
    invoke-virtual {v0}, Lij0;->q()S

    move-result v10

    .line 279
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v36

    .line 280
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v44

    move/from16 v47, v12

    const/4 v12, 0x1

    .line 281
    invoke-virtual {v1, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 282
    invoke-virtual {v1, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 283
    invoke-virtual {v1, v14}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 284
    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 285
    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 286
    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 287
    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 288
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 289
    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v7, 0x2710

    .line 290
    div-long v9, v36, v7

    long-to-int v2, v9

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 291
    div-long v7, v44, v7

    long-to-int v2, v7

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v26, v1

    :goto_44
    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v43

    :goto_45
    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    :goto_46
    move/from16 v21, v3

    goto/16 :goto_30

    :cond_60
    move-object/from16 v21, v2

    move-object/from16 v43, v10

    move/from16 v47, v12

    const v1, 0x64323633

    if-ne v11, v1, :cond_62

    if-nez v43, :cond_61

    const/4 v11, 0x1

    :goto_47
    const/4 v2, 0x0

    goto :goto_48

    :cond_61
    const/4 v11, 0x0

    goto :goto_47

    .line 292
    :goto_48
    invoke-static {v2, v11}, La12;->a(Ljava/lang/String;Z)V

    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v35

    goto :goto_45

    :cond_62
    const/4 v2, 0x0

    const v1, 0x65736473

    if-ne v11, v1, :cond_65

    if-nez v43, :cond_63

    const/4 v11, 0x1

    goto :goto_49

    :cond_63
    const/4 v11, 0x0

    .line 293
    :goto_49
    invoke-static {v2, v11}, La12;->a(Ljava/lang/String;Z)V

    .line 294
    invoke-static {v14, v0}, Lsd;->b(ILij0;)Lpd;

    move-result-object v1

    .line 295
    iget-object v7, v1, Lpd;->c:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .line 296
    iget-object v8, v1, Lpd;->d:Ljava/lang/Object;

    check-cast v8, [B

    if-eqz v8, :cond_64

    .line 297
    invoke-static {v8}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v6

    :cond_64
    move-object/from16 v39, v1

    move-object v10, v7

    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    goto :goto_45

    :cond_65
    const v1, 0x62747274

    if-ne v11, v1, :cond_66

    add-int/lit8 v14, v14, 0x8

    .line 298
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    const/4 v13, 0x4

    .line 299
    invoke-virtual {v0, v13}, Lij0;->G(I)V

    .line 300
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v7

    .line 301
    invoke-virtual {v0}, Lij0;->v()J

    move-result-wide v9

    .line 302
    new-instance v1, Lnd;

    invoke-direct {v1, v9, v10, v7, v8}, Lnd;-><init>(JJ)V

    move-object/from16 v38, v1

    goto :goto_44

    :cond_66
    const v1, 0x70617370

    if-ne v11, v1, :cond_67

    add-int/lit8 v14, v14, 0x8

    .line 303
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    .line 304
    invoke-virtual {v0}, Lij0;->x()I

    move-result v1

    .line 305
    invoke-virtual {v0}, Lij0;->x()I

    move-result v7

    int-to-float v1, v1

    int-to-float v7, v7

    div-float v18, v1, v7

    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v43

    const/4 v2, -0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    const/16 v27, 0x1

    goto/16 :goto_46

    :cond_67
    const v1, 0x73763364

    if-ne v11, v1, :cond_6a

    add-int/lit8 v1, v14, 0x8

    :goto_4a
    sub-int v7, v1, v14

    if-ge v7, v15, :cond_69

    .line 306
    invoke-virtual {v0, v1}, Lij0;->F(I)V

    .line 307
    invoke-virtual {v0}, Lij0;->l()I

    move-result v7

    .line 308
    invoke-virtual {v0}, Lij0;->l()I

    move-result v8

    const v9, 0x70726f6a

    if-ne v8, v9, :cond_68

    .line 309
    iget-object v8, v0, Lij0;->a:[B

    add-int/2addr v7, v1

    .line 310
    invoke-static {v8, v1, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    move-object/from16 v20, v1

    goto/16 :goto_44

    :cond_68
    add-int/2addr v1, v7

    goto :goto_4a

    :cond_69
    move-object/from16 v20, v2

    goto/16 :goto_44

    :cond_6a
    const v1, 0x73743364

    if-ne v11, v1, :cond_70

    .line 311
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    const/4 v9, 0x3

    .line 312
    invoke-virtual {v0, v9}, Lij0;->G(I)V

    if-nez v1, :cond_6e

    .line 313
    invoke-virtual {v0}, Lij0;->t()I

    move-result v1

    if-eqz v1, :cond_6d

    const/4 v13, 0x1

    if-eq v1, v13, :cond_6c

    const/4 v7, 0x2

    if-eq v1, v7, :cond_6b

    if-eq v1, v9, :cond_6f

    goto :goto_4b

    :cond_6b
    const/4 v9, 0x2

    goto :goto_4c

    :cond_6c
    const/4 v9, 0x1

    goto :goto_4c

    :cond_6d
    const/4 v9, 0x0

    goto :goto_4c

    :cond_6e
    :goto_4b
    move v9, v3

    :cond_6f
    :goto_4c
    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v43

    const/4 v2, -0x1

    const/16 v13, 0x8

    move/from16 v21, v9

    move/from16 v34, v33

    const/4 v9, 0x0

    goto/16 :goto_21

    :cond_70
    const v1, 0x61707643

    if-ne v11, v1, :cond_77

    add-int/lit8 v1, v15, -0xc

    .line 314
    new-array v4, v1, [B

    add-int/lit8 v14, v14, 0xc

    .line 315
    invoke-virtual {v0, v14}, Lij0;->F(I)V

    const/4 v9, 0x0

    .line 316
    invoke-virtual {v0, v4, v9, v1}, Lij0;->j([BII)V

    .line 317
    sget-object v6, Ljh;->a:[B

    const/16 v6, 0x11

    if-lt v1, v6, :cond_71

    const/4 v6, 0x1

    goto :goto_4d

    :cond_71
    move v6, v9

    .line 318
    :goto_4d
    const-string v8, "Invalid APV CSD length: %s"

    invoke-static {v8, v1, v6}, Lza2;->d(Ljava/lang/String;IZ)V

    .line 319
    aget-byte v1, v4, v9

    const/4 v13, 0x1

    if-ne v1, v13, :cond_72

    const/4 v6, 0x1

    goto :goto_4e

    :cond_72
    move v6, v9

    :goto_4e
    const-string v8, "Invalid APV CSD version: %s"

    invoke-static {v8, v1, v6}, Lza2;->d(Ljava/lang/String;IZ)V

    const/16 v45, 0x5

    .line 320
    aget-byte v1, v4, v45

    and-int/lit16 v1, v1, 0xff

    const/16 v40, 0x6

    .line 321
    aget-byte v6, v4, v40

    and-int/lit16 v6, v6, 0xff

    const/16 v46, 0x7

    .line 322
    aget-byte v8, v4, v46

    and-int/lit16 v8, v8, 0xff

    .line 323
    sget-object v10, Lb11;->a:Ljava/lang/String;

    .line 324
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 325
    const-string v10, ".apvl"

    const-string v11, ".apvb"

    .line 326
    const-string v12, "apv1.apvf"

    invoke-static {v1, v12, v10, v11, v6}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 327
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 328
    invoke-static {v4}, Lv40;->n(Ljava/lang/Object;)Lzn0;

    move-result-object v6

    .line 329
    new-instance v1, Lij0;

    invoke-direct {v1, v4}, Lij0;-><init>([B)V

    .line 330
    new-instance v8, Lag;

    .line 331
    array-length v10, v4

    invoke-direct {v8, v4, v10}, Lag;-><init>([BI)V

    .line 332
    iget v1, v1, Lij0;->b:I

    const/16 v13, 0x8

    mul-int/2addr v1, v13

    .line 333
    invoke-virtual {v8, v1}, Lag;->m(I)V

    const/4 v1, 0x1

    .line 334
    invoke-virtual {v8, v1}, Lag;->p(I)V

    .line 335
    invoke-virtual {v8, v13}, Lag;->g(I)I

    move-result v4

    move v10, v9

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/16 v33, -0x1

    const/16 v34, -0x1

    const/16 v36, -0x1

    :goto_4f
    if-ge v10, v4, :cond_76

    .line 336
    invoke-virtual {v8, v1}, Lag;->p(I)V

    .line 337
    invoke-virtual {v8, v13}, Lag;->g(I)I

    move-result v14

    move/from16 v28, v12

    move v12, v11

    move v11, v9

    :goto_50
    if-ge v11, v14, :cond_75

    const/4 v2, 0x6

    .line 338
    invoke-virtual {v8, v2}, Lag;->o(I)V

    .line 339
    invoke-virtual {v8}, Lag;->f()Z

    move-result v28

    .line 340
    invoke-virtual {v8}, Lag;->n()V

    .line 341
    invoke-virtual {v8, v7}, Lag;->p(I)V

    const/4 v2, 0x4

    .line 342
    invoke-virtual {v8, v2}, Lag;->o(I)V

    .line 343
    invoke-virtual {v8, v2}, Lag;->g(I)I

    move-result v31

    add-int/lit8 v36, v31, 0x8

    .line 344
    invoke-virtual {v8, v1}, Lag;->p(I)V

    if-eqz v28, :cond_74

    .line 345
    invoke-virtual {v8, v13}, Lag;->g(I)I

    move-result v12

    .line 346
    invoke-virtual {v8, v13}, Lag;->g(I)I

    move-result v28

    .line 347
    invoke-virtual {v8, v1}, Lag;->p(I)V

    .line 348
    invoke-virtual {v8}, Lag;->f()Z

    move-result v31

    .line 349
    invoke-static {v12}, Lnh;->f(I)I

    move-result v12

    if-eqz v31, :cond_73

    move/from16 v31, v1

    goto :goto_51

    :cond_73
    const/16 v31, 0x2

    .line 350
    :goto_51
    invoke-static/range {v28 .. v28}, Lnh;->g(I)I

    move-result v28

    move/from16 v33, v12

    move/from16 v12, v28

    move/from16 v34, v31

    :cond_74
    add-int/lit8 v11, v11, 0x1

    move/from16 v28, v36

    const/4 v2, 0x0

    goto :goto_50

    :cond_75
    const/4 v2, 0x4

    add-int/lit8 v10, v10, 0x1

    move v11, v12

    move/from16 v12, v28

    const/4 v2, 0x0

    goto :goto_4f

    .line 351
    :cond_76
    new-instance v1, Lnh;

    .line 352
    const-string v1, "video/apv"

    move-object v10, v1

    move/from16 v42, v11

    move/from16 v37, v12

    move-object/from16 v40, v21

    const/4 v2, -0x1

    move/from16 v21, v3

    goto/16 :goto_56

    :cond_77
    const/4 v1, 0x1

    const/4 v9, 0x0

    const/16 v13, 0x8

    const v2, 0x636f6c72

    if-ne v11, v2, :cond_7c

    const/4 v2, -0x1

    move/from16 v11, v42

    if-ne v4, v2, :cond_7d

    if-ne v11, v2, :cond_7d

    .line 353
    invoke-virtual {v0}, Lij0;->l()I

    move-result v7

    const v8, 0x6e636c78

    if-eq v7, v8, :cond_79

    const v8, 0x6e636c63

    if-ne v7, v8, :cond_78

    goto :goto_52

    .line 354
    :cond_78
    invoke-static {v7}, Lwd;->b(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "Unsupported color type: "

    invoke-virtual {v7, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v7, "BoxParsers"

    invoke-static {v7, v1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_54

    .line 355
    :cond_79
    :goto_52
    invoke-virtual {v0}, Lij0;->A()I

    move-result v4

    .line 356
    invoke-virtual {v0}, Lij0;->A()I

    move-result v7

    const/4 v8, 0x2

    .line 357
    invoke-virtual {v0, v8}, Lij0;->G(I)V

    const/16 v10, 0x13

    if-ne v15, v10, :cond_7a

    .line 358
    invoke-virtual {v0}, Lij0;->t()I

    move-result v10

    and-int/lit16 v10, v10, 0x80

    if-eqz v10, :cond_7a

    move v10, v1

    goto :goto_53

    :cond_7a
    move v10, v9

    .line 359
    :goto_53
    invoke-static {v4}, Lnh;->f(I)I

    move-result v33

    if-eqz v10, :cond_7b

    move v8, v1

    .line 360
    :cond_7b
    invoke-static {v7}, Lnh;->g(I)I

    move-result v1

    move/from16 v42, v1

    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v43

    move/from16 v21, v3

    move/from16 v34, v8

    goto :goto_56

    :cond_7c
    move/from16 v11, v42

    const/4 v2, -0x1

    :cond_7d
    :goto_54
    move/from16 v42, v11

    move-object/from16 v40, v21

    move/from16 v37, v32

    move/from16 v36, v34

    move-object/from16 v10, v43

    goto/16 :goto_46

    .line 361
    :goto_55
    invoke-static {v0}, Ly71;->B(Lij0;)Ly71;

    move-result-object v17

    goto :goto_54

    :goto_56
    add-int v1, v30, v15

    move/from16 v2, p3

    move v9, v1

    move/from16 p1, v13

    move-object/from16 v13, v35

    move-object/from16 v4, v41

    move/from16 v35, v42

    move/from16 v12, v47

    move/from16 v8, v48

    move/from16 v7, v49

    move/from16 v1, p2

    goto/16 :goto_2

    :cond_7e
    move-object/from16 v41, v4

    move/from16 v49, v7

    move/from16 v48, v8

    move-object/from16 v43, v10

    move/from16 v3, v21

    move/from16 v4, v33

    move/from16 v33, v34

    move/from16 v11, v35

    move/from16 v34, v36

    move/from16 v32, v37

    move-object/from16 v0, v17

    :goto_57
    if-eqz v0, :cond_7f

    .line 362
    iget-object v0, v0, Ly71;->j:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/String;

    const-string v10, "video/dolby-vision"

    :goto_58
    move-object/from16 v0, v19

    goto :goto_59

    :cond_7f
    move-object/from16 v10, v43

    goto :goto_58

    :goto_59
    if-nez v10, :cond_80

    return-void

    .line 363
    :cond_80
    new-instance v1, Lkw;

    invoke-direct {v1}, Lkw;-><init>()V

    move-object/from16 v2, p4

    .line 364
    iget v7, v2, Lrd;->a:I

    .line 365
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Lkw;->a:Ljava/lang/String;

    .line 366
    invoke-static {v10}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Lkw;->n:Ljava/lang/String;

    .line 367
    iput-object v0, v1, Lkw;->j:Ljava/lang/String;

    move/from16 v0, v49

    .line 368
    iput v0, v1, Lkw;->u:I

    move/from16 v0, v48

    .line 369
    iput v0, v1, Lkw;->v:I

    move/from16 v14, v24

    .line 370
    iput v14, v1, Lkw;->x:I

    move/from16 v14, v25

    .line 371
    iput v14, v1, Lkw;->y:I

    move/from16 v0, v18

    .line 372
    iput v0, v1, Lkw;->C:F

    .line 373
    iget v0, v2, Lrd;->c:I

    .line 374
    iput v0, v1, Lkw;->A:I

    .line 375
    iget-boolean v0, v2, Lrd;->d:Z

    .line 376
    iput-boolean v0, v1, Lkw;->B:Z

    move-object/from16 v0, v20

    .line 377
    iput-object v0, v1, Lkw;->D:[B

    .line 378
    iput v3, v1, Lkw;->E:I

    .line 379
    iput-object v6, v1, Lkw;->q:Ljava/util/List;

    move/from16 v14, v22

    .line 380
    iput v14, v1, Lkw;->p:I

    move/from16 v14, v23

    .line 381
    iput v14, v1, Lkw;->G:I

    move-object/from16 v0, v41

    .line 382
    iput-object v0, v1, Lkw;->r:Lgq;

    move-object/from16 v0, p5

    .line 383
    iput-object v0, v1, Lkw;->d:Ljava/lang/String;

    if-eqz v26, :cond_81

    .line 384
    invoke-virtual/range {v26 .. v26}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    move-object/from16 v30, v0

    goto :goto_5a

    :cond_81
    const/16 v30, 0x0

    .line 385
    :goto_5a
    new-instance v26, Lnh;

    move/from16 v27, v4

    move/from16 v29, v11

    move/from16 v28, v33

    move/from16 v31, v34

    invoke-direct/range {v26 .. v32}, Lnh;-><init>(III[BII)V

    move-object/from16 v0, v26

    .line 386
    iput-object v0, v1, Lkw;->F:Lnh;

    move-object/from16 v11, v38

    if-eqz v11, :cond_82

    .line 387
    iget-wide v2, v11, Lnd;->a:J

    .line 388
    invoke-static {v2, v3}, Ld22;->e(J)I

    move-result v0

    .line 389
    iput v0, v1, Lkw;->h:I

    .line 390
    iget-wide v2, v11, Lnd;->b:J

    .line 391
    invoke-static {v2, v3}, Ld22;->e(J)I

    move-result v0

    .line 392
    iput v0, v1, Lkw;->i:I

    goto :goto_5b

    :cond_82
    move-object/from16 v11, v39

    if-eqz v11, :cond_83

    .line 393
    iget-wide v2, v11, Lpd;->a:J

    .line 394
    invoke-static {v2, v3}, Ld22;->e(J)I

    move-result v0

    .line 395
    iput v0, v1, Lkw;->h:I

    .line 396
    iget-wide v2, v11, Lpd;->b:J

    .line 397
    invoke-static {v2, v3}, Ld22;->e(J)I

    move-result v0

    .line 398
    iput v0, v1, Lkw;->i:I

    .line 399
    :cond_83
    :goto_5b
    new-instance v0, Llw;

    invoke-direct {v0, v1}, Llw;-><init>(Lkw;)V

    .line 400
    iput-object v0, v5, Lb6;->d:Ljava/lang/Object;

    return-void
.end method
