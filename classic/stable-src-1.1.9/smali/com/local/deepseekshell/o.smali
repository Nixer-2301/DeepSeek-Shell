.class final Lcom/local/deepseekshell/o;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/o$e;,
        Lcom/local/deepseekshell/o$f;
    }
.end annotation


# instance fields
.field private final a:Lcom/local/deepseekshell/MainActivity;

.field private final b:Ljava/util/function/BooleanSupplier;

.field private final c:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Lcom/local/deepseekshell/o$e;

.field private final e:Ljava/lang/Runnable;

.field private f:Lorg/json/JSONObject;

.field private g:Z

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Landroid/app/AlertDialog;

.field private final k:Landroid/os/Handler;

.field private final l:Ljava/lang/Runnable;

.field private m:Landroid/widget/Spinner;

.field private n:Landroid/widget/Spinner;

.field private o:Landroid/widget/EditText;

.field private p:Landroid/widget/EditText;

.field private q:Landroid/widget/SeekBar;

.field private r:Landroid/widget/TextView;

.field private s:Landroid/widget/TextView;

.field private t:Landroid/widget/TextView;

.field private u:Landroid/widget/Button;

.field private v:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/function/BooleanSupplier;Ljava/util/function/Consumer;Lcom/local/deepseekshell/o$e;Ljava/lang/Runnable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/local/deepseekshell/MainActivity;",
            "Lorg/json/JSONObject;",
            "Ljava/util/function/BooleanSupplier;",
            "Ljava/util/function/Consumer<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lcom/local/deepseekshell/o$e;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/local/deepseekshell/o;->k:Landroid/os/Handler;

    .line 14
    .line 15
    new-instance v0, Lcom/local/deepseekshell/d;

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/d;-><init>(Ljava/lang/Object;I)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/local/deepseekshell/o;->l:Ljava/lang/Runnable;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 24
    .line 25
    invoke-static {p2}, Lcom/local/deepseekshell/j;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iput-object p1, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 30
    .line 31
    iput-object p3, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 32
    .line 33
    iput-object p4, p0, Lcom/local/deepseekshell/o;->c:Ljava/util/function/Consumer;

    .line 34
    .line 35
    iput-object p5, p0, Lcom/local/deepseekshell/o;->d:Lcom/local/deepseekshell/o$e;

    .line 36
    .line 37
    iput-object p6, p0, Lcom/local/deepseekshell/o;->e:Ljava/lang/Runnable;

    .line 38
    .line 39
    return-void
.end method

