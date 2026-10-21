.class public Lorg/mozilla/geckoview/SessionAccessibility;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;,
        Lorg/mozilla/geckoview/SessionAccessibility$Settings;,
        Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
    }
.end annotation


# static fields
.field private static final ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE:Ljava/lang/String; = "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

.field private static final BRAILLE_CLICK_BASE_INDEX:I = -0x10642ac0

.field private static final CLASSNAMES:[Ljava/lang/String;

.field static final CLASSNAME_BUTTON:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_CHECKBOX:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_DIALOG:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_EDITTEXT:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_GRIDVIEW:I = 0x5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_IMAGE:I = 0x6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_LISTVIEW:I = 0x7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_MENUITEM:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_PROGRESSBAR:I = 0x9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_RADIOBUTTON:I = 0xa
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_SEEKBAR:I = 0xb
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_SPINNER:I = 0xc
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_TABWIDGET:I = 0xd
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_TOGGLEBUTTON:I = 0xe
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_UNKNOWN:I = -0x1

.field static final CLASSNAME_VIEW:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_WEBVIEW:I = 0xf
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_ACCESSIBILITY_FOCUSED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CHECKABLE:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CHECKED:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CLICKABLE:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CONTENT_INVALID:I = 0x10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CONTEXT_CLICKABLE:I = 0x20
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EDITABLE:I = 0x40
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_ENABLED:I = 0x80
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EXPANDABLE:I = 0x20000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EXPANDED:I = 0x40000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_FOCUSABLE:I = 0x100
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_FOCUSED:I = 0x200
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_LONG_CLICKABLE:I = 0x400
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_MULTI_LINE:I = 0x800
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_PASSWORD:I = 0x1000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SCROLLABLE:I = 0x2000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SELECTABLE:I = 0x10000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SELECTED:I = 0x4000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_VISIBLE_TO_USER:I = 0x8000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_ARTICLE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_BUTTON:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_CHECKBOX:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_COMBOBOX:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_CONTROL:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_DEFAULT:I = -0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_FOCUSABLE:I = 0x5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_FRAME:I = 0x6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_GRAPHIC:I = 0x7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H1:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H2:I = 0x9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H3:I = 0xa
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H4:I = 0xb
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H5:I = 0xc
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H6:I = 0xd
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_HEADING:I = 0xe
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LANDMARK:I = 0xf
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LINK:I = 0x10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LIST:I = 0x11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LIST_ITEM:I = 0x12
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_MAIN:I = 0x13
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_MEDIA:I = 0x14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_RADIO:I = 0x15
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_SECTION:I = 0x16
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_TABLE:I = 0x17
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_TEXT_FIELD:I = 0x18
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_UNVISITED_LINK:I = 0x19
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_VISITED_LINK:I = 0x1a
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoAccessibility"

.field private static sHtmlGranularities:[Ljava/lang/String;


# instance fields
.field private mAccessibilityFocusedNode:I

.field private mAttached:Z

.field private mEndOffset:I

.field private mFocusedNode:I

.field final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mStartOffset:I

.field private mView:Landroid/view/View;

.field private mViewFocusRequested:Z

.field final nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 1
    const-string v15, "android.widget.ToggleButton"

    .line 2
    .line 3
    const-string v16, "android.webkit.WebView"

    .line 4
    .line 5
    const-string v1, "android.view.View"

    .line 6
    .line 7
    const-string v2, "android.widget.Button"

    .line 8
    .line 9
    const-string v3, "android.widget.CheckBox"

    .line 10
    .line 11
    const-string v4, "android.app.Dialog"

    .line 12
    .line 13
    const-string v5, "android.widget.EditText"

    .line 14
    .line 15
    const-string v6, "android.widget.GridView"

    .line 16
    .line 17
    const-string v7, "android.widget.Image"

    .line 18
    .line 19
    const-string v8, "android.widget.ListView"

    .line 20
    .line 21
    const-string v9, "android.view.MenuItem"

    .line 22
    .line 23
    const-string v10, "android.widget.ProgressBar"

    .line 24
    .line 25
    const-string v11, "android.widget.RadioButton"

    .line 26
    .line 27
    const-string v12, "android.widget.SeekBar"

    .line 28
    .line 29
    const-string v13, "android.widget.Spinner"

    .line 30
    .line 31
    const-string v14, "android.widget.TabWidget"

    .line 32
    .line 33
    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    sput-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->CLASSNAMES:[Ljava/lang/String;

    .line 38
    .line 39
    const-string v26, "UNVISITED_LINK"

    .line 40
    .line 41
    const-string v27, "VISITED_LINK"

    .line 42
    .line 43
    const-string v1, "ARTICLE"

    .line 44
    .line 45
    const-string v2, "BUTTON"

    .line 46
    .line 47
    const-string v3, "CHECKBOX"

    .line 48
    .line 49
    const-string v4, "COMBOBOX"

    .line 50
    .line 51
    const-string v5, "CONTROL"

    .line 52
    .line 53
    const-string v6, "FOCUSABLE"

    .line 54
    .line 55
    const-string v7, "FRAME"

    .line 56
    .line 57
    const-string v8, "GRAPHIC"

    .line 58
    .line 59
    const-string v9, "H1"

    .line 60
    .line 61
    const-string v10, "H2"

    .line 62
    .line 63
    const-string v11, "H3"

    .line 64
    .line 65
    const-string v12, "H4"

    .line 66
    .line 67
    const-string v13, "H5"

    .line 68
    .line 69
    const-string v14, "H6"

    .line 70
    .line 71
    const-string v15, "HEADING"

    .line 72
    .line 73
    const-string v16, "LANDMARK"

    .line 74
    .line 75
    const-string v17, "LINK"

    .line 76
    .line 77
    const-string v18, "LIST"

    .line 78
    .line 79
    const-string v19, "LIST_ITEM"

    .line 80
    .line 81
    const-string v20, "MAIN"

    .line 82
    .line 83
    const-string v21, "MEDIA"

    .line 84
    .line 85
    const-string v22, "RADIO"

    .line 86
    .line 87
    const-string v23, "SECTION"

    .line 88
    .line 89
    const-string v24, "TABLE"

    .line 90
    .line 91
    const-string v25, "TEXT_FIELD"

    .line 92
    .line 93
    filled-new-array/range {v1 .. v27}, [Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    sput-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    .line 98
    .line 99
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;-><init>(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 13
    .line 14
    iput v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 15
    .line 16
    iput v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    .line 17
    .line 18
    const/4 v1, -0x1

    .line 19
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 20
    .line 21
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 22
    .line 23
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 24
    .line 25
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 26
    .line 27
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->updateAccessibilitySettings()V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/SessionAccessibility;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic g(Lorg/mozilla/geckoview/SessionAccessibility;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 2
    .line 3
    return-void
.end method

.method private static getClassName(I)Ljava/lang/String;
    .locals 2

    .line 1
    if-ltz p0, :cond_0

    .line 2
    .line 3
    sget-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->CLASSNAMES:[Ljava/lang/String;

    .line 4
    .line 5
    array-length v1, v0

    .line 6
    if-ge p0, v1, :cond_0

    .line 7
    .line 8
    aget-object p0, v0, p0

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "Index "

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string p0, " our of CLASSNAME bounds."

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    const-string v0, "GeckoAccessibility"

    .line 31
    .line 32
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    const-string p0, "android.view.View"

    .line 36
    .line 37
    return-object p0
.end method

.method public static bridge synthetic h(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;Z)Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/geckoview/SessionAccessibility;->pivot(ILjava/lang/String;ZZ)Z

    .line 3
    .line 4
    .line 5
    move-result p0

    .line 6
    return p0
.end method

.method public static bridge synthetic i(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->requestViewFocus()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private isInTest()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-nez p0, :cond_0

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

.method public static bridge synthetic j()[Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public static bridge synthetic k(I)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->getClassName(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private pivot(ILjava/lang/String;ZZ)Z
    .locals 2

    .line 1
    const/4 v0, -0x1

    .line 2
    if-nez p3, :cond_0

    .line 3
    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    return p0

    .line 8
    :cond_0
    sget-object v1, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-interface {v1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 19
    .line 20
    invoke-virtual {v1, p1, p2, p3, p4}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->pivotNative(IIZZ)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-nez p1, :cond_1

    .line 25
    .line 26
    if-nez p3, :cond_1

    .line 27
    .line 28
    const/16 p1, 0xf

    .line 29
    .line 30
    const/4 p2, 0x0

    .line 31
    const p3, 0x8000

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, p3, v0, p1, p2}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 35
    .line 36
    .line 37
    const/4 p0, 0x1

    .line 38
    return p0

    .line 39
    :cond_1
    return p1
.end method

.method private requestViewFocus()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->isInTest()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 17
    .line 18
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public static setForceEnabled(Z)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->setForceEnabled(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 5
    .line 6
    return-object p0
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->isTouchExplorationEnabled()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    const/16 v1, 0x1002

    .line 16
    .line 17
    if-eq v0, v1, :cond_1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    const/4 v1, 0x7

    .line 25
    if-eq v0, v1, :cond_2

    .line 26
    .line 27
    const/16 v1, 0x9

    .line 28
    .line 29
    if-eq v0, v1, :cond_2

    .line 30
    .line 31
    const/16 v1, 0xa

    .line 32
    .line 33
    if-eq v0, v1, :cond_2

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 37
    .line 38
    if-nez v0, :cond_3

    .line 39
    .line 40
    :goto_0
    const/4 p0, 0x0

    .line 41
    return p0

    .line 42
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->requestViewFocus()V

    .line 43
    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 46
    .line 47
    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 48
    .line 49
    if-eqz p0, :cond_4

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_4
    const/4 p0, -0x1

    .line 53
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    invoke-virtual {v0, p0, v1, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->exploreByTouch(IFF)V

    .line 62
    .line 63
    .line 64
    const/4 p0, 0x1

    .line 65
    return p0
.end method

.method public sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 5
    .line 6
    if-eqz v0, :cond_b

    .line 7
    .line 8
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    goto/16 :goto_2

    .line 13
    .line 14
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    const/16 v0, 0xf

    .line 20
    .line 21
    if-ne p3, v0, :cond_1

    .line 22
    .line 23
    iput-boolean v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 24
    .line 25
    return-void

    .line 26
    :cond_1
    invoke-static {p1}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    .line 39
    .line 40
    .line 41
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 42
    .line 43
    invoke-virtual {v0, v2, p2}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    .line 44
    .line 45
    .line 46
    const/4 v2, 0x1

    .line 47
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityRecord;->setEnabled(Z)V

    .line 48
    .line 49
    .line 50
    const/4 v3, -0x1

    .line 51
    if-ne p3, v3, :cond_2

    .line 52
    .line 53
    iget-object p3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 54
    .line 55
    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeClassName(I)I

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/SessionAccessibility;->getClassName(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p3

    .line 63
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    .line 64
    .line 65
    .line 66
    if-eqz p4, :cond_5

    .line 67
    .line 68
    const-string p3, "text"

    .line 69
    .line 70
    invoke-virtual {p4, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-eqz v4, :cond_3

    .line 75
    .line 76
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    const/4 v5, 0x0

    .line 81
    invoke-virtual {p4, p3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p3

    .line 85
    invoke-interface {v4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    :cond_3
    const-string p3, "description"

    .line 89
    .line 90
    const-string v4, ""

    .line 91
    .line 92
    invoke-virtual {p4, p3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p3

    .line 96
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 97
    .line 98
    .line 99
    const-string p3, "addedCount"

    .line 100
    .line 101
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 102
    .line 103
    .line 104
    move-result p3

    .line 105
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setAddedCount(I)V

    .line 106
    .line 107
    .line 108
    const-string p3, "removedCount"

    .line 109
    .line 110
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 111
    .line 112
    .line 113
    move-result p3

    .line 114
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setRemovedCount(I)V

    .line 115
    .line 116
    .line 117
    const-string p3, "fromIndex"

    .line 118
    .line 119
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 124
    .line 125
    .line 126
    const-string p3, "itemCount"

    .line 127
    .line 128
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 129
    .line 130
    .line 131
    move-result p3

    .line 132
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    .line 133
    .line 134
    .line 135
    const-string p3, "currentItemIndex"

    .line 136
    .line 137
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 138
    .line 139
    .line 140
    move-result p3

    .line 141
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setCurrentItemIndex(I)V

    .line 142
    .line 143
    .line 144
    const-string p3, "beforeText"

    .line 145
    .line 146
    invoke-virtual {p4, p3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object p3

    .line 150
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setBeforeText(Ljava/lang/CharSequence;)V

    .line 151
    .line 152
    .line 153
    const-string p3, "toIndex"

    .line 154
    .line 155
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 156
    .line 157
    .line 158
    move-result p3

    .line 159
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    .line 160
    .line 161
    .line 162
    const-string p3, "scrollX"

    .line 163
    .line 164
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 165
    .line 166
    .line 167
    move-result p3

    .line 168
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setScrollX(I)V

    .line 169
    .line 170
    .line 171
    const-string p3, "scrollY"

    .line 172
    .line 173
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 174
    .line 175
    .line 176
    move-result p3

    .line 177
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setScrollY(I)V

    .line 178
    .line 179
    .line 180
    const-string p3, "maxScrollX"

    .line 181
    .line 182
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 183
    .line 184
    .line 185
    move-result p3

    .line 186
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollX(I)V

    .line 187
    .line 188
    .line 189
    const-string p3, "maxScrollY"

    .line 190
    .line 191
    invoke-virtual {p4, v3, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 192
    .line 193
    .line 194
    move-result p3

    .line 195
    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollY(I)V

    .line 196
    .line 197
    .line 198
    const-string p3, "flags"

    .line 199
    .line 200
    invoke-virtual {p4, v1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 201
    .line 202
    .line 203
    move-result p3

    .line 204
    and-int/lit8 p3, p3, 0x4

    .line 205
    .line 206
    if-eqz p3, :cond_4

    .line 207
    .line 208
    goto :goto_0

    .line 209
    :cond_4
    move v2, v1

    .line 210
    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityRecord;->setChecked(Z)V

    .line 211
    .line 212
    .line 213
    :cond_5
    const/16 p3, 0x8

    .line 214
    .line 215
    if-eq p1, p3, :cond_9

    .line 216
    .line 217
    const p3, 0x8000

    .line 218
    .line 219
    .line 220
    if-eq p1, p3, :cond_8

    .line 221
    .line 222
    const/high16 p3, 0x10000

    .line 223
    .line 224
    if-eq p1, p3, :cond_7

    .line 225
    .line 226
    const/high16 p2, 0x20000

    .line 227
    .line 228
    if-eq p1, p2, :cond_6

    .line 229
    .line 230
    goto :goto_1

    .line 231
    :cond_6
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityRecord;->getFromIndex()I

    .line 232
    .line 233
    .line 234
    move-result p1

    .line 235
    iput p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 236
    .line 237
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityRecord;->getToIndex()I

    .line 238
    .line 239
    .line 240
    move-result p1

    .line 241
    iput p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 242
    .line 243
    goto :goto_1

    .line 244
    :cond_7
    iget p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 245
    .line 246
    if-ne p1, p2, :cond_a

    .line 247
    .line 248
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 249
    .line 250
    goto :goto_1

    .line 251
    :cond_8
    iput v3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 252
    .line 253
    iput v3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 254
    .line 255
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 256
    .line 257
    goto :goto_1

    .line 258
    :cond_9
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    .line 259
    .line 260
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 261
    .line 262
    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    .line 263
    .line 264
    .line 265
    move-result p1

    .line 266
    if-nez p1, :cond_a

    .line 267
    .line 268
    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->isInTest()Z

    .line 269
    .line 270
    .line 271
    move-result p1

    .line 272
    if-nez p1, :cond_a

    .line 273
    .line 274
    goto :goto_2

    .line 275
    :cond_a
    :goto_1
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 276
    .line 277
    move-object p1, p0

    .line 278
    check-cast p1, Landroid/view/ViewParent;

    .line 279
    .line 280
    invoke-interface {p1, p0, v0}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    .line 282
    .line 283
    :catch_0
    :cond_b
    :goto_2
    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {v0, v1}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    .line 13
    .line 14
    if-nez p1, :cond_1

    .line 15
    .line 16
    return-void

    .line 17
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility$1;

    .line 18
    .line 19
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility$1;-><init>(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
