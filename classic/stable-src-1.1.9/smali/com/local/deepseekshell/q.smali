.class final Lcom/local/deepseekshell/q;
.super Landroid/widget/Spinner;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "AppCompatCustomView"
    }
.end annotation


# instance fields
.field private final c:Lcom/local/deepseekshell/MainActivity;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lcom/local/deepseekshell/q;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    invoke-static {p1}, Lcom/local/deepseekshell/k1;->o(Landroid/content/Context;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/16 v2, 0xe

    .line 12
    .line 13
    invoke-static {p1, v1, v2}, Lcom/local/deepseekshell/k1;->m(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 18
    .line 19
    .line 20
    const/16 v1, 0xc

    .line 21
    .line 22
    invoke-static {p1, v1}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const/16 v2, 0x8

    .line 27
    .line 28
    invoke-static {p1, v2}, Lcom/local/deepseekshell/k1;->g(Landroid/content/Context;I)I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {p0, v1, v0, p1, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/q;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/q;->c(Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/local/deepseekshell/MainActivity;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/local/deepseekshell/q$a;

    .line 2
    .line 3
    const v1, 0x1090008

    .line 4
    .line 5
    .line 6
    invoke-direct {v0, p0, v1, p1, p0}, Lcom/local/deepseekshell/q$a;-><init>(Landroid/content/Context;ILjava/util/List;Lcom/local/deepseekshell/MainActivity;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method private synthetic c(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p2}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public performClick()Z
    .locals 5
    invoke-static {p0}, Lcom/local/deepseekshell/PromptMultiPicker;->show(Landroid/widget/Spinner;)Z
    move-result v0
    if-eqz v0, :default_prompt_picker
    return v0
    :default_prompt_picker

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_0
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    new-array v2, v0, [Ljava/lang/String;

    .line 24
    .line 25
    move v3, v1

    .line 26
    :goto_0
    if-ge v3, v0, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    invoke-interface {v4, v3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    aput-object v4, v2, v3

    .line 41
    .line 42
    add-int/lit8 v3, v3, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    if-nez v0, :cond_2

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/q;->c:Lcom/local/deepseekshell/MainActivity;

    .line 49
    .line 50
    invoke-virtual {v0}, Lcom/local/deepseekshell/MainActivity;->n4()Lcom/local/deepseekshell/b1$b;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    new-instance v1, Lcom/local/deepseekshell/p;

    .line 67
    .line 68
    invoke-direct {v1, p0}, Lcom/local/deepseekshell/p;-><init>(Lcom/local/deepseekshell/q;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, v2, v1}, Lcom/local/deepseekshell/b1$b;->f([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {p0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 76
    .line 77
    .line 78
    move-result v1

    .line 79
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->e(I)Lcom/local/deepseekshell/b1$b;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-virtual {v0, p0}, Lcom/local/deepseekshell/b1$b;->b(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    const-string v0, "\u53d6\u6d88"

    .line 88
    .line 89
    const/4 v1, 0x0

    .line 90
    invoke-virtual {p0, v0, v1}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 95
    .line 96
    .line 97
    const/4 p0, 0x1

    .line 98
    return p0

    .line 99
    :cond_3
    :goto_1
    return v1
.end method
