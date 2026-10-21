.class public final Lf5;
.super Ls4;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lfe0;
.implements Landroid/view/LayoutInflater$Factory2;


# static fields
.field public static final i0:Lvs0;

.field public static final j0:[I

.field public static final k0:Z


# instance fields
.field public A:Z

.field public B:Landroid/view/ViewGroup;

.field public C:Landroid/widget/TextView;

.field public D:Landroid/view/View;

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:Z

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:[Le5;

.field public N:Le5;

.field public O:Z

.field public P:Z

.field public Q:Z

.field public R:Z

.field public S:Landroid/content/res/Configuration;

.field public final T:I

.field public U:I

.field public V:I

.field public W:Z

.field public X:La5;

.field public Y:La5;

.field public Z:Z

.field public a0:I

.field public final b0:Lt4;

.field public c0:Z

.field public d0:Landroid/graphics/Rect;

.field public e0:Landroid/graphics/Rect;

.field public f0:Ls6;

.field public g0:Landroid/window/OnBackInvokedDispatcher;

.field public h0:Landroid/window/OnBackInvokedCallback;

.field public final l:Lq3;

.field public final m:Landroid/content/Context;

.field public n:Landroid/view/Window;

.field public o:Lz4;

.field public p:Lv41;

.field public q:Ljava/lang/CharSequence;

.field public r:Ljm;

.field public s:Lor1;

.field public t:Lup0;

.field public u:Lp2;

.field public v:Landroidx/appcompat/widget/ActionBarContextView;

.field public w:Landroid/widget/PopupWindow;

.field public x:Lt4;

.field public y:Lf31;

.field public final z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lvs0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lf5;->i0:Lvs0;

    .line 8
    .line 9
    const v0, 0x1010054

    .line 10
    .line 11
    .line 12
    filled-new-array {v0}, [I

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    sput-object v0, Lf5;->j0:[I

    .line 17
    .line 18
    const-string v0, "robolectric"

    .line 19
    .line 20
    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    xor-int/lit8 v0, v0, 0x1

    .line 27
    .line 28
    sput-boolean v0, Lf5;->k0:Z

    .line 29
    .line 30
    return-void
.end method

.method public constructor <init>(Lq3;Lq3;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    iput-object v1, p0, Lf5;->y:Lf31;

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    iput-boolean v1, p0, Lf5;->z:Z

    .line 17
    .line 18
    const/16 v1, -0x64

    .line 19
    .line 20
    iput v1, p0, Lf5;->T:I

    .line 21
    .line 22
    new-instance v2, Lt4;

    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-direct {v2, p0, v3}, Lt4;-><init>(Lf5;I)V

    .line 26
    .line 27
    .line 28
    iput-object v2, p0, Lf5;->b0:Lt4;

    .line 29
    .line 30
    iput-object p2, p0, Lf5;->m:Landroid/content/Context;

    .line 31
    .line 32
    iput-object p1, p0, Lf5;->l:Lq3;

    .line 33
    .line 34
    :goto_0
    if-eqz p2, :cond_0

    .line 35
    .line 36
    instance-of p1, p2, Landroid/content/ContextWrapper;

    .line 37
    .line 38
    if-eqz p1, :cond_0

    .line 39
    .line 40
    check-cast p2, Landroid/content/ContextWrapper;

    .line 41
    .line 42
    invoke-virtual {p2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    goto :goto_0

    .line 47
    :cond_0
    iget p1, p0, Lf5;->T:I

    .line 48
    .line 49
    if-ne p1, v1, :cond_1

    .line 50
    .line 51
    iget-object p1, p0, Lf5;->l:Lq3;

    .line 52
    .line 53
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    sget-object p2, Lf5;->i0:Lvs0;

    .line 62
    .line 63
    invoke-virtual {p2, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    check-cast p1, Ljava/lang/Integer;

    .line 68
    .line 69
    if-eqz p1, :cond_1

    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    iput p1, p0, Lf5;->T:I

    .line 76
    .line 77
    iget-object p1, p0, Lf5;->l:Lq3;

    .line 78
    .line 79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-virtual {p2, p1}, Lvs0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    :cond_1
    if-eqz v0, :cond_2

    .line 91
    .line 92
    invoke-virtual {p0, v0}, Lf5;->f(Landroid/view/Window;)V

    .line 93
    .line 94
    .line 95
    :cond_2
    invoke-static {}, Li5;->c()V

    .line 96
    .line 97
    .line 98
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lf5;->P:Z

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    invoke-virtual {p0, v1}, Lf5;->e(Z)Z

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lf5;->n()V

    .line 9
    .line 10
    .line 11
    new-instance v1, Landroid/content/res/Configuration;

    .line 12
    .line 13
    iget-object v2, p0, Lf5;->m:Landroid/content/Context;

    .line 14
    .line 15
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lf5;->S:Landroid/content/res/Configuration;

    .line 27
    .line 28
    iput-boolean v0, p0, Lf5;->Q:Z

    .line 29
    .line 30
    return-void
.end method

.method public final c(Lhe0;Landroid/view/MenuItem;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_3

    .line 9
    .line 10
    iget-boolean v2, p0, Lf5;->R:Z

    .line 11
    .line 12
    if-nez v2, :cond_3

    .line 13
    .line 14
    invoke-virtual {p1}, Lhe0;->k()Lhe0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object p0, p0, Lf5;->M:[Le5;

    .line 19
    .line 20
    if-eqz p0, :cond_0

    .line 21
    .line 22
    array-length v2, p0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move v2, v1

    .line 25
    :goto_0
    move v3, v1

    .line 26
    :goto_1
    if-ge v3, v2, :cond_2

    .line 27
    .line 28
    aget-object v4, p0, v3

    .line 29
    .line 30
    if-eqz v4, :cond_1

    .line 31
    .line 32
    iget-object v5, v4, Le5;->h:Lhe0;

    .line 33
    .line 34
    if-ne v5, p1, :cond_1

    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    const/4 v4, 0x0

    .line 41
    :goto_2
    if-eqz v4, :cond_3

    .line 42
    .line 43
    iget p0, v4, Le5;->a:I

    .line 44
    .line 45
    invoke-interface {v0, p0, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    return p0

    .line 50
    :cond_3
    return v1
.end method

.method public final d(I)Z
    .locals 5

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    const/16 v1, 0x6d

    .line 4
    .line 5
    const/16 v2, 0x6c

    .line 6
    .line 7
    const-string v3, "AppCompatDelegate"

    .line 8
    .line 9
    if-ne p1, v0, :cond_0

    .line 10
    .line 11
    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature."

    .line 12
    .line 13
    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move p1, v2

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/16 v0, 0x9

    .line 19
    .line 20
    if-ne p1, v0, :cond_1

    .line 21
    .line 22
    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature."

    .line 23
    .line 24
    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move p1, v1

    .line 28
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lf5;->K:Z

    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    if-eqz v0, :cond_2

    .line 32
    .line 33
    if-ne p1, v2, :cond_2

    .line 34
    .line 35
    return v3

    .line 36
    :cond_2
    iget-boolean v0, p0, Lf5;->G:Z

    .line 37
    .line 38
    const/4 v4, 0x1

    .line 39
    if-eqz v0, :cond_3

    .line 40
    .line 41
    if-ne p1, v4, :cond_3

    .line 42
    .line 43
    iput-boolean v3, p0, Lf5;->G:Z

    .line 44
    .line 45
    :cond_3
    if-eq p1, v4, :cond_9

    .line 46
    .line 47
    const/4 v0, 0x2

    .line 48
    if-eq p1, v0, :cond_8

    .line 49
    .line 50
    const/4 v0, 0x5

    .line 51
    if-eq p1, v0, :cond_7

    .line 52
    .line 53
    const/16 v0, 0xa

    .line 54
    .line 55
    if-eq p1, v0, :cond_6

    .line 56
    .line 57
    if-eq p1, v2, :cond_5

    .line 58
    .line 59
    if-eq p1, v1, :cond_4

    .line 60
    .line 61
    iget-object p0, p0, Lf5;->n:Landroid/view/Window;

    .line 62
    .line 63
    invoke-virtual {p0, p1}, Landroid/view/Window;->requestFeature(I)Z

    .line 64
    .line 65
    .line 66
    move-result p0

    .line 67
    return p0

    .line 68
    :cond_4
    invoke-virtual {p0}, Lf5;->x()V

    .line 69
    .line 70
    .line 71
    iput-boolean v4, p0, Lf5;->H:Z

    .line 72
    .line 73
    return v4

    .line 74
    :cond_5
    invoke-virtual {p0}, Lf5;->x()V

    .line 75
    .line 76
    .line 77
    iput-boolean v4, p0, Lf5;->G:Z

    .line 78
    .line 79
    return v4

    .line 80
    :cond_6
    invoke-virtual {p0}, Lf5;->x()V

    .line 81
    .line 82
    .line 83
    iput-boolean v4, p0, Lf5;->I:Z

    .line 84
    .line 85
    return v4

    .line 86
    :cond_7
    invoke-virtual {p0}, Lf5;->x()V

    .line 87
    .line 88
    .line 89
    iput-boolean v4, p0, Lf5;->F:Z

    .line 90
    .line 91
    return v4

    .line 92
    :cond_8
    invoke-virtual {p0}, Lf5;->x()V

    .line 93
    .line 94
    .line 95
    iput-boolean v4, p0, Lf5;->E:Z

    .line 96
    .line 97
    return v4

    .line 98
    :cond_9
    invoke-virtual {p0}, Lf5;->x()V

    .line 99
    .line 100
    .line 101
    iput-boolean v4, p0, Lf5;->K:Z

    .line 102
    .line 103
    return v4
.end method

.method public final e(Z)Z
    .locals 9

    .line 1
    iget-boolean v0, p0, Lf5;->R:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    const/16 v0, -0x64

    .line 8
    .line 9
    iget v2, p0, Lf5;->T:I

    .line 10
    .line 11
    if-eq v2, v0, :cond_1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_1
    sget v2, Ls4;->c:I

    .line 15
    .line 16
    :goto_0
    const/4 v3, 0x3

    .line 17
    const/4 v4, 0x2

    .line 18
    const/4 v5, 0x1

    .line 19
    iget-object v6, p0, Lf5;->m:Landroid/content/Context;

    .line 20
    .line 21
    const/4 v7, -0x1

    .line 22
    if-eq v2, v0, :cond_7

    .line 23
    .line 24
    if-eq v2, v7, :cond_6

    .line 25
    .line 26
    if-eqz v2, :cond_4

    .line 27
    .line 28
    if-eq v2, v5, :cond_6

    .line 29
    .line 30
    if-eq v2, v4, :cond_6

    .line 31
    .line 32
    if-ne v2, v3, :cond_3

    .line 33
    .line 34
    iget-object v0, p0, Lf5;->Y:La5;

    .line 35
    .line 36
    if-nez v0, :cond_2

    .line 37
    .line 38
    new-instance v0, La5;

    .line 39
    .line 40
    invoke-direct {v0, p0, v6}, La5;-><init>(Lf5;Landroid/content/Context;)V

    .line 41
    .line 42
    .line 43
    iput-object v0, p0, Lf5;->Y:La5;

    .line 44
    .line 45
    :cond_2
    iget-object v0, p0, Lf5;->Y:La5;

    .line 46
    .line 47
    invoke-virtual {v0}, La5;->e()I

    .line 48
    .line 49
    .line 50
    move-result v7

    .line 51
    goto :goto_1

    .line 52
    :cond_3
    const-string p0, "Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate."

    .line 53
    .line 54
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return v1

    .line 58
    :cond_4
    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    const-string v8, "uimode"

    .line 63
    .line 64
    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    check-cast v0, Landroid/app/UiModeManager;

    .line 69
    .line 70
    invoke-virtual {v0}, Landroid/app/UiModeManager;->getNightMode()I

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-nez v0, :cond_5

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_5
    invoke-virtual {p0, v6}, Lf5;->p(Landroid/content/Context;)Lc5;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-virtual {v0}, Lc5;->e()I

    .line 82
    .line 83
    .line 84
    move-result v7

    .line 85
    goto :goto_1

    .line 86
    :cond_6
    move v7, v2

    .line 87
    :cond_7
    :goto_1
    if-eq v7, v5, :cond_9

    .line 88
    .line 89
    if-eq v7, v4, :cond_8

    .line 90
    .line 91
    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 104
    .line 105
    and-int/lit8 v0, v0, 0x30

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_8
    const/16 v0, 0x20

    .line 109
    .line 110
    goto :goto_2

    .line 111
    :cond_9
    const/16 v0, 0x10

    .line 112
    .line 113
    :goto_2
    new-instance v4, Landroid/content/res/Configuration;

    .line 114
    .line 115
    invoke-direct {v4}, Landroid/content/res/Configuration;-><init>()V

    .line 116
    .line 117
    .line 118
    const/4 v7, 0x0

    .line 119
    iput v7, v4, Landroid/content/res/Configuration;->fontScale:F

    .line 120
    .line 121
    iget v7, v4, Landroid/content/res/Configuration;->uiMode:I

    .line 122
    .line 123
    and-int/lit8 v7, v7, -0x31

    .line 124
    .line 125
    or-int/2addr v0, v7

    .line 126
    iput v0, v4, Landroid/content/res/Configuration;->uiMode:I

    .line 127
    .line 128
    iput-boolean v5, p0, Lf5;->W:Z

    .line 129
    .line 130
    iget v0, p0, Lf5;->V:I

    .line 131
    .line 132
    iget-object v7, p0, Lf5;->S:Landroid/content/res/Configuration;

    .line 133
    .line 134
    if-nez v7, :cond_a

    .line 135
    .line 136
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 137
    .line 138
    .line 139
    move-result-object v7

    .line 140
    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 141
    .line 142
    .line 143
    move-result-object v7

    .line 144
    :cond_a
    iget v8, v7, Landroid/content/res/Configuration;->uiMode:I

    .line 145
    .line 146
    and-int/lit8 v8, v8, 0x30

    .line 147
    .line 148
    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    .line 149
    .line 150
    and-int/lit8 v4, v4, 0x30

    .line 151
    .line 152
    invoke-static {v7}, Lw4;->b(Landroid/content/res/Configuration;)Lu80;

    .line 153
    .line 154
    .line 155
    if-eq v8, v4, :cond_b

    .line 156
    .line 157
    const/16 v7, 0x200

    .line 158
    .line 159
    goto :goto_3

    .line 160
    :cond_b
    move v7, v1

    .line 161
    :goto_3
    not-int v0, v0

    .line 162
    and-int/2addr v0, v7

    .line 163
    if-eqz v0, :cond_c

    .line 164
    .line 165
    if-eqz p1, :cond_c

    .line 166
    .line 167
    iget-boolean p1, p0, Lf5;->P:Z

    .line 168
    .line 169
    if-eqz p1, :cond_c

    .line 170
    .line 171
    sget-boolean p1, Lf5;->k0:Z

    .line 172
    .line 173
    if-nez p1, :cond_c

    .line 174
    .line 175
    iget-boolean p1, p0, Lf5;->Q:Z

    .line 176
    .line 177
    :cond_c
    if-eqz v7, :cond_e

    .line 178
    .line 179
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    new-instance v0, Landroid/content/res/Configuration;

    .line 184
    .line 185
    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 186
    .line 187
    .line 188
    move-result-object v1

    .line 189
    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 193
    .line 194
    .line 195
    move-result-object v1

    .line 196
    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    .line 197
    .line 198
    and-int/lit8 v1, v1, -0x31

    .line 199
    .line 200
    or-int/2addr v1, v4

    .line 201
    iput v1, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 202
    .line 203
    const/4 v1, 0x0

    .line 204
    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 205
    .line 206
    .line 207
    iget p1, p0, Lf5;->U:I

    .line 208
    .line 209
    if-eqz p1, :cond_d

    .line 210
    .line 211
    invoke-virtual {v6, p1}, Landroid/content/Context;->setTheme(I)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v6}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 215
    .line 216
    .line 217
    move-result-object p1

    .line 218
    iget v0, p0, Lf5;->U:I

    .line 219
    .line 220
    invoke-virtual {p1, v0, v5}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 221
    .line 222
    .line 223
    :cond_d
    move v1, v5

    .line 224
    :cond_e
    if-nez v2, :cond_f

    .line 225
    .line 226
    invoke-virtual {p0, v6}, Lf5;->p(Landroid/content/Context;)Lc5;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    invoke-virtual {p1}, Lc5;->h()V

    .line 231
    .line 232
    .line 233
    goto :goto_4

    .line 234
    :cond_f
    iget-object p1, p0, Lf5;->X:La5;

    .line 235
    .line 236
    if-eqz p1, :cond_10

    .line 237
    .line 238
    invoke-virtual {p1}, Lc5;->c()V

    .line 239
    .line 240
    .line 241
    :cond_10
    :goto_4
    iget-object p1, p0, Lf5;->Y:La5;

    .line 242
    .line 243
    if-ne v2, v3, :cond_12

    .line 244
    .line 245
    if-nez p1, :cond_11

    .line 246
    .line 247
    new-instance p1, La5;

    .line 248
    .line 249
    invoke-direct {p1, p0, v6}, La5;-><init>(Lf5;Landroid/content/Context;)V

    .line 250
    .line 251
    .line 252
    iput-object p1, p0, Lf5;->Y:La5;

    .line 253
    .line 254
    :cond_11
    iget-object p0, p0, Lf5;->Y:La5;

    .line 255
    .line 256
    invoke-virtual {p0}, Lc5;->h()V

    .line 257
    .line 258
    .line 259
    goto :goto_5

    .line 260
    :cond_12
    if-eqz p1, :cond_13

    .line 261
    .line 262
    invoke-virtual {p1}, Lc5;->c()V

    .line 263
    .line 264
    .line 265
    :cond_13
    :goto_5
    return v1
.end method

.method public final f(Landroid/view/Window;)V
    .locals 7

    .line 1
    const-string v0, "AppCompat has already installed itself into the Window"

    .line 2
    .line 3
    iget-object v1, p0, Lf5;->n:Landroid/view/Window;

    .line 4
    .line 5
    if-nez v1, :cond_5

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    instance-of v2, v1, Lz4;

    .line 12
    .line 13
    if-nez v2, :cond_4

    .line 14
    .line 15
    new-instance v0, Lz4;

    .line 16
    .line 17
    invoke-direct {v0, p0, v1}, Lz4;-><init>(Lf5;Landroid/view/Window$Callback;)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lf5;->o:Lz4;

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Lf5;->m:Landroid/content/Context;

    .line 26
    .line 27
    sget-object v1, Lf5;->j0:[I

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const/4 v3, 0x0

    .line 35
    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-eqz v4, :cond_0

    .line 40
    .line 41
    invoke-virtual {v1, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_0

    .line 46
    .line 47
    invoke-static {}, Li5;->a()Li5;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    monitor-enter v4

    .line 52
    :try_start_0
    iget-object v5, v4, Li5;->a:Llp0;

    .line 53
    .line 54
    const/4 v6, 0x1

    .line 55
    invoke-virtual {v5, v0, v3, v6}, Llp0;->e(Landroid/content/Context;IZ)Landroid/graphics/drawable/Drawable;

    .line 56
    .line 57
    .line 58
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    monitor-exit v4

    .line 60
    goto :goto_0

    .line 61
    :catchall_0
    move-exception p0

    .line 62
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    throw p0

    .line 64
    :cond_0
    move-object v0, v2

    .line 65
    :goto_0
    if-eqz v0, :cond_1

    .line 66
    .line 67
    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 68
    .line 69
    .line 70
    :cond_1
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 71
    .line 72
    .line 73
    iput-object p1, p0, Lf5;->n:Landroid/view/Window;

    .line 74
    .line 75
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 76
    .line 77
    const/16 v0, 0x21

    .line 78
    .line 79
    if-lt p1, v0, :cond_3

    .line 80
    .line 81
    iget-object p1, p0, Lf5;->g0:Landroid/window/OnBackInvokedDispatcher;

    .line 82
    .line 83
    if-nez p1, :cond_3

    .line 84
    .line 85
    if-eqz p1, :cond_2

    .line 86
    .line 87
    iget-object v0, p0, Lf5;->h0:Landroid/window/OnBackInvokedCallback;

    .line 88
    .line 89
    if-eqz v0, :cond_2

    .line 90
    .line 91
    invoke-static {p1, v0}, Ly4;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    iput-object v2, p0, Lf5;->h0:Landroid/window/OnBackInvokedCallback;

    .line 95
    .line 96
    :cond_2
    iput-object v2, p0, Lf5;->g0:Landroid/window/OnBackInvokedDispatcher;

    .line 97
    .line 98
    invoke-virtual {p0}, Lf5;->y()V

    .line 99
    .line 100
    .line 101
    :cond_3
    return-void

    .line 102
    :cond_4
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    :cond_5
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    return-void
.end method

.method public final g(ILe5;Lhe0;)V
    .locals 2

    .line 1
    if-nez p3, :cond_1

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    if-ltz p1, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lf5;->M:[Le5;

    .line 8
    .line 9
    array-length v1, v0

    .line 10
    if-ge p1, v1, :cond_0

    .line 11
    .line 12
    aget-object p2, v0, p1

    .line 13
    .line 14
    :cond_0
    if-eqz p2, :cond_1

    .line 15
    .line 16
    iget-object p3, p2, Le5;->h:Lhe0;

    .line 17
    .line 18
    :cond_1
    if-eqz p2, :cond_2

    .line 19
    .line 20
    iget-boolean p2, p2, Le5;->m:Z

    .line 21
    .line 22
    if-nez p2, :cond_2

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_2
    iget-boolean p2, p0, Lf5;->R:Z

    .line 26
    .line 27
    if-nez p2, :cond_3

    .line 28
    .line 29
    iget-object p2, p0, Lf5;->o:Lz4;

    .line 30
    .line 31
    iget-object p0, p0, Lf5;->n:Landroid/view/Window;

    .line 32
    .line 33
    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    const/4 v0, 0x1

    .line 41
    const/4 v1, 0x0

    .line 42
    :try_start_0
    iput-boolean v0, p2, Lz4;->l:Z

    .line 43
    .line 44
    invoke-interface {p0, p1, p3}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    .line 46
    .line 47
    iput-boolean v1, p2, Lz4;->l:Z

    .line 48
    .line 49
    return-void

    .line 50
    :catchall_0
    move-exception p0

    .line 51
    iput-boolean v1, p2, Lz4;->l:Z

    .line 52
    .line 53
    throw p0

    .line 54
    :cond_3
    :goto_0
    return-void
.end method

.method public final h(Lhe0;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lf5;->L:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lf5;->L:Z

    .line 8
    .line 9
    iget-object v0, p0, Lf5;->r:Ljm;

    .line 10
    .line 11
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 14
    .line 15
    .line 16
    iget-object v0, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 17
    .line 18
    check-cast v0, Landroidx/appcompat/widget/h;

    .line 19
    .line 20
    iget-object v0, v0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 21
    .line 22
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    invoke-virtual {v0}, Landroidx/appcompat/widget/a;->c()Z

    .line 31
    .line 32
    .line 33
    iget-object v0, v0, Landroidx/appcompat/widget/a;->B:Lj2;

    .line 34
    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    invoke-virtual {v0}, Lse0;->b()Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_1

    .line 42
    .line 43
    iget-object v0, v0, Lse0;->i:Lpe0;

    .line 44
    .line 45
    invoke-interface {v0}, Lqs0;->dismiss()V

    .line 46
    .line 47
    .line 48
    :cond_1
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    if-eqz v0, :cond_2

    .line 55
    .line 56
    iget-boolean v1, p0, Lf5;->R:Z

    .line 57
    .line 58
    if-nez v1, :cond_2

    .line 59
    .line 60
    const/16 v1, 0x6c

    .line 61
    .line 62
    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 63
    .line 64
    .line 65
    :cond_2
    const/4 p1, 0x0

    .line 66
    iput-boolean p1, p0, Lf5;->L:Z

    .line 67
    .line 68
    return-void
.end method

.method public final i(Lhe0;)V
    .locals 5

    .line 1
    iget-object p1, p0, Lf5;->r:Ljm;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz p1, :cond_5

    .line 6
    .line 7
    check-cast p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 10
    .line 11
    .line 12
    iget-object p1, p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 13
    .line 14
    check-cast p1, Landroidx/appcompat/widget/h;

    .line 15
    .line 16
    iget-object p1, p1, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 17
    .line 18
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-nez v2, :cond_5

    .line 23
    .line 24
    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 25
    .line 26
    if-eqz p1, :cond_5

    .line 27
    .line 28
    iget-boolean p1, p1, Landroidx/appcompat/widget/ActionMenuView;->A:Z

    .line 29
    .line 30
    if-eqz p1, :cond_5

    .line 31
    .line 32
    iget-object p1, p0, Lf5;->m:Landroid/content/Context;

    .line 33
    .line 34
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_0

    .line 43
    .line 44
    iget-object p1, p0, Lf5;->r:Ljm;

    .line 45
    .line 46
    check-cast p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 47
    .line 48
    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 49
    .line 50
    .line 51
    iget-object p1, p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 52
    .line 53
    check-cast p1, Landroidx/appcompat/widget/h;

    .line 54
    .line 55
    iget-object p1, p1, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 56
    .line 57
    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 58
    .line 59
    if-eqz p1, :cond_5

    .line 60
    .line 61
    iget-object p1, p1, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 62
    .line 63
    if-eqz p1, :cond_5

    .line 64
    .line 65
    iget-object v2, p1, Landroidx/appcompat/widget/a;->C:Ll2;

    .line 66
    .line 67
    if-nez v2, :cond_0

    .line 68
    .line 69
    invoke-virtual {p1}, Landroidx/appcompat/widget/a;->h()Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eqz p1, :cond_5

    .line 74
    .line 75
    :cond_0
    iget-object p1, p0, Lf5;->n:Landroid/view/Window;

    .line 76
    .line 77
    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 82
    .line 83
    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 84
    .line 85
    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 86
    .line 87
    .line 88
    iget-object v2, v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 89
    .line 90
    check-cast v2, Landroidx/appcompat/widget/h;

    .line 91
    .line 92
    iget-object v2, v2, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 93
    .line 94
    iget-object v2, v2, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 95
    .line 96
    const/16 v3, 0x6c

    .line 97
    .line 98
    if-eqz v2, :cond_2

    .line 99
    .line 100
    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 101
    .line 102
    if-eqz v2, :cond_2

    .line 103
    .line 104
    invoke-virtual {v2}, Landroidx/appcompat/widget/a;->h()Z

    .line 105
    .line 106
    .line 107
    move-result v2

    .line 108
    if-eqz v2, :cond_2

    .line 109
    .line 110
    iget-object v0, p0, Lf5;->r:Ljm;

    .line 111
    .line 112
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 113
    .line 114
    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 115
    .line 116
    .line 117
    iget-object v0, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 118
    .line 119
    check-cast v0, Landroidx/appcompat/widget/h;

    .line 120
    .line 121
    iget-object v0, v0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 122
    .line 123
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 124
    .line 125
    if-eqz v0, :cond_1

    .line 126
    .line 127
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 128
    .line 129
    if-eqz v0, :cond_1

    .line 130
    .line 131
    invoke-virtual {v0}, Landroidx/appcompat/widget/a;->c()Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    :cond_1
    iget-boolean v0, p0, Lf5;->R:Z

    .line 136
    .line 137
    if-nez v0, :cond_4

    .line 138
    .line 139
    invoke-virtual {p0, v1}, Lf5;->q(I)Le5;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    iget-object p0, p0, Le5;->h:Lhe0;

    .line 144
    .line 145
    invoke-interface {p1, v3, p0}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 146
    .line 147
    .line 148
    return-void

    .line 149
    :cond_2
    if-eqz p1, :cond_4

    .line 150
    .line 151
    iget-boolean v2, p0, Lf5;->R:Z

    .line 152
    .line 153
    if-nez v2, :cond_4

    .line 154
    .line 155
    iget-boolean v2, p0, Lf5;->Z:Z

    .line 156
    .line 157
    if-eqz v2, :cond_3

    .line 158
    .line 159
    iget v2, p0, Lf5;->a0:I

    .line 160
    .line 161
    and-int/2addr v0, v2

    .line 162
    if-eqz v0, :cond_3

    .line 163
    .line 164
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 165
    .line 166
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    iget-object v2, p0, Lf5;->b0:Lt4;

    .line 171
    .line 172
    invoke-virtual {v0, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 173
    .line 174
    .line 175
    invoke-virtual {v2}, Lt4;->run()V

    .line 176
    .line 177
    .line 178
    :cond_3
    invoke-virtual {p0, v1}, Lf5;->q(I)Le5;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    iget-object v2, v0, Le5;->h:Lhe0;

    .line 183
    .line 184
    if-eqz v2, :cond_4

    .line 185
    .line 186
    iget-boolean v4, v0, Le5;->o:Z

    .line 187
    .line 188
    if-nez v4, :cond_4

    .line 189
    .line 190
    iget-object v4, v0, Le5;->g:Landroid/view/View;

    .line 191
    .line 192
    invoke-interface {p1, v1, v4, v2}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    if-eqz v1, :cond_4

    .line 197
    .line 198
    iget-object v0, v0, Le5;->h:Lhe0;

    .line 199
    .line 200
    invoke-interface {p1, v3, v0}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 201
    .line 202
    .line 203
    iget-object p0, p0, Lf5;->r:Ljm;

    .line 204
    .line 205
    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 206
    .line 207
    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 208
    .line 209
    .line 210
    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 211
    .line 212
    check-cast p0, Landroidx/appcompat/widget/h;

    .line 213
    .line 214
    iget-object p0, p0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 215
    .line 216
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 217
    .line 218
    if-eqz p0, :cond_4

    .line 219
    .line 220
    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 221
    .line 222
    if-eqz p0, :cond_4

    .line 223
    .line 224
    invoke-virtual {p0}, Landroidx/appcompat/widget/a;->l()Z

    .line 225
    .line 226
    .line 227
    :cond_4
    return-void

    .line 228
    :cond_5
    invoke-virtual {p0, v1}, Lf5;->q(I)Le5;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    iput-boolean v0, p1, Le5;->n:Z

    .line 233
    .line 234
    invoke-virtual {p0, p1, v1}, Lf5;->j(Le5;Z)V

    .line 235
    .line 236
    .line 237
    const/4 v0, 0x0

    .line 238
    invoke-virtual {p0, p1, v0}, Lf5;->u(Le5;Landroid/view/KeyEvent;)V

    .line 239
    .line 240
    .line 241
    return-void
.end method

.method public final j(Le5;Z)V
    .locals 3

    .line 1
    if-eqz p2, :cond_0

    .line 2
    .line 3
    iget v0, p1, Le5;->a:I

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lf5;->r:Ljm;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 14
    .line 15
    .line 16
    iget-object v0, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 17
    .line 18
    check-cast v0, Landroidx/appcompat/widget/h;

    .line 19
    .line 20
    iget-object v0, v0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 21
    .line 22
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 23
    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 27
    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    invoke-virtual {v0}, Landroidx/appcompat/widget/a;->h()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    iget-object p1, p1, Le5;->h:Lhe0;

    .line 37
    .line 38
    invoke-virtual {p0, p1}, Lf5;->h(Lhe0;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    iget-object v0, p0, Lf5;->m:Landroid/content/Context;

    .line 43
    .line 44
    const-string v1, "window"

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    check-cast v0, Landroid/view/WindowManager;

    .line 51
    .line 52
    const/4 v1, 0x0

    .line 53
    if-eqz v0, :cond_1

    .line 54
    .line 55
    iget-boolean v2, p1, Le5;->m:Z

    .line 56
    .line 57
    if-eqz v2, :cond_1

    .line 58
    .line 59
    iget-object v2, p1, Le5;->e:Ld5;

    .line 60
    .line 61
    if-eqz v2, :cond_1

    .line 62
    .line 63
    invoke-interface {v0, v2}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    .line 64
    .line 65
    .line 66
    if-eqz p2, :cond_1

    .line 67
    .line 68
    iget p2, p1, Le5;->a:I

    .line 69
    .line 70
    invoke-virtual {p0, p2, p1, v1}, Lf5;->g(ILe5;Lhe0;)V

    .line 71
    .line 72
    .line 73
    :cond_1
    const/4 p2, 0x0

    .line 74
    iput-boolean p2, p1, Le5;->k:Z

    .line 75
    .line 76
    iput-boolean p2, p1, Le5;->l:Z

    .line 77
    .line 78
    iput-boolean p2, p1, Le5;->m:Z

    .line 79
    .line 80
    iput-object v1, p1, Le5;->f:Landroid/view/View;

    .line 81
    .line 82
    const/4 p2, 0x1

    .line 83
    iput-boolean p2, p1, Le5;->n:Z

    .line 84
    .line 85
    iget-object p2, p0, Lf5;->N:Le5;

    .line 86
    .line 87
    if-ne p2, p1, :cond_2

    .line 88
    .line 89
    iput-object v1, p0, Lf5;->N:Le5;

    .line 90
    .line 91
    :cond_2
    iget p1, p1, Le5;->a:I

    .line 92
    .line 93
    if-nez p1, :cond_3

    .line 94
    .line 95
    invoke-virtual {p0}, Lf5;->y()V

    .line 96
    .line 97
    .line 98
    :cond_3
    return-void
.end method

.method public final k(Landroid/view/KeyEvent;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lf5;->l:Lq3;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_7

    .line 5
    .line 6
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_7

    .line 13
    .line 14
    sget-object v2, Lt21;->a:Ljava/util/WeakHashMap;

    .line 15
    .line 16
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 17
    .line 18
    const/16 v3, 0x1c

    .line 19
    .line 20
    if-lt v2, v3, :cond_0

    .line 21
    .line 22
    goto/16 :goto_0

    .line 23
    .line 24
    :cond_0
    sget-object v2, Ls21;->d:Ljava/util/ArrayList;

    .line 25
    .line 26
    sget v2, Lym0;->tag_unhandled_key_event_manager:I

    .line 27
    .line 28
    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Ls21;

    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    if-nez v2, :cond_1

    .line 36
    .line 37
    new-instance v2, Ls21;

    .line 38
    .line 39
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object v3, v2, Ls21;->a:Ljava/util/WeakHashMap;

    .line 43
    .line 44
    iput-object v3, v2, Ls21;->b:Landroid/util/SparseArray;

    .line 45
    .line 46
    iput-object v3, v2, Ls21;->c:Ljava/lang/ref/WeakReference;

    .line 47
    .line 48
    sget v4, Lym0;->tag_unhandled_key_event_manager:I

    .line 49
    .line 50
    invoke-virtual {v0, v4, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    :cond_1
    iget-object v0, v2, Ls21;->c:Ljava/lang/ref/WeakReference;

    .line 54
    .line 55
    if-eqz v0, :cond_2

    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    if-ne v0, p1, :cond_2

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 65
    .line 66
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    iput-object v0, v2, Ls21;->c:Ljava/lang/ref/WeakReference;

    .line 70
    .line 71
    iget-object v0, v2, Ls21;->b:Landroid/util/SparseArray;

    .line 72
    .line 73
    if-nez v0, :cond_3

    .line 74
    .line 75
    new-instance v0, Landroid/util/SparseArray;

    .line 76
    .line 77
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 78
    .line 79
    .line 80
    iput-object v0, v2, Ls21;->b:Landroid/util/SparseArray;

    .line 81
    .line 82
    :cond_3
    iget-object v0, v2, Ls21;->b:Landroid/util/SparseArray;

    .line 83
    .line 84
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-ne v2, v1, :cond_4

    .line 89
    .line 90
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->indexOfKey(I)I

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    if-ltz v2, :cond_4

    .line 99
    .line 100
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 105
    .line 106
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->removeAt(I)V

    .line 107
    .line 108
    .line 109
    :cond_4
    if-nez v3, :cond_5

    .line 110
    .line 111
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 112
    .line 113
    .line 114
    move-result v2

    .line 115
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    move-object v3, v0

    .line 120
    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 121
    .line 122
    :cond_5
    if-eqz v3, :cond_7

    .line 123
    .line 124
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    check-cast p0, Landroid/view/View;

    .line 129
    .line 130
    if-eqz p0, :cond_17

    .line 131
    .line 132
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-eqz p1, :cond_17

    .line 137
    .line 138
    sget p1, Lym0;->tag_unhandled_key_listeners:I

    .line 139
    .line 140
    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    check-cast p0, Ljava/util/ArrayList;

    .line 145
    .line 146
    if-eqz p0, :cond_17

    .line 147
    .line 148
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 149
    .line 150
    .line 151
    move-result p1

    .line 152
    sub-int/2addr p1, v1

    .line 153
    if-gez p1, :cond_6

    .line 154
    .line 155
    goto/16 :goto_7

    .line 156
    .line 157
    :cond_6
    invoke-static {p1, p0}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    throw p0

    .line 162
    :cond_7
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    const/4 v2, 0x0

    .line 167
    const/16 v3, 0x52

    .line 168
    .line 169
    if-ne v0, v3, :cond_8

    .line 170
    .line 171
    iget-object v0, p0, Lf5;->o:Lz4;

    .line 172
    .line 173
    iget-object v4, p0, Lf5;->n:Landroid/view/Window;

    .line 174
    .line 175
    invoke-virtual {v4}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 176
    .line 177
    .line 178
    move-result-object v4

    .line 179
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    :try_start_0
    iput-boolean v1, v0, Lz4;->k:Z

    .line 183
    .line 184
    invoke-interface {v4, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 185
    .line 186
    .line 187
    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    iput-boolean v2, v0, Lz4;->k:Z

    .line 189
    .line 190
    if-eqz v4, :cond_8

    .line 191
    .line 192
    goto/16 :goto_7

    .line 193
    .line 194
    :catchall_0
    move-exception p0

    .line 195
    iput-boolean v2, v0, Lz4;->k:Z

    .line 196
    .line 197
    throw p0

    .line 198
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 199
    .line 200
    .line 201
    move-result v0

    .line 202
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 203
    .line 204
    .line 205
    move-result v4

    .line 206
    const/4 v5, 0x4

    .line 207
    if-nez v4, :cond_c

    .line 208
    .line 209
    if-eq v0, v5, :cond_a

    .line 210
    .line 211
    if-eq v0, v3, :cond_9

    .line 212
    .line 213
    goto/16 :goto_8

    .line 214
    .line 215
    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    if-nez v0, :cond_17

    .line 220
    .line 221
    invoke-virtual {p0, v2}, Lf5;->q(I)Le5;

    .line 222
    .line 223
    .line 224
    move-result-object v0

    .line 225
    iget-boolean v2, v0, Le5;->m:Z

    .line 226
    .line 227
    if-nez v2, :cond_17

    .line 228
    .line 229
    invoke-virtual {p0, v0, p1}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 230
    .line 231
    .line 232
    return v1

    .line 233
    :cond_a
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    .line 234
    .line 235
    .line 236
    move-result p1

    .line 237
    and-int/lit16 p1, p1, 0x80

    .line 238
    .line 239
    if-eqz p1, :cond_b

    .line 240
    .line 241
    goto :goto_1

    .line 242
    :cond_b
    move v1, v2

    .line 243
    :goto_1
    iput-boolean v1, p0, Lf5;->O:Z

    .line 244
    .line 245
    return v2

    .line 246
    :cond_c
    if-eq v0, v5, :cond_16

    .line 247
    .line 248
    if-eq v0, v3, :cond_d

    .line 249
    .line 250
    goto/16 :goto_8

    .line 251
    .line 252
    :cond_d
    iget-object v0, p0, Lf5;->u:Lp2;

    .line 253
    .line 254
    if-eqz v0, :cond_e

    .line 255
    .line 256
    goto/16 :goto_7

    .line 257
    .line 258
    :cond_e
    invoke-virtual {p0, v2}, Lf5;->q(I)Le5;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    iget-object v3, p0, Lf5;->r:Ljm;

    .line 263
    .line 264
    iget-object v4, p0, Lf5;->m:Landroid/content/Context;

    .line 265
    .line 266
    if-eqz v3, :cond_10

    .line 267
    .line 268
    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 269
    .line 270
    invoke-virtual {v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 271
    .line 272
    .line 273
    iget-object v3, v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 274
    .line 275
    check-cast v3, Landroidx/appcompat/widget/h;

    .line 276
    .line 277
    iget-object v3, v3, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 278
    .line 279
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    .line 280
    .line 281
    .line 282
    move-result v5

    .line 283
    if-nez v5, :cond_10

    .line 284
    .line 285
    iget-object v3, v3, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 286
    .line 287
    if-eqz v3, :cond_10

    .line 288
    .line 289
    iget-boolean v3, v3, Landroidx/appcompat/widget/ActionMenuView;->A:Z

    .line 290
    .line 291
    if-eqz v3, :cond_10

    .line 292
    .line 293
    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    .line 298
    .line 299
    .line 300
    move-result v3

    .line 301
    if-nez v3, :cond_10

    .line 302
    .line 303
    iget-object v3, p0, Lf5;->r:Ljm;

    .line 304
    .line 305
    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 306
    .line 307
    invoke-virtual {v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 308
    .line 309
    .line 310
    iget-object v3, v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 311
    .line 312
    check-cast v3, Landroidx/appcompat/widget/h;

    .line 313
    .line 314
    iget-object v3, v3, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 315
    .line 316
    iget-object v3, v3, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 317
    .line 318
    if-eqz v3, :cond_f

    .line 319
    .line 320
    iget-object v3, v3, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 321
    .line 322
    if-eqz v3, :cond_f

    .line 323
    .line 324
    invoke-virtual {v3}, Landroidx/appcompat/widget/a;->h()Z

    .line 325
    .line 326
    .line 327
    move-result v3

    .line 328
    if-eqz v3, :cond_f

    .line 329
    .line 330
    iget-object p0, p0, Lf5;->r:Ljm;

    .line 331
    .line 332
    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 333
    .line 334
    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 335
    .line 336
    .line 337
    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 338
    .line 339
    check-cast p0, Landroidx/appcompat/widget/h;

    .line 340
    .line 341
    iget-object p0, p0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 342
    .line 343
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 344
    .line 345
    if-eqz p0, :cond_13

    .line 346
    .line 347
    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 348
    .line 349
    if-eqz p0, :cond_13

    .line 350
    .line 351
    invoke-virtual {p0}, Landroidx/appcompat/widget/a;->c()Z

    .line 352
    .line 353
    .line 354
    move-result p0

    .line 355
    if-eqz p0, :cond_13

    .line 356
    .line 357
    :goto_2
    goto :goto_4

    .line 358
    :cond_f
    iget-boolean v3, p0, Lf5;->R:Z

    .line 359
    .line 360
    if-nez v3, :cond_13

    .line 361
    .line 362
    invoke-virtual {p0, v0, p1}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 363
    .line 364
    .line 365
    move-result p1

    .line 366
    if-eqz p1, :cond_13

    .line 367
    .line 368
    iget-object p0, p0, Lf5;->r:Ljm;

    .line 369
    .line 370
    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 371
    .line 372
    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    .line 373
    .line 374
    .line 375
    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->m:Lkm;

    .line 376
    .line 377
    check-cast p0, Landroidx/appcompat/widget/h;

    .line 378
    .line 379
    iget-object p0, p0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 380
    .line 381
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 382
    .line 383
    if-eqz p0, :cond_13

    .line 384
    .line 385
    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 386
    .line 387
    if-eqz p0, :cond_13

    .line 388
    .line 389
    invoke-virtual {p0}, Landroidx/appcompat/widget/a;->l()Z

    .line 390
    .line 391
    .line 392
    move-result p0

    .line 393
    if-eqz p0, :cond_13

    .line 394
    .line 395
    goto :goto_2

    .line 396
    :cond_10
    iget-boolean v3, v0, Le5;->m:Z

    .line 397
    .line 398
    if-nez v3, :cond_14

    .line 399
    .line 400
    iget-boolean v5, v0, Le5;->l:Z

    .line 401
    .line 402
    if-eqz v5, :cond_11

    .line 403
    .line 404
    goto :goto_5

    .line 405
    :cond_11
    iget-boolean v3, v0, Le5;->k:Z

    .line 406
    .line 407
    if-eqz v3, :cond_13

    .line 408
    .line 409
    iget-boolean v3, v0, Le5;->o:Z

    .line 410
    .line 411
    if-eqz v3, :cond_12

    .line 412
    .line 413
    iput-boolean v2, v0, Le5;->k:Z

    .line 414
    .line 415
    invoke-virtual {p0, v0, p1}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 416
    .line 417
    .line 418
    move-result v3

    .line 419
    goto :goto_3

    .line 420
    :cond_12
    move v3, v1

    .line 421
    :goto_3
    if-eqz v3, :cond_13

    .line 422
    .line 423
    invoke-virtual {p0, v0, p1}, Lf5;->u(Le5;Landroid/view/KeyEvent;)V

    .line 424
    .line 425
    .line 426
    :goto_4
    move p0, v1

    .line 427
    goto :goto_6

    .line 428
    :cond_13
    move p0, v2

    .line 429
    goto :goto_6

    .line 430
    :cond_14
    :goto_5
    invoke-virtual {p0, v0, v1}, Lf5;->j(Le5;Z)V

    .line 431
    .line 432
    .line 433
    move p0, v3

    .line 434
    :goto_6
    if-eqz p0, :cond_17

    .line 435
    .line 436
    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    const-string p1, "audio"

    .line 441
    .line 442
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    move-result-object p0

    .line 446
    check-cast p0, Landroid/media/AudioManager;

    .line 447
    .line 448
    if-eqz p0, :cond_15

    .line 449
    .line 450
    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 451
    .line 452
    .line 453
    return v1

    .line 454
    :cond_15
    const-string p0, "AppCompatDelegate"

    .line 455
    .line 456
    const-string p1, "Couldn\'t get audio manager"

    .line 457
    .line 458
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    .line 460
    .line 461
    return v1

    .line 462
    :cond_16
    invoke-virtual {p0}, Lf5;->t()Z

    .line 463
    .line 464
    .line 465
    move-result p0

    .line 466
    if-eqz p0, :cond_18

    .line 467
    .line 468
    :cond_17
    :goto_7
    return v1

    .line 469
    :cond_18
    :goto_8
    return v2
.end method

.method public final l(I)V
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lf5;->q(I)Le5;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Le5;->h:Lhe0;

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    new-instance v1, Landroid/os/Bundle;

    .line 10
    .line 11
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v2, v0, Le5;->h:Lhe0;

    .line 15
    .line 16
    invoke-virtual {v2, v1}, Lhe0;->t(Landroid/os/Bundle;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1}, Landroid/os/BaseBundle;->size()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-lez v2, :cond_0

    .line 24
    .line 25
    iput-object v1, v0, Le5;->p:Landroid/os/Bundle;

    .line 26
    .line 27
    :cond_0
    iget-object v1, v0, Le5;->h:Lhe0;

    .line 28
    .line 29
    invoke-virtual {v1}, Lhe0;->w()V

    .line 30
    .line 31
    .line 32
    iget-object v1, v0, Le5;->h:Lhe0;

    .line 33
    .line 34
    invoke-virtual {v1}, Lhe0;->clear()V

    .line 35
    .line 36
    .line 37
    :cond_1
    const/4 v1, 0x1

    .line 38
    iput-boolean v1, v0, Le5;->o:Z

    .line 39
    .line 40
    iput-boolean v1, v0, Le5;->n:Z

    .line 41
    .line 42
    const/16 v0, 0x6c

    .line 43
    .line 44
    if-eq p1, v0, :cond_2

    .line 45
    .line 46
    if-nez p1, :cond_3

    .line 47
    .line 48
    :cond_2
    iget-object p1, p0, Lf5;->r:Ljm;

    .line 49
    .line 50
    if-eqz p1, :cond_3

    .line 51
    .line 52
    const/4 p1, 0x0

    .line 53
    invoke-virtual {p0, p1}, Lf5;->q(I)Le5;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    iput-boolean p1, v0, Le5;->k:Z

    .line 58
    .line 59
    const/4 p1, 0x0

    .line 60
    invoke-virtual {p0, v0, p1}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 61
    .line 62
    .line 63
    :cond_3
    return-void
.end method

.method public final m()V
    .locals 10

    .line 1
    iget-boolean v0, p0, Lf5;->A:Z

    .line 2
    .line 3
    if-nez v0, :cond_19

    .line 4
    .line 5
    sget-object v0, Lkn0;->AppCompatTheme:[I

    .line 6
    .line 7
    iget-object v1, p0, Lf5;->m:Landroid/content/Context;

    .line 8
    .line 9
    invoke-virtual {v1, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sget v2, Lkn0;->AppCompatTheme_windowActionBar:I

    .line 14
    .line 15
    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_18

    .line 20
    .line 21
    sget v2, Lkn0;->AppCompatTheme_windowNoTitle:I

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    const/16 v4, 0x6c

    .line 29
    .line 30
    const/4 v5, 0x1

    .line 31
    if-eqz v2, :cond_0

    .line 32
    .line 33
    invoke-virtual {p0, v5}, Lf5;->d(I)Z

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    sget v2, Lkn0;->AppCompatTheme_windowActionBar:I

    .line 38
    .line 39
    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-eqz v2, :cond_1

    .line 44
    .line 45
    invoke-virtual {p0, v4}, Lf5;->d(I)Z

    .line 46
    .line 47
    .line 48
    :cond_1
    :goto_0
    sget v2, Lkn0;->AppCompatTheme_windowActionBarOverlay:I

    .line 49
    .line 50
    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    const/16 v6, 0x6d

    .line 55
    .line 56
    if-eqz v2, :cond_2

    .line 57
    .line 58
    invoke-virtual {p0, v6}, Lf5;->d(I)Z

    .line 59
    .line 60
    .line 61
    :cond_2
    sget v2, Lkn0;->AppCompatTheme_windowActionModeOverlay:I

    .line 62
    .line 63
    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_3

    .line 68
    .line 69
    const/16 v2, 0xa

    .line 70
    .line 71
    invoke-virtual {p0, v2}, Lf5;->d(I)Z

    .line 72
    .line 73
    .line 74
    :cond_3
    sget v2, Lkn0;->AppCompatTheme_android_windowIsFloating:I

    .line 75
    .line 76
    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    iput-boolean v2, p0, Lf5;->J:Z

    .line 81
    .line 82
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Lf5;->n()V

    .line 86
    .line 87
    .line 88
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 89
    .line 90
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 91
    .line 92
    .line 93
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    iget-boolean v2, p0, Lf5;->K:Z

    .line 98
    .line 99
    const/4 v7, 0x0

    .line 100
    if-nez v2, :cond_9

    .line 101
    .line 102
    iget-boolean v2, p0, Lf5;->J:Z

    .line 103
    .line 104
    if-eqz v2, :cond_4

    .line 105
    .line 106
    sget v2, Lbn0;->abc_dialog_title_material:I

    .line 107
    .line 108
    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    check-cast v0, Landroid/view/ViewGroup;

    .line 113
    .line 114
    iput-boolean v3, p0, Lf5;->H:Z

    .line 115
    .line 116
    iput-boolean v3, p0, Lf5;->G:Z

    .line 117
    .line 118
    goto/16 :goto_2

    .line 119
    .line 120
    :cond_4
    iget-boolean v0, p0, Lf5;->G:Z

    .line 121
    .line 122
    if-eqz v0, :cond_8

    .line 123
    .line 124
    new-instance v0, Landroid/util/TypedValue;

    .line 125
    .line 126
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    sget v8, Lqm0;->actionBarTheme:I

    .line 134
    .line 135
    invoke-virtual {v2, v8, v0, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 136
    .line 137
    .line 138
    iget v2, v0, Landroid/util/TypedValue;->resourceId:I

    .line 139
    .line 140
    if-eqz v2, :cond_5

    .line 141
    .line 142
    new-instance v2, Lyj;

    .line 143
    .line 144
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    .line 145
    .line 146
    invoke-direct {v2, v1, v0}, Lyj;-><init>(Landroid/content/Context;I)V

    .line 147
    .line 148
    .line 149
    goto :goto_1

    .line 150
    :cond_5
    move-object v2, v1

    .line 151
    :goto_1
    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    sget v2, Lbn0;->abc_screen_toolbar:I

    .line 156
    .line 157
    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    check-cast v0, Landroid/view/ViewGroup;

    .line 162
    .line 163
    sget v2, Lan0;->decor_content_parent:I

    .line 164
    .line 165
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 166
    .line 167
    .line 168
    move-result-object v2

    .line 169
    check-cast v2, Ljm;

    .line 170
    .line 171
    iput-object v2, p0, Lf5;->r:Ljm;

    .line 172
    .line 173
    iget-object v8, p0, Lf5;->n:Landroid/view/Window;

    .line 174
    .line 175
    invoke-virtual {v8}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 176
    .line 177
    .line 178
    move-result-object v8

    .line 179
    invoke-interface {v2, v8}, Ljm;->setWindowCallback(Landroid/view/Window$Callback;)V

    .line 180
    .line 181
    .line 182
    iget-boolean v2, p0, Lf5;->H:Z

    .line 183
    .line 184
    if-eqz v2, :cond_6

    .line 185
    .line 186
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 187
    .line 188
    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 189
    .line 190
    invoke-virtual {v2, v6}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    .line 191
    .line 192
    .line 193
    :cond_6
    iget-boolean v2, p0, Lf5;->E:Z

    .line 194
    .line 195
    if-eqz v2, :cond_7

    .line 196
    .line 197
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 198
    .line 199
    const/4 v6, 0x2

    .line 200
    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 201
    .line 202
    invoke-virtual {v2, v6}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    .line 203
    .line 204
    .line 205
    :cond_7
    iget-boolean v2, p0, Lf5;->F:Z

    .line 206
    .line 207
    if-eqz v2, :cond_b

    .line 208
    .line 209
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 210
    .line 211
    const/4 v6, 0x5

    .line 212
    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 213
    .line 214
    invoke-virtual {v2, v6}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    .line 215
    .line 216
    .line 217
    goto :goto_2

    .line 218
    :cond_8
    move-object v0, v7

    .line 219
    goto :goto_2

    .line 220
    :cond_9
    iget-boolean v2, p0, Lf5;->I:Z

    .line 221
    .line 222
    if-eqz v2, :cond_a

    .line 223
    .line 224
    sget v2, Lbn0;->abc_screen_simple_overlay_action_mode:I

    .line 225
    .line 226
    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    check-cast v0, Landroid/view/ViewGroup;

    .line 231
    .line 232
    goto :goto_2

    .line 233
    :cond_a
    sget v2, Lbn0;->abc_screen_simple:I

    .line 234
    .line 235
    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    check-cast v0, Landroid/view/ViewGroup;

    .line 240
    .line 241
    :cond_b
    :goto_2
    if-eqz v0, :cond_17

    .line 242
    .line 243
    new-instance v2, Lu4;

    .line 244
    .line 245
    invoke-direct {v2, p0}, Lu4;-><init>(Lf5;)V

    .line 246
    .line 247
    .line 248
    sget-object v6, Lt21;->a:Ljava/util/WeakHashMap;

    .line 249
    .line 250
    invoke-static {v0, v2}, Lm21;->c(Landroid/view/View;Lei0;)V

    .line 251
    .line 252
    .line 253
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 254
    .line 255
    if-nez v2, :cond_c

    .line 256
    .line 257
    sget v2, Lan0;->title:I

    .line 258
    .line 259
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 260
    .line 261
    .line 262
    move-result-object v2

    .line 263
    check-cast v2, Landroid/widget/TextView;

    .line 264
    .line 265
    iput-object v2, p0, Lf5;->C:Landroid/widget/TextView;

    .line 266
    .line 267
    :cond_c
    sget-object v2, Lj31;->a:Ljava/lang/reflect/Method;

    .line 268
    .line 269
    const-string v2, "Could not invoke makeOptionalFitsSystemWindows"

    .line 270
    .line 271
    const-string v6, "ViewUtils"

    .line 272
    .line 273
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 274
    .line 275
    .line 276
    move-result-object v8

    .line 277
    const-string v9, "makeOptionalFitsSystemWindows"

    .line 278
    .line 279
    invoke-virtual {v8, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 280
    .line 281
    .line 282
    move-result-object v8

    .line 283
    invoke-virtual {v8}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    .line 284
    .line 285
    .line 286
    move-result v9

    .line 287
    if-nez v9, :cond_d

    .line 288
    .line 289
    invoke-virtual {v8, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 290
    .line 291
    .line 292
    goto :goto_3

    .line 293
    :catch_0
    move-exception v8

    .line 294
    goto :goto_4

    .line 295
    :catch_1
    move-exception v8

    .line 296
    goto :goto_5

    .line 297
    :cond_d
    :goto_3
    invoke-virtual {v8, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 298
    .line 299
    .line 300
    goto :goto_6

    .line 301
    :goto_4
    invoke-static {v6, v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    .line 303
    .line 304
    goto :goto_6

    .line 305
    :goto_5
    invoke-static {v6, v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 306
    .line 307
    .line 308
    goto :goto_6

    .line 309
    :catch_2
    const-string v2, "Could not find method makeOptionalFitsSystemWindows. Oh well..."

    .line 310
    .line 311
    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    .line 313
    .line 314
    :goto_6
    sget v2, Lan0;->action_bar_activity_content:I

    .line 315
    .line 316
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 317
    .line 318
    .line 319
    move-result-object v2

    .line 320
    check-cast v2, Landroidx/appcompat/widget/ContentFrameLayout;

    .line 321
    .line 322
    iget-object v6, p0, Lf5;->n:Landroid/view/Window;

    .line 323
    .line 324
    const v8, 0x1020002

    .line 325
    .line 326
    .line 327
    invoke-virtual {v6, v8}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    .line 328
    .line 329
    .line 330
    move-result-object v6

    .line 331
    check-cast v6, Landroid/view/ViewGroup;

    .line 332
    .line 333
    if-eqz v6, :cond_f

    .line 334
    .line 335
    :goto_7
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    .line 336
    .line 337
    .line 338
    move-result v9

    .line 339
    if-lez v9, :cond_e

    .line 340
    .line 341
    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 342
    .line 343
    .line 344
    move-result-object v9

    .line 345
    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 346
    .line 347
    .line 348
    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 349
    .line 350
    .line 351
    goto :goto_7

    .line 352
    :cond_e
    const/4 v9, -0x1

    .line 353
    invoke-virtual {v6, v9}, Landroid/view/View;->setId(I)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v2, v8}, Landroid/view/View;->setId(I)V

    .line 357
    .line 358
    .line 359
    instance-of v9, v6, Landroid/widget/FrameLayout;

    .line 360
    .line 361
    if-eqz v9, :cond_f

    .line 362
    .line 363
    check-cast v6, Landroid/widget/FrameLayout;

    .line 364
    .line 365
    invoke-virtual {v6, v7}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 366
    .line 367
    .line 368
    :cond_f
    iget-object v6, p0, Lf5;->n:Landroid/view/Window;

    .line 369
    .line 370
    invoke-virtual {v6, v0}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    .line 371
    .line 372
    .line 373
    new-instance v6, Ly31;

    .line 374
    .line 375
    const/4 v7, 0x3

    .line 376
    invoke-direct {v6, p0, v7}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 377
    .line 378
    .line 379
    invoke-virtual {v2, v6}, Landroidx/appcompat/widget/ContentFrameLayout;->setAttachListener(Lpj;)V

    .line 380
    .line 381
    .line 382
    iput-object v0, p0, Lf5;->B:Landroid/view/ViewGroup;

    .line 383
    .line 384
    iget-object v0, p0, Lf5;->q:Ljava/lang/CharSequence;

    .line 385
    .line 386
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 387
    .line 388
    .line 389
    move-result v2

    .line 390
    if-nez v2, :cond_12

    .line 391
    .line 392
    iget-object v2, p0, Lf5;->r:Ljm;

    .line 393
    .line 394
    if-eqz v2, :cond_10

    .line 395
    .line 396
    invoke-interface {v2, v0}, Ljm;->setWindowTitle(Ljava/lang/CharSequence;)V

    .line 397
    .line 398
    .line 399
    goto :goto_8

    .line 400
    :cond_10
    iget-object v2, p0, Lf5;->p:Lv41;

    .line 401
    .line 402
    if-eqz v2, :cond_11

    .line 403
    .line 404
    iget-object v2, v2, Lv41;->e:Lkm;

    .line 405
    .line 406
    check-cast v2, Landroidx/appcompat/widget/h;

    .line 407
    .line 408
    iget-boolean v6, v2, Landroidx/appcompat/widget/h;->g:Z

    .line 409
    .line 410
    if-nez v6, :cond_12

    .line 411
    .line 412
    iget-object v6, v2, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 413
    .line 414
    iput-object v0, v2, Landroidx/appcompat/widget/h;->h:Ljava/lang/CharSequence;

    .line 415
    .line 416
    iget v7, v2, Landroidx/appcompat/widget/h;->b:I

    .line 417
    .line 418
    and-int/lit8 v7, v7, 0x8

    .line 419
    .line 420
    if-eqz v7, :cond_12

    .line 421
    .line 422
    invoke-virtual {v6, v0}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 423
    .line 424
    .line 425
    iget-boolean v2, v2, Landroidx/appcompat/widget/h;->g:Z

    .line 426
    .line 427
    if-eqz v2, :cond_12

    .line 428
    .line 429
    invoke-virtual {v6}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 430
    .line 431
    .line 432
    move-result-object v2

    .line 433
    invoke-static {v2, v0}, Lt21;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    .line 434
    .line 435
    .line 436
    goto :goto_8

    .line 437
    :cond_11
    iget-object v2, p0, Lf5;->C:Landroid/widget/TextView;

    .line 438
    .line 439
    if-eqz v2, :cond_12

    .line 440
    .line 441
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    .line 443
    .line 444
    :cond_12
    :goto_8
    iget-object v0, p0, Lf5;->B:Landroid/view/ViewGroup;

    .line 445
    .line 446
    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    check-cast v0, Landroidx/appcompat/widget/ContentFrameLayout;

    .line 451
    .line 452
    iget-object v2, p0, Lf5;->n:Landroid/view/Window;

    .line 453
    .line 454
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 455
    .line 456
    .line 457
    move-result-object v2

    .line 458
    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    .line 459
    .line 460
    .line 461
    move-result v6

    .line 462
    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    .line 463
    .line 464
    .line 465
    move-result v7

    .line 466
    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    .line 467
    .line 468
    .line 469
    move-result v8

    .line 470
    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    .line 471
    .line 472
    .line 473
    move-result v2

    .line 474
    invoke-virtual {v0, v6, v7, v8, v2}, Landroidx/appcompat/widget/ContentFrameLayout;->setDecorPadding(IIII)V

    .line 475
    .line 476
    .line 477
    sget-object v2, Lkn0;->AppCompatTheme:[I

    .line 478
    .line 479
    invoke-virtual {v1, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 480
    .line 481
    .line 482
    move-result-object v1

    .line 483
    sget v2, Lkn0;->AppCompatTheme_windowMinWidthMajor:I

    .line 484
    .line 485
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMajor()Landroid/util/TypedValue;

    .line 486
    .line 487
    .line 488
    move-result-object v6

    .line 489
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 490
    .line 491
    .line 492
    sget v2, Lkn0;->AppCompatTheme_windowMinWidthMinor:I

    .line 493
    .line 494
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMinor()Landroid/util/TypedValue;

    .line 495
    .line 496
    .line 497
    move-result-object v6

    .line 498
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 499
    .line 500
    .line 501
    sget v2, Lkn0;->AppCompatTheme_windowFixedWidthMajor:I

    .line 502
    .line 503
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 504
    .line 505
    .line 506
    move-result v2

    .line 507
    if-eqz v2, :cond_13

    .line 508
    .line 509
    sget v2, Lkn0;->AppCompatTheme_windowFixedWidthMajor:I

    .line 510
    .line 511
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMajor()Landroid/util/TypedValue;

    .line 512
    .line 513
    .line 514
    move-result-object v6

    .line 515
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 516
    .line 517
    .line 518
    :cond_13
    sget v2, Lkn0;->AppCompatTheme_windowFixedWidthMinor:I

    .line 519
    .line 520
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 521
    .line 522
    .line 523
    move-result v2

    .line 524
    if-eqz v2, :cond_14

    .line 525
    .line 526
    sget v2, Lkn0;->AppCompatTheme_windowFixedWidthMinor:I

    .line 527
    .line 528
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMinor()Landroid/util/TypedValue;

    .line 529
    .line 530
    .line 531
    move-result-object v6

    .line 532
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 533
    .line 534
    .line 535
    :cond_14
    sget v2, Lkn0;->AppCompatTheme_windowFixedHeightMajor:I

    .line 536
    .line 537
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 538
    .line 539
    .line 540
    move-result v2

    .line 541
    if-eqz v2, :cond_15

    .line 542
    .line 543
    sget v2, Lkn0;->AppCompatTheme_windowFixedHeightMajor:I

    .line 544
    .line 545
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMajor()Landroid/util/TypedValue;

    .line 546
    .line 547
    .line 548
    move-result-object v6

    .line 549
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 550
    .line 551
    .line 552
    :cond_15
    sget v2, Lkn0;->AppCompatTheme_windowFixedHeightMinor:I

    .line 553
    .line 554
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 555
    .line 556
    .line 557
    move-result v2

    .line 558
    if-eqz v2, :cond_16

    .line 559
    .line 560
    sget v2, Lkn0;->AppCompatTheme_windowFixedHeightMinor:I

    .line 561
    .line 562
    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMinor()Landroid/util/TypedValue;

    .line 563
    .line 564
    .line 565
    move-result-object v6

    .line 566
    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 567
    .line 568
    .line 569
    :cond_16
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 570
    .line 571
    .line 572
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 573
    .line 574
    .line 575
    iput-boolean v5, p0, Lf5;->A:Z

    .line 576
    .line 577
    invoke-virtual {p0, v3}, Lf5;->q(I)Le5;

    .line 578
    .line 579
    .line 580
    move-result-object v0

    .line 581
    iget-boolean v1, p0, Lf5;->R:Z

    .line 582
    .line 583
    if-nez v1, :cond_19

    .line 584
    .line 585
    iget-object v0, v0, Le5;->h:Lhe0;

    .line 586
    .line 587
    if-nez v0, :cond_19

    .line 588
    .line 589
    invoke-virtual {p0, v4}, Lf5;->s(I)V

    .line 590
    .line 591
    .line 592
    goto :goto_9

    .line 593
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 594
    .line 595
    iget-boolean v1, p0, Lf5;->G:Z

    .line 596
    .line 597
    iget-boolean v2, p0, Lf5;->H:Z

    .line 598
    .line 599
    iget-boolean v3, p0, Lf5;->J:Z

    .line 600
    .line 601
    iget-boolean v4, p0, Lf5;->I:Z

    .line 602
    .line 603
    iget-boolean p0, p0, Lf5;->K:Z

    .line 604
    .line 605
    new-instance v5, Ljava/lang/StringBuilder;

    .line 606
    .line 607
    const-string v6, "AppCompat does not support the current theme features: { windowActionBar: "

    .line 608
    .line 609
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 610
    .line 611
    .line 612
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 613
    .line 614
    .line 615
    const-string v1, ", windowActionBarOverlay: "

    .line 616
    .line 617
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    .line 619
    .line 620
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 621
    .line 622
    .line 623
    const-string v1, ", android:windowIsFloating: "

    .line 624
    .line 625
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 626
    .line 627
    .line 628
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 629
    .line 630
    .line 631
    const-string v1, ", windowActionModeOverlay: "

    .line 632
    .line 633
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    .line 635
    .line 636
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 637
    .line 638
    .line 639
    const-string v1, ", windowNoTitle: "

    .line 640
    .line 641
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    .line 643
    .line 644
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 645
    .line 646
    .line 647
    const-string p0, " }"

    .line 648
    .line 649
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 650
    .line 651
    .line 652
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 653
    .line 654
    .line 655
    move-result-object p0

    .line 656
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 657
    .line 658
    .line 659
    throw v0

    .line 660
    :cond_18
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 661
    .line 662
    .line 663
    const-string p0, "You need to use a Theme.AppCompat theme (or descendant) with this activity."

    .line 664
    .line 665
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 666
    .line 667
    .line 668
    :cond_19
    :goto_9
    return-void
.end method

.method public final n()V
    .locals 0

    .line 1
    iget-object p0, p0, Lf5;->n:Landroid/view/Window;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const-string p0, "We have not been given a Window"

    .line 7
    .line 8
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final o()Landroid/content/Context;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lf5;->r()Lv41;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    iget-object v1, v0, Lv41;->b:Landroid/content/Context;

    .line 8
    .line 9
    if-nez v1, :cond_1

    .line 10
    .line 11
    new-instance v1, Landroid/util/TypedValue;

    .line 12
    .line 13
    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 14
    .line 15
    .line 16
    iget-object v2, v0, Lv41;->a:Landroid/content/Context;

    .line 17
    .line 18
    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    sget v3, Lqm0;->actionBarWidgetTheme:I

    .line 23
    .line 24
    const/4 v4, 0x1

    .line 25
    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 26
    .line 27
    .line 28
    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    .line 29
    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    new-instance v2, Landroid/view/ContextThemeWrapper;

    .line 33
    .line 34
    iget-object v3, v0, Lv41;->a:Landroid/content/Context;

    .line 35
    .line 36
    invoke-direct {v2, v3, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 37
    .line 38
    .line 39
    iput-object v2, v0, Lv41;->b:Landroid/content/Context;

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    iget-object v1, v0, Lv41;->a:Landroid/content/Context;

    .line 43
    .line 44
    iput-object v1, v0, Lv41;->b:Landroid/content/Context;

    .line 45
    .line 46
    :cond_1
    :goto_0
    iget-object v0, v0, Lv41;->b:Landroid/content/Context;

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    const/4 v0, 0x0

    .line 50
    :goto_1
    if-nez v0, :cond_3

    .line 51
    .line 52
    iget-object p0, p0, Lf5;->m:Landroid/content/Context;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_3
    return-object v0
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 8

    .line 1
    iget-object p1, p0, Lf5;->f0:Ls6;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez p1, :cond_1

    .line 5
    .line 6
    sget-object p1, Lkn0;->AppCompatTheme:[I

    .line 7
    .line 8
    iget-object v0, p0, Lf5;->m:Landroid/content/Context;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    sget v2, Lkn0;->AppCompatTheme_viewInflaterClass:I

    .line 15
    .line 16
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    if-nez p1, :cond_0

    .line 21
    .line 22
    new-instance p1, Ls6;

    .line 23
    .line 24
    invoke-direct {p1}, Ls6;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p1, p0, Lf5;->f0:Ls6;

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Ls6;

    .line 47
    .line 48
    iput-object v0, p0, Lf5;->f0:Ls6;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :catchall_0
    move-exception v0

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    const-string v3, "Failed to instantiate custom view inflater "

    .line 55
    .line 56
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-string p1, ". Falling back to default."

    .line 63
    .line 64
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    const-string v2, "AppCompatDelegate"

    .line 72
    .line 73
    invoke-static {v2, p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    .line 75
    .line 76
    new-instance p1, Ls6;

    .line 77
    .line 78
    invoke-direct {p1}, Ls6;-><init>()V

    .line 79
    .line 80
    .line 81
    iput-object p1, p0, Lf5;->f0:Ls6;

    .line 82
    .line 83
    :cond_1
    :goto_0
    iget-object p0, p0, Lf5;->f0:Ls6;

    .line 84
    .line 85
    sget p1, Lh11;->a:I

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    .line 89
    .line 90
    sget-object p1, Lkn0;->View:[I

    .line 91
    .line 92
    const/4 v5, 0x0

    .line 93
    invoke-virtual {p3, p4, p1, v5, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    sget v0, Lkn0;->View_theme:I

    .line 98
    .line 99
    invoke-virtual {p1, v0, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_2

    .line 104
    .line 105
    const-string v2, "AppCompatViewInflater"

    .line 106
    .line 107
    const-string v3, "app:theme is now deprecated. Please move to using android:theme instead."

    .line 108
    .line 109
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 113
    .line 114
    .line 115
    if-eqz v0, :cond_4

    .line 116
    .line 117
    instance-of p1, p3, Lyj;

    .line 118
    .line 119
    if-eqz p1, :cond_3

    .line 120
    .line 121
    move-object p1, p3

    .line 122
    check-cast p1, Lyj;

    .line 123
    .line 124
    iget p1, p1, Lyj;->a:I

    .line 125
    .line 126
    if-eq p1, v0, :cond_4

    .line 127
    .line 128
    :cond_3
    new-instance p1, Lyj;

    .line 129
    .line 130
    invoke-direct {p1, p3, v0}, Lyj;-><init>(Landroid/content/Context;I)V

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_4
    move-object p1, p3

    .line 135
    :goto_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 136
    .line 137
    .line 138
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    const/4 v2, 0x3

    .line 143
    const/4 v3, 0x1

    .line 144
    const/4 v4, -0x1

    .line 145
    sparse-switch v0, :sswitch_data_0

    .line 146
    .line 147
    .line 148
    :goto_2
    move v0, v4

    .line 149
    goto/16 :goto_3

    .line 150
    .line 151
    :sswitch_0
    const-string v0, "Button"

    .line 152
    .line 153
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    if-nez v0, :cond_5

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_5
    const/16 v0, 0xd

    .line 161
    .line 162
    goto/16 :goto_3

    .line 163
    .line 164
    :sswitch_1
    const-string v0, "EditText"

    .line 165
    .line 166
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-nez v0, :cond_6

    .line 171
    .line 172
    goto :goto_2

    .line 173
    :cond_6
    const/16 v0, 0xc

    .line 174
    .line 175
    goto/16 :goto_3

    .line 176
    .line 177
    :sswitch_2
    const-string v0, "CheckBox"

    .line 178
    .line 179
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v0

    .line 183
    if-nez v0, :cond_7

    .line 184
    .line 185
    goto :goto_2

    .line 186
    :cond_7
    const/16 v0, 0xb

    .line 187
    .line 188
    goto/16 :goto_3

    .line 189
    .line 190
    :sswitch_3
    const-string v0, "AutoCompleteTextView"

    .line 191
    .line 192
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v0

    .line 196
    if-nez v0, :cond_8

    .line 197
    .line 198
    goto :goto_2

    .line 199
    :cond_8
    const/16 v0, 0xa

    .line 200
    .line 201
    goto/16 :goto_3

    .line 202
    .line 203
    :sswitch_4
    const-string v0, "ImageView"

    .line 204
    .line 205
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    if-nez v0, :cond_9

    .line 210
    .line 211
    goto :goto_2

    .line 212
    :cond_9
    const/16 v0, 0x9

    .line 213
    .line 214
    goto/16 :goto_3

    .line 215
    .line 216
    :sswitch_5
    const-string v0, "ToggleButton"

    .line 217
    .line 218
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    move-result v0

    .line 222
    if-nez v0, :cond_a

    .line 223
    .line 224
    goto :goto_2

    .line 225
    :cond_a
    const/16 v0, 0x8

    .line 226
    .line 227
    goto/16 :goto_3

    .line 228
    .line 229
    :sswitch_6
    const-string v0, "RadioButton"

    .line 230
    .line 231
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 232
    .line 233
    .line 234
    move-result v0

    .line 235
    if-nez v0, :cond_b

    .line 236
    .line 237
    goto :goto_2

    .line 238
    :cond_b
    const/4 v0, 0x7

    .line 239
    goto :goto_3

    .line 240
    :sswitch_7
    const-string v0, "Spinner"

    .line 241
    .line 242
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-nez v0, :cond_c

    .line 247
    .line 248
    goto :goto_2

    .line 249
    :cond_c
    const/4 v0, 0x6

    .line 250
    goto :goto_3

    .line 251
    :sswitch_8
    const-string v0, "SeekBar"

    .line 252
    .line 253
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    move-result v0

    .line 257
    if-nez v0, :cond_d

    .line 258
    .line 259
    goto :goto_2

    .line 260
    :cond_d
    const/4 v0, 0x5

    .line 261
    goto :goto_3

    .line 262
    :sswitch_9
    const-string v0, "ImageButton"

    .line 263
    .line 264
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    move-result v0

    .line 268
    if-nez v0, :cond_e

    .line 269
    .line 270
    goto :goto_2

    .line 271
    :cond_e
    const/4 v0, 0x4

    .line 272
    goto :goto_3

    .line 273
    :sswitch_a
    const-string v0, "TextView"

    .line 274
    .line 275
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    move-result v0

    .line 279
    if-nez v0, :cond_f

    .line 280
    .line 281
    goto/16 :goto_2

    .line 282
    .line 283
    :cond_f
    move v0, v2

    .line 284
    goto :goto_3

    .line 285
    :sswitch_b
    const-string v0, "MultiAutoCompleteTextView"

    .line 286
    .line 287
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-nez v0, :cond_10

    .line 292
    .line 293
    goto/16 :goto_2

    .line 294
    .line 295
    :cond_10
    const/4 v0, 0x2

    .line 296
    goto :goto_3

    .line 297
    :sswitch_c
    const-string v0, "CheckedTextView"

    .line 298
    .line 299
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    move-result v0

    .line 303
    if-nez v0, :cond_11

    .line 304
    .line 305
    goto/16 :goto_2

    .line 306
    .line 307
    :cond_11
    move v0, v3

    .line 308
    goto :goto_3

    .line 309
    :sswitch_d
    const-string v0, "RatingBar"

    .line 310
    .line 311
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 312
    .line 313
    .line 314
    move-result v0

    .line 315
    if-nez v0, :cond_12

    .line 316
    .line 317
    goto/16 :goto_2

    .line 318
    .line 319
    :cond_12
    const/4 v0, 0x0

    .line 320
    :goto_3
    packed-switch v0, :pswitch_data_0

    .line 321
    .line 322
    .line 323
    move-object v0, v1

    .line 324
    goto :goto_4

    .line 325
    :pswitch_0
    new-instance v0, Landroidx/appcompat/widget/AppCompatButton;

    .line 326
    .line 327
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 328
    .line 329
    .line 330
    goto :goto_4

    .line 331
    :pswitch_1
    new-instance v0, Landroidx/appcompat/widget/AppCompatEditText;

    .line 332
    .line 333
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 334
    .line 335
    .line 336
    goto :goto_4

    .line 337
    :pswitch_2
    new-instance v0, Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 338
    .line 339
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 340
    .line 341
    .line 342
    goto :goto_4

    .line 343
    :pswitch_3
    new-instance v0, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;

    .line 344
    .line 345
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 346
    .line 347
    .line 348
    goto :goto_4

    .line 349
    :pswitch_4
    new-instance v0, Landroidx/appcompat/widget/AppCompatImageView;

    .line 350
    .line 351
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 352
    .line 353
    .line 354
    goto :goto_4

    .line 355
    :pswitch_5
    new-instance v0, Landroidx/appcompat/widget/AppCompatToggleButton;

    .line 356
    .line 357
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatToggleButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 358
    .line 359
    .line 360
    goto :goto_4

    .line 361
    :pswitch_6
    new-instance v0, Landroidx/appcompat/widget/AppCompatRadioButton;

    .line 362
    .line 363
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatRadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 364
    .line 365
    .line 366
    goto :goto_4

    .line 367
    :pswitch_7
    new-instance v0, Landroidx/appcompat/widget/AppCompatSpinner;

    .line 368
    .line 369
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 370
    .line 371
    .line 372
    goto :goto_4

    .line 373
    :pswitch_8
    new-instance v0, Landroidx/appcompat/widget/AppCompatSeekBar;

    .line 374
    .line 375
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 376
    .line 377
    .line 378
    goto :goto_4

    .line 379
    :pswitch_9
    new-instance v0, Landroidx/appcompat/widget/AppCompatImageButton;

    .line 380
    .line 381
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 382
    .line 383
    .line 384
    goto :goto_4

    .line 385
    :pswitch_a
    new-instance v0, Landroidx/appcompat/widget/AppCompatTextView;

    .line 386
    .line 387
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 388
    .line 389
    .line 390
    goto :goto_4

    .line 391
    :pswitch_b
    new-instance v0, Landroidx/appcompat/widget/AppCompatMultiAutoCompleteTextView;

    .line 392
    .line 393
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatMultiAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 394
    .line 395
    .line 396
    goto :goto_4

    .line 397
    :pswitch_c
    new-instance v0, Landroidx/appcompat/widget/AppCompatCheckedTextView;

    .line 398
    .line 399
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatCheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 400
    .line 401
    .line 402
    goto :goto_4

    .line 403
    :pswitch_d
    new-instance v0, Landroidx/appcompat/widget/AppCompatRatingBar;

    .line 404
    .line 405
    invoke-direct {v0, p1, p4}, Landroidx/appcompat/widget/AppCompatRatingBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 406
    .line 407
    .line 408
    :goto_4
    if-nez v0, :cond_17

    .line 409
    .line 410
    if-eq p3, p1, :cond_17

    .line 411
    .line 412
    iget-object p3, p0, Ls6;->a:[Ljava/lang/Object;

    .line 413
    .line 414
    const-string v0, "view"

    .line 415
    .line 416
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 417
    .line 418
    .line 419
    move-result v0

    .line 420
    if-eqz v0, :cond_13

    .line 421
    .line 422
    const-string p2, "class"

    .line 423
    .line 424
    invoke-interface {p4, v1, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object p2

    .line 428
    :cond_13
    :try_start_1
    aput-object p1, p3, v5

    .line 429
    .line 430
    aput-object p4, p3, v3

    .line 431
    .line 432
    const/16 v0, 0x2e

    .line 433
    .line 434
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    .line 435
    .line 436
    .line 437
    move-result v0

    .line 438
    if-ne v4, v0, :cond_16

    .line 439
    .line 440
    move v0, v5

    .line 441
    :goto_5
    sget-object v4, Ls6;->g:[Ljava/lang/String;

    .line 442
    .line 443
    if-ge v0, v2, :cond_15

    .line 444
    .line 445
    aget-object v4, v4, v0

    .line 446
    .line 447
    invoke-virtual {p0, p1, p2, v4}, Ls6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    .line 448
    .line 449
    .line 450
    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 451
    if-eqz v4, :cond_14

    .line 452
    .line 453
    aput-object v1, p3, v5

    .line 454
    .line 455
    aput-object v1, p3, v3

    .line 456
    .line 457
    move-object v1, v4

    .line 458
    goto :goto_7

    .line 459
    :cond_14
    add-int/lit8 v0, v0, 0x1

    .line 460
    .line 461
    goto :goto_5

    .line 462
    :catchall_1
    move-exception v0

    .line 463
    move-object p0, v0

    .line 464
    goto :goto_6

    .line 465
    :cond_15
    aput-object v1, p3, v5

    .line 466
    .line 467
    aput-object v1, p3, v3

    .line 468
    .line 469
    goto :goto_7

    .line 470
    :cond_16
    :try_start_2
    invoke-virtual {p0, p1, p2, v1}, Ls6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    .line 471
    .line 472
    .line 473
    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 474
    aput-object v1, p3, v5

    .line 475
    .line 476
    aput-object v1, p3, v3

    .line 477
    .line 478
    move-object v1, p0

    .line 479
    goto :goto_7

    .line 480
    :goto_6
    aput-object v1, p3, v5

    .line 481
    .line 482
    aput-object v1, p3, v3

    .line 483
    .line 484
    throw p0

    .line 485
    :catch_0
    aput-object v1, p3, v5

    .line 486
    .line 487
    aput-object v1, p3, v3

    .line 488
    .line 489
    :goto_7
    move-object v0, v1

    .line 490
    :cond_17
    if-eqz v0, :cond_1f

    .line 491
    .line 492
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 493
    .line 494
    .line 495
    move-result-object p0

    .line 496
    instance-of p2, p0, Landroid/content/ContextWrapper;

    .line 497
    .line 498
    if-eqz p2, :cond_1a

    .line 499
    .line 500
    sget-object p2, Lt21;->a:Ljava/util/WeakHashMap;

    .line 501
    .line 502
    invoke-virtual {v0}, Landroid/view/View;->hasOnClickListeners()Z

    .line 503
    .line 504
    .line 505
    move-result p2

    .line 506
    if-nez p2, :cond_18

    .line 507
    .line 508
    goto :goto_8

    .line 509
    :cond_18
    sget-object p2, Ls6;->c:[I

    .line 510
    .line 511
    invoke-virtual {p0, p4, p2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 512
    .line 513
    .line 514
    move-result-object p0

    .line 515
    invoke-virtual {p0, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 516
    .line 517
    .line 518
    move-result-object p2

    .line 519
    if-eqz p2, :cond_19

    .line 520
    .line 521
    new-instance p3, Lr6;

    .line 522
    .line 523
    invoke-direct {p3, v0, p2}, Lr6;-><init>(Landroid/view/View;Ljava/lang/String;)V

    .line 524
    .line 525
    .line 526
    invoke-virtual {v0, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    .line 528
    .line 529
    :cond_19
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 530
    .line 531
    .line 532
    :cond_1a
    :goto_8
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 533
    .line 534
    const/16 v6, 0x1c

    .line 535
    .line 536
    if-le p0, v6, :cond_1b

    .line 537
    .line 538
    goto :goto_9

    .line 539
    :cond_1b
    sget-object p0, Ls6;->d:[I

    .line 540
    .line 541
    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 542
    .line 543
    .line 544
    move-result-object p0

    .line 545
    invoke-virtual {p0, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 546
    .line 547
    .line 548
    move-result p2

    .line 549
    const-class v4, Ljava/lang/Boolean;

    .line 550
    .line 551
    if-eqz p2, :cond_1c

    .line 552
    .line 553
    invoke-virtual {p0, v5, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 554
    .line 555
    .line 556
    move-result p2

    .line 557
    sget-object p3, Lt21;->a:Ljava/util/WeakHashMap;

    .line 558
    .line 559
    new-instance v2, Li21;

    .line 560
    .line 561
    sget v3, Lym0;->tag_accessibility_heading:I

    .line 562
    .line 563
    const/4 v7, 0x3

    .line 564
    invoke-direct/range {v2 .. v7}, Li21;-><init>(ILjava/lang/Class;III)V

    .line 565
    .line 566
    .line 567
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 568
    .line 569
    .line 570
    move-result-object p2

    .line 571
    invoke-virtual {v2, v0, p2}, Lvw0;->d(Landroid/view/View;Ljava/lang/Object;)V

    .line 572
    .line 573
    .line 574
    :cond_1c
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 575
    .line 576
    .line 577
    sget-object p0, Ls6;->e:[I

    .line 578
    .line 579
    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 580
    .line 581
    .line 582
    move-result-object p0

    .line 583
    invoke-virtual {p0, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 584
    .line 585
    .line 586
    move-result p2

    .line 587
    if-eqz p2, :cond_1d

    .line 588
    .line 589
    invoke-virtual {p0, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object p2

    .line 593
    invoke-static {v0, p2}, Lt21;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    .line 594
    .line 595
    .line 596
    :cond_1d
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 597
    .line 598
    .line 599
    sget-object p0, Ls6;->f:[I

    .line 600
    .line 601
    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 602
    .line 603
    .line 604
    move-result-object p0

    .line 605
    invoke-virtual {p0, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 606
    .line 607
    .line 608
    move-result p1

    .line 609
    if-eqz p1, :cond_1e

    .line 610
    .line 611
    invoke-virtual {p0, v5, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 612
    .line 613
    .line 614
    move-result p1

    .line 615
    sget-object p2, Lt21;->a:Ljava/util/WeakHashMap;

    .line 616
    .line 617
    new-instance v2, Li21;

    .line 618
    .line 619
    sget v3, Lym0;->tag_screen_reader_focusable:I

    .line 620
    .line 621
    const/4 v7, 0x0

    .line 622
    invoke-direct/range {v2 .. v7}, Li21;-><init>(ILjava/lang/Class;III)V

    .line 623
    .line 624
    .line 625
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 626
    .line 627
    .line 628
    move-result-object p1

    .line 629
    invoke-virtual {v2, v0, p1}, Lvw0;->d(Landroid/view/View;Ljava/lang/Object;)V

    .line 630
    .line 631
    .line 632
    :cond_1e
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 633
    .line 634
    .line 635
    :cond_1f
    :goto_9
    return-object v0

    .line 636
    nop

    .line 637
    :sswitch_data_0
    .sparse-switch
        -0x7404ceea -> :sswitch_d
        -0x56c015e7 -> :sswitch_c
        -0x503aa7ad -> :sswitch_b
        -0x37f7066e -> :sswitch_a
        -0x37e04bb3 -> :sswitch_9
        -0x274065a5 -> :sswitch_8
        -0x1440b607 -> :sswitch_7
        0x2e46a6ed -> :sswitch_6
        0x2fa453c6 -> :sswitch_5
        0x431b5280 -> :sswitch_4
        0x5445f9ba -> :sswitch_3
        0x5f7507c3 -> :sswitch_2
        0x63577677 -> :sswitch_1
        0x77471352 -> :sswitch_0
    .end sparse-switch

    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    :pswitch_data_0
    .packed-switch 0x0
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

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 637
    invoke-virtual {p0, v0, p1, p2, p3}, Lf5;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final p(Landroid/content/Context;)Lc5;
    .locals 3

    .line 1
    iget-object v0, p0, Lf5;->X:La5;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    new-instance v0, La5;

    .line 6
    .line 7
    sget-object v1, Lv6;->s:Lv6;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    new-instance v1, Lv6;

    .line 16
    .line 17
    const-string v2, "location"

    .line 18
    .line 19
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    check-cast v2, Landroid/location/LocationManager;

    .line 24
    .line 25
    invoke-direct {v1, p1, v2}, Lv6;-><init>(Landroid/content/Context;Landroid/location/LocationManager;)V

    .line 26
    .line 27
    .line 28
    sput-object v1, Lv6;->s:Lv6;

    .line 29
    .line 30
    :cond_0
    sget-object p1, Lv6;->s:Lv6;

    .line 31
    .line 32
    invoke-direct {v0, p0, p1}, La5;-><init>(Lf5;Lv6;)V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lf5;->X:La5;

    .line 36
    .line 37
    :cond_1
    iget-object p0, p0, Lf5;->X:La5;

    .line 38
    .line 39
    return-object p0
.end method

.method public final q(I)Le5;
    .locals 4

    .line 1
    iget-object v0, p0, Lf5;->M:[Le5;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    array-length v2, v0

    .line 7
    if-gt v2, p1, :cond_2

    .line 8
    .line 9
    :cond_0
    add-int/lit8 v2, p1, 0x1

    .line 10
    .line 11
    new-array v2, v2, [Le5;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    array-length v3, v0

    .line 16
    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 17
    .line 18
    .line 19
    :cond_1
    iput-object v2, p0, Lf5;->M:[Le5;

    .line 20
    .line 21
    move-object v0, v2

    .line 22
    :cond_2
    aget-object p0, v0, p1

    .line 23
    .line 24
    if-nez p0, :cond_3

    .line 25
    .line 26
    new-instance p0, Le5;

    .line 27
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput p1, p0, Le5;->a:I

    .line 32
    .line 33
    iput-boolean v1, p0, Le5;->n:Z

    .line 34
    .line 35
    aput-object p0, v0, p1

    .line 36
    .line 37
    :cond_3
    return-object p0
.end method

.method public final r()Lv41;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lf5;->m()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lf5;->G:Z

    .line 5
    .line 6
    if-eqz v0, :cond_2

    .line 7
    .line 8
    iget-object v0, p0, Lf5;->p:Lv41;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iget-object v0, p0, Lf5;->l:Lq3;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    new-instance v1, Lv41;

    .line 18
    .line 19
    invoke-direct {v1, v0}, Lv41;-><init>(Lq3;)V

    .line 20
    .line 21
    .line 22
    iput-object v1, p0, Lf5;->p:Lv41;

    .line 23
    .line 24
    :cond_1
    iget-object v0, p0, Lf5;->p:Lv41;

    .line 25
    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    iget-boolean v1, p0, Lf5;->c0:Z

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Lv41;->c(Z)V

    .line 31
    .line 32
    .line 33
    :cond_2
    :goto_0
    iget-object p0, p0, Lf5;->p:Lv41;

    .line 34
    .line 35
    return-object p0
.end method

.method public final s(I)V
    .locals 2

    .line 1
    iget v0, p0, Lf5;->a0:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    shl-int p1, v1, p1

    .line 5
    .line 6
    or-int/2addr p1, v0

    .line 7
    iput p1, p0, Lf5;->a0:I

    .line 8
    .line 9
    iget-boolean p1, p0, Lf5;->Z:Z

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, Lf5;->n:Landroid/view/Window;

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    sget-object v0, Lt21;->a:Ljava/util/WeakHashMap;

    .line 20
    .line 21
    iget-object v0, p0, Lf5;->b0:Lt4;

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    iput-boolean v1, p0, Lf5;->Z:Z

    .line 27
    .line 28
    :cond_0
    return-void
.end method

.method public final t()Z
    .locals 5

    .line 1
    iget-boolean v0, p0, Lf5;->O:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-boolean v1, p0, Lf5;->O:Z

    .line 5
    .line 6
    invoke-virtual {p0, v1}, Lf5;->q(I)Le5;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    iget-boolean v3, v2, Le5;->m:Z

    .line 11
    .line 12
    const/4 v4, 0x1

    .line 13
    if-eqz v3, :cond_0

    .line 14
    .line 15
    if-nez v0, :cond_3

    .line 16
    .line 17
    invoke-virtual {p0, v2, v4}, Lf5;->j(Le5;Z)V

    .line 18
    .line 19
    .line 20
    return v4

    .line 21
    :cond_0
    iget-object v0, p0, Lf5;->u:Lp2;

    .line 22
    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0}, Lp2;->a()V

    .line 26
    .line 27
    .line 28
    return v4

    .line 29
    :cond_1
    invoke-virtual {p0}, Lf5;->r()Lv41;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    if-eqz p0, :cond_4

    .line 34
    .line 35
    iget-object p0, p0, Lv41;->e:Lkm;

    .line 36
    .line 37
    if-eqz p0, :cond_4

    .line 38
    .line 39
    move-object v0, p0

    .line 40
    check-cast v0, Landroidx/appcompat/widget/h;

    .line 41
    .line 42
    iget-object v0, v0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 43
    .line 44
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->T:Landroidx/appcompat/widget/g;

    .line 45
    .line 46
    if-eqz v0, :cond_4

    .line 47
    .line 48
    iget-object v0, v0, Landroidx/appcompat/widget/g;->j:Lke0;

    .line 49
    .line 50
    if-eqz v0, :cond_4

    .line 51
    .line 52
    check-cast p0, Landroidx/appcompat/widget/h;

    .line 53
    .line 54
    iget-object p0, p0, Landroidx/appcompat/widget/h;->a:Landroidx/appcompat/widget/Toolbar;

    .line 55
    .line 56
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->T:Landroidx/appcompat/widget/g;

    .line 57
    .line 58
    if-nez p0, :cond_2

    .line 59
    .line 60
    const/4 p0, 0x0

    .line 61
    goto :goto_0

    .line 62
    :cond_2
    iget-object p0, p0, Landroidx/appcompat/widget/g;->j:Lke0;

    .line 63
    .line 64
    :goto_0
    if-eqz p0, :cond_3

    .line 65
    .line 66
    invoke-virtual {p0}, Lke0;->collapseActionView()Z

    .line 67
    .line 68
    .line 69
    :cond_3
    return v4

    .line 70
    :cond_4
    return v1
.end method

.method public final u(Le5;Landroid/view/KeyEvent;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v2, v1, Le5;->m:Z

    .line 6
    .line 7
    iget v3, v1, Le5;->a:I

    .line 8
    .line 9
    if-nez v2, :cond_18

    .line 10
    .line 11
    iget-boolean v2, v0, Lf5;->R:Z

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    goto/16 :goto_7

    .line 16
    .line 17
    :cond_0
    const/4 v2, 0x4

    .line 18
    iget-object v4, v0, Lf5;->m:Landroid/content/Context;

    .line 19
    .line 20
    if-nez v3, :cond_1

    .line 21
    .line 22
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    iget v5, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 31
    .line 32
    and-int/lit8 v5, v5, 0xf

    .line 33
    .line 34
    if-ne v5, v2, :cond_1

    .line 35
    .line 36
    goto/16 :goto_7

    .line 37
    .line 38
    :cond_1
    iget-object v5, v0, Lf5;->n:Landroid/view/Window;

    .line 39
    .line 40
    invoke-virtual {v5}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    const/4 v6, 0x1

    .line 45
    if-eqz v5, :cond_2

    .line 46
    .line 47
    iget-object v7, v1, Le5;->h:Lhe0;

    .line 48
    .line 49
    invoke-interface {v5, v3, v7}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    if-nez v5, :cond_2

    .line 54
    .line 55
    invoke-virtual {v0, v1, v6}, Lf5;->j(Le5;Z)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_2
    const-string v5, "window"

    .line 60
    .line 61
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    check-cast v4, Landroid/view/WindowManager;

    .line 66
    .line 67
    if-nez v4, :cond_3

    .line 68
    .line 69
    goto/16 :goto_7

    .line 70
    .line 71
    :cond_3
    invoke-virtual/range {p0 .. p2}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    if-nez v5, :cond_4

    .line 76
    .line 77
    goto/16 :goto_7

    .line 78
    .line 79
    :cond_4
    iget-object v5, v1, Le5;->e:Ld5;

    .line 80
    .line 81
    const/4 v7, 0x0

    .line 82
    const/4 v8, -0x2

    .line 83
    if-eqz v5, :cond_6

    .line 84
    .line 85
    iget-boolean v9, v1, Le5;->n:Z

    .line 86
    .line 87
    if-eqz v9, :cond_5

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_5
    iget-object v2, v1, Le5;->g:Landroid/view/View;

    .line 91
    .line 92
    if-eqz v2, :cond_16

    .line 93
    .line 94
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    if-eqz v2, :cond_16

    .line 99
    .line 100
    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 101
    .line 102
    const/4 v5, -0x1

    .line 103
    if-ne v2, v5, :cond_16

    .line 104
    .line 105
    move v10, v5

    .line 106
    goto/16 :goto_5

    .line 107
    .line 108
    :cond_6
    :goto_0
    if-nez v5, :cond_9

    .line 109
    .line 110
    invoke-virtual {v0}, Lf5;->o()Landroid/content/Context;

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    new-instance v9, Landroid/util/TypedValue;

    .line 115
    .line 116
    invoke-direct {v9}, Landroid/util/TypedValue;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    invoke-virtual {v10}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 124
    .line 125
    .line 126
    move-result-object v10

    .line 127
    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 128
    .line 129
    .line 130
    move-result-object v11

    .line 131
    invoke-virtual {v10, v11}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 132
    .line 133
    .line 134
    sget v11, Lqm0;->actionBarPopupTheme:I

    .line 135
    .line 136
    invoke-virtual {v10, v11, v9, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 137
    .line 138
    .line 139
    iget v11, v9, Landroid/util/TypedValue;->resourceId:I

    .line 140
    .line 141
    if-eqz v11, :cond_7

    .line 142
    .line 143
    invoke-virtual {v10, v11, v6}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 144
    .line 145
    .line 146
    :cond_7
    sget v11, Lqm0;->panelMenuListTheme:I

    .line 147
    .line 148
    invoke-virtual {v10, v11, v9, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 149
    .line 150
    .line 151
    iget v9, v9, Landroid/util/TypedValue;->resourceId:I

    .line 152
    .line 153
    if-eqz v9, :cond_8

    .line 154
    .line 155
    invoke-virtual {v10, v9, v6}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 156
    .line 157
    .line 158
    goto :goto_1

    .line 159
    :cond_8
    sget v9, Lgn0;->Theme_AppCompat_CompactMenu:I

    .line 160
    .line 161
    invoke-virtual {v10, v9, v6}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 162
    .line 163
    .line 164
    :goto_1
    new-instance v9, Lyj;

    .line 165
    .line 166
    invoke-direct {v9, v5, v7}, Lyj;-><init>(Landroid/content/Context;I)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v9}, Lyj;->getTheme()Landroid/content/res/Resources$Theme;

    .line 170
    .line 171
    .line 172
    move-result-object v5

    .line 173
    invoke-virtual {v5, v10}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 174
    .line 175
    .line 176
    iput-object v9, v1, Le5;->j:Lyj;

    .line 177
    .line 178
    sget-object v5, Lkn0;->AppCompatTheme:[I

    .line 179
    .line 180
    invoke-virtual {v9, v5}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 181
    .line 182
    .line 183
    move-result-object v5

    .line 184
    sget v9, Lkn0;->AppCompatTheme_panelBackground:I

    .line 185
    .line 186
    invoke-virtual {v5, v9, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 187
    .line 188
    .line 189
    move-result v9

    .line 190
    iput v9, v1, Le5;->b:I

    .line 191
    .line 192
    sget v9, Lkn0;->AppCompatTheme_android_windowAnimationStyle:I

    .line 193
    .line 194
    invoke-virtual {v5, v9, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    iput v9, v1, Le5;->d:I

    .line 199
    .line 200
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 201
    .line 202
    .line 203
    new-instance v5, Ld5;

    .line 204
    .line 205
    iget-object v9, v1, Le5;->j:Lyj;

    .line 206
    .line 207
    invoke-direct {v5, v0, v9}, Ld5;-><init>(Lf5;Lyj;)V

    .line 208
    .line 209
    .line 210
    iput-object v5, v1, Le5;->e:Ld5;

    .line 211
    .line 212
    const/16 v5, 0x51

    .line 213
    .line 214
    iput v5, v1, Le5;->c:I

    .line 215
    .line 216
    goto :goto_2

    .line 217
    :cond_9
    iget-boolean v9, v1, Le5;->n:Z

    .line 218
    .line 219
    if-eqz v9, :cond_a

    .line 220
    .line 221
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    .line 222
    .line 223
    .line 224
    move-result v5

    .line 225
    if-lez v5, :cond_a

    .line 226
    .line 227
    iget-object v5, v1, Le5;->e:Ld5;

    .line 228
    .line 229
    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 230
    .line 231
    .line 232
    :cond_a
    :goto_2
    iget-object v5, v1, Le5;->g:Landroid/view/View;

    .line 233
    .line 234
    if-eqz v5, :cond_b

    .line 235
    .line 236
    iput-object v5, v1, Le5;->f:Landroid/view/View;

    .line 237
    .line 238
    goto :goto_3

    .line 239
    :cond_b
    iget-object v5, v1, Le5;->h:Lhe0;

    .line 240
    .line 241
    if-nez v5, :cond_c

    .line 242
    .line 243
    goto/16 :goto_6

    .line 244
    .line 245
    :cond_c
    iget-object v5, v0, Lf5;->t:Lup0;

    .line 246
    .line 247
    if-nez v5, :cond_d

    .line 248
    .line 249
    new-instance v5, Lup0;

    .line 250
    .line 251
    invoke-direct {v5, v0, v2}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 252
    .line 253
    .line 254
    iput-object v5, v0, Lf5;->t:Lup0;

    .line 255
    .line 256
    :cond_d
    iget-object v2, v0, Lf5;->t:Lup0;

    .line 257
    .line 258
    iget-object v5, v1, Le5;->i:Lr70;

    .line 259
    .line 260
    if-nez v5, :cond_e

    .line 261
    .line 262
    new-instance v5, Lr70;

    .line 263
    .line 264
    iget-object v9, v1, Le5;->j:Lyj;

    .line 265
    .line 266
    sget v10, Lbn0;->abc_list_menu_item_layout:I

    .line 267
    .line 268
    invoke-direct {v5, v9, v10}, Lr70;-><init>(Landroid/content/ContextWrapper;I)V

    .line 269
    .line 270
    .line 271
    iput-object v5, v1, Le5;->i:Lr70;

    .line 272
    .line 273
    iput-object v2, v5, Lr70;->n:Lwe0;

    .line 274
    .line 275
    iget-object v2, v1, Le5;->h:Lhe0;

    .line 276
    .line 277
    iget-object v9, v2, Lhe0;->a:Landroid/content/Context;

    .line 278
    .line 279
    invoke-virtual {v2, v5, v9}, Lhe0;->b(Lxe0;Landroid/content/Context;)V

    .line 280
    .line 281
    .line 282
    :cond_e
    iget-object v2, v1, Le5;->i:Lr70;

    .line 283
    .line 284
    iget-object v5, v1, Le5;->e:Ld5;

    .line 285
    .line 286
    iget-object v9, v2, Lr70;->l:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 287
    .line 288
    if-nez v9, :cond_10

    .line 289
    .line 290
    iget-object v9, v2, Lr70;->j:Landroid/view/LayoutInflater;

    .line 291
    .line 292
    sget v10, Lbn0;->abc_expanded_menu_layout:I

    .line 293
    .line 294
    invoke-virtual {v9, v10, v5, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 295
    .line 296
    .line 297
    move-result-object v5

    .line 298
    check-cast v5, Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 299
    .line 300
    iput-object v5, v2, Lr70;->l:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 301
    .line 302
    iget-object v5, v2, Lr70;->o:Lq70;

    .line 303
    .line 304
    if-nez v5, :cond_f

    .line 305
    .line 306
    new-instance v5, Lq70;

    .line 307
    .line 308
    invoke-direct {v5, v2}, Lq70;-><init>(Lr70;)V

    .line 309
    .line 310
    .line 311
    iput-object v5, v2, Lr70;->o:Lq70;

    .line 312
    .line 313
    :cond_f
    iget-object v5, v2, Lr70;->l:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 314
    .line 315
    iget-object v9, v2, Lr70;->o:Lq70;

    .line 316
    .line 317
    invoke-virtual {v5, v9}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 318
    .line 319
    .line 320
    iget-object v5, v2, Lr70;->l:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 321
    .line 322
    invoke-virtual {v5, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 323
    .line 324
    .line 325
    :cond_10
    iget-object v2, v2, Lr70;->l:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 326
    .line 327
    iput-object v2, v1, Le5;->f:Landroid/view/View;

    .line 328
    .line 329
    if-eqz v2, :cond_17

    .line 330
    .line 331
    :goto_3
    iget-object v2, v1, Le5;->f:Landroid/view/View;

    .line 332
    .line 333
    if-nez v2, :cond_11

    .line 334
    .line 335
    goto/16 :goto_6

    .line 336
    .line 337
    :cond_11
    iget-object v2, v1, Le5;->g:Landroid/view/View;

    .line 338
    .line 339
    if-eqz v2, :cond_12

    .line 340
    .line 341
    goto :goto_4

    .line 342
    :cond_12
    iget-object v2, v1, Le5;->i:Lr70;

    .line 343
    .line 344
    iget-object v5, v2, Lr70;->o:Lq70;

    .line 345
    .line 346
    if-nez v5, :cond_13

    .line 347
    .line 348
    new-instance v5, Lq70;

    .line 349
    .line 350
    invoke-direct {v5, v2}, Lq70;-><init>(Lr70;)V

    .line 351
    .line 352
    .line 353
    iput-object v5, v2, Lr70;->o:Lq70;

    .line 354
    .line 355
    :cond_13
    iget-object v2, v2, Lr70;->o:Lq70;

    .line 356
    .line 357
    invoke-virtual {v2}, Lq70;->getCount()I

    .line 358
    .line 359
    .line 360
    move-result v2

    .line 361
    if-lez v2, :cond_17

    .line 362
    .line 363
    :goto_4
    iget-object v2, v1, Le5;->f:Landroid/view/View;

    .line 364
    .line 365
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 366
    .line 367
    .line 368
    move-result-object v2

    .line 369
    if-nez v2, :cond_14

    .line 370
    .line 371
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    .line 372
    .line 373
    invoke-direct {v2, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 374
    .line 375
    .line 376
    :cond_14
    iget v5, v1, Le5;->b:I

    .line 377
    .line 378
    iget-object v9, v1, Le5;->e:Ld5;

    .line 379
    .line 380
    invoke-virtual {v9, v5}, Ld5;->setBackgroundResource(I)V

    .line 381
    .line 382
    .line 383
    iget-object v5, v1, Le5;->f:Landroid/view/View;

    .line 384
    .line 385
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 386
    .line 387
    .line 388
    move-result-object v5

    .line 389
    instance-of v9, v5, Landroid/view/ViewGroup;

    .line 390
    .line 391
    if-eqz v9, :cond_15

    .line 392
    .line 393
    check-cast v5, Landroid/view/ViewGroup;

    .line 394
    .line 395
    iget-object v9, v1, Le5;->f:Landroid/view/View;

    .line 396
    .line 397
    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 398
    .line 399
    .line 400
    :cond_15
    iget-object v5, v1, Le5;->e:Ld5;

    .line 401
    .line 402
    iget-object v9, v1, Le5;->f:Landroid/view/View;

    .line 403
    .line 404
    invoke-virtual {v5, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    .line 406
    .line 407
    iget-object v2, v1, Le5;->f:Landroid/view/View;

    .line 408
    .line 409
    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    .line 410
    .line 411
    .line 412
    move-result v2

    .line 413
    if-nez v2, :cond_16

    .line 414
    .line 415
    iget-object v2, v1, Le5;->f:Landroid/view/View;

    .line 416
    .line 417
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    .line 418
    .line 419
    .line 420
    :cond_16
    move v10, v8

    .line 421
    :goto_5
    iput-boolean v7, v1, Le5;->l:Z

    .line 422
    .line 423
    new-instance v9, Landroid/view/WindowManager$LayoutParams;

    .line 424
    .line 425
    const/high16 v15, 0x820000

    .line 426
    .line 427
    const/16 v16, -0x3

    .line 428
    .line 429
    const/4 v11, -0x2

    .line 430
    const/4 v12, 0x0

    .line 431
    const/4 v13, 0x0

    .line 432
    const/16 v14, 0x3ea

    .line 433
    .line 434
    invoke-direct/range {v9 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    .line 435
    .line 436
    .line 437
    iget v2, v1, Le5;->c:I

    .line 438
    .line 439
    iput v2, v9, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 440
    .line 441
    iget v2, v1, Le5;->d:I

    .line 442
    .line 443
    iput v2, v9, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 444
    .line 445
    iget-object v2, v1, Le5;->e:Ld5;

    .line 446
    .line 447
    invoke-interface {v4, v2, v9}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    .line 449
    .line 450
    iput-boolean v6, v1, Le5;->m:Z

    .line 451
    .line 452
    if-nez v3, :cond_18

    .line 453
    .line 454
    invoke-virtual {v0}, Lf5;->y()V

    .line 455
    .line 456
    .line 457
    return-void

    .line 458
    :cond_17
    :goto_6
    iput-boolean v6, v1, Le5;->n:Z

    .line 459
    .line 460
    :cond_18
    :goto_7
    return-void
.end method

.method public final v(Le5;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isSystem()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-boolean v0, p1, Le5;->k:Z

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0, p1, p3}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-eqz p0, :cond_2

    .line 18
    .line 19
    :cond_1
    iget-object p0, p1, Le5;->h:Lhe0;

    .line 20
    .line 21
    if-eqz p0, :cond_2

    .line 22
    .line 23
    const/4 p1, 0x1

    .line 24
    invoke-virtual {p0, p2, p3, p1}, Lhe0;->performShortcut(ILandroid/view/KeyEvent;I)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    :cond_2
    return v1
.end method

.method public final w(Le5;Landroid/view/KeyEvent;)Z
    .locals 11

    .line 1
    iget-boolean v0, p0, Lf5;->R:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    goto/16 :goto_5

    .line 7
    .line 8
    :cond_0
    iget-boolean v0, p1, Le5;->k:Z

    .line 9
    .line 10
    iget v2, p1, Le5;->a:I

    .line 11
    .line 12
    const/4 v3, 0x1

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    return v3

    .line 16
    :cond_1
    iget-object v0, p0, Lf5;->N:Le5;

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    if-eq v0, p1, :cond_2

    .line 21
    .line 22
    invoke-virtual {p0, v0, v1}, Lf5;->j(Le5;Z)V

    .line 23
    .line 24
    .line 25
    :cond_2
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iput-object v4, p1, Le5;->g:Landroid/view/View;

    .line 38
    .line 39
    :cond_3
    const/16 v4, 0x6c

    .line 40
    .line 41
    if-eqz v2, :cond_5

    .line 42
    .line 43
    if-ne v2, v4, :cond_4

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_4
    move v5, v1

    .line 47
    goto :goto_1

    .line 48
    :cond_5
    :goto_0
    move v5, v3

    .line 49
    :goto_1
    if-eqz v5, :cond_6

    .line 50
    .line 51
    iget-object v6, p0, Lf5;->r:Ljm;

    .line 52
    .line 53
    if-eqz v6, :cond_6

    .line 54
    .line 55
    invoke-interface {v6}, Ljm;->setMenuPrepared()V

    .line 56
    .line 57
    .line 58
    :cond_6
    iget-object v6, p1, Le5;->g:Landroid/view/View;

    .line 59
    .line 60
    if-nez v6, :cond_1d

    .line 61
    .line 62
    iget-object v6, p1, Le5;->h:Lhe0;

    .line 63
    .line 64
    const/4 v7, 0x0

    .line 65
    if-eqz v6, :cond_7

    .line 66
    .line 67
    iget-boolean v8, p1, Le5;->o:Z

    .line 68
    .line 69
    if-eqz v8, :cond_17

    .line 70
    .line 71
    :cond_7
    if-nez v6, :cond_10

    .line 72
    .line 73
    iget-object v6, p0, Lf5;->m:Landroid/content/Context;

    .line 74
    .line 75
    if-eqz v2, :cond_8

    .line 76
    .line 77
    if-ne v2, v4, :cond_c

    .line 78
    .line 79
    :cond_8
    iget-object v4, p0, Lf5;->r:Ljm;

    .line 80
    .line 81
    if-eqz v4, :cond_c

    .line 82
    .line 83
    new-instance v4, Landroid/util/TypedValue;

    .line 84
    .line 85
    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v6}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 89
    .line 90
    .line 91
    move-result-object v8

    .line 92
    sget v9, Lqm0;->actionBarTheme:I

    .line 93
    .line 94
    invoke-virtual {v8, v9, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 95
    .line 96
    .line 97
    iget v9, v4, Landroid/util/TypedValue;->resourceId:I

    .line 98
    .line 99
    if-eqz v9, :cond_9

    .line 100
    .line 101
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 102
    .line 103
    .line 104
    move-result-object v9

    .line 105
    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 106
    .line 107
    .line 108
    move-result-object v9

    .line 109
    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 110
    .line 111
    .line 112
    iget v10, v4, Landroid/util/TypedValue;->resourceId:I

    .line 113
    .line 114
    invoke-virtual {v9, v10, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 115
    .line 116
    .line 117
    sget v10, Lqm0;->actionBarWidgetTheme:I

    .line 118
    .line 119
    invoke-virtual {v9, v10, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 120
    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_9
    sget v9, Lqm0;->actionBarWidgetTheme:I

    .line 124
    .line 125
    invoke-virtual {v8, v9, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 126
    .line 127
    .line 128
    move-object v9, v7

    .line 129
    :goto_2
    iget v10, v4, Landroid/util/TypedValue;->resourceId:I

    .line 130
    .line 131
    if-eqz v10, :cond_b

    .line 132
    .line 133
    if-nez v9, :cond_a

    .line 134
    .line 135
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 136
    .line 137
    .line 138
    move-result-object v9

    .line 139
    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 140
    .line 141
    .line 142
    move-result-object v9

    .line 143
    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 144
    .line 145
    .line 146
    :cond_a
    iget v4, v4, Landroid/util/TypedValue;->resourceId:I

    .line 147
    .line 148
    invoke-virtual {v9, v4, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 149
    .line 150
    .line 151
    :cond_b
    if-eqz v9, :cond_c

    .line 152
    .line 153
    new-instance v4, Lyj;

    .line 154
    .line 155
    invoke-direct {v4, v6, v1}, Lyj;-><init>(Landroid/content/Context;I)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v4}, Lyj;->getTheme()Landroid/content/res/Resources$Theme;

    .line 159
    .line 160
    .line 161
    move-result-object v6

    .line 162
    invoke-virtual {v6, v9}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 163
    .line 164
    .line 165
    move-object v6, v4

    .line 166
    :cond_c
    new-instance v4, Lhe0;

    .line 167
    .line 168
    invoke-direct {v4, v6}, Lhe0;-><init>(Landroid/content/Context;)V

    .line 169
    .line 170
    .line 171
    iput-object p0, v4, Lhe0;->e:Lfe0;

    .line 172
    .line 173
    iget-object v6, p1, Le5;->h:Lhe0;

    .line 174
    .line 175
    if-ne v4, v6, :cond_d

    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_d
    if-eqz v6, :cond_e

    .line 179
    .line 180
    iget-object v8, p1, Le5;->i:Lr70;

    .line 181
    .line 182
    invoke-virtual {v6, v8}, Lhe0;->r(Lxe0;)V

    .line 183
    .line 184
    .line 185
    :cond_e
    iput-object v4, p1, Le5;->h:Lhe0;

    .line 186
    .line 187
    iget-object v6, p1, Le5;->i:Lr70;

    .line 188
    .line 189
    if-eqz v6, :cond_f

    .line 190
    .line 191
    iget-object v8, v4, Lhe0;->a:Landroid/content/Context;

    .line 192
    .line 193
    invoke-virtual {v4, v6, v8}, Lhe0;->b(Lxe0;Landroid/content/Context;)V

    .line 194
    .line 195
    .line 196
    :cond_f
    :goto_3
    iget-object v4, p1, Le5;->h:Lhe0;

    .line 197
    .line 198
    if-nez v4, :cond_10

    .line 199
    .line 200
    goto :goto_5

    .line 201
    :cond_10
    if-eqz v5, :cond_12

    .line 202
    .line 203
    iget-object v4, p0, Lf5;->r:Ljm;

    .line 204
    .line 205
    if-eqz v4, :cond_12

    .line 206
    .line 207
    iget-object v6, p0, Lf5;->s:Lor1;

    .line 208
    .line 209
    if-nez v6, :cond_11

    .line 210
    .line 211
    new-instance v6, Lor1;

    .line 212
    .line 213
    const/4 v8, 0x2

    .line 214
    invoke-direct {v6, p0, v8}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 215
    .line 216
    .line 217
    iput-object v6, p0, Lf5;->s:Lor1;

    .line 218
    .line 219
    :cond_11
    iget-object v6, p1, Le5;->h:Lhe0;

    .line 220
    .line 221
    iget-object v8, p0, Lf5;->s:Lor1;

    .line 222
    .line 223
    invoke-interface {v4, v6, v8}, Ljm;->setMenu(Landroid/view/Menu;Lwe0;)V

    .line 224
    .line 225
    .line 226
    :cond_12
    iget-object v4, p1, Le5;->h:Lhe0;

    .line 227
    .line 228
    invoke-virtual {v4}, Lhe0;->w()V

    .line 229
    .line 230
    .line 231
    iget-object v4, p1, Le5;->h:Lhe0;

    .line 232
    .line 233
    invoke-interface {v0, v2, v4}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    .line 234
    .line 235
    .line 236
    move-result v2

    .line 237
    if-nez v2, :cond_16

    .line 238
    .line 239
    iget-object p2, p1, Le5;->h:Lhe0;

    .line 240
    .line 241
    if-nez p2, :cond_13

    .line 242
    .line 243
    goto :goto_4

    .line 244
    :cond_13
    if-eqz p2, :cond_14

    .line 245
    .line 246
    iget-object v0, p1, Le5;->i:Lr70;

    .line 247
    .line 248
    invoke-virtual {p2, v0}, Lhe0;->r(Lxe0;)V

    .line 249
    .line 250
    .line 251
    :cond_14
    iput-object v7, p1, Le5;->h:Lhe0;

    .line 252
    .line 253
    :goto_4
    if-eqz v5, :cond_15

    .line 254
    .line 255
    iget-object p1, p0, Lf5;->r:Ljm;

    .line 256
    .line 257
    if-eqz p1, :cond_15

    .line 258
    .line 259
    iget-object p0, p0, Lf5;->s:Lor1;

    .line 260
    .line 261
    invoke-interface {p1, v7, p0}, Ljm;->setMenu(Landroid/view/Menu;Lwe0;)V

    .line 262
    .line 263
    .line 264
    :cond_15
    :goto_5
    return v1

    .line 265
    :cond_16
    iput-boolean v1, p1, Le5;->o:Z

    .line 266
    .line 267
    :cond_17
    iget-object v2, p1, Le5;->h:Lhe0;

    .line 268
    .line 269
    invoke-virtual {v2}, Lhe0;->w()V

    .line 270
    .line 271
    .line 272
    iget-object v2, p1, Le5;->p:Landroid/os/Bundle;

    .line 273
    .line 274
    if-eqz v2, :cond_18

    .line 275
    .line 276
    iget-object v4, p1, Le5;->h:Lhe0;

    .line 277
    .line 278
    invoke-virtual {v4, v2}, Lhe0;->s(Landroid/os/Bundle;)V

    .line 279
    .line 280
    .line 281
    iput-object v7, p1, Le5;->p:Landroid/os/Bundle;

    .line 282
    .line 283
    :cond_18
    iget-object v2, p1, Le5;->g:Landroid/view/View;

    .line 284
    .line 285
    iget-object v4, p1, Le5;->h:Lhe0;

    .line 286
    .line 287
    invoke-interface {v0, v1, v2, v4}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-nez v0, :cond_1a

    .line 292
    .line 293
    if-eqz v5, :cond_19

    .line 294
    .line 295
    iget-object p2, p0, Lf5;->r:Ljm;

    .line 296
    .line 297
    if-eqz p2, :cond_19

    .line 298
    .line 299
    iget-object p0, p0, Lf5;->s:Lor1;

    .line 300
    .line 301
    invoke-interface {p2, v7, p0}, Ljm;->setMenu(Landroid/view/Menu;Lwe0;)V

    .line 302
    .line 303
    .line 304
    :cond_19
    iget-object p0, p1, Le5;->h:Lhe0;

    .line 305
    .line 306
    invoke-virtual {p0}, Lhe0;->v()V

    .line 307
    .line 308
    .line 309
    return v1

    .line 310
    :cond_1a
    if-eqz p2, :cond_1b

    .line 311
    .line 312
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    .line 313
    .line 314
    .line 315
    move-result p2

    .line 316
    goto :goto_6

    .line 317
    :cond_1b
    const/4 p2, -0x1

    .line 318
    :goto_6
    invoke-static {p2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    .line 319
    .line 320
    .line 321
    move-result-object p2

    .line 322
    invoke-virtual {p2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    .line 323
    .line 324
    .line 325
    move-result p2

    .line 326
    if-eq p2, v3, :cond_1c

    .line 327
    .line 328
    move p2, v3

    .line 329
    goto :goto_7

    .line 330
    :cond_1c
    move p2, v1

    .line 331
    :goto_7
    iget-object v0, p1, Le5;->h:Lhe0;

    .line 332
    .line 333
    invoke-virtual {v0, p2}, Lhe0;->setQwertyMode(Z)V

    .line 334
    .line 335
    .line 336
    iget-object p2, p1, Le5;->h:Lhe0;

    .line 337
    .line 338
    invoke-virtual {p2}, Lhe0;->v()V

    .line 339
    .line 340
    .line 341
    :cond_1d
    iput-boolean v3, p1, Le5;->k:Z

    .line 342
    .line 343
    iput-boolean v1, p1, Le5;->l:Z

    .line 344
    .line 345
    iput-object p1, p0, Lf5;->N:Le5;

    .line 346
    .line 347
    return v3
.end method

.method public final x()V
    .locals 1

    .line 1
    iget-boolean p0, p0, Lf5;->A:Z

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    new-instance p0, Landroid/util/AndroidRuntimeException;

    .line 7
    .line 8
    const-string v0, "Window feature must be requested before adding content"

    .line 9
    .line 10
    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p0
.end method

.method public final y()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x21

    .line 4
    .line 5
    if-lt v0, v1, :cond_4

    .line 6
    .line 7
    iget-object v0, p0, Lf5;->g0:Landroid/window/OnBackInvokedDispatcher;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    invoke-virtual {p0, v1}, Lf5;->q(I)Le5;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-boolean v0, v0, Le5;->m:Z

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    :goto_0
    move v1, v2

    .line 23
    goto :goto_1

    .line 24
    :cond_1
    iget-object v0, p0, Lf5;->u:Lp2;

    .line 25
    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    .line 30
    .line 31
    iget-object v0, p0, Lf5;->h0:Landroid/window/OnBackInvokedCallback;

    .line 32
    .line 33
    if-nez v0, :cond_3

    .line 34
    .line 35
    iget-object v0, p0, Lf5;->g0:Landroid/window/OnBackInvokedDispatcher;

    .line 36
    .line 37
    invoke-static {v0, p0}, Ly4;->b(Ljava/lang/Object;Lf5;)Landroid/window/OnBackInvokedCallback;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    iput-object v0, p0, Lf5;->h0:Landroid/window/OnBackInvokedCallback;

    .line 42
    .line 43
    return-void

    .line 44
    :cond_3
    if-nez v1, :cond_4

    .line 45
    .line 46
    iget-object v0, p0, Lf5;->h0:Landroid/window/OnBackInvokedCallback;

    .line 47
    .line 48
    if-eqz v0, :cond_4

    .line 49
    .line 50
    iget-object p0, p0, Lf5;->g0:Landroid/window/OnBackInvokedDispatcher;

    .line 51
    .line 52
    invoke-static {p0, v0}, Ly4;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :cond_4
    return-void
.end method
