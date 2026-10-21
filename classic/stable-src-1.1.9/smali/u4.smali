.class public final Lu4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lei0;


# instance fields
.field public final synthetic a:Lf5;


# direct methods
.method public constructor <init>(Lf5;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lu4;->a:Lf5;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Ly51;)Ly51;
    .locals 14

    .line 1
    invoke-virtual/range {p2 .. p2}, Ly51;->d()I

    .line 2
    .line 3
    .line 4
    move-result v1

    .line 5
    iget-object p0, p0, Lu4;->a:Lf5;

    .line 6
    .line 7
    iget-object v2, p0, Lf5;->m:Landroid/content/Context;

    .line 8
    .line 9
    invoke-virtual/range {p2 .. p2}, Ly51;->d()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    iget-object v0, p0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 14
    .line 15
    const/16 v4, 0x8

    .line 16
    .line 17
    const/4 v5, 0x0

    .line 18
    if-eqz v0, :cond_f

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 25
    .line 26
    if-eqz v0, :cond_f

    .line 27
    .line 28
    iget-object v0, p0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    move-object v6, v0

    .line 35
    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 36
    .line 37
    iget-object v0, p0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 38
    .line 39
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const/4 v7, 0x1

    .line 44
    if-eqz v0, :cond_d

    .line 45
    .line 46
    iget-object v0, p0, Lf5;->d0:Landroid/graphics/Rect;

    .line 47
    .line 48
    if-nez v0, :cond_0

    .line 49
    .line 50
    new-instance v0, Landroid/graphics/Rect;

    .line 51
    .line 52
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 53
    .line 54
    .line 55
    iput-object v0, p0, Lf5;->d0:Landroid/graphics/Rect;

    .line 56
    .line 57
    new-instance v0, Landroid/graphics/Rect;

    .line 58
    .line 59
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object v0, p0, Lf5;->e0:Landroid/graphics/Rect;

    .line 63
    .line 64
    :cond_0
    iget-object v8, p0, Lf5;->d0:Landroid/graphics/Rect;

    .line 65
    .line 66
    iget-object v0, p0, Lf5;->e0:Landroid/graphics/Rect;

    .line 67
    .line 68
    invoke-virtual/range {p2 .. p2}, Ly51;->b()I

    .line 69
    .line 70
    .line 71
    move-result v9

    .line 72
    invoke-virtual/range {p2 .. p2}, Ly51;->d()I

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    invoke-virtual/range {p2 .. p2}, Ly51;->c()I

    .line 77
    .line 78
    .line 79
    move-result v11

    .line 80
    invoke-virtual/range {p2 .. p2}, Ly51;->a()I

    .line 81
    .line 82
    .line 83
    move-result v12

    .line 84
    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/graphics/Rect;->set(IIII)V

    .line 85
    .line 86
    .line 87
    iget-object v9, p0, Lf5;->B:Landroid/view/ViewGroup;

    .line 88
    .line 89
    sget-object v10, Lj31;->a:Ljava/lang/reflect/Method;

    .line 90
    .line 91
    if-eqz v10, :cond_1

    .line 92
    .line 93
    :try_start_0
    filled-new-array {v8, v0}, [Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    .line 99
    .line 100
    goto :goto_0

    .line 101
    :catch_0
    move-exception v0

    .line 102
    const-string v9, "ViewUtils"

    .line 103
    .line 104
    const-string v10, "Could not invoke computeFitSystemWindows"

    .line 105
    .line 106
    invoke-static {v9, v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    .line 108
    .line 109
    :cond_1
    :goto_0
    iget v0, v8, Landroid/graphics/Rect;->top:I

    .line 110
    .line 111
    iget v9, v8, Landroid/graphics/Rect;->left:I

    .line 112
    .line 113
    iget v8, v8, Landroid/graphics/Rect;->right:I

    .line 114
    .line 115
    iget-object v10, p0, Lf5;->B:Landroid/view/ViewGroup;

    .line 116
    .line 117
    sget-object v11, Lt21;->a:Ljava/util/WeakHashMap;

    .line 118
    .line 119
    invoke-static {v10}, Ln21;->a(Landroid/view/View;)Ly51;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    if-nez v10, :cond_2

    .line 124
    .line 125
    move v11, v5

    .line 126
    goto :goto_1

    .line 127
    :cond_2
    invoke-virtual {v10}, Ly51;->b()I

    .line 128
    .line 129
    .line 130
    move-result v11

    .line 131
    :goto_1
    if-nez v10, :cond_3

    .line 132
    .line 133
    move v10, v5

    .line 134
    goto :goto_2

    .line 135
    :cond_3
    invoke-virtual {v10}, Ly51;->c()I

    .line 136
    .line 137
    .line 138
    move-result v10

    .line 139
    :goto_2
    iget v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 140
    .line 141
    if-ne v12, v0, :cond_5

    .line 142
    .line 143
    iget v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 144
    .line 145
    if-ne v12, v9, :cond_5

    .line 146
    .line 147
    iget v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 148
    .line 149
    if-eq v12, v8, :cond_4

    .line 150
    .line 151
    goto :goto_3

    .line 152
    :cond_4
    move v8, v5

    .line 153
    goto :goto_4

    .line 154
    :cond_5
    :goto_3
    iput v0, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 155
    .line 156
    iput v9, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 157
    .line 158
    iput v8, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 159
    .line 160
    move v8, v7

    .line 161
    :goto_4
    if-lez v0, :cond_6

    .line 162
    .line 163
    iget-object v0, p0, Lf5;->D:Landroid/view/View;

    .line 164
    .line 165
    if-nez v0, :cond_6

    .line 166
    .line 167
    new-instance v0, Landroid/view/View;

    .line 168
    .line 169
    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 170
    .line 171
    .line 172
    iput-object v0, p0, Lf5;->D:Landroid/view/View;

    .line 173
    .line 174
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 175
    .line 176
    .line 177
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 178
    .line 179
    iget v9, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 180
    .line 181
    const/16 v12, 0x33

    .line 182
    .line 183
    const/4 v13, -0x1

    .line 184
    invoke-direct {v0, v13, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 185
    .line 186
    .line 187
    iput v11, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 188
    .line 189
    iput v10, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 190
    .line 191
    iget-object v9, p0, Lf5;->B:Landroid/view/ViewGroup;

    .line 192
    .line 193
    iget-object v10, p0, Lf5;->D:Landroid/view/View;

    .line 194
    .line 195
    invoke-virtual {v9, v10, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 196
    .line 197
    .line 198
    goto :goto_5

    .line 199
    :cond_6
    iget-object v0, p0, Lf5;->D:Landroid/view/View;

    .line 200
    .line 201
    if-eqz v0, :cond_8

    .line 202
    .line 203
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 208
    .line 209
    iget v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 210
    .line 211
    iget v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 212
    .line 213
    if-ne v9, v12, :cond_7

    .line 214
    .line 215
    iget v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 216
    .line 217
    if-ne v9, v11, :cond_7

    .line 218
    .line 219
    iget v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 220
    .line 221
    if-eq v9, v10, :cond_8

    .line 222
    .line 223
    :cond_7
    iput v12, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 224
    .line 225
    iput v11, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 226
    .line 227
    iput v10, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 228
    .line 229
    iget-object v9, p0, Lf5;->D:Landroid/view/View;

    .line 230
    .line 231
    invoke-virtual {v9, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    .line 233
    .line 234
    :cond_8
    :goto_5
    iget-object v0, p0, Lf5;->D:Landroid/view/View;

    .line 235
    .line 236
    if-eqz v0, :cond_9

    .line 237
    .line 238
    goto :goto_6

    .line 239
    :cond_9
    move v7, v5

    .line 240
    :goto_6
    if-eqz v7, :cond_b

    .line 241
    .line 242
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-eqz v0, :cond_b

    .line 247
    .line 248
    iget-object v0, p0, Lf5;->D:Landroid/view/View;

    .line 249
    .line 250
    invoke-virtual {v0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    .line 251
    .line 252
    .line 253
    move-result v9

    .line 254
    and-int/lit16 v9, v9, 0x2000

    .line 255
    .line 256
    if-eqz v9, :cond_a

    .line 257
    .line 258
    sget v9, Ltm0;->abc_decor_view_status_guard_light:I

    .line 259
    .line 260
    invoke-virtual {v2, v9}, Landroid/content/Context;->getColor(I)I

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    goto :goto_7

    .line 265
    :cond_a
    sget v9, Ltm0;->abc_decor_view_status_guard:I

    .line 266
    .line 267
    invoke-virtual {v2, v9}, Landroid/content/Context;->getColor(I)I

    .line 268
    .line 269
    .line 270
    move-result v2

    .line 271
    :goto_7
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 272
    .line 273
    .line 274
    :cond_b
    iget-boolean v0, p0, Lf5;->I:Z

    .line 275
    .line 276
    if-nez v0, :cond_c

    .line 277
    .line 278
    if-eqz v7, :cond_c

    .line 279
    .line 280
    move v3, v5

    .line 281
    :cond_c
    move v0, v7

    .line 282
    move v7, v8

    .line 283
    goto :goto_8

    .line 284
    :cond_d
    iget v0, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 285
    .line 286
    if-eqz v0, :cond_e

    .line 287
    .line 288
    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 289
    .line 290
    move v0, v5

    .line 291
    goto :goto_8

    .line 292
    :cond_e
    move v0, v5

    .line 293
    move v7, v0

    .line 294
    :goto_8
    if-eqz v7, :cond_10

    .line 295
    .line 296
    iget-object v2, p0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 297
    .line 298
    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    .line 300
    .line 301
    goto :goto_9

    .line 302
    :cond_f
    move v0, v5

    .line 303
    :cond_10
    :goto_9
    iget-object p0, p0, Lf5;->D:Landroid/view/View;

    .line 304
    .line 305
    if-eqz p0, :cond_12

    .line 306
    .line 307
    if-eqz v0, :cond_11

    .line 308
    .line 309
    move v4, v5

    .line 310
    :cond_11
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 311
    .line 312
    .line 313
    :cond_12
    if-eq v1, v3, :cond_13

    .line 314
    .line 315
    invoke-virtual/range {p2 .. p2}, Ly51;->b()I

    .line 316
    .line 317
    .line 318
    move-result p0

    .line 319
    invoke-virtual/range {p2 .. p2}, Ly51;->c()I

    .line 320
    .line 321
    .line 322
    move-result v0

    .line 323
    invoke-virtual/range {p2 .. p2}, Ly51;->a()I

    .line 324
    .line 325
    .line 326
    move-result v1

    .line 327
    move-object/from16 v2, p2

    .line 328
    .line 329
    invoke-virtual {v2, p0, v3, v0, v1}, Ly51;->f(IIII)Ly51;

    .line 330
    .line 331
    .line 332
    move-result-object p0

    .line 333
    goto :goto_a

    .line 334
    :cond_13
    move-object/from16 v2, p2

    .line 335
    .line 336
    move-object p0, v2

    .line 337
    :goto_a
    invoke-static {p1, p0}, Lt21;->g(Landroid/view/View;Ly51;)Ly51;

    .line 338
    .line 339
    .line 340
    move-result-object p0

    .line 341
    return-object p0
.end method
