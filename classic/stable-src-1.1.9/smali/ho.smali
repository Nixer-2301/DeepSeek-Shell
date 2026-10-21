.class public final synthetic Lho;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lqo;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic c:Ljava/lang/String;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Loo;Ljava/lang/String;[ILandroid/graphics/Point;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lho;->j:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p2, p0, Lho;->c:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lho;->k:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p4, p0, Lho;->l:Ljava/lang/Object;

    .line 11
    .line 12
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lho;->j:Ljava/lang/Object;

    iput-object p2, p0, Lho;->k:Ljava/lang/Object;

    iput-object p3, p0, Lho;->c:Ljava/lang/String;

    iput-object p4, p0, Lho;->l:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public b(ILyy0;[I)Lzn0;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    iget-object v1, v0, Lho;->j:Ljava/lang/Object;

    .line 6
    .line 7
    move-object v5, v1

    .line 8
    check-cast v5, Loo;

    .line 9
    .line 10
    iget-object v1, v0, Lho;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, [I

    .line 13
    .line 14
    iget-object v2, v0, Lho;->l:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Landroid/graphics/Point;

    .line 17
    .line 18
    aget v8, v1, p1

    .line 19
    .line 20
    if-eqz v2, :cond_0

    .line 21
    .line 22
    iget v1, v2, Landroid/graphics/Point;->x:I

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget v1, v5, Lfz0;->e:I

    .line 26
    .line 27
    :goto_0
    if-eqz v2, :cond_1

    .line 28
    .line 29
    iget v2, v2, Landroid/graphics/Point;->y:I

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_1
    iget v2, v5, Lfz0;->f:I

    .line 33
    .line 34
    :goto_1
    iget-boolean v4, v5, Lfz0;->h:Z

    .line 35
    .line 36
    const v10, 0x7fffffff

    .line 37
    .line 38
    .line 39
    if-eq v1, v10, :cond_9

    .line 40
    .line 41
    if-ne v2, v10, :cond_2

    .line 42
    .line 43
    goto/16 :goto_7

    .line 44
    .line 45
    :cond_2
    move v7, v10

    .line 46
    const/4 v6, 0x0

    .line 47
    :goto_2
    iget v9, v3, Lyy0;->a:I

    .line 48
    .line 49
    if-ge v6, v9, :cond_8

    .line 50
    .line 51
    iget-object v9, v3, Lyy0;->d:[Llw;

    .line 52
    .line 53
    aget-object v9, v9, v6

    .line 54
    .line 55
    iget v13, v9, Llw;->v:I

    .line 56
    .line 57
    iget v14, v9, Llw;->w:I

    .line 58
    .line 59
    if-lez v13, :cond_7

    .line 60
    .line 61
    if-lez v14, :cond_7

    .line 62
    .line 63
    if-eqz v4, :cond_5

    .line 64
    .line 65
    if-le v13, v14, :cond_3

    .line 66
    .line 67
    const/4 v15, 0x1

    .line 68
    goto :goto_3

    .line 69
    :cond_3
    const/4 v15, 0x0

    .line 70
    :goto_3
    if-le v1, v2, :cond_4

    .line 71
    .line 72
    const/4 v11, 0x1

    .line 73
    goto :goto_4

    .line 74
    :cond_4
    const/4 v11, 0x0

    .line 75
    :goto_4
    if-eq v15, v11, :cond_5

    .line 76
    .line 77
    move v11, v1

    .line 78
    move v15, v2

    .line 79
    goto :goto_5

    .line 80
    :cond_5
    move v15, v1

    .line 81
    move v11, v2

    .line 82
    :goto_5
    mul-int v12, v13, v11

    .line 83
    .line 84
    mul-int v10, v14, v15

    .line 85
    .line 86
    if-lt v12, v10, :cond_6

    .line 87
    .line 88
    new-instance v11, Landroid/graphics/Point;

    .line 89
    .line 90
    invoke-static {v10, v13}, Lb11;->f(II)I

    .line 91
    .line 92
    .line 93
    move-result v10

    .line 94
    invoke-direct {v11, v15, v10}, Landroid/graphics/Point;-><init>(II)V

    .line 95
    .line 96
    .line 97
    goto :goto_6

    .line 98
    :cond_6
    new-instance v10, Landroid/graphics/Point;

    .line 99
    .line 100
    invoke-static {v12, v14}, Lb11;->f(II)I

    .line 101
    .line 102
    .line 103
    move-result v12

    .line 104
    invoke-direct {v10, v12, v11}, Landroid/graphics/Point;-><init>(II)V

    .line 105
    .line 106
    .line 107
    move-object v11, v10

    .line 108
    :goto_6
    iget v9, v9, Llw;->v:I

    .line 109
    .line 110
    mul-int v10, v9, v14

    .line 111
    .line 112
    iget v12, v11, Landroid/graphics/Point;->x:I

    .line 113
    .line 114
    int-to-float v12, v12

    .line 115
    const v13, 0x3f7ae148    # 0.98f

    .line 116
    .line 117
    .line 118
    mul-float/2addr v12, v13

    .line 119
    float-to-int v12, v12

    .line 120
    if-lt v9, v12, :cond_7

    .line 121
    .line 122
    iget v9, v11, Landroid/graphics/Point;->y:I

    .line 123
    .line 124
    int-to-float v9, v9

    .line 125
    mul-float/2addr v9, v13

    .line 126
    float-to-int v9, v9

    .line 127
    if-lt v14, v9, :cond_7

    .line 128
    .line 129
    if-ge v10, v7, :cond_7

    .line 130
    .line 131
    move v7, v10

    .line 132
    :cond_7
    add-int/lit8 v6, v6, 0x1

    .line 133
    .line 134
    const v10, 0x7fffffff

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_8
    move v10, v7

    .line 139
    goto :goto_8

    .line 140
    :cond_9
    :goto_7
    const v10, 0x7fffffff

    .line 141
    .line 142
    .line 143
    :goto_8
    invoke-static {}, Lv40;->i()Lr40;

    .line 144
    .line 145
    .line 146
    move-result-object v11

    .line 147
    const/4 v4, 0x0

    .line 148
    :goto_9
    iget v1, v3, Lyy0;->a:I

    .line 149
    .line 150
    if-ge v4, v1, :cond_e

    .line 151
    .line 152
    iget-object v1, v3, Lyy0;->d:[Llw;

    .line 153
    .line 154
    aget-object v1, v1, v4

    .line 155
    .line 156
    iget v2, v1, Llw;->v:I

    .line 157
    .line 158
    const/4 v6, -0x1

    .line 159
    if-eq v2, v6, :cond_b

    .line 160
    .line 161
    iget v1, v1, Llw;->w:I

    .line 162
    .line 163
    if-ne v1, v6, :cond_a

    .line 164
    .line 165
    goto :goto_b

    .line 166
    :cond_a
    mul-int/2addr v2, v1

    .line 167
    :goto_a
    const v12, 0x7fffffff

    .line 168
    .line 169
    .line 170
    goto :goto_c

    .line 171
    :cond_b
    :goto_b
    move v2, v6

    .line 172
    goto :goto_a

    .line 173
    :goto_c
    if-eq v10, v12, :cond_d

    .line 174
    .line 175
    if-eq v2, v6, :cond_c

    .line 176
    .line 177
    if-gt v2, v10, :cond_c

    .line 178
    .line 179
    goto :goto_d

    .line 180
    :cond_c
    const/4 v9, 0x0

    .line 181
    goto :goto_e

    .line 182
    :cond_d
    :goto_d
    const/4 v9, 0x1

    .line 183
    :goto_e
    new-instance v1, Lso;

    .line 184
    .line 185
    aget v6, p3, v4

    .line 186
    .line 187
    iget-object v7, v0, Lho;->c:Ljava/lang/String;

    .line 188
    .line 189
    move/from16 v2, p1

    .line 190
    .line 191
    invoke-direct/range {v1 .. v9}, Lso;-><init>(ILyy0;ILoo;ILjava/lang/String;IZ)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v11, v1}, Ln40;->b(Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    add-int/lit8 v4, v4, 0x1

    .line 198
    .line 199
    move-object/from16 v3, p2

    .line 200
    .line 201
    goto :goto_9

    .line 202
    :cond_e
    invoke-virtual {v11}, Lr40;->f()Lzn0;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    return-object v0
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3

    .line 1
    iget-object v0, p0, Lho;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 4
    .line 5
    iget-object v1, p0, Lho;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    iget-object v2, p0, Lho;->l:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Ljava/lang/String;

    .line 12
    .line 13
    check-cast p1, Ljava/lang/Long;

    .line 14
    .line 15
    iget-object p0, p0, Lho;->c:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {v0, v1, p0, v2, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->b(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method
