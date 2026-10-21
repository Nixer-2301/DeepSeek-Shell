.class public Lorg/mozilla/geckoview/GeckoView;
.super Landroid/widget/FrameLayout;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoView$Display;,
        Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;,
        Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ViewBackend;
    }
.end annotation


# static fields
.field public static final BACKEND_SURFACE_VIEW:I = 0x1

.field public static final BACKEND_TEXTURE_VIEW:I = 0x2

.field private static final DEBUG:Z = false

.field static final DEFAULT_DARK_COLOR:I = -0xd5d5d2

.field private static final KEYBOARD_WINDOW_INSETS_LISTENER:Ljava/lang/String; = "KEYBOARD_WINDOW_INSETS_LISTENER"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoView"


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

.field private mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private mAutofillEnabled:Z

.field mAutofillSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/Autofill$Session;",
            ">;"
        }
    .end annotation
.end field

.field protected final mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

.field private mIsResettingFocus:Z

.field private mIsSessionPoisoned:Z

.field private mLastCoverColor:Ljava/lang/Integer;

.field private mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

.field private mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private final mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

.field private mStateSaved:Z

.field private mSurfaceWrapper:Lhw0;

.field private final mWindowInsetsListeners:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lei0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;I)V

    .line 15
    .line 16
    .line 17
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 18
    .line 19
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-direct {p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 26
    .line 27
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 28
    .line 29
    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 31
    .line 32
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    .line 33
    .line 34
    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 35
    .line 36
    .line 37
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 38
    .line 39
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 45
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;I)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 46
    new-instance p1, Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 47
    iput-boolean p2, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 49
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 50
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoView;Landroid/view/View;Ly51;)Ly51;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView;->lambda$attachWindowInsetsListener$0(Landroid/view/View;Ly51;)Ly51;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private attachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    new-instance v0, Lpz;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-direct {v0, p0, v1}, Lpz;-><init>(Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    sget-object p0, Lt21;->a:Ljava/util/WeakHashMap;

    .line 20
    .line 21
    invoke-static {p1, v0}, Lm21;->c(Landroid/view/View;Lei0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :catch_0
    move-exception p0

    .line 26
    const-string p1, "GeckoView"

    .line 27
    .line 28
    const-string v0, "Failed to attach WindowInsetsListener: "

    .line 29
    .line 30
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->uncover()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method private coverUntilFirstPaintInternal(I)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 5
    .line 6
    if-eqz p0, :cond_1

    .line 7
    .line 8
    iget-object p0, p0, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 9
    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const-string p0, "SurfaceViewWrapper"

    .line 17
    .line 18
    const-string p1, "TextureView doesn\'t support background color."

    .line 19
    .line 20
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    :cond_1
    return-void
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/GeckoView;)Lhw0;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 2
    .line 3
    return-object p0
.end method

.method private defaultColor()I
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0

    .line 10
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    const/4 v1, -0x1

    .line 13
    if-eqz v0, :cond_2

    .line 14
    .line 15
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 23
    .line 24
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->usesDarkTheme()Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    if-eqz p0, :cond_2

    .line 33
    .line 34
    const p0, -0xd5d5d2

    .line 35
    .line 36
    .line 37
    return p0

    .line 38
    :cond_2
    :goto_0
    return v1
.end method

.method private detachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    sget-object p1, Lt21;->a:Ljava/util/WeakHashMap;

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    invoke-static {p0, p1}, Lm21;->c(Landroid/view/View;Lei0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :catch_0
    move-exception p0

    .line 21
    const-string p1, "GeckoView"

    .line 22
    .line 23
    const-string v0, "Failed to detach WindowInsetsListener: "

    .line 24
    .line 25
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/GeckoView;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 3
    .line 4
    return-void
.end method

.method private static getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 1
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    instance-of v0, p0, Landroid/app/Activity;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    check-cast p0, Landroid/app/Activity;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    goto :goto_0

    .line 19
    :cond_1
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method

.method private init()V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 9
    .line 10
    .line 11
    const/high16 v0, 0x60000

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 14
    .line 15
    .line 16
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    .line 17
    .line 18
    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 19
    .line 20
    .line 21
    const v1, 0x101009c

    .line 22
    .line 23
    .line 24
    const v2, -0x101009c

    .line 25
    .line 26
    .line 27
    filled-new-array {v1, v2}, [I

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    .line 32
    .line 33
    const/4 v3, -0x1

    .line 34
    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 41
    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotCacheDrawing(Z)V

    .line 45
    .line 46
    .line 47
    new-instance v1, Lhw0;

    .line 48
    .line 49
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    new-instance v4, Lgw0;

    .line 57
    .line 58
    invoke-direct {v4, v1}, Lgw0;-><init>(Lhw0;)V

    .line 59
    .line 60
    .line 61
    iput-object v4, v1, Lhw0;->a:Lgw0;

    .line 62
    .line 63
    new-instance v4, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 64
    .line 65
    invoke-direct {v4, v2}, Lorg/mozilla/gecko/MagnifiableSurfaceView;-><init>(Landroid/content/Context;)V

    .line 66
    .line 67
    .line 68
    iput-object v4, v1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 69
    .line 70
    invoke-virtual {v4, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 71
    .line 72
    .line 73
    iget-object v2, v1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 74
    .line 75
    invoke-virtual {v2}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    const/4 v4, -0x2

    .line 80
    invoke-interface {v2, v4}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 81
    .line 82
    .line 83
    iget-object v2, v1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 84
    .line 85
    iput-object v2, v1, Lhw0;->b:Landroid/view/View;

    .line 86
    .line 87
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 88
    .line 89
    if-eqz v2, :cond_0

    .line 90
    .line 91
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 92
    .line 93
    .line 94
    goto :goto_0

    .line 95
    :cond_0
    const-string v1, "SurfaceViewWrapper"

    .line 96
    .line 97
    const-string v2, "TextureView doesn\'t support background color."

    .line 98
    .line 99
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 103
    .line 104
    iget-object v1, v1, Lhw0;->b:Landroid/view/View;

    .line 105
    .line 106
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    .line 107
    .line 108
    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    .line 113
    .line 114
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 115
    .line 116
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 117
    .line 118
    iget-object v3, v1, Lhw0;->a:Lgw0;

    .line 119
    .line 120
    iput-object v2, v3, Lgw0;->c:Lfw0;

    .line 121
    .line 122
    iget-object v1, v1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 123
    .line 124
    invoke-virtual {v1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    invoke-interface {v1, v3}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    if-eqz v1, :cond_1

    .line 140
    .line 141
    new-instance v2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 142
    .line 143
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;)V

    .line 144
    .line 145
    .line 146
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 147
    .line 148
    :cond_1
    new-instance v1, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;

    .line 149
    .line 150
    invoke-direct {v1, p0, v0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;I)V

    .line 151
    .line 152
    .line 153
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 154
    .line 155
    new-instance v1, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    .line 156
    .line 157
    invoke-direct {v1, p0, v0}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;I)V

    .line 158
    .line 159
    .line 160
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 161
    .line 162
    return-void
.end method

.method private lambda$attachWindowInsetsListener$0(Landroid/view/View;Ly51;)Ly51;
    .locals 1

    .line 1
    invoke-virtual {p2}, Ly51;->g()Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-static {v0, p2}, Ly51;->h(Landroid/view/View;Landroid/view/WindowInsets;)Ly51;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    check-cast v0, Lei0;

    .line 35
    .line 36
    invoke-interface {v0, p1, p2}, Lei0;->onApplyWindowInsets(Landroid/view/View;Ly51;)Ly51;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    return-object p2
.end method

.method private uncover()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method


# virtual methods
.method public addWindowInsetsListener(Ljava/lang/String;Lei0;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/view/autofill/AutofillValue;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/Autofill$Session;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    new-instance v0, Landroid/util/SparseArray;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-ge v1, v2, :cond_2

    .line 27
    .line 28
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Landroid/view/autofill/AutofillValue;

    .line 33
    .line 34
    invoke-virtual {v2}, Landroid/view/autofill/AutofillValue;->isText()Z

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    if-eqz v3, :cond_1

    .line 39
    .line 40
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-virtual {v2}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->autofill(Landroid/util/SparseArray;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView$Display;->capturePixels()Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public coverUntilFirstPaint(I)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/graphics/Canvas;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public gatherTransparentRegion(Landroid/graphics/Region;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 6
    .line 7
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->onGlobalLayout()V

    .line 8
    .line 9
    .line 10
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public getActivityContextDelegate()Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getAutofillEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 0

    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-void
.end method

.method public getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    return-object p0
.end method

.method public isVisibleToUserForAutofill(I)Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 10
    .line 11
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 19
    .line 20
    .line 21
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    .line 22
    .line 23
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 24
    .line 25
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoView;->addWindowInsetsListener(Ljava/lang/String;Lei0;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->attachWindowInsetsListener(Landroid/app/Activity;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->j(I)V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :cond_1
    const-string p0, "Trying to display a view with invalid session."

    .line 52
    .line 53
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 2
    .line 3
    .line 4
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->removeWindowInsetsListener(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->detachWindowInsetsListener(Landroid/app/Activity;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 29
    .line 30
    if-nez v0, :cond_1

    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 34
    .line 35
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onDragEvent(Landroid/view/DragEvent;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method

.method public onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 2
    .line 3
    .line 4
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    if-eqz p2, :cond_1

    .line 12
    .line 13
    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 14
    .line 15
    .line 16
    :cond_1
    if-nez p1, :cond_2

    .line 17
    .line 18
    :goto_0
    return-void

    .line 19
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$3;

    .line 20
    .line 21
    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$3;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->d(Landroid/view/MotionEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility;->onMotionEvent(Landroid/view/MotionEvent;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    :goto_0
    return v1

    .line 25
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 26
    .line 27
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onMotionEvent(Landroid/view/MotionEvent;)V

    .line 32
    .line 33
    .line 34
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->c(Landroid/view/KeyEvent;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    return v1

    .line 16
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    if-eqz p0, :cond_2

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_2

    .line 29
    .line 30
    return v1

    .line 31
    :cond_2
    const/4 p0, 0x0

    .line 32
    return p0
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    return v1

    .line 24
    :cond_1
    const/4 p0, 0x0

    .line 25
    return p0
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    return v1

    .line 24
    :cond_1
    const/4 p0, 0x0

    .line 25
    return p0
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    return v1

    .line 24
    :cond_1
    const/4 p0, 0x0

    .line 25
    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->c(Landroid/view/KeyEvent;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    return v1

    .line 16
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    if-eqz p0, :cond_2

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_2

    .line 29
    .line 30
    return v1

    .line 31
    :cond_2
    const/4 p0, 0x0

    .line 32
    return p0
.end method

.method public onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 11
    .line 12
    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 16
    .line 17
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    if-nez p0, :cond_1

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x1

    .line 24
    return p0
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    if-nez p0, :cond_1

    .line 13
    .line 14
    new-instance p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    invoke-direct {p0, p1, p1, p1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 18
    .line 19
    .line 20
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/view/View;->hasWindowFocus()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-void
.end method

.method public releaseSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 4

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-object v1

    .line 10
    :cond_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 11
    .line 12
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 17
    .line 18
    .line 19
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 20
    .line 21
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 26
    .line 27
    .line 28
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 29
    .line 30
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 35
    .line 36
    .line 37
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 38
    .line 39
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 44
    .line 45
    .line 46
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 47
    .line 48
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    if-ne v2, p0, :cond_1

    .line 57
    .line 58
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 59
    .line 60
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 65
    .line 66
    .line 67
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 68
    .line 69
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    if-ne v2, p0, :cond_2

    .line 78
    .line 79
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 80
    .line 81
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 86
    .line 87
    .line 88
    :cond_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 89
    .line 90
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 95
    .line 96
    if-ne v2, v3, :cond_3

    .line 97
    .line 98
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 99
    .line 100
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 101
    .line 102
    .line 103
    :cond_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 104
    .line 105
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 110
    .line 111
    if-ne v2, v3, :cond_4

    .line 112
    .line 113
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 114
    .line 115
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 116
    .line 117
    .line 118
    :cond_4
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 119
    .line 120
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 125
    .line 126
    if-ne v2, v3, :cond_5

    .line 127
    .line 128
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 129
    .line 130
    .line 131
    :cond_5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 132
    .line 133
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    invoke-interface {v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 142
    .line 143
    iget-object v3, v3, Lhw0;->b:Landroid/view/View;

    .line 144
    .line 145
    if-ne v2, v3, :cond_6

    .line 146
    .line 147
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    invoke-interface {v2, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 152
    .line 153
    .line 154
    :cond_6
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 155
    .line 156
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Ly00;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    invoke-static {}, Lux0;->c()V

    .line 164
    .line 165
    .line 166
    iget-object v2, v2, Ly00;->a:Landroid/view/View;

    .line 167
    .line 168
    if-ne v2, p0, :cond_7

    .line 169
    .line 170
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 171
    .line 172
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Ly00;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 177
    .line 178
    .line 179
    invoke-static {}, Lux0;->c()V

    .line 180
    .line 181
    .line 182
    iput-object v1, v2, Ly00;->a:Landroid/view/View;

    .line 183
    .line 184
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    const/4 v3, 0x0

    .line 189
    if-eqz v2, :cond_8

    .line 190
    .line 191
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 192
    .line 193
    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 194
    .line 195
    .line 196
    :cond_8
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 197
    .line 198
    iput-boolean v3, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 199
    .line 200
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->releaseOwner()V

    .line 201
    .line 202
    .line 203
    return-object v0
.end method

.method public removeWindowInsetsListener(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public requestNewSurface()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$4;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$4;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setActive(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public setActivityContextDelegate(Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 2
    .line 3
    return-void
.end method

.method public setAutofillEnabled(Z)V
    .locals 2

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 2
    .line 3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 14
    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    if-eqz p1, :cond_1

    .line 25
    .line 26
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 27
    .line 28
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 31
    .line 32
    .line 33
    :cond_1
    return-void
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setDynamicToolbarMaxHeight(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 5

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-ne p1, v0, :cond_0

    .line 7
    .line 8
    goto/16 :goto_1

    .line 9
    .line 10
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 22
    .line 23
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->defaultColor()I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 32
    .line 33
    .line 34
    sget-object v0, Lt21;->a:Ljava/util/WeakHashMap;

    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 43
    .line 44
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setTheme(Landroid/content/Context;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    new-instance v2, Lorg/mozilla/geckoview/GeckoView$2;

    .line 74
    .line 75
    invoke-direct {v2, p0}, Lorg/mozilla/geckoview/GeckoView$2;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    new-instance v2, Landroid/util/TypedValue;

    .line 90
    .line 91
    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    const v3, 0x101004d

    .line 99
    .line 100
    .line 101
    const/4 v4, 0x1

    .line 102
    invoke-virtual {v0, v3, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    if-eqz v0, :cond_2

    .line 107
    .line 108
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-virtual {v2, v1}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    .line 113
    .line 114
    .line 115
    move-result v1

    .line 116
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    .line 117
    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 125
    .line 126
    int-to-float v1, v1

    .line 127
    const v2, 0x3d99999a    # 0.075f

    .line 128
    .line 129
    .line 130
    mul-float/2addr v1, v2

    .line 131
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    .line 132
    .line 133
    .line 134
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    new-instance v1, Lx2;

    .line 139
    .line 140
    const/16 v2, 0x16

    .line 141
    .line 142
    invoke-direct {v1, p0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    if-nez v0, :cond_3

    .line 157
    .line 158
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 163
    .line 164
    .line 165
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    if-nez v0, :cond_4

    .line 174
    .line 175
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 180
    .line 181
    .line 182
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    if-nez v0, :cond_5

    .line 187
    .line 188
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 189
    .line 190
    if-eqz v0, :cond_5

    .line 191
    .line 192
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 193
    .line 194
    .line 195
    :cond_5
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 196
    .line 197
    if-eqz v0, :cond_6

    .line 198
    .line 199
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 200
    .line 201
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 202
    .line 203
    .line 204
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    if-nez v0, :cond_7

    .line 213
    .line 214
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 219
    .line 220
    iget-object v1, v1, Lhw0;->b:Landroid/view/View;

    .line 221
    .line 222
    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 223
    .line 224
    .line 225
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Ly00;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 230
    .line 231
    .line 232
    invoke-static {}, Lux0;->c()V

    .line 233
    .line 234
    .line 235
    iget-object v0, v0, Ly00;->a:Landroid/view/View;

    .line 236
    .line 237
    if-nez v0, :cond_8

    .line 238
    .line 239
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Ly00;

    .line 240
    .line 241
    .line 242
    move-result-object v0

    .line 243
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 244
    .line 245
    .line 246
    invoke-static {}, Lux0;->c()V

    .line 247
    .line 248
    .line 249
    iput-object p0, v0, Ly00;->a:Landroid/view/View;

    .line 250
    .line 251
    :cond_8
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    if-nez v0, :cond_9

    .line 256
    .line 257
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 258
    .line 259
    if-eqz v0, :cond_9

    .line 260
    .line 261
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 262
    .line 263
    .line 264
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    .line 265
    .line 266
    .line 267
    move-result p0

    .line 268
    if-eqz p0, :cond_a

    .line 269
    .line 270
    invoke-virtual {p1, v4}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 271
    .line 272
    .line 273
    :cond_a
    :goto_1
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setViewBackend(I)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 2
    .line 3
    iget-object v0, v0, Lhw0;->b:Landroid/view/View;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x0

    .line 11
    if-ne p1, v0, :cond_1

    .line 12
    .line 13
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iget-object v3, p1, Lhw0;->a:Lgw0;

    .line 20
    .line 21
    iget-object v4, p1, Lhw0;->d:Landroid/view/TextureView;

    .line 22
    .line 23
    if-eqz v4, :cond_0

    .line 24
    .line 25
    invoke-virtual {v4}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    invoke-virtual {v3, v4}, Lgw0;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    .line 30
    .line 31
    .line 32
    iput-object v2, p1, Lhw0;->d:Landroid/view/TextureView;

    .line 33
    .line 34
    :cond_0
    iput v1, v3, Lgw0;->k:I

    .line 35
    .line 36
    iput v1, v3, Lgw0;->l:I

    .line 37
    .line 38
    iput-object v2, v3, Lgw0;->j:Landroid/view/Surface;

    .line 39
    .line 40
    new-instance v2, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 41
    .line 42
    invoke-direct {v2, v0}, Lorg/mozilla/gecko/MagnifiableSurfaceView;-><init>(Landroid/content/Context;)V

    .line 43
    .line 44
    .line 45
    iput-object v2, p1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 46
    .line 47
    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 48
    .line 49
    .line 50
    iget-object v0, p1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 51
    .line 52
    invoke-virtual {v0}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    const/4 v1, -0x2

    .line 57
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 58
    .line 59
    .line 60
    iget-object v0, p1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 61
    .line 62
    iput-object v0, p1, Lhw0;->b:Landroid/view/View;

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_1
    const/4 v0, 0x2

    .line 66
    if-ne p1, v0, :cond_3

    .line 67
    .line 68
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 69
    .line 70
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    iget-object v3, p1, Lhw0;->a:Lgw0;

    .line 75
    .line 76
    iget-object v4, p1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 77
    .line 78
    if-eqz v4, :cond_2

    .line 79
    .line 80
    invoke-virtual {v4}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-virtual {v3, v4}, Lgw0;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 85
    .line 86
    .line 87
    iput-object v2, p1, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 88
    .line 89
    :cond_2
    iput v1, v3, Lgw0;->k:I

    .line 90
    .line 91
    iput v1, v3, Lgw0;->l:I

    .line 92
    .line 93
    iput-object v2, v3, Lgw0;->j:Landroid/view/Surface;

    .line 94
    .line 95
    new-instance v1, Landroid/view/TextureView;

    .line 96
    .line 97
    invoke-direct {v1, v0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 98
    .line 99
    .line 100
    iput-object v1, p1, Lhw0;->d:Landroid/view/TextureView;

    .line 101
    .line 102
    invoke-virtual {v1, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 103
    .line 104
    .line 105
    iget-object v0, p1, Lhw0;->d:Landroid/view/TextureView;

    .line 106
    .line 107
    iput-object v0, p1, Lhw0;->b:Landroid/view/View;

    .line 108
    .line 109
    :cond_3
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 110
    .line 111
    iget-object p1, p1, Lhw0;->b:Landroid/view/View;

    .line 112
    .line 113
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 114
    .line 115
    .line 116
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 117
    .line 118
    if-eqz p1, :cond_4

    .line 119
    .line 120
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lhw0;

    .line 125
    .line 126
    iget-object p0, p0, Lhw0;->b:Landroid/view/View;

    .line 127
    .line 128
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 129
    .line 130
    .line 131
    :cond_4
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView$Display;->shouldPinOnScreen()Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0
.end method