.method private synthetic A(Ljava/util/function/Supplier;Landroid/widget/TextView;)V
    .locals 2

    .line 1
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 12
    .line 13
    const/16 v1, 0xe

    .line 14
    .line 15
    invoke-static {p0, v0, v1}, Lcom/local/deepseekshell/k1;->n(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p2, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 20
    .line 21
    .line 22
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Ljava/lang/CharSequence;

    .line 27
    .line 28
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, Landroid/graphics/Color;->luminance(I)F

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    float-to-double p0, p0

    .line 36
    const-wide v0, 0x3fd999999999999aL    # 0.4

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    cmpl-double p0, p0, v0

    .line 42
    .line 43
    if-lez p0, :cond_0

    .line 44
    .line 45
    const/high16 p0, -0x1000000

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    const/4 p0, -0x1

    .line 49
    :goto_0
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method private synthetic B(Landroid/widget/EditText;Ljava/util/function/Supplier;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Ljava/lang/CharSequence;

    .line 14
    .line 15
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method private synthetic C(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->o:Landroid/widget/EditText;

    .line 2
    .line 3
    const-string v0, "\u80cc\u666f\u989c\u8272"

    .line 4
    .line 5
    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/o;->J(Landroid/widget/EditText;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private synthetic D(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->p:Landroid/widget/EditText;

    .line 2
    .line 3
    const-string v0, "\u6587\u5b57\u989c\u8272"

    .line 4
    .line 5
    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/o;->J(Landroid/widget/EditText;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private synthetic E(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    if-eqz p1, :cond_1

    .line 19
    .line 20
    iget-object v0, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->t()V

    .line 26
    .line 27
    .line 28
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->K()V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private synthetic F(Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    .line 11
    .line 12
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 16
    .line 17
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->t()V

    .line 18
    .line 19
    .line 20
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->K()V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method private synthetic G(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/o;->k:Landroid/os/Handler;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/o;->l:Ljava/lang/Runnable;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    iget-object p1, p0, Lcom/local/deepseekshell/o;->d:Lcom/local/deepseekshell/o$e;

    .line 18
    .line 19
    iget-object v0, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 20
    .line 21
    invoke-static {v0}, Lcom/local/deepseekshell/j;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {p1, v0}, Lcom/local/deepseekshell/o$e;->a(Lorg/json/JSONObject;)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :catch_0
    iget-object p0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 35
    .line 36
    const-string p1, "\u914d\u8272\u4fdd\u5b58\u5931\u8d25\uff0c\u672a\u5173\u95ed\u7f16\u8f91"

    .line 37
    .line 38
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method private synthetic H(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o;->k:Landroid/os/Handler;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/local/deepseekshell/o;->l:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Lcom/local/deepseekshell/MainActivity;->T1(Landroid/app/AlertDialog;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_0

    .line 22
    .line 23
    iget-object p0, p0, Lcom/local/deepseekshell/o;->e:Ljava/lang/Runnable;

    .line 24
    .line 25
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 26
    .line 27
    .line 28
    :cond_0
    return-void
.end method

.method private I(Lorg/json/JSONObject;)V
    .locals 8

    .line 1
    const-string v0, "background"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const-string v1, "opacity"

    .line 12
    .line 13
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    mul-int/lit16 v2, v2, 0xff

    .line 18
    .line 19
    int-to-float v2, v2

    .line 20
    const/high16 v3, 0x42c80000    # 100.0f

    .line 21
    .line 22
    div-float/2addr v2, v3

    .line 23
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    iget-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 28
    .line 29
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 30
    .line 31
    const v5, 0xffffff

    .line 32
    .line 33
    .line 34
    and-int/2addr v5, v0

    .line 35
    shl-int/lit8 v2, v2, 0x18

    .line 36
    .line 37
    or-int/2addr v2, v5

    .line 38
    const/16 v5, 0xe

    .line 39
    .line 40
    invoke-static {v4, v2, v5}, Lcom/local/deepseekshell/k1;->n(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-virtual {v3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 45
    .line 46
    .line 47
    iget-object v2, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 48
    .line 49
    const-string v3, "text"

    .line 50
    .line 51
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    .line 61
    .line 62
    iget-object v2, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 63
    .line 64
    new-instance v4, Ljava/lang/StringBuilder;

    .line 65
    .line 66
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 67
    .line 68
    .line 69
    sget-object v5, Lcom/local/deepseekshell/j;->b:[Ljava/lang/String;

    .line 70
    .line 71
    sget-object v6, Lcom/local/deepseekshell/j;->a:[Ljava/lang/String;

    .line 72
    .line 73
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    iget-object v7, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 78
    .line 79
    invoke-interface {v6, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    aget-object v5, v5, v6

    .line 84
    .line 85
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    const-string v5, " \u00b7 \u9884\u89c8"

    .line 89
    .line 90
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    .line 99
    .line 100
    iget-object v2, p0, Lcom/local/deepseekshell/o;->s:Landroid/widget/TextView;

    .line 101
    .line 102
    new-instance v4, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    const-string v5, "\u4e0d\u900f\u660e\u5ea6 \u00b7 "

    .line 105
    .line 106
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    move-result v1

    .line 113
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string v1, "%"

    .line 117
    .line 118
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    .line 127
    .line 128
    iget-object v1, p0, Lcom/local/deepseekshell/o;->t:Landroid/widget/TextView;

    .line 129
    .line 130
    const-string v2, "\u53ea\u6539\u672c\u673a\u663e\u793a\uff1b\u6d45\u8272\u3001\u6df1\u8272\u5206\u522b\u4fdd\u5b58\u3002"

    .line 131
    .line 132
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    .line 134
    .line 135
    iget-object v1, p0, Lcom/local/deepseekshell/o;->u:Landroid/widget/Button;

    .line 136
    .line 137
    iget-object v2, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 138
    .line 139
    invoke-static {v2, v0}, Lcom/local/deepseekshell/o$f;->a(Lcom/local/deepseekshell/MainActivity;I)Landroid/graphics/drawable/Drawable;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    const/4 v2, 0x0

    .line 144
    invoke-virtual {v1, v0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 145
    .line 146
    .line 147
    iget-object v0, p0, Lcom/local/deepseekshell/o;->v:Landroid/widget/Button;

    .line 148
    .line 149
    iget-object p0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 150
    .line 151
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 156
    .line 157
    .line 158
    move-result p1

    .line 159
    invoke-static {p0, p1}, Lcom/local/deepseekshell/o$f;->a(Lcom/local/deepseekshell/MainActivity;I)Landroid/graphics/drawable/Drawable;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-virtual {v0, p0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 164
    .line 165
    .line 166
    return-void
.end method

.method private J(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 13

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {v0}, Lcom/local/deepseekshell/j;->b(Ljava/lang/String;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    const/4 v1, -0x1

    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    goto :goto_0

    .line 38
    :cond_1
    move v0, v1

    .line 39
    :goto_0
    iget-object v2, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 40
    .line 41
    const-string v3, "\u989c\u8272\u9009\u62e9"

    .line 42
    .line 43
    invoke-virtual {v2, v3}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    new-instance v3, Landroid/widget/TextView;

    .line 48
    .line 49
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 50
    .line 51
    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 52
    .line 53
    .line 54
    const/16 v4, 0x11

    .line 55
    .line 56
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 57
    .line 58
    .line 59
    const/high16 v4, 0x41900000    # 18.0f

    .line 60
    .line 61
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 62
    .line 63
    .line 64
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 65
    .line 66
    const/16 v5, 0x3c

    .line 67
    .line 68
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/o;->x(I)I

    .line 69
    .line 70
    .line 71
    move-result v5

    .line 72
    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    .line 77
    .line 78
    const/4 v4, 0x3

    .line 79
    new-array v5, v4, [Landroid/widget/SeekBar;

    .line 80
    .line 81
    const-string v6, "\u7eff"

    .line 82
    .line 83
    const-string v7, "\u84dd"

    .line 84
    .line 85
    const-string v8, "\u7ea2"

    .line 86
    .line 87
    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    const/4 v7, 0x0

    .line 92
    move v8, v7

    .line 93
    :goto_1
    if-ge v8, v4, :cond_2

    .line 94
    .line 95
    iget-object v9, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 96
    .line 97
    aget-object v10, v6, v8

    .line 98
    .line 99
    invoke-virtual {v9, v2, v10}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    new-instance v9, Landroid/widget/SeekBar;

    .line 103
    .line 104
    iget-object v10, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 105
    .line 106
    invoke-direct {v9, v10}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 107
    .line 108
    .line 109
    aput-object v9, v5, v8

    .line 110
    .line 111
    const/16 v10, 0xff

    .line 112
    .line 113
    invoke-virtual {v9, v10}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 114
    .line 115
    .line 116
    aget-object v9, v5, v8

    .line 117
    .line 118
    new-instance v11, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    .line 122
    .line 123
    aget-object v12, v6, v8

    .line 124
    .line 125
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    const-string v12, "\u8272\u503c"

    .line 129
    .line 130
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v11

    .line 137
    invoke-virtual {v9, v11}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 138
    .line 139
    .line 140
    aget-object v9, v5, v8

    .line 141
    .line 142
    mul-int/lit8 v11, v8, 0x8

    .line 143
    .line 144
    rsub-int/lit8 v11, v11, 0x10

    .line 145
    .line 146
    shr-int v11, v0, v11

    .line 147
    .line 148
    and-int/2addr v10, v11

    .line 149
    invoke-virtual {v9, v10}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 150
    .line 151
    .line 152
    aget-object v9, v5, v8

    .line 153
    .line 154
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 155
    .line 156
    const/16 v11, 0x30

    .line 157
    .line 158
    invoke-direct {p0, v11}, Lcom/local/deepseekshell/o;->x(I)I

    .line 159
    .line 160
    .line 161
    move-result v11

    .line 162
    invoke-direct {v10, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v2, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    .line 167
    .line 168
    add-int/lit8 v8, v8, 0x1

    .line 169
    .line 170
    goto :goto_1

    .line 171
    :cond_2
    new-instance v0, Lcom/local/deepseekshell/k;

    .line 172
    .line 173
    invoke-direct {v0, v5, v7}, Lcom/local/deepseekshell/k;-><init>(Ljava/lang/Object;I)V

    .line 174
    .line 175
    .line 176
    new-instance v1, Lcom/local/deepseekshell/f;

    .line 177
    .line 178
    const/4 v6, 0x1

    .line 179
    invoke-direct {v1, p0, v0, v3, v6}, Lcom/local/deepseekshell/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 180
    .line 181
    .line 182
    :goto_2
    if-ge v7, v4, :cond_3

    .line 183
    .line 184
    aget-object v3, v5, v7

    .line 185
    .line 186
    new-instance v6, Lcom/local/deepseekshell/o$d;

    .line 187
    .line 188
    invoke-direct {v6, p0, v1}, Lcom/local/deepseekshell/o$d;-><init>(Lcom/local/deepseekshell/o;Ljava/lang/Runnable;)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 192
    .line 193
    .line 194
    add-int/lit8 v7, v7, 0x1

    .line 195
    .line 196
    goto :goto_2

    .line 197
    :cond_3
    new-instance v3, Landroid/widget/ScrollView;

    .line 198
    .line 199
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 200
    .line 201
    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 205
    .line 206
    .line 207
    iget-object v2, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 208
    .line 209
    invoke-virtual {v2}, Lcom/local/deepseekshell/MainActivity;->n4()Lcom/local/deepseekshell/b1$b;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    invoke-virtual {v2, p2}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 214
    .line 215
    .line 216
    move-result-object p2

    .line 217
    invoke-virtual {p2, v3}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 218
    .line 219
    .line 220
    move-result-object p2

    .line 221
    const-string v2, "\u53d6\u6d88"

    .line 222
    .line 223
    const/4 v3, 0x0

    .line 224
    invoke-virtual {p2, v2, v3}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 225
    .line 226
    .line 227
    move-result-object p2

    .line 228
    new-instance v2, Lcom/local/deepseekshell/l;

    .line 229
    .line 230
    invoke-direct {v2, p0, p1, v0}, Lcom/local/deepseekshell/l;-><init>(Lcom/local/deepseekshell/o;Landroid/widget/EditText;Lcom/local/deepseekshell/k;)V

    .line 231
    .line 232
    .line 233
    const-string p0, "\u4f7f\u7528"

    .line 234
    .line 235
    invoke-virtual {p2, p0, v2}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 236
    .line 237
    .line 238
    move-result-object p0

    .line 239
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->l()Lcom/local/deepseekshell/b1;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v1}, Lcom/local/deepseekshell/f;->run()V

    .line 243
    .line 244
    .line 245
    return-void
.end method

.method private K()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/o;->k:Landroid/os/Handler;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/o;->l:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/local/deepseekshell/o;->k:Landroid/os/Handler;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/local/deepseekshell/o;->l:Ljava/lang/Runnable;

    .line 11
    .line 12
    const-wide/16 v1, 0x50

    .line 13
    .line 14
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public static synthetic a([Landroid/widget/SeekBar;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/local/deepseekshell/o;->z([Landroid/widget/SeekBar;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lcom/local/deepseekshell/o;Lcom/local/deepseekshell/k;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/o;->A(Ljava/util/function/Supplier;Landroid/widget/TextView;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/o;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->E(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lcom/local/deepseekshell/o;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->F(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lcom/local/deepseekshell/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->y()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lcom/local/deepseekshell/o;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->C(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g(Lcom/local/deepseekshell/o;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->D(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic h(Lcom/local/deepseekshell/o;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->G(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic i(Lcom/local/deepseekshell/o;Landroid/widget/EditText;Lcom/local/deepseekshell/k;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/o;->B(Landroid/widget/EditText;Ljava/util/function/Supplier;Landroid/content/DialogInterface;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic j(Lcom/local/deepseekshell/o;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/o;->H(Landroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic k(Lcom/local/deepseekshell/o;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/o;->g:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic l(Lcom/local/deepseekshell/o;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic m(Lcom/local/deepseekshell/o;)Landroid/widget/Spinner;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->n:Landroid/widget/Spinner;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic n(Lcom/local/deepseekshell/o;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic o(Lcom/local/deepseekshell/o;)Landroid/widget/Spinner;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic p(Lcom/local/deepseekshell/o;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic q(Lcom/local/deepseekshell/o;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic r(Lcom/local/deepseekshell/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->t()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic s(Lcom/local/deepseekshell/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->v()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private t()V
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/o;->g:Z

    .line 3
    .line 4
    iget-object v1, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 5
    .line 6
    iget-object v2, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v3, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v1, v2, v3}, Lcom/local/deepseekshell/j;->d(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iget-object v2, p0, Lcom/local/deepseekshell/o;->o:Landroid/widget/EditText;

    .line 15
    .line 16
    const-string v3, "background"

    .line 17
    .line 18
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    .line 24
    .line 25
    iget-object v2, p0, Lcom/local/deepseekshell/o;->p:Landroid/widget/EditText;

    .line 26
    .line 27
    const-string v3, "text"

    .line 28
    .line 29
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    .line 35
    .line 36
    iget-object v2, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 37
    .line 38
    const-string v3, "opacity"

    .line 39
    .line 40
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 45
    .line 46
    .line 47
    const/4 v2, 0x0

    .line 48
    iput-boolean v2, p0, Lcom/local/deepseekshell/o;->g:Z

    .line 49
    .line 50
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/o;->I(Lorg/json/JSONObject;)V

    .line 51
    .line 52
    .line 53
    iget-object p0, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 54
    .line 55
    const/4 v1, -0x1

    .line 56
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method private u(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 1
    new-instance v0, Landroid/widget/Button;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 12
    .line 13
    const/16 v1, 0x30

    .line 14
    .line 15
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/o;->x(I)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    const/high16 v1, 0x3f800000    # 1.0f

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-direct {p2, v2, p0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method private v()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/o;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_4

    .line 4
    .line 5
    iget-object v0, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 6
    .line 7
    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_1

    .line 14
    .line 15
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/o;->o:Landroid/widget/EditText;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iget-object v1, p0, Lcom/local/deepseekshell/o;->p:Landroid/widget/EditText;

    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-static {v0}, Lcom/local/deepseekshell/j;->b(Ljava/lang/String;)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_1

    .line 40
    .line 41
    invoke-static {v1}, Lcom/local/deepseekshell/j;->b(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_1

    .line 46
    .line 47
    const/4 v2, 0x1

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const/4 v2, 0x0

    .line 50
    :goto_0
    iget-object v3, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 51
    .line 52
    const/4 v4, -0x1

    .line 53
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-virtual {v3, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 58
    .line 59
    .line 60
    if-nez v2, :cond_2

    .line 61
    .line 62
    iget-object p0, p0, Lcom/local/deepseekshell/o;->t:Landroid/widget/TextView;

    .line 63
    .line 64
    const-string v0, "\u8bf7\u8f93\u5165\u5b8c\u6574\u7684 #RRGGBB \u989c\u8272"

    .line 65
    .line 66
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 71
    .line 72
    iget-object v3, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 73
    .line 74
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    if-nez v2, :cond_3

    .line 79
    .line 80
    new-instance v2, Lorg/json/JSONObject;

    .line 81
    .line 82
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 83
    .line 84
    .line 85
    iget-object v3, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 86
    .line 87
    iget-object v4, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    .line 91
    .line 92
    :cond_3
    new-instance v3, Lorg/json/JSONObject;

    .line 93
    .line 94
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 95
    .line 96
    .line 97
    const-string v4, "background"

    .line 98
    .line 99
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v3, "text"

    .line 104
    .line 105
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    const-string v1, "opacity"

    .line 110
    .line 111
    iget-object v3, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 112
    .line 113
    invoke-virtual {v3}, Landroid/widget/ProgressBar;->getProgress()I

    .line 114
    .line 115
    .line 116
    move-result v3

    .line 117
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    .line 125
    .line 126
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/o;->I(Lorg/json/JSONObject;)V

    .line 127
    .line 128
    .line 129
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->K()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :catch_0
    move-exception p0

    .line 134
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 135
    .line 136
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 137
    .line 138
    .line 139
    throw v0

    .line 140
    :cond_4
    :goto_1
    return-void
.end method

.method private w(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Landroid/widget/LinearLayout;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 9
    .line 10
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 14
    .line 15
    .line 16
    new-instance p1, Landroid/widget/EditText;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 19
    .line 20
    invoke-direct {p1, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 25
    .line 26
    .line 27
    const/high16 v2, 0x41700000    # 15.0f

    .line 28
    .line 29
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    const-string v2, "#RRGGBB"

    .line 36
    .line 37
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 38
    .line 39
    .line 40
    const v2, 0x80001

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setInputType(I)V

    .line 44
    .line 45
    .line 46
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    .line 47
    .line 48
    const/4 v3, 0x7

    .line 49
    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-array v1, v1, [Landroid/text/InputFilter;

    .line 53
    .line 54
    const/4 v3, 0x0

    .line 55
    aput-object v2, v1, v3

    .line 56
    .line 57
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 58
    .line 59
    .line 60
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 61
    .line 62
    const/16 v2, 0x30

    .line 63
    .line 64
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/o;->x(I)I

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    const/high16 v5, 0x3f800000    # 1.0f

    .line 69
    .line 70
    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    .line 75
    .line 76
    new-instance v1, Landroid/widget/Button;

    .line 77
    .line 78
    iget-object v3, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 79
    .line 80
    invoke-direct {v1, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 81
    .line 82
    .line 83
    const-string v3, "\u9009\u8272"

    .line 84
    .line 85
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    .line 87
    .line 88
    new-instance v3, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-string v4, "\u9009\u62e9"

    .line 91
    .line 92
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {v1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 103
    .line 104
    .line 105
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 106
    .line 107
    const/16 v3, 0x50

    .line 108
    .line 109
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/o;->x(I)I

    .line 110
    .line 111
    .line 112
    move-result v3

    .line 113
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/o;->x(I)I

    .line 114
    .line 115
    .line 116
    move-result v2

    .line 117
    invoke-direct {p2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 118
    .line 119
    .line 120
    const/16 v2, 0xa

    .line 121
    .line 122
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/o;->x(I)I

    .line 123
    .line 124
    .line 125
    move-result p0

    .line 126
    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 127
    .line 128
    invoke-virtual {v0, v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    .line 130
    .line 131
    return-object p1
.end method

.method private x(I)I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method private y()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/o;->b:Ljava/util/function/BooleanSupplier;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/local/deepseekshell/o;->c:Ljava/util/function/Consumer;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/o;->f:Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-static {p0}, Lcom/local/deepseekshell/j;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method private static synthetic z([Landroid/widget/SeekBar;)Ljava/lang/String;
    .locals 4

    .line 1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    aget-object v1, p0, v1

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgress()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const/4 v2, 0x1

    .line 15
    aget-object v2, p0, v2

    .line 16
    .line 17
    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getProgress()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const/4 v3, 0x2

    .line 26
    aget-object p0, p0, v3

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getProgress()I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    const-string v1, "#%02X%02X%02X"

    .line 41
    .line 42
    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method


# virtual methods
.method public L()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    const-string v1, "\u6c14\u6ce1\u914d\u8272"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MainActivity;->z4(Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    new-instance v2, Landroid/widget/LinearLayout;

    .line 10
    .line 11
    iget-object v3, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 12
    .line 13
    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 17
    .line 18
    .line 19
    new-instance v3, Lcom/local/deepseekshell/q;

    .line 20
    .line 21
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 22
    .line 23
    invoke-direct {v3, v4}, Lcom/local/deepseekshell/q;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 24
    .line 25
    .line 26
    iput-object v3, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 27
    .line 28
    const-string v4, "\u914d\u8272\u4e3b\u9898"

    .line 29
    .line 30
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 31
    .line 32
    .line 33
    iget-object v3, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 34
    .line 35
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 36
    .line 37
    const-string v5, "\u6d45\u8272\u4e3b\u9898"

    .line 38
    .line 39
    const-string v6, "\u6df1\u8272\u4e3b\u9898"

    .line 40
    .line 41
    filled-new-array {v5, v6}, [Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v5

    .line 45
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-static {v4, v5}, Lcom/local/deepseekshell/q;->b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 54
    .line 55
    .line 56
    iget-object v3, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 57
    .line 58
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 59
    .line 60
    invoke-virtual {v4}, Lcom/local/deepseekshell/MainActivity;->h4()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    invoke-virtual {v3, v4}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 65
    .line 66
    .line 67
    iget-object v3, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 68
    .line 69
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 70
    .line 71
    const/16 v5, 0x30

    .line 72
    .line 73
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/o;->x(I)I

    .line 74
    .line 75
    .line 76
    move-result v6

    .line 77
    const/4 v7, 0x0

    .line 78
    const/high16 v8, 0x3f800000    # 1.0f

    .line 79
    .line 80
    invoke-direct {v4, v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    .line 85
    .line 86
    new-instance v3, Lcom/local/deepseekshell/q;

    .line 87
    .line 88
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 89
    .line 90
    invoke-direct {v3, v4}, Lcom/local/deepseekshell/q;-><init>(Lcom/local/deepseekshell/MainActivity;)V

    .line 91
    .line 92
    .line 93
    iput-object v3, p0, Lcom/local/deepseekshell/o;->n:Landroid/widget/Spinner;

    .line 94
    .line 95
    const-string v4, "\u6c14\u6ce1\u7c7b\u578b"

    .line 96
    .line 97
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 98
    .line 99
    .line 100
    iget-object v3, p0, Lcom/local/deepseekshell/o;->n:Landroid/widget/Spinner;

    .line 101
    .line 102
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 103
    .line 104
    sget-object v6, Lcom/local/deepseekshell/j;->b:[Ljava/lang/String;

    .line 105
    .line 106
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    invoke-static {v4, v6}, Lcom/local/deepseekshell/q;->b(Lcom/local/deepseekshell/MainActivity;Ljava/util/List;)Landroid/widget/ArrayAdapter;

    .line 111
    .line 112
    .line 113
    move-result-object v4

    .line 114
    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 115
    .line 116
    .line 117
    iget-object v3, p0, Lcom/local/deepseekshell/o;->n:Landroid/widget/Spinner;

    .line 118
    .line 119
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 120
    .line 121
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/o;->x(I)I

    .line 122
    .line 123
    .line 124
    move-result v6

    .line 125
    invoke-direct {v4, v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    .line 130
    .line 131
    new-instance v2, Landroid/widget/FrameLayout;

    .line 132
    .line 133
    iget-object v3, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 134
    .line 135
    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 136
    .line 137
    .line 138
    const/16 v3, 0xc

    .line 139
    .line 140
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/o;->x(I)I

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/o;->x(I)I

    .line 145
    .line 146
    .line 147
    move-result v6

    .line 148
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/o;->x(I)I

    .line 149
    .line 150
    .line 151
    move-result v8

    .line 152
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/o;->x(I)I

    .line 153
    .line 154
    .line 155
    move-result v3

    .line 156
    invoke-virtual {v2, v4, v6, v8, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 157
    .line 158
    .line 159
    iget-object v3, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 160
    .line 161
    invoke-static {v3}, Lcom/local/deepseekshell/k1;->o(Landroid/content/Context;)I

    .line 162
    .line 163
    .line 164
    move-result v4

    .line 165
    const/16 v6, 0x10

    .line 166
    .line 167
    invoke-static {v3, v4, v6}, Lcom/local/deepseekshell/k1;->n(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    .line 168
    .line 169
    .line 170
    move-result-object v3

    .line 171
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    .line 173
    .line 174
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 175
    .line 176
    const/16 v4, 0x54

    .line 177
    .line 178
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/o;->x(I)I

    .line 179
    .line 180
    .line 181
    move-result v4

    .line 182
    const/4 v8, -0x1

    .line 183
    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    .line 185
    .line 186
    const/16 v4, 0xa

    .line 187
    .line 188
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/o;->x(I)I

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 193
    .line 194
    const/16 v4, 0x8

    .line 195
    .line 196
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/o;->x(I)I

    .line 197
    .line 198
    .line 199
    move-result v4

    .line 200
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 201
    .line 202
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    .line 204
    .line 205
    new-instance v3, Landroid/widget/TextView;

    .line 206
    .line 207
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 208
    .line 209
    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 210
    .line 211
    .line 212
    iput-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 213
    .line 214
    const-string v4, "\u6c14\u6ce1\u9884\u89c8"

    .line 215
    .line 216
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 217
    .line 218
    .line 219
    iget-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 220
    .line 221
    const/high16 v4, 0x41800000    # 16.0f

    .line 222
    .line 223
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 224
    .line 225
    .line 226
    iget-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 227
    .line 228
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 229
    .line 230
    .line 231
    iget-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 232
    .line 233
    const/16 v4, 0xe

    .line 234
    .line 235
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/o;->x(I)I

    .line 236
    .line 237
    .line 238
    move-result v6

    .line 239
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/o;->x(I)I

    .line 240
    .line 241
    .line 242
    move-result v4

    .line 243
    invoke-virtual {v3, v6, v7, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 244
    .line 245
    .line 246
    iget-object v3, p0, Lcom/local/deepseekshell/o;->r:Landroid/widget/TextView;

    .line 247
    .line 248
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 249
    .line 250
    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    .line 255
    .line 256
    const-string v2, "\u80cc\u666f\u989c\u8272"

    .line 257
    .line 258
    invoke-direct {p0, v0, v2}, Lcom/local/deepseekshell/o;->w(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    iput-object v2, p0, Lcom/local/deepseekshell/o;->o:Landroid/widget/EditText;

    .line 263
    .line 264
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 265
    .line 266
    .line 267
    move-result-object v2

    .line 268
    check-cast v2, Landroid/widget/LinearLayout;

    .line 269
    .line 270
    const/4 v3, 0x1

    .line 271
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 272
    .line 273
    .line 274
    move-result-object v2

    .line 275
    check-cast v2, Landroid/widget/Button;

    .line 276
    .line 277
    iput-object v2, p0, Lcom/local/deepseekshell/o;->u:Landroid/widget/Button;

    .line 278
    .line 279
    const-string v2, "\u6587\u5b57\u989c\u8272"

    .line 280
    .line 281
    invoke-direct {p0, v0, v2}, Lcom/local/deepseekshell/o;->w(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    iput-object v2, p0, Lcom/local/deepseekshell/o;->p:Landroid/widget/EditText;

    .line 286
    .line 287
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 288
    .line 289
    .line 290
    move-result-object v2

    .line 291
    check-cast v2, Landroid/widget/LinearLayout;

    .line 292
    .line 293
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 294
    .line 295
    .line 296
    move-result-object v2

    .line 297
    check-cast v2, Landroid/widget/Button;

    .line 298
    .line 299
    iput-object v2, p0, Lcom/local/deepseekshell/o;->v:Landroid/widget/Button;

    .line 300
    .line 301
    iget-object v2, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 302
    .line 303
    const-string v4, "\u4e0d\u900f\u660e\u5ea6"

    .line 304
    .line 305
    invoke-virtual {v2, v0, v4}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 306
    .line 307
    .line 308
    move-result-object v2

    .line 309
    iput-object v2, p0, Lcom/local/deepseekshell/o;->s:Landroid/widget/TextView;

    .line 310
    .line 311
    new-instance v2, Landroid/widget/SeekBar;

    .line 312
    .line 313
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 314
    .line 315
    invoke-direct {v2, v4}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 316
    .line 317
    .line 318
    iput-object v2, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 319
    .line 320
    const-string v4, "\u6c14\u6ce1\u4e0d\u900f\u660e\u5ea6"

    .line 321
    .line 322
    invoke-virtual {v2, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 323
    .line 324
    .line 325
    iget-object v2, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 326
    .line 327
    const/16 v4, 0x64

    .line 328
    .line 329
    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 330
    .line 331
    .line 332
    iget-object v2, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 333
    .line 334
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 335
    .line 336
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/o;->x(I)I

    .line 337
    .line 338
    .line 339
    move-result v5

    .line 340
    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 341
    .line 342
    .line 343
    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    .line 345
    .line 346
    iget-object v2, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 347
    .line 348
    const-string v4, "\u7559\u7a7a\u4f7f\u7528\u9ed8\u8ba4\uff1b\u989c\u8272\u683c\u5f0f #RRGGBB\u3002"

    .line 349
    .line 350
    invoke-virtual {v2, v0, v4}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 351
    .line 352
    .line 353
    move-result-object v2

    .line 354
    iput-object v2, p0, Lcom/local/deepseekshell/o;->t:Landroid/widget/TextView;

    .line 355
    .line 356
    invoke-virtual {v2, v3}, Landroid/view/View;->setAccessibilityLiveRegion(I)V

    .line 357
    .line 358
    .line 359
    new-instance v2, Landroid/widget/LinearLayout;

    .line 360
    .line 361
    iget-object v4, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 362
    .line 363
    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 367
    .line 368
    .line 369
    const-string v4, "\u6062\u590d\u5f53\u524d"

    .line 370
    .line 371
    invoke-direct {p0, v2, v4}, Lcom/local/deepseekshell/o;->u(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    .line 372
    .line 373
    .line 374
    move-result-object v4

    .line 375
    const-string v5, "\u5168\u90e8\u9ed8\u8ba4"

    .line 376
    .line 377
    invoke-direct {p0, v2, v5}, Lcom/local/deepseekshell/o;->u(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    .line 378
    .line 379
    .line 380
    move-result-object v2

    .line 381
    new-instance v5, Landroid/widget/ScrollView;

    .line 382
    .line 383
    iget-object v6, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 384
    .line 385
    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 386
    .line 387
    .line 388
    invoke-virtual {v5, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 389
    .line 390
    .line 391
    iget-object v0, p0, Lcom/local/deepseekshell/o;->a:Lcom/local/deepseekshell/MainActivity;

    .line 392
    .line 393
    invoke-virtual {v0}, Lcom/local/deepseekshell/MainActivity;->n4()Lcom/local/deepseekshell/b1$b;

    .line 394
    .line 395
    .line 396
    move-result-object v0

    .line 397
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/b1$b;->j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;

    .line 398
    .line 399
    .line 400
    move-result-object v0

    .line 401
    invoke-virtual {v0, v5}, Lcom/local/deepseekshell/b1$b;->k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;

    .line 402
    .line 403
    .line 404
    move-result-object v0

    .line 405
    const-string v1, "\u53d6\u6d88"

    .line 406
    .line 407
    const/4 v5, 0x0

    .line 408
    invoke-virtual {v0, v1, v5}, Lcom/local/deepseekshell/b1$b;->h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    const-string v1, "\u4fdd\u5b58"

    .line 413
    .line 414
    invoke-virtual {v0, v1, v5}, Lcom/local/deepseekshell/b1$b;->i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;

    .line 415
    .line 416
    .line 417
    move-result-object v0

    .line 418
    invoke-virtual {v0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 419
    .line 420
    .line 421
    move-result-object v0

    .line 422
    iput-object v0, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 423
    .line 424
    invoke-static {v0}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 425
    .line 426
    .line 427
    iget-object v0, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 428
    .line 429
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 430
    .line 431
    .line 432
    move-result v0

    .line 433
    if-ne v0, v3, :cond_0

    .line 434
    .line 435
    const-string v0, "dark"

    .line 436
    .line 437
    goto :goto_0

    .line 438
    :cond_0
    const-string v0, "light"

    .line 439
    .line 440
    :goto_0
    iput-object v0, p0, Lcom/local/deepseekshell/o;->h:Ljava/lang/String;

    .line 441
    .line 442
    sget-object v0, Lcom/local/deepseekshell/j;->a:[Ljava/lang/String;

    .line 443
    .line 444
    aget-object v0, v0, v7

    .line 445
    .line 446
    iput-object v0, p0, Lcom/local/deepseekshell/o;->i:Ljava/lang/String;

    .line 447
    .line 448
    invoke-direct {p0}, Lcom/local/deepseekshell/o;->t()V

    .line 449
    .line 450
    .line 451
    new-instance v0, Lcom/local/deepseekshell/o$a;

    .line 452
    .line 453
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/o$a;-><init>(Lcom/local/deepseekshell/o;)V

    .line 454
    .line 455
    .line 456
    iget-object v1, p0, Lcom/local/deepseekshell/o;->m:Landroid/widget/Spinner;

    .line 457
    .line 458
    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 459
    .line 460
    .line 461
    iget-object v1, p0, Lcom/local/deepseekshell/o;->n:Landroid/widget/Spinner;

    .line 462
    .line 463
    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 464
    .line 465
    .line 466
    new-instance v0, Lcom/local/deepseekshell/o$b;

    .line 467
    .line 468
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/o$b;-><init>(Lcom/local/deepseekshell/o;)V

    .line 469
    .line 470
    .line 471
    iget-object v1, p0, Lcom/local/deepseekshell/o;->o:Landroid/widget/EditText;

    .line 472
    .line 473
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 474
    .line 475
    .line 476
    iget-object v1, p0, Lcom/local/deepseekshell/o;->p:Landroid/widget/EditText;

    .line 477
    .line 478
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 479
    .line 480
    .line 481
    iget-object v0, p0, Lcom/local/deepseekshell/o;->q:Landroid/widget/SeekBar;

    .line 482
    .line 483
    new-instance v1, Lcom/local/deepseekshell/o$c;

    .line 484
    .line 485
    invoke-direct {v1, p0}, Lcom/local/deepseekshell/o$c;-><init>(Lcom/local/deepseekshell/o;)V

    .line 486
    .line 487
    .line 488
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 489
    .line 490
    .line 491
    iget-object v0, p0, Lcom/local/deepseekshell/o;->u:Landroid/widget/Button;

    .line 492
    .line 493
    new-instance v1, Lcom/local/deepseekshell/m;

    .line 494
    .line 495
    invoke-direct {v1, p0, v7}, Lcom/local/deepseekshell/m;-><init>(Lcom/local/deepseekshell/o;I)V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 499
    .line 500
    .line 501
    iget-object v0, p0, Lcom/local/deepseekshell/o;->v:Landroid/widget/Button;

    .line 502
    .line 503
    new-instance v1, Lcom/local/deepseekshell/m;

    .line 504
    .line 505
    invoke-direct {v1, p0, v3}, Lcom/local/deepseekshell/m;-><init>(Lcom/local/deepseekshell/o;I)V

    .line 506
    .line 507
    .line 508
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 509
    .line 510
    .line 511
    new-instance v0, Lcom/local/deepseekshell/m;

    .line 512
    .line 513
    const/4 v1, 0x2

    .line 514
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/m;-><init>(Lcom/local/deepseekshell/o;I)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    .line 519
    .line 520
    new-instance v0, Lcom/local/deepseekshell/m;

    .line 521
    .line 522
    const/4 v1, 0x3

    .line 523
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/m;-><init>(Lcom/local/deepseekshell/o;I)V

    .line 524
    .line 525
    .line 526
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    .line 528
    .line 529
    iget-object v0, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 530
    .line 531
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    new-instance v1, Lcom/local/deepseekshell/m;

    .line 536
    .line 537
    const/4 v2, 0x4

    .line 538
    invoke-direct {v1, p0, v2}, Lcom/local/deepseekshell/m;-><init>(Lcom/local/deepseekshell/o;I)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 542
    .line 543
    .line 544
    iget-object v0, p0, Lcom/local/deepseekshell/o;->j:Landroid/app/AlertDialog;

    .line 545
    .line 546
    new-instance v1, Lcom/local/deepseekshell/n;

    .line 547
    .line 548
    invoke-direct {v1, p0}, Lcom/local/deepseekshell/n;-><init>(Lcom/local/deepseekshell/o;)V

    .line 549
    .line 550
    .line 551
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 552
    .line 553
    .line 554
    return-void
.end method
