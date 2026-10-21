.class final Lorg/mozilla/geckoview/GeckoInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
.implements Lorg/mozilla/geckoview/SessionTextInput$EditableListener;


# static fields
.field private static final CUSTOM_HANDLER_TEST_CLASS:Ljava/lang/String; = "org.mozilla.gecko.tests.components.GeckoViewComponent$TextInput"

.field private static final CUSTOM_HANDLER_TEST_METHOD:Ljava/lang/String; = "testInputConnection"

.field private static final DEBUG:Z = false

.field private static final INLINE_IME_MIN_DISPLAY_SIZE:I = 0x1e0

.field protected static final LOGTAG:Ljava/lang/String; = "GeckoInputConnection"

.field private static sBackgroundHandler:Landroid/os/Handler;


# instance fields
.field protected mBatchEditCount:I

.field private mCurrentInputMethod:Ljava/lang/String;

.field private mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

.field private final mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

.field private mIMEActionHint:Ljava/lang/String;

.field private mIMEState:I

.field private mIsPrivateBrowsing:Z

.field private final mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

.field private mLastSelectionEnd:I

.field private mLastSelectionStart:I

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

.field private final mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p2, v0}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 3
    .line 4
    .line 5
    const-string v0, ""

    .line 6
    .line 7
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 12
    .line 13
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mView:Landroid/view/View;

    .line 14
    .line 15
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I

    .line 19
    .line 20
    new-instance p3, Landroid/view/inputmethod/BaseInputConnection;

    .line 21
    .line 22
    invoke-direct {p3, p2, p1}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 23
    .line 24
    .line 25
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

    .line 26
    .line 27
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic b(Landroid/os/Handler;)V
    .locals 0

    .line 1
    sput-object p0, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;

    .line 2
    .line 3
    return-void
.end method

.method private declared-synchronized canReturnCustomHandler()Z
    .locals 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    monitor-exit p0

    .line 8
    return v1

    .line 9
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    array-length v2, v0

    .line 18
    move v3, v1

    .line 19
    :goto_0
    if-ge v3, v2, :cond_3

    .line 20
    .line 21
    aget-object v4, v0, v3

    .line 22
    .line 23
    const-string v5, "startInputInner"

    .line 24
    .line 25
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v6

    .line 29
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    if-eqz v5, :cond_1

    .line 34
    .line 35
    const-string v5, "android.view.inputmethod.InputMethodManager"

    .line 36
    .line 37
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v6

    .line 41
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    if-eqz v5, :cond_1

    .line 46
    .line 47
    monitor-exit p0

    .line 48
    return v1

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    :try_start_2
    const-string v5, "testInputConnection"

    .line 52
    .line 53
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    if-eqz v5, :cond_2

    .line 62
    .line 63
    const-string v5, "org.mozilla.gecko.tests.components.GeckoViewComponent$TextInput"

    .line 64
    .line 65
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 73
    if-eqz v4, :cond_2

    .line 74
    .line 75
    monitor-exit p0

    .line 76
    const/4 p0, 0x1

    .line 77
    return p0

    .line 78
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_3
    monitor-exit p0

    .line 82
    return v1

    .line 83
    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 84
    throw v0
.end method

