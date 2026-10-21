.class final Lcom/local/deepseekshell/b1;
.super Landroid/app/AlertDialog;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/b1$b;
    }
.end annotation


# instance fields
.field private final c:Lcom/local/deepseekshell/MainActivity;

.field private final j:Lcom/local/deepseekshell/b1$b;

.field private k:Landroid/widget/LinearLayout;

.field private l:Landroid/widget/LinearLayout;

.field private m:Landroid/widget/LinearLayout;

.field private n:Landroid/view/View;

.field private o:Landroid/widget/ListView;

.field private p:Landroid/widget/Button;

.field private q:Landroid/widget/Button;

.field private r:Z

.field private s:Z

.field private t:Z

.field private final u:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# direct methods
.method private constructor <init>(Lcom/local/deepseekshell/b1$b;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lcom/local/deepseekshell/b1$b;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lcom/local/deepseekshell/x0;

    .line 7
    .line 8
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/x0;-><init>(Lcom/local/deepseekshell/b1;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/local/deepseekshell/b1;->u:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 12
    .line 13
    iget-object v0, p1, Lcom/local/deepseekshell/b1$b;->a:Lcom/local/deepseekshell/MainActivity;

    .line 14
    .line 15
    iput-object v0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 16
    .line 17
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 18
    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/b1$b;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/b1;-><init>(Lcom/local/deepseekshell/b1$b;)V

    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/b1;Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/b1;->j(Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lcom/local/deepseekshell/b1;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/b1;->k(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/b1;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/local/deepseekshell/b1;->l(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic e(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic f(Lcom/local/deepseekshell/b1;I)I
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private g(Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;I)Landroid/widget/Button;
    .locals 2

    .line 1
    new-instance v0, Landroid/widget/Button;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 6
    .line 7
    .line 8
    invoke-static {v0, p2}, Lcom/local/deepseekshell/k1;->c(Landroid/widget/Button;Z)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    .line 13
    .line 14
    new-instance p1, Lcom/local/deepseekshell/y0;

    .line 15
    .line 16
    invoke-direct {p1, p0, p3, p4}, Lcom/local/deepseekshell/y0;-><init>(Lcom/local/deepseekshell/b1;Landroid/content/DialogInterface$OnClickListener;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    .line 21
    .line 22
    return-object v0
.end method

.method private i(I)I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method private synthetic j(Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V
    .locals 0

    .line 1
    iget-boolean p3, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 2
    .line 3
    if-eqz p3, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    if-eqz p1, :cond_1

    .line 7
    .line 8
    invoke-interface {p1, p0, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 9
    .line 10
    .line 11
    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1;->dismiss()V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private synthetic k(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Dialog;->cancel()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic l(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 7
    .line 8
    iget-object p1, p1, Lcom/local/deepseekshell/b1$b;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 9
    .line 10
    if-eqz p1, :cond_1

    .line 11
    .line 12
    invoke-interface {p1, p0, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 13
    .line 14
    .line 15
    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1;->dismiss()V

    .line 16
    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    invoke-super {p0}, Landroid/app/Dialog;->isShowing()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 14
    .line 15
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 16
    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_2

    .line 26
    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 37
    .line 38
    invoke-static {v0}, Lcom/local/deepseekshell/k1;->f(Landroid/view/View;)V

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 42
    .line 43
    new-instance v1, Lcom/local/deepseekshell/z0;

    .line 44
    .line 45
    const/4 v2, 0x0

    .line 46
    invoke-direct {v1, p0, v2}, Lcom/local/deepseekshell/z0;-><init>(Lcom/local/deepseekshell/b1;I)V

    .line 47
    .line 48
    .line 49
    invoke-static {v0, v1}, Lcom/local/deepseekshell/k1;->i(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1;->h()V

    .line 54
    .line 55
    .line 56
    :cond_3
    :goto_1
    return-void
.end method

.method public getButton(I)Landroid/widget/Button;
    .locals 1

    .line 1
    const/4 v0, -0x1

    .line 2
    if-ne p1, v0, :cond_0

    .line 3
    .line 4
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->p:Landroid/widget/Button;

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    const/4 v0, -0x2

    .line 8
    if-ne p1, v0, :cond_1

    .line 9
    .line 10
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->q:Landroid/widget/Button;

    .line 11
    .line 12
    return-object p0

    .line 13
    :cond_1
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method

.method public getListView()Landroid/widget/ListView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 2
    .line 3
    return-object p0
.end method

.method public h()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 3
    .line 4
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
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
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iget-object v1, p0, Lcom/local/deepseekshell/b1;->u:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 36
    .line 37
    .line 38
    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0}, Landroid/app/Dialog;->isShowing()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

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

.method public m()V
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 4
    .line 5
    if-eqz v0, :cond_b

    .line 6
    .line 7
    iget-boolean v0, v1, Lcom/local/deepseekshell/b1;->r:Z

    .line 8
    .line 9
    if-nez v0, :cond_b

    .line 10
    .line 11
    iget-boolean v0, v1, Lcom/local/deepseekshell/b1;->s:Z

    .line 12
    .line 13
    if-nez v0, :cond_b

    .line 14
    .line 15
    invoke-super {v1}, Landroid/app/Dialog;->isShowing()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    goto/16 :goto_5

    .line 22
    .line 23
    :cond_0
    const/4 v0, 0x1

    .line 24
    iput-boolean v0, v1, Lcom/local/deepseekshell/b1;->s:Z

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    :try_start_0
    new-instance v3, Landroid/graphics/Rect;

    .line 28
    .line 29
    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 30
    .line 31
    .line 32
    iget-object v4, v1, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 33
    .line 34
    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v4, v3}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 43
    .line 44
    .line 45
    new-instance v4, Landroid/graphics/Rect;

    .line 46
    .line 47
    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 55
    .line 56
    .line 57
    move-result-object v5

    .line 58
    invoke-virtual {v5, v4}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    .line 62
    .line 63
    .line 64
    move-result v5

    .line 65
    const/16 v6, 0xb4

    .line 66
    .line 67
    invoke-direct {v1, v6}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    if-le v5, v6, :cond_1

    .line 72
    .line 73
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 74
    .line 75
    iget v5, v3, Landroid/graphics/Rect;->bottom:I

    .line 76
    .line 77
    if-ge v4, v5, :cond_1

    .line 78
    .line 79
    iput v4, v3, Landroid/graphics/Rect;->bottom:I

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :catchall_0
    move-exception v0

    .line 83
    goto/16 :goto_4

    .line 84
    .line 85
    :cond_1
    :goto_0
    const/16 v4, 0xc

    .line 86
    .line 87
    invoke-direct {v1, v4}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 88
    .line 89
    .line 90
    move-result v4

    .line 91
    const/16 v5, 0x168

    .line 92
    .line 93
    invoke-direct {v1, v5}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    .line 98
    .line 99
    .line 100
    move-result v6

    .line 101
    mul-int/lit8 v7, v4, 0x2

    .line 102
    .line 103
    sub-int/2addr v6, v7

    .line 104
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    .line 105
    .line 106
    .line 107
    move-result v5

    .line 108
    const/16 v6, 0x78

    .line 109
    .line 110
    invoke-direct {v1, v6}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 111
    .line 112
    .line 113
    move-result v6

    .line 114
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    .line 115
    .line 116
    .line 117
    move-result v8

    .line 118
    sub-int/2addr v8, v7

    .line 119
    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    .line 120
    .line 121
    .line 122
    move-result v6

    .line 123
    iget-object v7, v1, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 124
    .line 125
    const/high16 v8, 0x40000000    # 2.0f

    .line 126
    .line 127
    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 128
    .line 129
    .line 130
    move-result v9

    .line 131
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 132
    .line 133
    .line 134
    move-result v10

    .line 135
    invoke-virtual {v7, v9, v10}, Landroid/view/View;->measure(II)V

    .line 136
    .line 137
    .line 138
    iget-object v7, v1, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 139
    .line 140
    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 141
    .line 142
    .line 143
    move-result v9

    .line 144
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 145
    .line 146
    .line 147
    move-result v10

    .line 148
    invoke-virtual {v7, v9, v10}, Landroid/view/View;->measure(II)V

    .line 149
    .line 150
    .line 151
    iget-object v7, v1, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 152
    .line 153
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    .line 154
    .line 155
    .line 156
    move-result v7

    .line 157
    iget-object v9, v1, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 158
    .line 159
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 160
    .line 161
    .line 162
    move-result-object v9

    .line 163
    if-nez v9, :cond_2

    .line 164
    .line 165
    const/16 v9, 0x8

    .line 166
    .line 167
    invoke-direct {v1, v9}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 168
    .line 169
    .line 170
    move-result v9

    .line 171
    goto :goto_1

    .line 172
    :cond_2
    iget-object v9, v1, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 173
    .line 174
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    .line 175
    .line 176
    .line 177
    move-result v9

    .line 178
    :goto_1
    add-int/2addr v7, v9

    .line 179
    iget-object v9, v1, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 180
    .line 181
    if-eqz v9, :cond_3

    .line 182
    .line 183
    const/16 v8, 0x34

    .line 184
    .line 185
    invoke-direct {v1, v8}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 186
    .line 187
    .line 188
    move-result v8

    .line 189
    iget-object v9, v1, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 190
    .line 191
    iget-object v9, v9, Lcom/local/deepseekshell/b1$b;->k:[Ljava/lang/String;

    .line 192
    .line 193
    array-length v9, v9

    .line 194
    mul-int/2addr v8, v9

    .line 195
    const/4 v9, 0x4

    .line 196
    invoke-direct {v1, v9}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 197
    .line 198
    .line 199
    move-result v9

    .line 200
    add-int/2addr v8, v9

    .line 201
    goto :goto_2

    .line 202
    :cond_3
    iget-object v9, v1, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 203
    .line 204
    instance-of v10, v9, Landroid/widget/ScrollView;

    .line 205
    .line 206
    if-eqz v10, :cond_5

    .line 207
    .line 208
    check-cast v9, Landroid/widget/ScrollView;

    .line 209
    .line 210
    invoke-virtual {v9, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 211
    .line 212
    .line 213
    move-result-object v9

    .line 214
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    .line 215
    .line 216
    .line 217
    move-result v10

    .line 218
    if-ne v10, v5, :cond_4

    .line 219
    .line 220
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    .line 221
    .line 222
    .line 223
    move-result v10

    .line 224
    if-lez v10, :cond_4

    .line 225
    .line 226
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    .line 227
    .line 228
    .line 229
    move-result v8

    .line 230
    goto :goto_2

    .line 231
    :cond_4
    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 232
    .line 233
    .line 234
    move-result v8

    .line 235
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 236
    .line 237
    .line 238
    move-result v10

    .line 239
    invoke-virtual {v9, v8, v10}, Landroid/view/View;->measure(II)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    .line 243
    .line 244
    .line 245
    move-result v8

    .line 246
    goto :goto_2

    .line 247
    :cond_5
    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 248
    .line 249
    .line 250
    move-result v8

    .line 251
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 252
    .line 253
    .line 254
    move-result v10

    .line 255
    invoke-virtual {v9, v8, v10}, Landroid/view/View;->measure(II)V

    .line 256
    .line 257
    .line 258
    iget-object v8, v1, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 259
    .line 260
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredHeight()I

    .line 261
    .line 262
    .line 263
    move-result v8

    .line 264
    :goto_2
    const/16 v9, 0x30

    .line 265
    .line 266
    invoke-direct {v1, v9}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 267
    .line 268
    .line 269
    move-result v9

    .line 270
    sub-int v10, v6, v7

    .line 271
    .line 272
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    .line 273
    .line 274
    .line 275
    move-result v9

    .line 276
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    .line 277
    .line 278
    .line 279
    move-result v8

    .line 280
    add-int/2addr v7, v8

    .line 281
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    .line 282
    .line 283
    .line 284
    move-result v17

    .line 285
    iget-object v6, v1, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 286
    .line 287
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 288
    .line 289
    .line 290
    move-result-object v6

    .line 291
    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 292
    .line 293
    if-eq v6, v8, :cond_6

    .line 294
    .line 295
    iget-object v6, v1, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 296
    .line 297
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 298
    .line 299
    .line 300
    move-result-object v6

    .line 301
    iput v8, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 302
    .line 303
    iget-object v6, v1, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 304
    .line 305
    invoke-virtual {v6}, Landroid/view/View;->requestLayout()V

    .line 306
    .line 307
    .line 308
    :cond_6
    iget-object v6, v1, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 309
    .line 310
    iget-object v6, v6, Lcom/local/deepseekshell/b1$b;->b:Ljava/util/function/Supplier;

    .line 311
    .line 312
    invoke-interface {v6}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v6

    .line 316
    check-cast v6, Landroid/view/View;

    .line 317
    .line 318
    const/4 v7, 0x2

    .line 319
    new-array v7, v7, [I

    .line 320
    .line 321
    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    .line 322
    .line 323
    .line 324
    move-result v8

    .line 325
    aput v8, v7, v2

    .line 326
    .line 327
    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    .line 328
    .line 329
    .line 330
    move-result v8

    .line 331
    aput v8, v7, v0

    .line 332
    .line 333
    if-eqz v6, :cond_7

    .line 334
    .line 335
    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    .line 336
    .line 337
    .line 338
    move-result v8

    .line 339
    if-eqz v8, :cond_7

    .line 340
    .line 341
    invoke-static {v6}, Lcom/local/deepseekshell/k1;->b(Landroid/view/View;)Landroid/graphics/Rect;

    .line 342
    .line 343
    .line 344
    move-result-object v6

    .line 345
    iget v8, v6, Landroid/graphics/Rect;->left:I

    .line 346
    .line 347
    aput v8, v7, v2

    .line 348
    .line 349
    iget v8, v6, Landroid/graphics/Rect;->top:I

    .line 350
    .line 351
    aput v8, v7, v0

    .line 352
    .line 353
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    .line 354
    .line 355
    .line 356
    move-result v8

    .line 357
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    .line 358
    .line 359
    .line 360
    move-result v6

    .line 361
    move v15, v6

    .line 362
    move v14, v8

    .line 363
    goto :goto_3

    .line 364
    :cond_7
    move v14, v2

    .line 365
    move v15, v14

    .line 366
    :goto_3
    iget v6, v3, Landroid/graphics/Rect;->left:I

    .line 367
    .line 368
    add-int v8, v6, v4

    .line 369
    .line 370
    iget v6, v3, Landroid/graphics/Rect;->top:I

    .line 371
    .line 372
    add-int v9, v6, v4

    .line 373
    .line 374
    iget v6, v3, Landroid/graphics/Rect;->right:I

    .line 375
    .line 376
    sub-int v10, v6, v4

    .line 377
    .line 378
    iget v6, v3, Landroid/graphics/Rect;->bottom:I

    .line 379
    .line 380
    sub-int v11, v6, v4

    .line 381
    .line 382
    aget v12, v7, v2

    .line 383
    .line 384
    aget v13, v7, v0

    .line 385
    .line 386
    const/16 v4, 0xa

    .line 387
    .line 388
    invoke-direct {v1, v4}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 389
    .line 390
    .line 391
    move-result v18

    .line 392
    move/from16 v16, v5

    .line 393
    .line 394
    invoke-static/range {v8 .. v18}, Lcom/local/deepseekshell/c1;->a(IIIIIIIIIII)Lcom/local/deepseekshell/c1$a;

    .line 395
    .line 396
    .line 397
    move-result-object v4

    .line 398
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 399
    .line 400
    .line 401
    move-result-object v5

    .line 402
    invoke-virtual {v5}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 403
    .line 404
    .line 405
    move-result-object v5

    .line 406
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 407
    .line 408
    iget v8, v4, Lcom/local/deepseekshell/c1$a;->c:I

    .line 409
    .line 410
    if-ne v6, v8, :cond_8

    .line 411
    .line 412
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 413
    .line 414
    iget v9, v4, Lcom/local/deepseekshell/c1$a;->d:I

    .line 415
    .line 416
    if-ne v6, v9, :cond_8

    .line 417
    .line 418
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 419
    .line 420
    iget v9, v4, Lcom/local/deepseekshell/c1$a;->a:I

    .line 421
    .line 422
    iget v10, v3, Landroid/graphics/Rect;->left:I

    .line 423
    .line 424
    sub-int/2addr v9, v10

    .line 425
    if-ne v6, v9, :cond_8

    .line 426
    .line 427
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 428
    .line 429
    iget v9, v4, Lcom/local/deepseekshell/c1$a;->b:I

    .line 430
    .line 431
    iget v10, v3, Landroid/graphics/Rect;->top:I

    .line 432
    .line 433
    sub-int/2addr v9, v10

    .line 434
    if-eq v6, v9, :cond_9

    .line 435
    .line 436
    :cond_8
    iput v8, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 437
    .line 438
    iget v6, v4, Lcom/local/deepseekshell/c1$a;->d:I

    .line 439
    .line 440
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 441
    .line 442
    iget v6, v4, Lcom/local/deepseekshell/c1$a;->a:I

    .line 443
    .line 444
    iget v8, v3, Landroid/graphics/Rect;->left:I

    .line 445
    .line 446
    sub-int/2addr v6, v8

    .line 447
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 448
    .line 449
    iget v6, v4, Lcom/local/deepseekshell/c1$a;->b:I

    .line 450
    .line 451
    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 452
    .line 453
    sub-int/2addr v6, v3

    .line 454
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 455
    .line 456
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 457
    .line 458
    .line 459
    move-result-object v3

    .line 460
    invoke-virtual {v3, v5}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 461
    .line 462
    .line 463
    :cond_9
    iget-boolean v3, v1, Lcom/local/deepseekshell/b1;->t:Z

    .line 464
    .line 465
    if-nez v3, :cond_a

    .line 466
    .line 467
    iput-boolean v0, v1, Lcom/local/deepseekshell/b1;->t:Z

    .line 468
    .line 469
    iget-object v3, v1, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 470
    .line 471
    aget v5, v7, v2

    .line 472
    .line 473
    int-to-float v5, v5

    .line 474
    int-to-float v6, v14

    .line 475
    const/high16 v8, 0x40000000    # 2.0f

    .line 476
    .line 477
    div-float/2addr v6, v8

    .line 478
    add-float/2addr v6, v5

    .line 479
    iget v5, v4, Lcom/local/deepseekshell/c1$a;->a:I

    .line 480
    .line 481
    int-to-float v5, v5

    .line 482
    sub-float/2addr v6, v5

    .line 483
    aget v0, v7, v0

    .line 484
    .line 485
    int-to-float v0, v0

    .line 486
    int-to-float v5, v15

    .line 487
    div-float/2addr v5, v8

    .line 488
    add-float/2addr v5, v0

    .line 489
    iget v0, v4, Lcom/local/deepseekshell/c1$a;->b:I

    .line 490
    .line 491
    int-to-float v0, v0

    .line 492
    sub-float/2addr v5, v0

    .line 493
    invoke-static {v3, v6, v5}, Lcom/local/deepseekshell/k1;->h(Landroid/view/View;FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    .line 495
    .line 496
    :cond_a
    iput-boolean v2, v1, Lcom/local/deepseekshell/b1;->s:Z

    .line 497
    .line 498
    return-void

    .line 499
    :goto_4
    iput-boolean v2, v1, Lcom/local/deepseekshell/b1;->s:Z

    .line 500
    .line 501
    throw v0

    .line 502
    :cond_b
    :goto_5
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Landroid/widget/LinearLayout;

    .line 5
    .line 6
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 7
    .line 8
    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 15
    .line 16
    .line 17
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 18
    .line 19
    iget-object v1, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/local/deepseekshell/k1;->p(Landroid/content/Context;)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    const/16 v3, 0x18

    .line 26
    .line 27
    invoke-static {v1, v2, v3}, Lcom/local/deepseekshell/k1;->n(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 35
    .line 36
    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 37
    .line 38
    .line 39
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 40
    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 42
    .line 43
    .line 44
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 45
    .line 46
    const/4 v1, 0x0

    .line 47
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 48
    .line 49
    .line 50
    new-instance p1, Landroid/widget/LinearLayout;

    .line 51
    .line 52
    iget-object v1, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 53
    .line 54
    invoke-direct {p1, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    .line 56
    .line 57
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 58
    .line 59
    const/16 v1, 0x10

    .line 60
    .line 61
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 62
    .line 63
    .line 64
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 65
    .line 66
    const/16 v2, 0x14

    .line 67
    .line 68
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    const/16 v5, 0x8

    .line 73
    .line 74
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 79
    .line 80
    .line 81
    move-result v7

    .line 82
    const/4 v8, 0x4

    .line 83
    invoke-direct {p0, v8}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 84
    .line 85
    .line 86
    move-result v9

    .line 87
    invoke-virtual {p1, v4, v6, v7, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 88
    .line 89
    .line 90
    new-instance p1, Landroid/widget/TextView;

    .line 91
    .line 92
    iget-object v4, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 93
    .line 94
    invoke-direct {p1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    .line 96
    .line 97
    iget-object v4, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 98
    .line 99
    iget-object v4, v4, Lcom/local/deepseekshell/b1$b;->c:Ljava/lang/String;

    .line 100
    .line 101
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    .line 103
    .line 104
    iget-object v4, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 105
    .line 106
    invoke-static {v4}, Lcom/local/deepseekshell/k1;->j(Landroid/content/Context;)I

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    .line 112
    .line 113
    const/high16 v4, 0x41a00000    # 20.0f

    .line 114
    .line 115
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    .line 117
    .line 118
    const/4 v4, 0x0

    .line 119
    invoke-virtual {p1, v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 120
    .line 121
    .line 122
    iget-object v6, p0, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 123
    .line 124
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 125
    .line 126
    const/4 v9, 0x0

    .line 127
    const/4 v10, -0x2

    .line 128
    const/high16 v11, 0x3f800000    # 1.0f

    .line 129
    .line 130
    invoke-direct {v7, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v6, p1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    .line 135
    .line 136
    new-instance p1, Landroid/widget/Button;

    .line 137
    .line 138
    iget-object v6, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 139
    .line 140
    invoke-direct {p1, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 141
    .line 142
    .line 143
    invoke-static {p1, v9}, Lcom/local/deepseekshell/k1;->c(Landroid/widget/Button;Z)V

    .line 144
    .line 145
    .line 146
    const-string v6, "\u00d7"

    .line 147
    .line 148
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    .line 150
    .line 151
    const/high16 v6, 0x41c00000    # 24.0f

    .line 152
    .line 153
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    .line 155
    .line 156
    const-string v6, "\u5173\u95ed\u9762\u677f"

    .line 157
    .line 158
    invoke-virtual {p1, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 159
    .line 160
    .line 161
    iget-object v6, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 162
    .line 163
    invoke-static {v6, v9, v3}, Lcom/local/deepseekshell/k1;->m(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    invoke-virtual {p1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    .line 169
    .line 170
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 171
    .line 172
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 173
    .line 174
    const/16 v7, 0x30

    .line 175
    .line 176
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 177
    .line 178
    .line 179
    move-result v12

    .line 180
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 181
    .line 182
    .line 183
    move-result v13

    .line 184
    invoke-direct {v6, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v3, p1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    .line 189
    .line 190
    new-instance v3, Lcom/local/deepseekshell/y;

    .line 191
    .line 192
    invoke-direct {v3, p0, v0}, Lcom/local/deepseekshell/y;-><init>(Ljava/lang/Object;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    .line 197
    .line 198
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 199
    .line 200
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->l:Landroid/widget/LinearLayout;

    .line 201
    .line 202
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 203
    .line 204
    .line 205
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 206
    .line 207
    iget-object v3, p1, Lcom/local/deepseekshell/b1$b;->k:[Ljava/lang/String;

    .line 208
    .line 209
    const/16 v6, 0xa

    .line 210
    .line 211
    if-eqz v3, :cond_0

    .line 212
    .line 213
    new-instance p1, Landroid/widget/ListView;

    .line 214
    .line 215
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 216
    .line 217
    invoke-direct {p1, v2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 218
    .line 219
    .line 220
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 221
    .line 222
    invoke-virtual {p1, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 223
    .line 224
    .line 225
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 226
    .line 227
    invoke-direct {p0, v6}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 228
    .line 229
    .line 230
    move-result v2

    .line 231
    invoke-direct {p0, v6}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 232
    .line 233
    .line 234
    move-result v3

    .line 235
    invoke-direct {p0, v8}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    invoke-virtual {p1, v2, v9, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 240
    .line 241
    .line 242
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 243
    .line 244
    invoke-virtual {p1, v9}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 245
    .line 246
    .line 247
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 248
    .line 249
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    .line 250
    .line 251
    invoke-direct {v2, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {p1, v2}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 255
    .line 256
    .line 257
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 258
    .line 259
    new-instance v2, Lcom/local/deepseekshell/b1$a;

    .line 260
    .line 261
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 262
    .line 263
    iget-object v4, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 264
    .line 265
    iget-object v4, v4, Lcom/local/deepseekshell/b1$b;->k:[Ljava/lang/String;

    .line 266
    .line 267
    const v8, 0x1090003

    .line 268
    .line 269
    .line 270
    invoke-direct {v2, p0, v3, v8, v4}, Lcom/local/deepseekshell/b1$a;-><init>(Lcom/local/deepseekshell/b1;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 274
    .line 275
    .line 276
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 277
    .line 278
    new-instance v2, Lcom/local/deepseekshell/a1;

    .line 279
    .line 280
    invoke-direct {v2, p0}, Lcom/local/deepseekshell/a1;-><init>(Lcom/local/deepseekshell/b1;)V

    .line 281
    .line 282
    .line 283
    invoke-virtual {p1, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 284
    .line 285
    .line 286
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->o:Landroid/widget/ListView;

    .line 287
    .line 288
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 289
    .line 290
    goto :goto_0

    .line 291
    :cond_0
    iget-object p1, p1, Lcom/local/deepseekshell/b1$b;->e:Landroid/view/View;

    .line 292
    .line 293
    if-eqz p1, :cond_1

    .line 294
    .line 295
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 296
    .line 297
    invoke-static {p1}, Lcom/local/deepseekshell/k1;->e(Landroid/view/View;)V

    .line 298
    .line 299
    .line 300
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 301
    .line 302
    instance-of v2, p1, Landroid/widget/ScrollView;

    .line 303
    .line 304
    if-eqz v2, :cond_3

    .line 305
    .line 306
    check-cast p1, Landroid/widget/ScrollView;

    .line 307
    .line 308
    invoke-virtual {p1, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {p1, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 312
    .line 313
    .line 314
    move-result-object p1

    .line 315
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 316
    .line 317
    .line 318
    move-result-object p1

    .line 319
    iput v10, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 320
    .line 321
    goto :goto_0

    .line 322
    :cond_1
    new-instance p1, Landroid/widget/TextView;

    .line 323
    .line 324
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 325
    .line 326
    invoke-direct {p1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 327
    .line 328
    .line 329
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 330
    .line 331
    iget-object v3, v3, Lcom/local/deepseekshell/b1$b;->d:Ljava/lang/String;

    .line 332
    .line 333
    if-nez v3, :cond_2

    .line 334
    .line 335
    const-string v3, ""

    .line 336
    .line 337
    :cond_2
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    .line 339
    .line 340
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 341
    .line 342
    invoke-static {v3}, Lcom/local/deepseekshell/k1;->j(Landroid/content/Context;)I

    .line 343
    .line 344
    .line 345
    move-result v3

    .line 346
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    .line 348
    .line 349
    const/high16 v3, 0x41700000    # 15.0f

    .line 350
    .line 351
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    .line 353
    .line 354
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 355
    .line 356
    .line 357
    move-result v3

    .line 358
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 359
    .line 360
    .line 361
    move-result v4

    .line 362
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 367
    .line 368
    .line 369
    move-result v8

    .line 370
    invoke-virtual {p1, v3, v4, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 371
    .line 372
    .line 373
    new-instance v2, Landroid/widget/ScrollView;

    .line 374
    .line 375
    iget-object v3, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 376
    .line 377
    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 378
    .line 379
    .line 380
    invoke-virtual {v2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 381
    .line 382
    .line 383
    iput-object v2, p0, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 384
    .line 385
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 386
    .line 387
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->n:Landroid/view/View;

    .line 388
    .line 389
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 390
    .line 391
    const/4 v4, -0x1

    .line 392
    invoke-direct {v3, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 393
    .line 394
    .line 395
    invoke-virtual {p1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    .line 397
    .line 398
    new-instance p1, Landroid/widget/LinearLayout;

    .line 399
    .line 400
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 401
    .line 402
    invoke-direct {p1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 403
    .line 404
    .line 405
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 406
    .line 407
    const v2, 0x800005

    .line 408
    .line 409
    .line 410
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 411
    .line 412
    .line 413
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 414
    .line 415
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 416
    .line 417
    .line 418
    move-result v2

    .line 419
    const/16 v3, 0xc

    .line 420
    .line 421
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 422
    .line 423
    .line 424
    move-result v3

    .line 425
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 426
    .line 427
    .line 428
    move-result v8

    .line 429
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 430
    .line 431
    .line 432
    move-result v12

    .line 433
    invoke-virtual {p1, v2, v3, v8, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 434
    .line 435
    .line 436
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 437
    .line 438
    iget-object v2, p1, Lcom/local/deepseekshell/b1$b;->g:Ljava/lang/String;

    .line 439
    .line 440
    if-eqz v2, :cond_4

    .line 441
    .line 442
    iget-object p1, p1, Lcom/local/deepseekshell/b1$b;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 443
    .line 444
    invoke-direct {p0, v2, v9, p1, v10}, Lcom/local/deepseekshell/b1;->g(Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;I)Landroid/widget/Button;

    .line 445
    .line 446
    .line 447
    move-result-object p1

    .line 448
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->q:Landroid/widget/Button;

    .line 449
    .line 450
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 451
    .line 452
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 453
    .line 454
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 455
    .line 456
    .line 457
    move-result v8

    .line 458
    invoke-direct {v3, v9, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 459
    .line 460
    .line 461
    invoke-virtual {v2, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    .line 463
    .line 464
    :cond_4
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 465
    .line 466
    iget-object v2, p1, Lcom/local/deepseekshell/b1$b;->f:Ljava/lang/String;

    .line 467
    .line 468
    if-eqz v2, :cond_6

    .line 469
    .line 470
    iget-object p1, p1, Lcom/local/deepseekshell/b1$b;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 471
    .line 472
    invoke-direct {p0, v2, v0, p1, v4}, Lcom/local/deepseekshell/b1;->g(Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;I)Landroid/widget/Button;

    .line 473
    .line 474
    .line 475
    move-result-object p1

    .line 476
    iput-object p1, p0, Lcom/local/deepseekshell/b1;->p:Landroid/widget/Button;

    .line 477
    .line 478
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 479
    .line 480
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 481
    .line 482
    .line 483
    move-result v0

    .line 484
    invoke-direct {p1, v9, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 485
    .line 486
    .line 487
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->q:Landroid/widget/Button;

    .line 488
    .line 489
    if-eqz v0, :cond_5

    .line 490
    .line 491
    invoke-direct {p0, v6}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 492
    .line 493
    .line 494
    move-result v0

    .line 495
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 496
    .line 497
    :cond_5
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 498
    .line 499
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->p:Landroid/widget/Button;

    .line 500
    .line 501
    invoke-virtual {v0, v2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    .line 503
    .line 504
    :cond_6
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->j:Lcom/local/deepseekshell/b1$b;

    .line 505
    .line 506
    iget-object v0, p1, Lcom/local/deepseekshell/b1$b;->f:Ljava/lang/String;

    .line 507
    .line 508
    if-nez v0, :cond_8

    .line 509
    .line 510
    iget-object p1, p1, Lcom/local/deepseekshell/b1$b;->g:Ljava/lang/String;

    .line 511
    .line 512
    if-eqz p1, :cond_7

    .line 513
    .line 514
    goto :goto_1

    .line 515
    :cond_7
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 516
    .line 517
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/b1;->i(I)I

    .line 518
    .line 519
    .line 520
    move-result v0

    .line 521
    invoke-virtual {p1, v9, v9, v9, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 522
    .line 523
    .line 524
    goto :goto_2

    .line 525
    :cond_8
    :goto_1
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 526
    .line 527
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->m:Landroid/widget/LinearLayout;

    .line 528
    .line 529
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 530
    .line 531
    .line 532
    :goto_2
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 533
    .line 534
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 535
    .line 536
    .line 537
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 538
    .line 539
    .line 540
    move-result-object p1

    .line 541
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    .line 542
    .line 543
    invoke-direct {v0, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 544
    .line 545
    .line 546
    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 547
    .line 548
    .line 549
    const v0, 0x3df5c28f    # 0.12f

    .line 550
    .line 551
    .line 552
    invoke-virtual {p1, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {p1, v9}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 556
    .line 557
    .line 558
    const/high16 v0, 0x20000

    .line 559
    .line 560
    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 561
    .line 562
    .line 563
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 564
    .line 565
    .line 566
    move-result-object v0

    .line 567
    iget-object v2, p0, Lcom/local/deepseekshell/b1;->c:Lcom/local/deepseekshell/MainActivity;

    .line 568
    .line 569
    invoke-static {v2}, Lcom/local/deepseekshell/k1;->d(Landroid/content/Context;)Z

    .line 570
    .line 571
    .line 572
    move-result v2

    .line 573
    if-eqz v2, :cond_9

    .line 574
    .line 575
    goto :goto_3

    .line 576
    :cond_9
    const/16 v9, 0x2010

    .line 577
    .line 578
    :goto_3
    invoke-virtual {v0, v9}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 579
    .line 580
    .line 581
    invoke-virtual {p1, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 582
    .line 583
    .line 584
    const/16 v0, 0x33

    .line 585
    .line 586
    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    .line 587
    .line 588
    .line 589
    iget-object p1, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 590
    .line 591
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 592
    .line 593
    .line 594
    move-result-object p1

    .line 595
    iget-object p0, p0, Lcom/local/deepseekshell/b1;->u:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 596
    .line 597
    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 598
    .line 599
    .line 600
    return-void
.end method

.method public onStart()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/local/deepseekshell/b1;->r:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lcom/local/deepseekshell/b1;->t:Z

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1;->m()V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/b1;->k:Landroid/widget/LinearLayout;

    .line 13
    .line 14
    new-instance v1, Lcom/local/deepseekshell/z0;

    .line 15
    .line 16
    const/4 v2, 0x1

    .line 17
    invoke-direct {v1, p0, v2}, Lcom/local/deepseekshell/z0;-><init>(Lcom/local/deepseekshell/b1;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 21
    .line 22
    .line 23
    return-void
.end method
