.class final Lcom/local/deepseekshell/e;
.super Landroid/widget/PopupWindow;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field private a:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/16 v1, 0x118

    .line 6
    .line 7
    invoke-static {v0, v1}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, -0x2

    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {p0, p1, v0, v1, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    invoke-static {p1}, Lcom/local/deepseekshell/ShellTheme;->watch(Landroid/view/View;)V

    .line 14
    .line 15
    .line 16
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    const/16 v0, 0xa

    .line 33
    .line 34
    invoke-static {p1, v0}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    int-to-float p1, p1

    .line 39
    invoke-virtual {p0, p1}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 43
    .line 44
    .line 45
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/e;->a:Z

    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 13
    .line 14
    .line 15
    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public b(Landroid/view/View;Landroid/view/View;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v2, Landroid/graphics/Rect;

    .line 6
    .line 7
    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, v2}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    const/16 v4, 0xc

    .line 18
    .line 19
    invoke-static {v3, v4}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getWidth()I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    mul-int/lit8 v6, v3, 0x2

    .line 32
    .line 33
    sub-int/2addr v5, v6

    .line 34
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    .line 35
    .line 36
    .line 37
    move-result v15

    .line 38
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    const/high16 v5, 0x40000000    # 2.0f

    .line 43
    .line 44
    invoke-static {v15, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    .line 49
    .line 50
    .line 51
    move-result v7

    .line 52
    sub-int/2addr v7, v6

    .line 53
    const/high16 v6, -0x80000000

    .line 54
    .line 55
    invoke-static {v7, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 56
    .line 57
    .line 58
    move-result v6

    .line 59
    invoke-virtual {v4, v5, v6}, Landroid/view/View;->measure(II)V

    .line 60
    .line 61
    .line 62
    invoke-static/range {p2 .. p2}, Lcom/local/deepseekshell/k1;->b(Landroid/view/View;)Landroid/graphics/Rect;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    iget v5, v4, Landroid/graphics/Rect;->left:I

    .line 67
    .line 68
    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 69
    .line 70
    filled-new-array {v5, v4}, [I

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    iget v5, v2, Landroid/graphics/Rect;->left:I

    .line 75
    .line 76
    add-int v7, v5, v3

    .line 77
    .line 78
    iget v5, v2, Landroid/graphics/Rect;->top:I

    .line 79
    .line 80
    add-int v8, v5, v3

    .line 81
    .line 82
    iget v5, v2, Landroid/graphics/Rect;->right:I

    .line 83
    .line 84
    sub-int v9, v5, v3

    .line 85
    .line 86
    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    .line 87
    .line 88
    sub-int v10, v2, v3

    .line 89
    .line 90
    const/4 v2, 0x0

    .line 91
    aget v11, v4, v2

    .line 92
    .line 93
    const/4 v3, 0x1

    .line 94
    aget v12, v4, v3

    .line 95
    .line 96
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    .line 97
    .line 98
    .line 99
    move-result v13

    .line 100
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    .line 101
    .line 102
    .line 103
    move-result v14

    .line 104
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    .line 109
    .line 110
    .line 111
    move-result v16

    .line 112
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 113
    .line 114
    .line 115
    move-result-object v5

    .line 116
    const/16 v6, 0xa

    .line 117
    .line 118
    invoke-static {v5, v6}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 119
    .line 120
    .line 121
    move-result v17

    .line 122
    invoke-static/range {v7 .. v17}, Lcom/local/deepseekshell/c1;->a(IIIIIIIIIII)Lcom/local/deepseekshell/c1$a;

    .line 123
    .line 124
    .line 125
    move-result-object v5

    .line 126
    iget v6, v5, Lcom/local/deepseekshell/c1$a;->c:I

    .line 127
    .line 128
    invoke-virtual {v0, v6}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 129
    .line 130
    .line 131
    iget v6, v5, Lcom/local/deepseekshell/c1$a;->d:I

    .line 132
    .line 133
    invoke-virtual {v0, v6}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 134
    .line 135
    .line 136
    iget v6, v5, Lcom/local/deepseekshell/c1$a;->a:I

    .line 137
    .line 138
    iget v7, v5, Lcom/local/deepseekshell/c1$a;->b:I

    .line 139
    .line 140
    const/16 v8, 0x33

    .line 141
    .line 142
    invoke-virtual {v0, v1, v8, v6, v7}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    aget v1, v4, v2

    .line 150
    .line 151
    int-to-float v1, v1

    .line 152
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    .line 153
    .line 154
    .line 155
    move-result v2

    .line 156
    int-to-float v2, v2

    .line 157
    const/high16 v6, 0x40000000    # 2.0f

    .line 158
    .line 159
    div-float/2addr v2, v6

    .line 160
    add-float/2addr v2, v1

    .line 161
    iget v1, v5, Lcom/local/deepseekshell/c1$a;->a:I

    .line 162
    .line 163
    int-to-float v1, v1

    .line 164
    sub-float/2addr v2, v1

    .line 165
    aget v1, v4, v3

    .line 166
    .line 167
    int-to-float v1, v1

    .line 168
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    .line 169
    .line 170
    .line 171
    move-result v3

    .line 172
    int-to-float v3, v3

    .line 173
    div-float/2addr v3, v6

    .line 174
    add-float/2addr v3, v1

    .line 175
    iget v1, v5, Lcom/local/deepseekshell/c1$a;->b:I

    .line 176
    .line 177
    int-to-float v1, v1

    .line 178
    sub-float/2addr v3, v1

    .line 179
    invoke-static {v0, v2, v3}, Lcom/local/deepseekshell/k1;->h(Landroid/view/View;FF)V

    .line 180
    .line 181
    .line 182
    return-void
.end method

.method public dismiss()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/e;->a:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/local/deepseekshell/e;->a:Z

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-static {v0}, Lcom/local/deepseekshell/k1;->f(Landroid/view/View;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    new-instance v1, Lcom/local/deepseekshell/d;

    .line 27
    .line 28
    const/4 v2, 0x0

    .line 29
    invoke-direct {v1, p0, v2}, Lcom/local/deepseekshell/d;-><init>(Ljava/lang/Object;I)V

    .line 30
    .line 31
    .line 32
    invoke-static {v0, v1}, Lcom/local/deepseekshell/k1;->i(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 33
    .line 34
    .line 35
    :cond_1
    :goto_0
    return-void
.end method