.method public static create(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoInputConnection;-><init>(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method private static declared-synchronized getBackgroundHandler()Landroid/os/Handler;
    .locals 4

    .line 1
    const-class v0, Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-object v1

    .line 10
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/Thread;

    .line 11
    .line 12
    new-instance v2, Lorg/mozilla/geckoview/GeckoInputConnection$9;

    .line 13
    .line 14
    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoInputConnection$9;-><init>()V

    .line 15
    .line 16
    .line 17
    const-string v3, "GeckoInputConnection"

    .line 18
    .line 19
    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 27
    .line 28
    .line 29
    :catch_0
    :goto_0
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    :try_start_2
    const-class v1, Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :catchall_0
    move-exception v1

    .line 40
    goto :goto_1

    .line 41
    :cond_1
    monitor-exit v0

    .line 42
    return-object v1

    .line 43
    :goto_1
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 44
    throw v1
.end method

.method public static isMediaKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/16 v0, 0x4f

    .line 6
    .line 7
    if-eq p0, v0, :cond_0

    .line 8
    .line 9
    packed-switch p0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    packed-switch p0, :pswitch_data_1

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return p0

    .line 17
    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :pswitch_data_0
    .packed-switch 0x55
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    :pswitch_data_1
    .packed-switch 0x7e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private isPhysicalKeyboardPresent()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    iget p0, p0, Landroid/content/res/Configuration;->keyboard:I

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    if-eq p0, v1, :cond_1

    .line 25
    .line 26
    return v1

    .line 27
    :cond_1
    return v0
.end method

.method private notifySelectionChange(II)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    .line 13
    .line 14
    .line 15
    move-result v6

    .line 16
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Lorg/mozilla/geckoview/GeckoInputConnection$4;

    .line 21
    .line 22
    move-object v2, p0

    .line 23
    move v3, p1

    .line 24
    move v4, p2

    .line 25
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoInputConnection$4;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;IIII)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private replaceComposingSpanWithSelection()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    invoke-static {p0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {p0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, -0x1

    .line 18
    if-eq v0, v2, :cond_1

    .line 19
    .line 20
    if-eq v1, v2, :cond_1

    .line 21
    .line 22
    invoke-static {p0}, Landroid/view/inputmethod/BaseInputConnection;->removeComposingSpans(Landroid/text/Spannable;)V

    .line 23
    .line 24
    .line 25
    invoke-static {p0, v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 26
    .line 27
    .line 28
    :cond_1
    const/4 p0, 0x1

    .line 29
    return p0
.end method

.method private translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 8

    .line 1
    const/16 v0, 0x42

    .line 2
    .line 3
    if-eq p1, v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    and-int/lit8 p1, p1, 0x10

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 15
    .line 16
    const-string p1, "maybenext"

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    new-instance v0, Landroid/view/KeyEvent;

    .line 25
    .line 26
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDownTime()J

    .line 27
    .line 28
    .line 29
    move-result-wide v1

    .line 30
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    const/16 v6, 0x3d

    .line 39
    .line 40
    const/4 v7, 0x0

    .line 41
    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_1
    :goto_0
    return-object p2
.end method

.method private static wrapForDebug(Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$1;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$1;-><init>(Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;)V

    .line 4
    .line 5
    .line 6
    const-class p0, Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const-class v1, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 13
    .line 14
    const-class v2, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 15
    .line 16
    const-class v3, Landroid/view/inputmethod/InputConnection;

    .line 17
    .line 18
    filled-new-array {v3, v1, v2}, [Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-static {p0, v1, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 27
    .line 28
    return-object p0
.end method


# virtual methods
.method public declared-synchronized beginBatchEdit()Z
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    add-int/2addr v0, v1

    .line 6
    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 7
    .line 8
    if-ne v0, v1, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 11
    .line 12
    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    :goto_0
    monitor-exit p0

    .line 19
    return v1

    .line 20
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    throw v0
.end method

.method public closeConnection()V
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 9
    .line 10
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V

    .line 11
    .line 12
    .line 13
    :cond_0
    invoke-super {p0}, Landroid/view/inputmethod/BaseInputConnection;->closeConnection()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 7

    .line 1
    const/4 p3, 0x1

    .line 2
    and-int/2addr p2, p3

    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p2, :cond_0

    .line 5
    .line 6
    move p2, p3

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    move p2, v0

    .line 9
    :goto_0
    const-string v1, "GeckoInputConnection"

    .line 10
    .line 11
    if-eqz p2, :cond_1

    .line 12
    .line 13
    :try_start_0
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->requestPermission()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    .line 16
    goto :goto_1

    .line 17
    :catch_0
    move-exception p0

    .line 18
    const-string p1, "InputContentInfo.requestPermission() failed."

    .line 19
    .line 20
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 21
    .line 22
    .line 23
    return v0

    .line 24
    :cond_1
    :goto_1
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->getContentUri()Landroid/net/Uri;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 41
    .line 42
    .line 43
    move-result-object v2
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    :try_start_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    .line 45
    .line 46
    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 47
    .line 48
    .line 49
    const/16 v4, 0x1000

    .line 50
    .line 51
    :try_start_3
    new-array v4, v4, [B

    .line 52
    .line 53
    :goto_2
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    const/4 v6, -0x1

    .line 58
    if-eq v5, v6, :cond_2

    .line 59
    .line 60
    invoke-virtual {v3, v4, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 61
    .line 62
    .line 63
    goto :goto_2

    .line 64
    :catchall_0
    move-exception p0

    .line 65
    goto :goto_3

    .line 66
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 67
    .line 68
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->getDescription()Landroid/content/ClipDescription;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-virtual {v5, v0}, Landroid/content/ClipDescription;->getMimeType(I)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-interface {p0, v4, v5}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->insertImage([BLjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 81
    .line 82
    .line 83
    :try_start_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 84
    .line 85
    .line 86
    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 87
    .line 88
    .line 89
    if-eqz p2, :cond_3

    .line 90
    .line 91
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 92
    .line 93
    .line 94
    :cond_3
    return p3

    .line 95
    :catchall_1
    move-exception p0

    .line 96
    goto :goto_9

    .line 97
    :catch_1
    move-exception p0

    .line 98
    goto :goto_7

    .line 99
    :catch_2
    move-exception p0

    .line 100
    goto :goto_8

    .line 101
    :catchall_2
    move-exception p0

    .line 102
    goto :goto_5

    .line 103
    :goto_3
    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 104
    .line 105
    .line 106
    goto :goto_4

    .line 107
    :catchall_3
    move-exception p3

    .line 108
    :try_start_7
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    :goto_4
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 112
    :goto_5
    if-eqz v2, :cond_4

    .line 113
    .line 114
    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 115
    .line 116
    .line 117
    goto :goto_6

    .line 118
    :catchall_4
    move-exception p3

    .line 119
    :try_start_9
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 120
    .line 121
    .line 122
    :cond_4
    :goto_6
    throw p0
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 123
    :goto_7
    :try_start_a
    const-string p3, "Cannot read/write provider URI."

    .line 124
    .line 125
    invoke-static {v1, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 126
    .line 127
    .line 128
    if-eqz p2, :cond_5

    .line 129
    .line 130
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 131
    .line 132
    .line 133
    :cond_5
    return v0

    .line 134
    :goto_8
    :try_start_b
    const-string p3, "Cannot open provider URI."

    .line 135
    .line 136
    invoke-static {v1, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 137
    .line 138
    .line 139
    if-eqz p2, :cond_6

    .line 140
    .line 141
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 142
    .line 143
    .line 144
    :cond_6
    return v0

    .line 145
    :goto_9
    if-eqz p2, :cond_7

    .line 146
    .line 147
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 148
    .line 149
    .line 150
    :cond_7
    throw p0
.end method

.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "com.htc.android.htcime/.HTCIMEService"

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x1

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-ne v0, v2, :cond_1

    .line 18
    .line 19
    if-lez p2, :cond_1

    .line 20
    .line 21
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->replaceComposingSpanWithSelection()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

    .line 28
    .line 29
    invoke-interface {p0, p1, p2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    if-eqz p0, :cond_0

    .line 34
    .line 35
    return v2

    .line 36
    :cond_0
    return v1

    .line 37
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    if-eqz v0, :cond_5

    .line 42
    .line 43
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-ltz v3, :cond_2

    .line 52
    .line 53
    if-gez v4, :cond_5

    .line 54
    .line 55
    :cond_2
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    if-le v3, v4, :cond_3

    .line 72
    .line 73
    move v5, v4

    .line 74
    move v4, v3

    .line 75
    move v3, v5

    .line 76
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->beginBatchEdit()Z

    .line 77
    .line 78
    .line 79
    invoke-interface {v0, v3, v4, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 80
    .line 81
    .line 82
    if-lez p2, :cond_4

    .line 83
    .line 84
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 85
    .line 86
    .line 87
    move-result p1

    .line 88
    add-int/2addr p1, v3

    .line 89
    add-int/2addr p1, p2

    .line 90
    sub-int/2addr p1, v2

    .line 91
    goto :goto_0

    .line 92
    :cond_4
    add-int p1, v3, p2

    .line 93
    .line 94
    :goto_0
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 99
    .line 100
    .line 101
    move-result p2

    .line 102
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    invoke-static {v0, p1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->endBatchEdit()Z

    .line 110
    .line 111
    .line 112
    return v2

    .line 113
    :cond_5
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 114
    .line 115
    .line 116
    move-result p0

    .line 117
    return p0
.end method

.method public declared-synchronized endBatchEdit()Z
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    if-gtz v0, :cond_0

    .line 6
    .line 7
    const-string v0, "GeckoInputConnection"

    .line 8
    .line 9
    const-string v2, "endBatchEdit() called, but mBatchEditCount <= 0?!"

    .line 10
    .line 11
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return v1

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    sub-int/2addr v0, v1

    .line 19
    :try_start_1
    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    .line 21
    if-eqz v0, :cond_1

    .line 22
    .line 23
    monitor-exit p0

    .line 24
    return v1

    .line 25
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-interface {v0, v2}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 29
    .line 30
    .line 31
    monitor-exit p0

    .line 32
    return v1

    .line 33
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 34
    throw v0
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 2
    .line 3
    invoke-interface {p0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->getEditable()Landroid/text/Editable;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    and-int/lit8 p2, p2, 0x1

    .line 6
    .line 7
    if-eqz p2, :cond_1

    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 10
    .line 11
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-nez p0, :cond_2

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_2
    invoke-static {p0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    invoke-static {p0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    new-instance v1, Landroid/view/inputmethod/ExtractedText;

    .line 27
    .line 28
    invoke-direct {v1}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 29
    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    iput v2, v1, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 33
    .line 34
    const/4 v3, -0x1

    .line 35
    iput v3, v1, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 36
    .line 37
    iput v3, v1, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    .line 38
    .line 39
    iput p2, v1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 40
    .line 41
    iput v0, v1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 42
    .line 43
    iput v2, v1, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    .line 44
    .line 45
    iget p1, p1, Landroid/view/inputmethod/ExtractedTextRequest;->flags:I

    .line 46
    .line 47
    and-int/lit8 p1, p1, 0x1

    .line 48
    .line 49
    if-eqz p1, :cond_3

    .line 50
    .line 51
    new-instance p1, Landroid/text/SpannableString;

    .line 52
    .line 53
    invoke-direct {p1, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 54
    .line 55
    .line 56
    iput-object p1, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 57
    .line 58
    return-object v1

    .line 59
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    iput-object p0, v1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 64
    .line 65
    return-object v1
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->isPhysicalKeyboardPresent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    sget-object v0, Lux0;->b:Landroid/os/Handler;

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoInputConnection;->getBackgroundHandler()Landroid/os/Handler;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 15
    .line 16
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setInputConnectionHandler(Landroid/os/Handler;)Landroid/os/Handler;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public getHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 21
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->canReturnCustomHandler()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 22
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mView:Landroid/view/View;

    .line 2
    .line 3
    return-object p0
.end method

.method public notifyIME(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_0

    .line 3
    .line 4
    goto :goto_0

    .line 5
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 6
    .line 7
    if-eqz p1, :cond_1

    .line 8
    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "resetting with mBatchEditCount = "

    .line 12
    .line 13
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-string v0, "GeckoInputConnection"

    .line 26
    .line 27
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    const/4 p1, 0x0

    .line 31
    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 32
    .line 33
    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I

    .line 3
    .line 4
    if-nez p4, :cond_0

    .line 5
    .line 6
    const-string p4, ""

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :catchall_0
    move-exception p1

    .line 10
    goto :goto_1

    .line 11
    :cond_0
    :goto_0
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 15
    .line 16
    const-string p1, ""

    .line 17
    .line 18
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    monitor-exit p0

    .line 21
    return-void

    .line 22
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    throw p1
.end method

.method public declared-synchronized onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 26
    .line 27
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 28
    .line 29
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    const/16 v2, 0x1e0

    .line 34
    .line 35
    if-le v1, v2, :cond_1

    .line 36
    .line 37
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 38
    .line 39
    const/high16 v2, 0x12000000

    .line 40
    .line 41
    or-int/2addr v1, v2

    .line 42
    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception p1

    .line 46
    goto :goto_3

    .line 47
    :cond_1
    :goto_0
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 48
    .line 49
    const/high16 v2, 0x1000000

    .line 50
    .line 51
    and-int/2addr v1, v2

    .line 52
    if-eqz v1, :cond_2

    .line 53
    .line 54
    const/4 v1, 0x1

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    const/4 v1, 0x0

    .line 57
    :goto_1
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 58
    .line 59
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    const-string v1, "default_input_method"

    .line 64
    .line 65
    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    if-eqz v0, :cond_3

    .line 70
    .line 71
    goto :goto_2

    .line 72
    :cond_3
    const-string v0, ""

    .line 73
    .line 74
    :goto_2
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    .line 75
    .line 76
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    .line 77
    .line 78
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 79
    .line 80
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionEnd:I

    .line 81
    .line 82
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    .line 84
    monitor-exit p0

    .line 85
    return-object p0

    .line 86
    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    throw p1
.end method

.method public onDefaultKeyEvent(Landroid/view/KeyEvent;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$8;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection$8;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/KeyEvent;)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public onDiscardComposition()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, "default_input_method"

    .line 17
    .line 18
    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const-string v1, ""

    .line 26
    .line 27
    :goto_0
    const-string v2, "com.justsystems.atokmobile"

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_3

    .line 34
    .line 35
    const-string v2, "com.atok.mobile."

    .line 36
    .line 37
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_3

    .line 42
    .line 43
    const-string v2, "com.mobiroo.n.justsystems.atok/.AtokInputMethodService"

    .line 44
    .line 45
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_2

    .line 50
    .line 51
    goto :goto_2

    .line 52
    :cond_2
    :goto_1
    return-void

    .line 53
    :cond_3
    :goto_2
    new-instance v1, Lorg/mozilla/geckoview/GeckoInputConnection$5;

    .line 54
    .line 55
    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$5;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 59
    .line 60
    .line 61
    return-void
.end method

.method public onSelectionChange()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    iput v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    .line 12
    .line 13
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionEnd:I

    .line 18
    .line 19
    iget v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    .line 20
    .line 21
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->notifySelectionChange(II)V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public onTextChange()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 6
    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    new-instance v2, Landroid/view/inputmethod/ExtractedText;

    .line 13
    .line 14
    invoke-direct {v2}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 15
    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 19
    .line 20
    const/4 v4, -0x1

    .line 21
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 22
    .line 23
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    .line 24
    .line 25
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 30
    .line 31
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 36
    .line 37
    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    .line 38
    .line 39
    iget v3, v1, Landroid/view/inputmethod/ExtractedTextRequest;->flags:I

    .line 40
    .line 41
    and-int/lit8 v3, v3, 0x1

    .line 42
    .line 43
    if-eqz v3, :cond_1

    .line 44
    .line 45
    new-instance v3, Landroid/text/SpannableString;

    .line 46
    .line 47
    invoke-direct {v3, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 48
    .line 49
    .line 50
    iput-object v3, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    iput-object v0, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 58
    .line 59
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    new-instance v3, Lorg/mozilla/geckoview/GeckoInputConnection$3;

    .line 64
    .line 65
    invoke-direct {v3, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoInputConnection$3;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 69
    .line 70
    .line 71
    :cond_2
    :goto_1
    return-void
.end method

.method public performContextMenuAction(I)Z
    .locals 6

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v0, :cond_4

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    goto :goto_2

    .line 15
    :cond_0
    invoke-static {v1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    const/4 v5, 0x1

    .line 24
    packed-switch p1, :pswitch_data_0

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :pswitch_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-static {p1}, Lorg/mozilla/gecko/Clipboard;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    if-eqz p1, :cond_1

    .line 37
    .line 38
    invoke-virtual {p0, p1, v5}, Lorg/mozilla/geckoview/GeckoInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 39
    .line 40
    .line 41
    :cond_1
    :goto_0
    return v5

    .line 42
    :pswitch_1
    if-ne v3, v4, :cond_2

    .line 43
    .line 44
    const-string p1, ""

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 68
    .line 69
    invoke-static {v0, p1, p0}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    .line 70
    .line 71
    .line 72
    return v5

    .line 73
    :pswitch_2
    if-ne v3, v4, :cond_3

    .line 74
    .line 75
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 80
    .line 81
    invoke-static {p1, v1, p0}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    .line 82
    .line 83
    .line 84
    invoke-interface {v1}, Landroid/text/Editable;->clear()V

    .line 85
    .line 86
    .line 87
    return v5

    .line 88
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    invoke-interface {v1, v0, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 105
    .line 106
    invoke-static {p1, v0, p0}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    .line 107
    .line 108
    .line 109
    invoke-interface {v1, v3, v4}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 110
    .line 111
    .line 112
    return v5

    .line 113
    :pswitch_3
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 114
    .line 115
    .line 116
    move-result p1

    .line 117
    invoke-virtual {p0, v2, p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->setSelection(II)Z

    .line 118
    .line 119
    .line 120
    return v5

    .line 121
    :cond_4
    :goto_2
    return v2

    .line 122
    nop

    .line 123
    :pswitch_data_0
    .packed-switch 0x102001f
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performDefaultKeyAction(Landroid/view/KeyEvent;)V
    .locals 1

    .line 1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->isMediaKeyEvent(Landroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v0, "audio"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Landroid/media/AudioManager;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public performEditorAction(I)Z
    .locals 2

    .line 1
    const/4 v0, 0x7

    .line 2
    if-ne p1, v0, :cond_0

    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 5
    .line 6
    const-string v1, "previous"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$2;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$2;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x1

    .line 27
    return p0

    .line 28
    :cond_0
    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->performEditorAction(I)Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    return p0
.end method

.method public requestCursorUpdates(I)Z
    .locals 2

    .line 1
    and-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 7
    .line 8
    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    .line 9
    .line 10
    .line 11
    :cond_0
    const/4 v0, 0x2

    .line 12
    and-int/2addr p1, v0

    .line 13
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 14
    .line 15
    if-eqz p1, :cond_1

    .line 16
    .line 17
    invoke-interface {p0, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    const/4 p1, 0x3

    .line 22
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    .line 23
    .line 24
    .line 25
    :goto_0
    return v1
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 10
    .line 11
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    invoke-interface {v1, p0, p1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V

    .line 20
    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    return p0
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    if-ne p2, v1, :cond_1

    .line 15
    .line 16
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-ltz v2, :cond_0

    .line 25
    .line 26
    if-gez v3, :cond_1

    .line 27
    .line 28
    :cond_0
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-ne v2, v0, :cond_1

    .line 37
    .line 38
    return v1

    .line 39
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    return p0
.end method

.method public setSelection(II)Z
    .locals 0

    .line 1
    if-ltz p1, :cond_1

    .line 2
    .line 3
    if-gez p2, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setSelection(II)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0

    .line 11
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 12
    return p0
.end method

.method public updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    if-nez v2, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-nez v0, :cond_1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-ltz v1, :cond_3

    .line 24
    .line 25
    if-gez v3, :cond_2

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_2
    invoke-interface {v0, v1, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$6;

    .line 33
    .line 34
    move-object v1, p0

    .line 35
    move-object v3, p1

    .line 36
    move-object v4, p2

    .line 37
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoInputConnection$6;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 41
    .line 42
    .line 43
    :cond_3
    :goto_0
    return-void
.end method

.method public updateCompositionRectsOnUi(Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V
    .locals 7

    .line 1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    new-instance p1, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 6
    .line 7
    invoke-direct {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 11
    .line 12
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->reset()V

    .line 15
    .line 16
    .line 17
    new-instance p1, Landroid/graphics/Matrix;

    .line 18
    .line 19
    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 28
    .line 29
    invoke-virtual {v0, p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 30
    .line 31
    .line 32
    const/4 p1, 0x0

    .line 33
    move v1, p1

    .line 34
    :goto_0
    array-length v0, p2

    .line 35
    move v2, v0

    .line 36
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 37
    .line 38
    if-ge v1, v2, :cond_1

    .line 39
    .line 40
    aget-object v2, p2, v1

    .line 41
    .line 42
    move-object v3, v2

    .line 43
    iget v2, v3, Landroid/graphics/RectF;->left:F

    .line 44
    .line 45
    move-object v4, v3

    .line 46
    iget v3, v4, Landroid/graphics/RectF;->top:F

    .line 47
    .line 48
    move-object v5, v4

    .line 49
    iget v4, v5, Landroid/graphics/RectF;->right:F

    .line 50
    .line 51
    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    .line 52
    .line 53
    const/4 v6, 0x1

    .line 54
    invoke-virtual/range {v0 .. v6}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->addCharacterBounds(IFFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 55
    .line 56
    .line 57
    add-int/lit8 v1, v1, 0x1

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {v0, p1, p4}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setComposingText(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p3}, Landroid/graphics/RectF;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-nez p1, :cond_2

    .line 68
    .line 69
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 70
    .line 71
    iget v1, p3, Landroid/graphics/RectF;->left:F

    .line 72
    .line 73
    iget v2, p3, Landroid/graphics/RectF;->top:F

    .line 74
    .line 75
    iget v3, p3, Landroid/graphics/RectF;->bottom:F

    .line 76
    .line 77
    const/4 v5, 0x1

    .line 78
    move v4, v3

    .line 79
    invoke-virtual/range {v0 .. v5}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 80
    .line 81
    .line 82
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 83
    .line 84
    invoke-virtual {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    new-instance p3, Lorg/mozilla/geckoview/GeckoInputConnection$7;

    .line 93
    .line 94
    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection$7;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/CursorAnchorInfo;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p2, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 98
    .line 99
    .line 100
    return-void
.end method
