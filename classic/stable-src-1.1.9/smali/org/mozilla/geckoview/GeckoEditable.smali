.class final Lorg/mozilla/geckoview/GeckoEditable;
.super Li30;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;
.implements Landroid/text/Editable;
.implements Lorg/mozilla/geckoview/SessionTextInput$EditableClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoEditable$Action;,
        Lorg/mozilla/geckoview/GeckoEditable$AsyncText;,
        Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;,
        Lorg/mozilla/geckoview/GeckoEditable$CompositionFlags;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DISMISS_VKB_DELAY_MS:J = 0x64L

.field private static final IME_RANGE_BACKCOLOR:I = 0x4

.field private static final IME_RANGE_CARETPOSITION:I = 0x1

.field private static final IME_RANGE_CONVERTEDTEXT:I = 0x4

.field private static final IME_RANGE_FORECOLOR:I = 0x2

.field private static final IME_RANGE_LINECOLOR:I = 0x8

.field private static final IME_RANGE_LINE_DASHED:I = 0x3

.field private static final IME_RANGE_LINE_DOTTED:I = 0x2

.field private static final IME_RANGE_LINE_DOUBLE:I = 0x4

.field private static final IME_RANGE_LINE_NONE:I = 0x0

.field private static final IME_RANGE_LINE_SOLID:I = 0x1

.field private static final IME_RANGE_LINE_WAVY:I = 0x5

.field private static final IME_RANGE_RAWINPUT:I = 0x2

.field private static final IME_RANGE_SELECTEDCONVERTEDTEXT:I = 0x5

.field private static final IME_RANGE_SELECTEDRAWTEXT:I = 0x3

.field private static final IME_RANGE_UNDERLINE:I = 0x1

.field private static final LOGGING:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditable"

.field private static final MOZLOGTAG:Ljava/lang/String; = "IMEHandler"

.field private static final SEND_COMPOSITION_KEEP_CURRENT:I = 0x4

.field private static final SEND_COMPOSITION_NOTIFY_GECKO:I = 0x2

.field private static final SEND_COMPOSITION_USE_ENTIRE_TEXT:I = 0x1

.field private static final SONY_XPERIA_GAMEPAD_DEVICE_ID:I = 0x30003


# instance fields
.field private final mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/geckoview/GeckoEditable$Action;",
            ">;"
        }
    .end annotation
.end field

.field mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mFilters:[Landroid/text/InputFilter;

.field mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field mFocusedToken:Landroid/os/IBinder;

.field private mHasCompositionOnBeginningBatchMode:Z

.field private mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

.field private mIMEActionHint:Ljava/lang/String;

.field private mIMEAutocapitalize:Ljava/lang/String;

.field private mIMEAutocorrect:Z

.field private mIMEFlags:I

.field private mIMEModeHint:Ljava/lang/String;

.field private mIMEState:I

.field private mIMETypeHint:Ljava/lang/String;

.field private mIcPostHandler:Landroid/os/Handler;

.field private mIcRunHandler:Landroid/os/Handler;

.field private mIgnoreSelectionChange:Z

.field mInBatchMode:Z

.field private volatile mIsNewICCreated:Z

.field private mKeyMap:Landroid/view/KeyCharacterMap;

.field private mLastTextChangeNewEnd:I

.field private mLastTextChangeOldEnd:I

.field private mLastTextChangeReplacedSelection:Z

.field private mLastTextChangeStart:I

.field mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

.field mNeedSync:Z

.field private mNeedUpdateComposition:Z

.field private final mProxy:Landroid/text/Editable;

.field final mSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field final mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mSuppressKeyUp:Z

.field private final mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.mozilla.gecko.IGeckoEditableParent"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    .line 11
    .line 12
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 13
    .line 14
    const-string v1, ""

    .line 15
    .line 16
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 17
    .line 18
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 19
    .line 20
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 21
    .line 22
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 23
    .line 24
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 25
    .line 26
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 27
    .line 28
    const v1, 0x7fffffff

    .line 29
    .line 30
    .line 31
    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 32
    .line 33
    const/4 v1, -0x1

    .line 34
    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 35
    .line 36
    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 37
    .line 38
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 39
    .line 40
    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 44
    .line 45
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 46
    .line 47
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    .line 51
    .line 52
    new-instance p1, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 53
    .line 54
    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;-><init>(Lorg/mozilla/geckoview/GeckoEditable;I)V

    .line 55
    .line 56
    .line 57
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 58
    .line 59
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 60
    .line 61
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 65
    .line 66
    const-class p1, Landroid/text/Editable;

    .line 67
    .line 68
    filled-new-array {p1}, [Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-static {p1, v0, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    check-cast p1, Landroid/text/Editable;

    .line 81
    .line 82
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 83
    .line 84
    sget-object p1, Lux0;->b:Landroid/os/Handler;

    .line 85
    .line 86
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 87
    .line 88
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 89
    .line 90
    return-void
.end method

.method public static bridge synthetic M(Lorg/mozilla/geckoview/GeckoEditable;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic N(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic O(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic P(Lorg/mozilla/geckoview/GeckoEditable;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 2
    .line 3
    return-void
.end method

.method public static bridge synthetic Q(Landroid/text/Spanned;)Z
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private static areSonyXperiaGamepadKeysSwapped()Z
    .locals 5

    .line 1
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    move v2, v1

    .line 7
    :goto_0
    if-eqz v0, :cond_1

    .line 8
    .line 9
    array-length v3, v0

    .line 10
    if-ge v2, v3, :cond_1

    .line 11
    .line 12
    aget v3, v0, v2

    .line 13
    .line 14
    invoke-static {v3}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    if-eqz v3, :cond_0

    .line 19
    .line 20
    const/16 v4, 0x17

    .line 21
    .line 22
    invoke-virtual {v3, v4}, Landroid/view/KeyCharacterMap;->getDisplayLabel(I)C

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const/16 v4, 0x25cb

    .line 27
    .line 28
    if-ne v4, v3, :cond_0

    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    return v0

    .line 32
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    return v1
.end method

.method private assertOnIcThread()V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lux0;->b(Ljava/lang/Thread;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private declared-synchronized binderCheckToken(Landroid/os/IBinder;Z)Z
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 3
    .line 4
    if-eq v0, p1, :cond_1

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    if-eqz p2, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const-string p1, "GeckoEditable"

    .line 12
    .line 13
    const-string p2, "Invalid token"

    .line 14
    .line 15
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    .line 18
    monitor-exit p0

    .line 19
    const/4 p0, 0x0

    .line 20
    return p0

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_1

    .line 23
    :cond_1
    :goto_0
    monitor-exit p0

    .line 24
    const/4 p0, 0x1

    .line 25
    return p0

    .line 26
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    throw p1
.end method

.method private static checkEqualText(Landroid/text/Spanned;Landroid/text/Spanned;)Z
    .locals 9

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    return v1

    .line 17
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    const-class v2, Ljava/lang/Object;

    .line 22
    .line 23
    invoke-interface {p0, v1, v0, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    invoke-interface {p1, v1, v3, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    array-length v3, v0

    .line 36
    array-length v4, v2

    .line 37
    if-eq v3, v4, :cond_1

    .line 38
    .line 39
    return v1

    .line 40
    :cond_1
    array-length v3, v0

    .line 41
    move v4, v1

    .line 42
    :goto_0
    if-ge v4, v3, :cond_5

    .line 43
    .line 44
    aget-object v5, v0, v4

    .line 45
    .line 46
    array-length v6, v2

    .line 47
    move v7, v1

    .line 48
    :goto_1
    if-ge v7, v6, :cond_4

    .line 49
    .line 50
    aget-object v8, v2, v7

    .line 51
    .line 52
    if-eq v5, v8, :cond_2

    .line 53
    .line 54
    add-int/lit8 v7, v7, 0x1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_2
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 62
    .line 63
    .line 64
    move-result v7

    .line 65
    if-ne v6, v7, :cond_4

    .line 66
    .line 67
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 72
    .line 73
    .line 74
    move-result v7

    .line 75
    if-ne v6, v7, :cond_4

    .line 76
    .line 77
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 78
    .line 79
    .line 80
    move-result v5

    .line 81
    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 82
    .line 83
    .line 84
    move-result v6

    .line 85
    if-eq v5, v6, :cond_3

    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_4
    :goto_2
    return v1

    .line 92
    :cond_5
    const/4 p0, 0x1

    .line 93
    return p0
.end method

.method public static debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;
    .locals 4

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p1, "null"

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoEditable;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    const-string p1, "GeckoEditable"

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_1
    instance-of v0, p1, Lorg/mozilla/gecko/GeckoEditableChild;

    .line 20
    .line 21
    if-eqz v0, :cond_2

    .line 22
    .line 23
    const-string p1, "GeckoEditableChild"

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_3

    .line 38
    .line 39
    invoke-static {p1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    return-object p0

    .line 47
    :cond_3
    instance-of v0, p1, Ljava/lang/Character;

    .line 48
    .line 49
    if-eqz v0, :cond_4

    .line 50
    .line 51
    const/16 v0, 0x27

    .line 52
    .line 53
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    check-cast p1, Ljava/lang/Character;

    .line 57
    .line 58
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    return-object p0

    .line 73
    :cond_4
    instance-of v0, p1, Ljava/lang/CharSequence;

    .line 74
    .line 75
    if-eqz v0, :cond_7

    .line 76
    .line 77
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const/16 v0, 0x22

    .line 82
    .line 83
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const/4 v1, 0x0

    .line 87
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    if-ge v1, v2, :cond_6

    .line 92
    .line 93
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    const/16 v3, 0x20

    .line 98
    .line 99
    if-lt v2, v3, :cond_5

    .line 100
    .line 101
    const/16 v3, 0x7e

    .line 102
    .line 103
    if-gt v2, v3, :cond_5

    .line 104
    .line 105
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_5
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_6
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    return-object p0

    .line 123
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-eqz v0, :cond_8

    .line 132
    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    const/16 v0, 0x5b

    .line 149
    .line 150
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    const/16 p1, 0x5d

    .line 161
    .line 162
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    return-object p0

    .line 166
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    return-object p0
.end method

.method private geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 6

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p0, "GeckoEditable"

    .line 4
    .line 5
    const-string p1, "Mismatched reply"

    .line 6
    .line 7
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    if-eq v0, v1, :cond_9

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    if-eq v0, v1, :cond_3

    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    if-eq v0, v1, :cond_2

    .line 21
    .line 22
    const/4 v1, 0x4

    .line 23
    if-eq v0, v1, :cond_1

    .line 24
    .line 25
    goto/16 :goto_0

    .line 26
    .line 27
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mHandler:Landroid/os/Handler;

    .line 28
    .line 29
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->geckoSetIcHandler(Landroid/os/Handler;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 34
    .line 35
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentRemoveSpan(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 42
    .line 43
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 52
    .line 53
    if-gt v1, v0, :cond_d

    .line 54
    .line 55
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 56
    .line 57
    if-gt v1, v0, :cond_d

    .line 58
    .line 59
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 60
    .line 61
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 66
    .line 67
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 68
    .line 69
    invoke-static {v0, v1, v2}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-nez v0, :cond_4

    .line 80
    .line 81
    goto/16 :goto_0

    .line 82
    .line 83
    :cond_4
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 84
    .line 85
    sget-object v1, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    .line 86
    .line 87
    if-eq v0, v1, :cond_5

    .line 88
    .line 89
    sget-object v1, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    .line 90
    .line 91
    if-ne v0, v1, :cond_8

    .line 92
    .line 93
    :cond_5
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 94
    .line 95
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 96
    .line 97
    if-ge v1, v2, :cond_6

    .line 98
    .line 99
    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 100
    .line 101
    if-lt v3, v2, :cond_7

    .line 102
    .line 103
    :cond_6
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 104
    .line 105
    if-le v1, v2, :cond_8

    .line 106
    .line 107
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 108
    .line 109
    if-le v1, v2, :cond_8

    .line 110
    .line 111
    :cond_7
    const/4 v1, 0x0

    .line 112
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 113
    .line 114
    :cond_8
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 115
    .line 116
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 117
    .line 118
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 119
    .line 120
    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 121
    .line 122
    invoke-virtual {p0, v0, v1, v2, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSpan(Ljava/lang/Object;III)V

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :cond_9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 127
    .line 128
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 133
    .line 134
    iget-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 135
    .line 136
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 137
    .line 138
    .line 139
    move-result v3

    .line 140
    add-int/2addr v3, v2

    .line 141
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 142
    .line 143
    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 144
    .line 145
    if-gt v2, v4, :cond_d

    .line 146
    .line 147
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 148
    .line 149
    .line 150
    move-result v2

    .line 151
    if-gt v4, v2, :cond_d

    .line 152
    .line 153
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 154
    .line 155
    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 156
    .line 157
    if-lt v2, v4, :cond_d

    .line 158
    .line 159
    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 160
    .line 161
    if-le v3, v4, :cond_a

    .line 162
    .line 163
    goto :goto_0

    .line 164
    :cond_a
    iget-object v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 165
    .line 166
    invoke-static {v0, v5, v2, v4}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I

    .line 167
    .line 168
    .line 169
    move-result v2

    .line 170
    if-gez v2, :cond_b

    .line 171
    .line 172
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 173
    .line 174
    iget v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 175
    .line 176
    if-eq v4, v5, :cond_b

    .line 177
    .line 178
    invoke-static {v0, v5, v3}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v2

    .line 182
    iget-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 183
    .line 184
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v3

    .line 188
    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    .line 189
    .line 190
    .line 191
    move-result v2

    .line 192
    if-ltz v2, :cond_b

    .line 193
    .line 194
    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 195
    .line 196
    add-int/2addr v2, v3

    .line 197
    :cond_b
    if-gez v2, :cond_c

    .line 198
    .line 199
    goto :goto_0

    .line 200
    :cond_c
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 201
    .line 202
    .line 203
    move-result v3

    .line 204
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 205
    .line 206
    .line 207
    move-result v0

    .line 208
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 209
    .line 210
    iget-object v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 211
    .line 212
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    add-int/2addr v5, v2

    .line 217
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 218
    .line 219
    invoke-virtual {v4, v2, v5, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 220
    .line 221
    .line 222
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 223
    .line 224
    invoke-virtual {p1, v3, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 225
    .line 226
    .line 227
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 228
    .line 229
    xor-int/2addr p1, v1

    .line 230
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 231
    .line 232
    :cond_d
    :goto_0
    return-void
.end method

.method private geckoIsSameText(IILjava/lang/CharSequence;)Z
    .locals 2

    .line 1
    sub-int/2addr p2, p1

    .line 2
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    const/4 v1, 0x0

    .line 7
    if-ne p2, v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 10
    .line 11
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0, p1, p3, v1, p2}, Landroid/text/TextUtils;->regionMatches(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    return p0

    .line 23
    :cond_0
    return v1
.end method

.method private geckoSetIcHandler(Landroid/os/Handler;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$3;

    .line 4
    .line 5
    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$3;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 12
    .line 13
    return-void
.end method

.method private static getCharKeyEvent(C)Landroid/view/KeyEvent;
    .locals 9

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v1

    .line 5
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$11;

    .line 6
    .line 7
    const/4 v6, 0x0

    .line 8
    const/4 v7, 0x0

    .line 9
    const/4 v5, 0x2

    .line 10
    move-wide v3, v1

    .line 11
    move v8, p0

    .line 12
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$11;-><init>(JJIIIC)V

    .line 13
    .line 14
    .line 15
    return-object v0
.end method

.method private static getComposingEnd(Landroid/text/Spanned;)I
    .locals 6

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-class v1, Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    array-length v1, v0

    .line 13
    const/4 v3, -0x1

    .line 14
    :goto_0
    if-ge v2, v1, :cond_1

    .line 15
    .line 16
    aget-object v4, v0, v2

    .line 17
    .line 18
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 19
    .line 20
    .line 21
    move-result v5

    .line 22
    and-int/lit16 v5, v5, 0x100

    .line 23
    .line 24
    if-eqz v5, :cond_0

    .line 25
    .line 26
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    return v3
.end method

.method private static getComposingStart(Landroid/text/Spanned;)I
    .locals 6

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-class v1, Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    array-length v1, v0

    .line 13
    const v3, 0x7fffffff

    .line 14
    .line 15
    .line 16
    :goto_0
    if-ge v2, v1, :cond_1

    .line 17
    .line 18
    aget-object v4, v0, v2

    .line 19
    .line 20
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    and-int/lit16 v5, v5, 0x100

    .line 25
    .line 26
    if-eqz v5, :cond_0

    .line 27
    .line 28
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    return v3
.end method

.method public static getConstantName(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    array-length v0, p0

    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    if-ge v1, v0, :cond_1

    .line 8
    .line 9
    aget-object v2, p0, v1

    .line 10
    .line 11
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-eqz v3, :cond_0

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_0

    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    return-object p0

    .line 37
    :catch_0
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0
.end method

.method private getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    return-object p0

    .line 14
    :catch_0
    return-object p3
.end method

.method private static getPrintableChar(C)Ljava/lang/String;
    .locals 1

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    if-lt p0, v0, :cond_0

    .line 4
    .line 5
    const/16 v0, 0x7e

    .line 6
    .line 7
    if-gt p0, v0, :cond_0

    .line 8
    .line 9
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_0
    const/16 v0, 0xa

    .line 15
    .line 16
    if-ne p0, v0, :cond_1

    .line 17
    .line 18
    const-string p0, "\u21b2"

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const-string v0, "\\u%04x"

    .line 30
    .line 31
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0
.end method

.method public static bridge synthetic h(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic i(Lorg/mozilla/geckoview/GeckoEditable;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 2
    .line 3
    return p0
.end method

.method private icMaybeSendComposition(Ljava/lang/CharSequence;I)Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    and-int/lit8 v2, p2, 0x1

    .line 6
    .line 7
    const/4 v6, 0x0

    .line 8
    const/4 v7, 0x1

    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    move v2, v7

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    move v2, v6

    .line 14
    :goto_0
    and-int/lit8 v3, p2, 0x2

    .line 15
    .line 16
    if-eqz v3, :cond_1

    .line 17
    .line 18
    move v8, v7

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    move v8, v6

    .line 21
    :goto_1
    and-int/lit8 v3, p2, 0x4

    .line 22
    .line 23
    if-eqz v3, :cond_2

    .line 24
    .line 25
    move v9, v7

    .line 26
    goto :goto_2

    .line 27
    :cond_2
    move v9, v6

    .line 28
    :goto_2
    if-nez v9, :cond_3

    .line 29
    .line 30
    iput-boolean v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 31
    .line 32
    :cond_3
    invoke-static {v1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    instance-of v5, v1, Landroid/text/Spanned;

    .line 41
    .line 42
    if-eqz v5, :cond_e

    .line 43
    .line 44
    check-cast v1, Landroid/text/Spanned;

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    const-class v10, Ljava/lang/Object;

    .line 51
    .line 52
    invoke-interface {v1, v6, v5, v10}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    if-eqz v2, :cond_4

    .line 57
    .line 58
    move v10, v6

    .line 59
    goto :goto_3

    .line 60
    :cond_4
    const v10, 0x7fffffff

    .line 61
    .line 62
    .line 63
    :goto_3
    if-eqz v2, :cond_5

    .line 64
    .line 65
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 66
    .line 67
    .line 68
    move-result v11

    .line 69
    goto :goto_4

    .line 70
    :cond_5
    move v11, v6

    .line 71
    :goto_4
    array-length v12, v5

    .line 72
    move v13, v6

    .line 73
    move v14, v13

    .line 74
    :goto_5
    if-ge v13, v12, :cond_8

    .line 75
    .line 76
    aget-object v15, v5, v13

    .line 77
    .line 78
    move/from16 v16, v6

    .line 79
    .line 80
    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 81
    .line 82
    .line 83
    move-result v6

    .line 84
    and-int/lit16 v6, v6, 0x100

    .line 85
    .line 86
    if-nez v6, :cond_6

    .line 87
    .line 88
    goto :goto_6

    .line 89
    :cond_6
    if-eqz v2, :cond_7

    .line 90
    .line 91
    move v14, v7

    .line 92
    goto :goto_7

    .line 93
    :cond_7
    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    .line 98
    .line 99
    .line 100
    move-result v6

    .line 101
    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 102
    .line 103
    .line 104
    move-result v10

    .line 105
    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    .line 106
    .line 107
    .line 108
    move-result v10

    .line 109
    move v14, v7

    .line 110
    move v11, v10

    .line 111
    move v10, v6

    .line 112
    :goto_6
    add-int/lit8 v13, v13, 0x1

    .line 113
    .line 114
    move/from16 v6, v16

    .line 115
    .line 116
    goto :goto_5

    .line 117
    :cond_8
    move/from16 v16, v6

    .line 118
    .line 119
    :goto_7
    if-eqz v2, :cond_a

    .line 120
    .line 121
    if-ltz v3, :cond_9

    .line 122
    .line 123
    if-gez v4, :cond_a

    .line 124
    .line 125
    :cond_9
    move v2, v11

    .line 126
    move v3, v2

    .line 127
    goto :goto_8

    .line 128
    :cond_a
    move v2, v3

    .line 129
    move v3, v4

    .line 130
    :goto_8
    if-eqz v14, :cond_d

    .line 131
    .line 132
    if-lt v2, v10, :cond_d

    .line 133
    .line 134
    if-le v3, v11, :cond_b

    .line 135
    .line 136
    goto :goto_9

    .line 137
    :cond_b
    move v4, v10

    .line 138
    move v5, v11

    .line 139
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->icSendComposition(Landroid/text/Spanned;IIII)V

    .line 140
    .line 141
    .line 142
    if-eqz v8, :cond_c

    .line 143
    .line 144
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 145
    .line 146
    invoke-interface {v0, v4, v5, v9}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 147
    .line 148
    .line 149
    :cond_c
    return v7

    .line 150
    :cond_d
    :goto_9
    move v4, v3

    .line 151
    move v3, v2

    .line 152
    goto :goto_a

    .line 153
    :cond_e
    move/from16 v16, v6

    .line 154
    .line 155
    :goto_a
    if-eqz v8, :cond_f

    .line 156
    .line 157
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 158
    .line 159
    invoke-interface {v0, v3, v4, v9}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 160
    .line 161
    .line 162
    :cond_f
    return v16
.end method

.method private icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 5

    .line 1
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-eq v0, v1, :cond_3

    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    if-eq v0, v1, :cond_2

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    if-eq v0, v1, :cond_1

    .line 13
    .line 14
    const/4 v1, 0x4

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const-string p0, "Action not processed"

    .line 19
    .line 20
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 25
    .line 26
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-interface {v0, v1}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    iput v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 37
    .line 38
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 39
    .line 40
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowRemoveSpan(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 47
    .line 48
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 49
    .line 50
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 51
    .line 52
    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 53
    .line 54
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 55
    .line 56
    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowSetSpan(Ljava/lang/Object;III)V

    .line 57
    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 61
    .line 62
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 63
    .line 64
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 65
    .line 66
    iget-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 67
    .line 68
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowReplace(IILjava/lang/CharSequence;)V

    .line 69
    .line 70
    .line 71
    :cond_4
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 72
    .line 73
    if-eqz v0, :cond_6

    .line 74
    .line 75
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 76
    .line 77
    if-nez v0, :cond_5

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 81
    .line 82
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :catch_0
    move-exception v0

    .line 90
    const-string v1, "GeckoEditable"

    .line 91
    .line 92
    const-string v2, "Remote call failed"

    .line 93
    .line 94
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 95
    .line 96
    .line 97
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 98
    .line 99
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    :cond_6
    :goto_1
    return-void
.end method

.method private icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 6

    .line 1
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-eq v0, v1, :cond_c

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    const/4 v3, 0x6

    .line 10
    const/4 v4, 0x0

    .line 11
    if-eq v0, v2, :cond_6

    .line 12
    .line 13
    const/4 v2, 0x3

    .line 14
    if-eq v0, v2, :cond_1

    .line 15
    .line 16
    const/4 p1, 0x4

    .line 17
    if-ne v0, p1, :cond_0

    .line 18
    .line 19
    goto/16 :goto_6

    .line 20
    .line 21
    :cond_0
    const-string p0, "Action not processed"

    .line 22
    .line 23
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 28
    .line 29
    and-int/lit16 v0, p1, 0x100

    .line 30
    .line 31
    if-eqz v0, :cond_2

    .line 32
    .line 33
    move v0, v1

    .line 34
    goto :goto_0

    .line 35
    :cond_2
    move v0, v4

    .line 36
    :goto_0
    and-int/lit16 p1, p1, 0x200

    .line 37
    .line 38
    if-nez p1, :cond_3

    .line 39
    .line 40
    if-eqz v0, :cond_3

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_3
    move v1, v4

    .line 44
    :goto_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 45
    .line 46
    or-int/2addr p1, v1

    .line 47
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 48
    .line 49
    if-eqz v1, :cond_5

    .line 50
    .line 51
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 52
    .line 53
    if-eqz p1, :cond_4

    .line 54
    .line 55
    if-eqz v0, :cond_4

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 59
    .line 60
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    invoke-direct {p0, p1, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 65
    .line 66
    .line 67
    :cond_5
    :goto_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 68
    .line 69
    invoke-interface {p0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :cond_6
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 74
    .line 75
    and-int/lit16 v2, v0, 0x100

    .line 76
    .line 77
    if-eqz v2, :cond_7

    .line 78
    .line 79
    move v2, v1

    .line 80
    goto :goto_3

    .line 81
    :cond_7
    move v2, v4

    .line 82
    :goto_3
    and-int/lit16 v0, v0, 0x200

    .line 83
    .line 84
    if-nez v0, :cond_8

    .line 85
    .line 86
    if-nez v2, :cond_9

    .line 87
    .line 88
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 89
    .line 90
    sget-object v5, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    .line 91
    .line 92
    if-eq v0, v5, :cond_9

    .line 93
    .line 94
    sget-object v5, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    .line 95
    .line 96
    if-ne v0, v5, :cond_8

    .line 97
    .line 98
    goto :goto_4

    .line 99
    :cond_8
    move v1, v4

    .line 100
    :cond_9
    :goto_4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 101
    .line 102
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 107
    .line 108
    iget v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 109
    .line 110
    invoke-static {v0, v4, v5}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    iput-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 115
    .line 116
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 117
    .line 118
    or-int/2addr p1, v1

    .line 119
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 120
    .line 121
    if-eqz v1, :cond_b

    .line 122
    .line 123
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 124
    .line 125
    if-eqz p1, :cond_a

    .line 126
    .line 127
    if-eqz v2, :cond_a

    .line 128
    .line 129
    goto :goto_5

    .line 130
    :cond_a
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 131
    .line 132
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-direct {p0, p1, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 137
    .line 138
    .line 139
    :cond_b
    :goto_5
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 140
    .line 141
    invoke-interface {p0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 142
    .line 143
    .line 144
    return-void

    .line 145
    :cond_c
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 146
    .line 147
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 148
    .line 149
    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 150
    .line 151
    .line 152
    move-result v0

    .line 153
    if-eqz v0, :cond_d

    .line 154
    .line 155
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 156
    .line 157
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 158
    .line 159
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 160
    .line 161
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 162
    .line 163
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-interface {p0, v0, v1, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :cond_d
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 172
    .line 173
    .line 174
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 175
    .line 176
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 181
    .line 182
    .line 183
    move-result v0

    .line 184
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 185
    .line 186
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 187
    .line 188
    .line 189
    move-result-object v1

    .line 190
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 191
    .line 192
    .line 193
    move-result v1

    .line 194
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 195
    .line 196
    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 197
    .line 198
    if-ne v2, v3, :cond_e

    .line 199
    .line 200
    if-ne v0, v1, :cond_e

    .line 201
    .line 202
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 203
    .line 204
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 209
    .line 210
    .line 211
    move-result v1

    .line 212
    add-int/2addr v1, v0

    .line 213
    if-ne v2, v1, :cond_e

    .line 214
    .line 215
    const/4 v2, -0x1

    .line 216
    move v3, v2

    .line 217
    :cond_e
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 218
    .line 219
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 220
    .line 221
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    invoke-interface {p0, v2, v3, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 226
    .line 227
    .line 228
    return-void

    .line 229
    :cond_f
    :goto_6
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 230
    .line 231
    invoke-interface {p0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 232
    .line 233
    .line 234
    return-void
.end method

.method private icRestartInput(IZ)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$6;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZ)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private icSendComposition(Landroid/text/Spanned;IIII)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    move/from16 v4, p4

    .line 10
    .line 11
    move/from16 v5, p5

    .line 12
    .line 13
    if-lt v3, v4, :cond_0

    .line 14
    .line 15
    if-gt v3, v5, :cond_0

    .line 16
    .line 17
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 18
    .line 19
    sub-int v7, v3, v4

    .line 20
    .line 21
    const/4 v14, 0x0

    .line 22
    const/4 v15, 0x0

    .line 23
    const/4 v9, 0x1

    .line 24
    const/4 v10, 0x0

    .line 25
    const/4 v11, 0x0

    .line 26
    const/4 v12, 0x0

    .line 27
    const/4 v13, 0x0

    .line 28
    move v8, v7

    .line 29
    invoke-interface/range {v6 .. v15}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 30
    .line 31
    .line 32
    :cond_0
    new-instance v6, Landroid/text/TextPaint;

    .line 33
    .line 34
    invoke-direct {v6}, Landroid/text/TextPaint;-><init>()V

    .line 35
    .line 36
    .line 37
    new-instance v7, Landroid/text/TextPaint;

    .line 38
    .line 39
    invoke-direct {v7}, Landroid/text/TextPaint;-><init>()V

    .line 40
    .line 41
    .line 42
    const/4 v8, 0x0

    .line 43
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    .line 45
    .line 46
    move v9, v4

    .line 47
    :goto_0
    const-class v10, Ljava/lang/Object;

    .line 48
    .line 49
    invoke-interface {v1, v9, v5, v10}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    .line 50
    .line 51
    .line 52
    move-result v10

    .line 53
    if-le v2, v9, :cond_1

    .line 54
    .line 55
    if-ge v2, v10, :cond_1

    .line 56
    .line 57
    move v10, v2

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    if-le v3, v9, :cond_2

    .line 60
    .line 61
    if-ge v3, v10, :cond_2

    .line 62
    .line 63
    move v10, v3

    .line 64
    :cond_2
    :goto_1
    const-class v11, Landroid/text/style/CharacterStyle;

    .line 65
    .line 66
    invoke-interface {v1, v9, v10, v11}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v11

    .line 70
    check-cast v11, [Landroid/text/style/CharacterStyle;

    .line 71
    .line 72
    array-length v12, v11

    .line 73
    const/4 v13, 0x2

    .line 74
    if-nez v12, :cond_4

    .line 75
    .line 76
    if-ne v2, v9, :cond_3

    .line 77
    .line 78
    if-ne v3, v10, :cond_3

    .line 79
    .line 80
    const/4 v13, 0x3

    .line 81
    :cond_3
    move/from16 v16, v8

    .line 82
    .line 83
    move/from16 v21, v16

    .line 84
    .line 85
    move/from16 v22, v21

    .line 86
    .line 87
    move/from16 v23, v22

    .line 88
    .line 89
    move/from16 v24, v23

    .line 90
    .line 91
    move/from16 v25, v24

    .line 92
    .line 93
    move/from16 v26, v25

    .line 94
    .line 95
    move/from16 v20, v13

    .line 96
    .line 97
    goto/16 :goto_9

    .line 98
    .line 99
    :cond_4
    if-ne v2, v9, :cond_5

    .line 100
    .line 101
    if-ne v3, v10, :cond_5

    .line 102
    .line 103
    const/4 v12, 0x5

    .line 104
    goto :goto_2

    .line 105
    :cond_5
    const/4 v12, 0x4

    .line 106
    :goto_2
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 107
    .line 108
    .line 109
    array-length v14, v11

    .line 110
    move v15, v8

    .line 111
    :goto_3
    if-ge v15, v14, :cond_6

    .line 112
    .line 113
    move/from16 v16, v8

    .line 114
    .line 115
    aget-object v8, v11, v15

    .line 116
    .line 117
    invoke-virtual {v8, v6}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    .line 118
    .line 119
    .line 120
    add-int/lit8 v15, v15, 0x1

    .line 121
    .line 122
    move/from16 v8, v16

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_6
    move/from16 v16, v8

    .line 126
    .line 127
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 128
    .line 129
    const/16 v11, 0x1d

    .line 130
    .line 131
    if-lt v8, v11, :cond_7

    .line 132
    .line 133
    iget v8, v6, Landroid/text/TextPaint;->underlineColor:I

    .line 134
    .line 135
    iget v11, v6, Landroid/text/TextPaint;->underlineThickness:F

    .line 136
    .line 137
    goto :goto_4

    .line 138
    :cond_7
    const-string v8, "underlineColor"

    .line 139
    .line 140
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 141
    .line 142
    .line 143
    move-result-object v11

    .line 144
    invoke-direct {v0, v6, v8, v11}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v8

    .line 148
    check-cast v8, Ljava/lang/Integer;

    .line 149
    .line 150
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 151
    .line 152
    .line 153
    move-result v8

    .line 154
    const/4 v11, 0x0

    .line 155
    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 156
    .line 157
    .line 158
    move-result-object v11

    .line 159
    const-string v14, "underlineThickness"

    .line 160
    .line 161
    invoke-direct {v0, v6, v14, v11}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v11

    .line 165
    check-cast v11, Ljava/lang/Float;

    .line 166
    .line 167
    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    .line 168
    .line 169
    .line 170
    move-result v11

    .line 171
    :goto_4
    const/4 v14, 0x1

    .line 172
    if-eqz v8, :cond_a

    .line 173
    .line 174
    const/high16 v15, 0x3f000000    # 0.5f

    .line 175
    .line 176
    cmpg-float v15, v11, v15

    .line 177
    .line 178
    const/16 v17, 0x9

    .line 179
    .line 180
    if-gtz v15, :cond_8

    .line 181
    .line 182
    :goto_5
    move/from16 v11, v16

    .line 183
    .line 184
    :goto_6
    move/from16 v14, v17

    .line 185
    .line 186
    goto :goto_7

    .line 187
    :cond_8
    const/high16 v13, 0x40000000    # 2.0f

    .line 188
    .line 189
    cmpl-float v11, v11, v13

    .line 190
    .line 191
    if-ltz v11, :cond_9

    .line 192
    .line 193
    move v11, v14

    .line 194
    move v13, v11

    .line 195
    goto :goto_6

    .line 196
    :cond_9
    move v13, v14

    .line 197
    goto :goto_5

    .line 198
    :cond_a
    invoke-virtual {v6}, Landroid/graphics/Paint;->isUnderlineText()Z

    .line 199
    .line 200
    .line 201
    move-result v8

    .line 202
    if-eqz v8, :cond_b

    .line 203
    .line 204
    move v13, v14

    .line 205
    move/from16 v8, v16

    .line 206
    .line 207
    move v11, v8

    .line 208
    goto :goto_7

    .line 209
    :cond_b
    move/from16 v8, v16

    .line 210
    .line 211
    move v11, v8

    .line 212
    move v13, v11

    .line 213
    move v14, v13

    .line 214
    :goto_7
    invoke-virtual {v6}, Landroid/graphics/Paint;->getColor()I

    .line 215
    .line 216
    .line 217
    move-result v15

    .line 218
    if-eqz v15, :cond_c

    .line 219
    .line 220
    or-int/lit8 v14, v14, 0x2

    .line 221
    .line 222
    invoke-virtual {v6}, Landroid/graphics/Paint;->getColor()I

    .line 223
    .line 224
    .line 225
    move-result v15

    .line 226
    goto :goto_8

    .line 227
    :cond_c
    move/from16 v15, v16

    .line 228
    .line 229
    :goto_8
    iget v1, v6, Landroid/text/TextPaint;->bgColor:I

    .line 230
    .line 231
    if-eqz v1, :cond_d

    .line 232
    .line 233
    or-int/lit8 v14, v14, 0x4

    .line 234
    .line 235
    move/from16 v25, v1

    .line 236
    .line 237
    move/from16 v26, v8

    .line 238
    .line 239
    move/from16 v23, v11

    .line 240
    .line 241
    move/from16 v20, v12

    .line 242
    .line 243
    move/from16 v22, v13

    .line 244
    .line 245
    move/from16 v21, v14

    .line 246
    .line 247
    move/from16 v24, v15

    .line 248
    .line 249
    goto :goto_9

    .line 250
    :cond_d
    move/from16 v26, v8

    .line 251
    .line 252
    move/from16 v23, v11

    .line 253
    .line 254
    move/from16 v20, v12

    .line 255
    .line 256
    move/from16 v22, v13

    .line 257
    .line 258
    move/from16 v21, v14

    .line 259
    .line 260
    move/from16 v24, v15

    .line 261
    .line 262
    move/from16 v25, v16

    .line 263
    .line 264
    :goto_9
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 265
    .line 266
    sub-int v18, v9, v4

    .line 267
    .line 268
    sub-int v19, v10, v4

    .line 269
    .line 270
    move-object/from16 v17, v1

    .line 271
    .line 272
    invoke-interface/range {v17 .. v26}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 273
    .line 274
    .line 275
    if-lt v10, v5, :cond_e

    .line 276
    .line 277
    return-void

    .line 278
    :cond_e
    move-object/from16 v1, p1

    .line 279
    .line 280
    move v9, v10

    .line 281
    move/from16 v8, v16

    .line 282
    .line 283
    goto/16 :goto_0
.end method

.method private static isComposing(Landroid/text/Spanned;)Z
    .locals 5

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-class v1, Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    array-length v1, v0

    .line 13
    move v3, v2

    .line 14
    :goto_0
    if-ge v3, v1, :cond_1

    .line 15
    .line 16
    aget-object v4, v0, v3

    .line 17
    .line 18
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    and-int/lit16 v4, v4, 0x100

    .line 23
    .line 24
    if-eqz v4, :cond_0

    .line 25
    .line 26
    const/4 p0, 0x1

    .line 27
    return p0

    .line 28
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    return v2
.end method

.method private static isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDeviceId()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const v0, 0x30003

    .line 6
    .line 7
    .line 8
    if-ne p0, v0, :cond_1

    .line 9
    .line 10
    const-string p0, "Sony Ericsson"

    .line 11
    .line 12
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-eqz p0, :cond_1

    .line 19
    .line 20
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 21
    .line 22
    const-string v0, "R800"

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-nez v0, :cond_0

    .line 29
    .line 30
    const-string v0, "R800i"

    .line 31
    .line 32
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_1

    .line 37
    .line 38
    :cond_0
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_1
    const/4 p0, 0x0

    .line 41
    return p0
.end method

.method public static bridge synthetic l(Lorg/mozilla/geckoview/GeckoEditable;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method private onIcThread()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-ne p0, v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method private onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V
    .locals 14

    .line 1
    move-object/from16 v13, p2

    .line 2
    .line 3
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getMetaState()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    or-int p0, p0, p4

    .line 8
    .line 9
    const v0, -0x77033

    .line 10
    .line 11
    .line 12
    and-int/2addr v0, p0

    .line 13
    invoke-virtual {v13, p0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    invoke-virtual {v13, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/16 v3, 0x20

    .line 22
    .line 23
    if-lt v1, v3, :cond_0

    .line 24
    .line 25
    move v8, v1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    if-eq v0, p0, :cond_1

    .line 28
    .line 29
    move v8, v2

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v4, 0x0

    .line 32
    move v8, v4

    .line 33
    :goto_0
    invoke-static {v13}, Lorg/mozilla/geckoview/GeckoInputConnection;->isMediaKeyEvent(Landroid/view/KeyEvent;)Z

    .line 34
    .line 35
    .line 36
    move-result v12

    .line 37
    if-lt v1, v3, :cond_2

    .line 38
    .line 39
    if-eq v1, v2, :cond_2

    .line 40
    .line 41
    move v5, v0

    .line 42
    goto :goto_1

    .line 43
    :cond_2
    move v5, p0

    .line 44
    :goto_1
    if-eqz p5, :cond_3

    .line 45
    .line 46
    or-int p0, v0, p4

    .line 47
    .line 48
    :cond_3
    move v4, p0

    .line 49
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getScanCode()I

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getEventTime()J

    .line 58
    .line 59
    .line 60
    move-result-wide v6

    .line 61
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 62
    .line 63
    .line 64
    move-result v9

    .line 65
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getFlags()I

    .line 66
    .line 67
    .line 68
    move-result v10

    .line 69
    move-object v0, p1

    .line 70
    move/from16 v1, p3

    .line 71
    .line 72
    move/from16 v11, p5

    .line 73
    .line 74
    invoke-interface/range {v0 .. v13}, Lorg/mozilla/gecko/IGeckoEditableChild;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method private processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-gt p3, v0, :cond_1

    .line 6
    .line 7
    invoke-static {p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->shouldProcessKey(ILandroid/view/KeyEvent;)Z

    .line 8
    .line 9
    .line 10
    move-result p3

    .line 11
    if-nez p3, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance p3, Lorg/mozilla/geckoview/GeckoEditable$12;

    .line 15
    .line 16
    invoke-direct {p3, p0, p1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable$12;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/View;ILandroid/view/KeyEvent;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, p3}, Lorg/mozilla/geckoview/GeckoEditable;->postToInputConnection(Ljava/lang/Runnable;)V

    .line 20
    .line 21
    .line 22
    const/4 p0, 0x1

    .line 23
    return p0

    .line 24
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 25
    return p0
.end method

.method private sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 9

    .line 1
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-ne v0, v1, :cond_4

    .line 9
    .line 10
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 11
    .line 12
    instance-of v2, v0, Landroid/text/Spannable;

    .line 13
    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    check-cast v0, Landroid/text/Spannable;

    .line 17
    .line 18
    const/4 v2, -0x1

    .line 19
    const/4 v3, 0x0

    .line 20
    const v4, 0x7fffffff

    .line 21
    .line 22
    .line 23
    invoke-interface {v0, v2, v4, v3}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-ge v0, v4, :cond_0

    .line 28
    .line 29
    goto :goto_3

    .line 30
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 31
    .line 32
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    if-nez p1, :cond_1

    .line 37
    .line 38
    goto :goto_3

    .line 39
    :cond_1
    array-length v0, p1

    .line 40
    const/4 v2, 0x0

    .line 41
    :goto_0
    if-ge v2, v0, :cond_4

    .line 42
    .line 43
    aget-object v5, p1, v2

    .line 44
    .line 45
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    invoke-static {v3}, Landroid/view/KeyEvent;->isModifierKey(I)Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_2

    .line 54
    .line 55
    :goto_1
    move-object v3, p0

    .line 56
    goto :goto_2

    .line 57
    :cond_2
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-ne v3, v1, :cond_3

    .line 62
    .line 63
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    .line 64
    .line 65
    if-eqz v3, :cond_3

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_3
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 69
    .line 70
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    const/4 v7, 0x0

    .line 75
    const/4 v8, 0x1

    .line 76
    move-object v3, p0

    .line 77
    invoke-direct/range {v3 .. v8}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 78
    .line 79
    .line 80
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 81
    .line 82
    move-object p0, v3

    .line 83
    goto :goto_0

    .line 84
    :cond_4
    :goto_3
    return-void
.end method

.method private sendKeyEvent(Landroid/view/KeyEvent;II)V
    .locals 8

    .line 1
    const-string v1, "GeckoEditable"

    .line 2
    .line 3
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 8
    .line 9
    if-nez v3, :cond_0

    .line 10
    .line 11
    const-string p0, "Discarding key event"

    .line 12
    .line 13
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_0
    move-exception v0

    .line 18
    move-object p0, v0

    .line 19
    goto/16 :goto_3

    .line 20
    .line 21
    :cond_0
    const/4 v7, 0x0

    .line 22
    move-object v2, p0

    .line 23
    move-object v4, p1

    .line 24
    move v5, p2

    .line 25
    move v6, p3

    .line 26
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    move-object v2, p0

    .line 31
    move-object v4, p1

    .line 32
    move v5, p2

    .line 33
    move v6, p3

    .line 34
    const/4 p0, 0x1

    .line 35
    const/4 p1, 0x0

    .line 36
    if-nez v5, :cond_2

    .line 37
    .line 38
    move p2, p0

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    move p2, p1

    .line 41
    :goto_0
    iget-object p3, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 42
    .line 43
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 44
    .line 45
    .line 46
    move-result-object p3

    .line 47
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    .line 48
    .line 49
    .line 50
    move-result p3

    .line 51
    if-eqz p3, :cond_7

    .line 52
    .line 53
    if-nez v5, :cond_7

    .line 54
    .line 55
    invoke-virtual {v4}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    if-eqz p3, :cond_7

    .line 60
    .line 61
    iget-object p3, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 62
    .line 63
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    invoke-static {p3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 68
    .line 69
    .line 70
    move-result p3

    .line 71
    iget-object v0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 72
    .line 73
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-ne p3, v0, :cond_7

    .line 82
    .line 83
    invoke-virtual {v4}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 84
    .line 85
    .line 86
    move-result v3

    .line 87
    const/16 v7, 0x15

    .line 88
    .line 89
    if-eq v3, v7, :cond_5

    .line 90
    .line 91
    const/16 v7, 0x16

    .line 92
    .line 93
    if-eq v3, v7, :cond_3

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_3
    iget-object v3, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 97
    .line 98
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    invoke-static {v3}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingEnd(Landroid/text/Spanned;)I

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    if-le v3, v0, :cond_4

    .line 107
    .line 108
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    add-int/2addr p3, p0

    .line 113
    invoke-static {p2, p3, p3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 114
    .line 115
    .line 116
    iput-boolean p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 117
    .line 118
    :goto_1
    move p2, p1

    .line 119
    goto :goto_2

    .line 120
    :cond_4
    iget-object p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 121
    .line 122
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    if-ne v0, p0, :cond_7

    .line 131
    .line 132
    goto :goto_1

    .line 133
    :cond_5
    iget-object v0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 134
    .line 135
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingStart(Landroid/text/Spanned;)I

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-ge v0, p3, :cond_6

    .line 144
    .line 145
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    sub-int/2addr p3, p0

    .line 150
    invoke-static {p2, p3, p3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 151
    .line 152
    .line 153
    iput-boolean p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_6
    if-nez p3, :cond_7

    .line 157
    .line 158
    goto :goto_1

    .line 159
    :cond_7
    :goto_2
    iget-boolean p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 160
    .line 161
    if-eqz p0, :cond_8

    .line 162
    .line 163
    iget-object p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 164
    .line 165
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    const/4 p3, 0x2

    .line 170
    invoke-direct {v2, p0, p3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 171
    .line 172
    .line 173
    :cond_8
    if-eqz p2, :cond_9

    .line 174
    .line 175
    iget-object p0, v2, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 176
    .line 177
    invoke-interface {p0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V

    .line 178
    .line 179
    .line 180
    :cond_9
    iget-object v3, v2, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 181
    .line 182
    const/4 v7, 0x0

    .line 183
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 184
    .line 185
    .line 186
    new-instance p0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 187
    .line 188
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    .line 189
    .line 190
    .line 191
    invoke-direct {v2, p0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    .line 193
    .line 194
    return-void

    .line 195
    :goto_3
    const-string p1, "Remote call failed"

    .line 196
    .line 197
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    .line 199
    .line 200
    return-void
.end method

.method private setSuppressKeyUp(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    .line 2
    .line 3
    return-void
.end method

.method private static shouldProcessKey(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    const/4 p1, 0x4

    .line 2
    if-eq p0, p1, :cond_0

    .line 3
    .line 4
    const/16 p1, 0x4f

    .line 5
    .line 6
    if-eq p0, p1, :cond_0

    .line 7
    .line 8
    const/16 p1, 0x52

    .line 9
    .line 10
    if-eq p0, p1, :cond_0

    .line 11
    .line 12
    const/16 p1, 0x54

    .line 13
    .line 14
    if-eq p0, p1, :cond_0

    .line 15
    .line 16
    const/16 p1, 0x7d

    .line 17
    .line 18
    if-eq p0, p1, :cond_0

    .line 19
    .line 20
    const/16 p1, 0xa4

    .line 21
    .line 22
    if-eq p0, p1, :cond_0

    .line 23
    .line 24
    const/16 p1, 0x18

    .line 25
    .line 26
    if-eq p0, p1, :cond_0

    .line 27
    .line 28
    const/16 p1, 0x19

    .line 29
    .line 30
    if-eq p0, p1, :cond_0

    .line 31
    .line 32
    const/4 p0, 0x1

    .line 33
    return p0

    .line 34
    :cond_0
    const/4 p0, 0x0

    .line 35
    return p0
.end method

.method private shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 2
    .line 3
    const/4 p2, 0x1

    .line 4
    if-nez p0, :cond_0

    .line 5
    .line 6
    return p2

    .line 7
    :cond_0
    const/16 p0, 0x42

    .line 8
    .line 9
    if-eq p1, p0, :cond_3

    .line 10
    .line 11
    const/16 p0, 0xa0

    .line 12
    .line 13
    if-eq p1, p0, :cond_3

    .line 14
    .line 15
    const/16 p0, 0x3d

    .line 16
    .line 17
    if-ne p1, p0, :cond_1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/16 p0, 0x43

    .line 21
    .line 22
    if-eq p1, p0, :cond_3

    .line 23
    .line 24
    const/16 p0, 0x70

    .line 25
    .line 26
    if-ne p1, p0, :cond_2

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    const/4 p0, 0x0

    .line 30
    return p0

    .line 31
    :cond_3
    :goto_0
    return p2
.end method

.method private synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    .line 3
    .line 4
    if-nez v1, :cond_0

    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    invoke-static {v1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    .line 13
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    .line 14
    .line 15
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {p0, p1}, Landroid/view/KeyCharacterMap;->getEvents([C)[Landroid/view/KeyEvent;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    array-length p1, p0

    .line 30
    if-nez p1, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    return-object p0

    .line 34
    :catch_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 0

    .line 1
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoEditable;->isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    return-object p2
.end method

.method private static translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 4

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoEditable;->areSonyXperiaGamepadKeysSwapped()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x4

    .line 6
    const/16 v2, 0x60

    .line 7
    .line 8
    const/16 v3, 0x61

    .line 9
    .line 10
    if-eq p0, v1, :cond_2

    .line 11
    .line 12
    const/16 v1, 0x17

    .line 13
    .line 14
    if-eq p0, v1, :cond_0

    .line 15
    .line 16
    return-object p1

    .line 17
    :cond_0
    if-eqz v0, :cond_3

    .line 18
    .line 19
    :cond_1
    move v2, v3

    .line 20
    goto :goto_0

    .line 21
    :cond_2
    if-eqz v0, :cond_1

    .line 22
    .line 23
    :cond_3
    :goto_0
    new-instance p0, Landroid/view/KeyEvent;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    invoke-direct {p0, p1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 30
    .line 31
    .line 32
    return-object p0
.end method


# virtual methods
.method public append(C)Landroid/text/Editable;
    .locals 7

    .line 29
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 8
    .line 9
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v5, 0x0

    .line 14
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 15
    .line 16
    .line 17
    move-result v6

    .line 18
    move-object v1, p0

    .line 19
    move-object v4, p1

    .line 20
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 28
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(C)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0

    .line 26
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public charAt(I)C
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public clear()V
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 4
    .line 5
    .line 6
    move-result v3

    .line 7
    const/4 v5, 0x0

    .line 8
    const/4 v6, 0x0

    .line 9
    const/4 v2, 0x0

    .line 10
    const-string v4, ""

    .line 11
    .line 12
    move-object v1, p0

    .line 13
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public clearSpans()V
    .locals 2

    .line 1
    const-string v0, "GeckoEditable"

    .line 2
    .line 3
    const-string v1, "selection cleared with clearSpans()"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public delete(II)Landroid/text/Editable;
    .locals 6

    .line 1
    const/4 v4, 0x0

    .line 2
    const/4 v5, 0x0

    .line 3
    const-string v3, ""

    .line 4
    .line 5
    move-object v0, p0

    .line 6
    move v1, p1

    .line 7
    move v2, p2

    .line 8
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public getChars(II[CI)V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    return-object v1

    .line 9
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    return-object v1

    .line 14
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 15
    .line 16
    return-object p0
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSpanEnd(Ljava/lang/Object;)I
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public icNotifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 5

    .line 1
    const/4 v0, -0x1

    .line 2
    if-ne p2, v0, :cond_0

    .line 3
    .line 4
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 5
    .line 6
    if-eqz p1, :cond_8

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    const/4 v1, -0x2

    .line 13
    const/4 v2, 0x1

    .line 14
    if-eq p2, v1, :cond_a

    .line 15
    .line 16
    const/16 v1, 0x8

    .line 17
    .line 18
    const/4 v3, 0x2

    .line 19
    const/4 v4, 0x0

    .line 20
    if-eq p2, v1, :cond_7

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    if-eq p2, v2, :cond_2

    .line 24
    .line 25
    if-ne p2, v3, :cond_1

    .line 26
    .line 27
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 28
    .line 29
    if-eqz p1, :cond_6

    .line 30
    .line 31
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 32
    .line 33
    invoke-direct {p0, v2, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const-string p0, "Invalid notifyIME type: "

    .line 38
    .line 39
    invoke-static {p2, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_2
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 48
    .line 49
    if-eqz v3, :cond_3

    .line 50
    .line 51
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->cancel()V

    .line 52
    .line 53
    .line 54
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 55
    .line 56
    :cond_3
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 57
    .line 58
    if-eqz v3, :cond_4

    .line 59
    .line 60
    invoke-direct {p0, v2, v4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 61
    .line 62
    .line 63
    :cond_4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 64
    .line 65
    iput-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 66
    .line 67
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 68
    .line 69
    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 70
    .line 71
    .line 72
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 73
    .line 74
    if-nez p1, :cond_5

    .line 75
    .line 76
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_5
    invoke-direct {p0, v4, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 80
    .line 81
    .line 82
    :cond_6
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 83
    .line 84
    if-eqz p0, :cond_8

    .line 85
    .line 86
    invoke-interface {p0, p2}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIME(I)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 91
    .line 92
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    if-eqz p1, :cond_9

    .line 101
    .line 102
    :cond_8
    return-void

    .line 103
    :cond_9
    invoke-direct {p0, v3, v4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :cond_a
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 108
    .line 109
    invoke-virtual {p0, v2, p1}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 110
    .line 111
    .line 112
    return-void
.end method

.method public icNotifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p2, :cond_0

    .line 3
    .line 4
    const-string v1, "date"

    .line 5
    .line 6
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    const-string v1, "time"

    .line 13
    .line 14
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_1

    .line 19
    .line 20
    const-string v1, "month"

    .line 21
    .line 22
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_1

    .line 27
    .line 28
    const-string v1, "week"

    .line 29
    .line 30
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-nez v1, :cond_1

    .line 35
    .line 36
    const-string v1, "datetime-local"

    .line 37
    .line 38
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-nez v1, :cond_1

    .line 43
    .line 44
    :cond_0
    if-eqz p3, :cond_2

    .line 45
    .line 46
    const-string v1, "none"

    .line 47
    .line 48
    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-eqz v1, :cond_2

    .line 53
    .line 54
    :cond_1
    move p1, v0

    .line 55
    :cond_2
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 56
    .line 57
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 58
    .line 59
    const-string v2, ""

    .line 60
    .line 61
    if-nez p2, :cond_3

    .line 62
    .line 63
    move-object v3, v2

    .line 64
    goto :goto_0

    .line 65
    :cond_3
    move-object v3, p2

    .line 66
    :goto_0
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 67
    .line 68
    if-nez p3, :cond_4

    .line 69
    .line 70
    move-object v3, v2

    .line 71
    goto :goto_1

    .line 72
    :cond_4
    move-object v3, p3

    .line 73
    :goto_1
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 74
    .line 75
    if-nez p4, :cond_5

    .line 76
    .line 77
    move-object v3, v2

    .line 78
    goto :goto_2

    .line 79
    :cond_5
    move-object v3, p4

    .line 80
    :goto_2
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 81
    .line 82
    if-nez p5, :cond_6

    .line 83
    .line 84
    move-object p5, v2

    .line 85
    :cond_6
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 86
    .line 87
    iput-boolean p6, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 88
    .line 89
    iput p7, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 90
    .line 91
    move-object p5, p4

    .line 92
    move-object p4, p3

    .line 93
    move-object p3, p2

    .line 94
    move p2, p1

    .line 95
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 96
    .line 97
    move p6, p7

    .line 98
    if-eqz p1, :cond_7

    .line 99
    .line 100
    invoke-interface/range {p1 .. p6}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 101
    .line 102
    .line 103
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 104
    .line 105
    if-nez p1, :cond_8

    .line 106
    .line 107
    goto :goto_3

    .line 108
    :cond_8
    and-int/lit8 p1, p6, 0x4

    .line 109
    .line 110
    const/4 p3, 0x2

    .line 111
    const/4 p4, 0x1

    .line 112
    if-eqz p1, :cond_c

    .line 113
    .line 114
    if-eq v1, p4, :cond_9

    .line 115
    .line 116
    if-ne v1, p3, :cond_a

    .line 117
    .line 118
    :cond_9
    if-eqz p2, :cond_b

    .line 119
    .line 120
    :cond_a
    if-nez v1, :cond_c

    .line 121
    .line 122
    if-eq p2, p4, :cond_b

    .line 123
    .line 124
    if-ne p2, p3, :cond_c

    .line 125
    .line 126
    :cond_b
    invoke-direct {p0, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :cond_c
    if-nez p2, :cond_d

    .line 131
    .line 132
    goto :goto_3

    .line 133
    :cond_d
    const/4 p1, -0x1

    .line 134
    if-ne v1, p1, :cond_e

    .line 135
    .line 136
    invoke-direct {p0, v0, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 137
    .line 138
    .line 139
    return-void

    .line 140
    :cond_e
    if-eqz v1, :cond_f

    .line 141
    .line 142
    invoke-direct {p0, p3, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 143
    .line 144
    .line 145
    :cond_f
    :goto_3
    return-void
.end method

.method public icSyncShadowText()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 7
    .line 8
    if-nez v0, :cond_2

    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-nez v0, :cond_1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 21
    .line 22
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 23
    .line 24
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 25
    .line 26
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 32
    .line 33
    return-void
.end method

.method public insert(ILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    .line 1
    const/4 v4, 0x0

    .line 2
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    .line 3
    .line 4
    .line 5
    move-result v5

    .line 6
    move v2, p1

    .line 7
    move-object v0, p0

    .line 8
    move v1, p1

    .line 9
    move-object v3, p2

    .line 10
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 6

    move v2, p1

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .line 15
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public insertImage([BLjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    :try_start_0
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :catch_0
    move-exception p0

    .line 11
    const-string p1, "GeckoEditable"

    .line 12
    .line 13
    const-string p2, "Remote call to insert image failed"

    .line 14
    .line 15
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-class v0, Landroid/text/Editable;

    .line 6
    .line 7
    if-eq p1, v0, :cond_1

    .line 8
    .line 9
    const-class v0, Ljava/lang/Appendable;

    .line 10
    .line 11
    if-eq p1, v0, :cond_1

    .line 12
    .line 13
    const-class v0, Landroid/text/Spannable;

    .line 14
    .line 15
    if-ne p1, v0, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :cond_1
    :goto_0
    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public length()I
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 7

    .line 1
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    const/4 v0, -0x3

    .line 6
    if-ne p2, v0, :cond_1

    .line 7
    .line 8
    monitor-enter p0

    .line 9
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    if-eq p1, v2, :cond_0

    .line 14
    .line 15
    invoke-interface {p1}, Landroid/os/IBinder;->pingBinder()Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    const-string p1, "GeckoEditable"

    .line 22
    .line 23
    const-string p2, "Already focused"

    .line 24
    .line 25
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return-void

    .line 30
    :catchall_0
    move-exception v0

    .line 31
    move-object p1, v0

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    throw p1

    .line 39
    :cond_1
    const/4 v0, -0x2

    .line 40
    if-ne p2, v0, :cond_2

    .line 41
    .line 42
    sget-object v0, Lux0;->d:Lorg/mozilla/gecko/GeckoThread;

    .line 43
    .line 44
    invoke-static {v0}, Lux0;->b(Ljava/lang/Thread;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_2
    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, v2, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_3

    .line 54
    .line 55
    goto :goto_4

    .line 56
    :cond_3
    :goto_1
    const/4 v0, 0x2

    .line 57
    if-ne p2, v0, :cond_4

    .line 58
    .line 59
    monitor-enter p0

    .line 60
    :try_start_1
    const-string v3, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 61
    .line 62
    const v5, 0x7fffffff

    .line 63
    .line 64
    .line 65
    const/4 v6, 0x0

    .line 66
    const/4 v4, 0x0

    .line 67
    move-object v1, p0

    .line 68
    :try_start_2
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 69
    .line 70
    .line 71
    iget-object p0, v1, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 72
    .line 73
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 74
    .line 75
    .line 76
    const/4 p0, 0x0

    .line 77
    iput-object p0, v1, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 78
    .line 79
    monitor-exit v1

    .line 80
    goto :goto_5

    .line 81
    :catchall_1
    move-exception v0

    .line 82
    :goto_2
    move-object p0, v0

    .line 83
    goto :goto_3

    .line 84
    :catchall_2
    move-exception v0

    .line 85
    move-object v1, p0

    .line 86
    goto :goto_2

    .line 87
    :goto_3
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 88
    throw p0

    .line 89
    :cond_4
    move-object v1, p0

    .line 90
    const/4 p0, -0x1

    .line 91
    if-ne p2, p0, :cond_5

    .line 92
    .line 93
    iget-object p0, v1, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 94
    .line 95
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    check-cast p0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 100
    .line 101
    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoEditable;->geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 102
    .line 103
    .line 104
    iget-object p0, v1, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 105
    .line 106
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 107
    .line 108
    .line 109
    move-result p0

    .line 110
    if-nez p0, :cond_5

    .line 111
    .line 112
    :goto_4
    return-void

    .line 113
    :cond_5
    :goto_5
    iget-object p0, v1, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 114
    .line 115
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$4;

    .line 116
    .line 117
    invoke-direct {v0, v1, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$4;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    .line 122
    .line 123
    return-void
.end method

.method public notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 9

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 2
    .line 3
    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eq p1, v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 18
    .line 19
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$5;

    .line 20
    .line 21
    move-object v1, p0

    .line 22
    move v2, p2

    .line 23
    move-object v3, p3

    .line 24
    move-object v4, p4

    .line 25
    move-object v5, p5

    .line 26
    move-object v6, p6

    .line 27
    move/from16 v7, p7

    .line 28
    .line 29
    move/from16 v8, p8

    .line 30
    .line 31
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$5;-><init>(Lorg/mozilla/geckoview/GeckoEditable;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)V
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v2, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 6
    .line 7
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 14
    .line 15
    iget-boolean v7, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 16
    .line 17
    iget v8, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 18
    .line 19
    const/4 v9, 0x1

    .line 20
    iput-boolean v9, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 21
    .line 22
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 23
    .line 24
    const/4 v10, 0x0

    .line 25
    iput-object v10, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 26
    .line 27
    const-string v10, "none"

    .line 28
    .line 29
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v11

    .line 33
    const/4 v12, 0x0

    .line 34
    if-eqz v11, :cond_0

    .line 35
    .line 36
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 37
    .line 38
    invoke-virtual {v0, v9, v12}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    if-nez v2, :cond_1

    .line 43
    .line 44
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 45
    .line 46
    invoke-virtual {v0, v12, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_1
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 51
    .line 52
    const/4 v14, 0x3

    .line 53
    const/4 v12, 0x2

    .line 54
    if-eq v2, v12, :cond_2

    .line 55
    .line 56
    const-string v9, "password"

    .line 57
    .line 58
    invoke-virtual {v9, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    if-eqz v9, :cond_3

    .line 63
    .line 64
    :cond_2
    const/16 v17, 0x20

    .line 65
    .line 66
    const/16 v18, 0x10

    .line 67
    .line 68
    goto/16 :goto_4

    .line 69
    .line 70
    :cond_3
    const-string v9, "url"

    .line 71
    .line 72
    invoke-virtual {v3, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 73
    .line 74
    .line 75
    move-result v17

    .line 76
    if-nez v17, :cond_e

    .line 77
    .line 78
    const/16 v17, 0x20

    .line 79
    .line 80
    const-string v15, "mozAwesomebar"

    .line 81
    .line 82
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v15

    .line 86
    if-eqz v15, :cond_4

    .line 87
    .line 88
    :goto_0
    const/16 v18, 0x10

    .line 89
    .line 90
    goto/16 :goto_3

    .line 91
    .line 92
    :cond_4
    const-string v15, "email"

    .line 93
    .line 94
    invoke-virtual {v3, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 95
    .line 96
    .line 97
    move-result v18

    .line 98
    if-eqz v18, :cond_5

    .line 99
    .line 100
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 101
    .line 102
    or-int/lit8 v9, v9, 0x20

    .line 103
    .line 104
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 105
    .line 106
    const/16 v11, 0x80

    .line 107
    .line 108
    const/16 v18, 0x10

    .line 109
    .line 110
    goto/16 :goto_5

    .line 111
    .line 112
    :cond_5
    const/16 v18, 0x10

    .line 113
    .line 114
    const-string v13, "tel"

    .line 115
    .line 116
    invoke-virtual {v3, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 117
    .line 118
    .line 119
    move-result v19

    .line 120
    if-eqz v19, :cond_6

    .line 121
    .line 122
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 123
    .line 124
    :goto_1
    const/16 v11, 0x80

    .line 125
    .line 126
    goto/16 :goto_5

    .line 127
    .line 128
    :cond_6
    const-string v11, "number"

    .line 129
    .line 130
    invoke-virtual {v3, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 131
    .line 132
    .line 133
    move-result v11

    .line 134
    const/16 v12, 0x2002

    .line 135
    .line 136
    if-nez v11, :cond_d

    .line 137
    .line 138
    const-string v11, "range"

    .line 139
    .line 140
    invoke-virtual {v3, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 141
    .line 142
    .line 143
    move-result v11

    .line 144
    if-eqz v11, :cond_7

    .line 145
    .line 146
    goto :goto_2

    .line 147
    :cond_7
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    move-result v11

    .line 151
    if-eqz v11, :cond_8

    .line 152
    .line 153
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_8
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    move-result v9

    .line 160
    if-eqz v9, :cond_9

    .line 161
    .line 162
    const/16 v9, 0x11

    .line 163
    .line 164
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 165
    .line 166
    goto :goto_1

    .line 167
    :cond_9
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    move-result v9

    .line 171
    if-eqz v9, :cond_a

    .line 172
    .line 173
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 174
    .line 175
    or-int/lit8 v9, v9, 0x20

    .line 176
    .line 177
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 178
    .line 179
    goto :goto_1

    .line 180
    :cond_a
    const-string v9, "numeric"

    .line 181
    .line 182
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    move-result v9

    .line 186
    if-eqz v9, :cond_b

    .line 187
    .line 188
    const/4 v9, 0x2

    .line 189
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 190
    .line 191
    goto :goto_1

    .line 192
    :cond_b
    const-string v9, "decimal"

    .line 193
    .line 194
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    if-eqz v9, :cond_c

    .line 199
    .line 200
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 201
    .line 202
    goto :goto_1

    .line 203
    :cond_c
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 204
    .line 205
    const v11, 0x400a0

    .line 206
    .line 207
    .line 208
    or-int/2addr v9, v11

    .line 209
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 210
    .line 211
    goto :goto_1

    .line 212
    :cond_d
    :goto_2
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 213
    .line 214
    goto :goto_1

    .line 215
    :cond_e
    const/16 v17, 0x20

    .line 216
    .line 217
    goto/16 :goto_0

    .line 218
    .line 219
    :goto_3
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 220
    .line 221
    or-int/lit8 v9, v9, 0x10

    .line 222
    .line 223
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 224
    .line 225
    goto :goto_1

    .line 226
    :goto_4
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 227
    .line 228
    const/16 v11, 0x80

    .line 229
    .line 230
    or-int/2addr v9, v11

    .line 231
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 232
    .line 233
    :goto_5
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 234
    .line 235
    and-int/lit16 v12, v9, 0xff0

    .line 236
    .line 237
    if-eq v12, v11, :cond_f

    .line 238
    .line 239
    move/from16 v11, v18

    .line 240
    .line 241
    if-eq v12, v11, :cond_f

    .line 242
    .line 243
    move/from16 v11, v17

    .line 244
    .line 245
    if-ne v12, v11, :cond_10

    .line 246
    .line 247
    :cond_f
    const/4 v7, 0x0

    .line 248
    :cond_10
    if-eqz v7, :cond_11

    .line 249
    .line 250
    and-int/lit8 v7, v9, 0xf

    .line 251
    .line 252
    const/4 v11, 0x1

    .line 253
    if-ne v7, v11, :cond_11

    .line 254
    .line 255
    const v7, 0x8000

    .line 256
    .line 257
    .line 258
    or-int/2addr v7, v9

    .line 259
    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 260
    .line 261
    :cond_11
    const-string v7, "characters"

    .line 262
    .line 263
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v7

    .line 267
    if-eqz v7, :cond_12

    .line 268
    .line 269
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 270
    .line 271
    or-int/lit16 v4, v4, 0x1000

    .line 272
    .line 273
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 274
    .line 275
    goto :goto_6

    .line 276
    :cond_12
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v7

    .line 280
    if-eqz v7, :cond_13

    .line 281
    .line 282
    goto :goto_6

    .line 283
    :cond_13
    const-string v7, "sentences"

    .line 284
    .line 285
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    move-result v7

    .line 289
    if-eqz v7, :cond_14

    .line 290
    .line 291
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 292
    .line 293
    or-int/lit16 v4, v4, 0x4000

    .line 294
    .line 295
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 296
    .line 297
    goto :goto_6

    .line 298
    :cond_14
    const-string v7, "words"

    .line 299
    .line 300
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    move-result v6

    .line 304
    if-eqz v6, :cond_15

    .line 305
    .line 306
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 307
    .line 308
    or-int/lit16 v4, v4, 0x2000

    .line 309
    .line 310
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 311
    .line 312
    goto :goto_6

    .line 313
    :cond_15
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 314
    .line 315
    .line 316
    move-result v4

    .line 317
    if-nez v4, :cond_16

    .line 318
    .line 319
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 320
    .line 321
    const/high16 v6, 0x40000

    .line 322
    .line 323
    and-int/2addr v4, v6

    .line 324
    if-eqz v4, :cond_16

    .line 325
    .line 326
    const-string v4, "text"

    .line 327
    .line 328
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 329
    .line 330
    .line 331
    move-result v4

    .line 332
    if-nez v4, :cond_16

    .line 333
    .line 334
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 335
    .line 336
    or-int/lit16 v4, v4, 0x4000

    .line 337
    .line 338
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 339
    .line 340
    :cond_16
    :goto_6
    const-string v4, "enter"

    .line 341
    .line 342
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 343
    .line 344
    .line 345
    move-result v4

    .line 346
    if-eqz v4, :cond_17

    .line 347
    .line 348
    const/4 v11, 0x1

    .line 349
    iput v11, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 350
    .line 351
    move/from16 v16, v11

    .line 352
    .line 353
    goto/16 :goto_9

    .line 354
    .line 355
    :cond_17
    const-string v4, "go"

    .line 356
    .line 357
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v4

    .line 361
    if-eqz v4, :cond_19

    .line 362
    .line 363
    const/4 v9, 0x2

    .line 364
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 365
    .line 366
    :cond_18
    :goto_7
    const/16 v16, 0x1

    .line 367
    .line 368
    goto :goto_9

    .line 369
    :cond_19
    const-string v4, "done"

    .line 370
    .line 371
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    move-result v4

    .line 375
    if-eqz v4, :cond_1a

    .line 376
    .line 377
    const/4 v4, 0x6

    .line 378
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 379
    .line 380
    goto :goto_7

    .line 381
    :cond_1a
    const-string v4, "next"

    .line 382
    .line 383
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    move-result v4

    .line 387
    const/4 v6, 0x5

    .line 388
    if-eqz v4, :cond_1b

    .line 389
    .line 390
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 391
    .line 392
    goto :goto_7

    .line 393
    :cond_1b
    const-string v4, "previous"

    .line 394
    .line 395
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 396
    .line 397
    .line 398
    move-result v4

    .line 399
    if-eqz v4, :cond_1c

    .line 400
    .line 401
    const/4 v4, 0x7

    .line 402
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 403
    .line 404
    goto :goto_7

    .line 405
    :cond_1c
    const-string v4, "search"

    .line 406
    .line 407
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 408
    .line 409
    .line 410
    move-result v7

    .line 411
    if-nez v7, :cond_20

    .line 412
    .line 413
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 414
    .line 415
    .line 416
    move-result v4

    .line 417
    if-eqz v4, :cond_1d

    .line 418
    .line 419
    goto :goto_8

    .line 420
    :cond_1d
    const-string v4, "send"

    .line 421
    .line 422
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 423
    .line 424
    .line 425
    move-result v4

    .line 426
    if-eqz v4, :cond_1e

    .line 427
    .line 428
    const/4 v4, 0x4

    .line 429
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 430
    .line 431
    goto :goto_7

    .line 432
    :cond_1e
    const-string v4, "maybenext"

    .line 433
    .line 434
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 435
    .line 436
    .line 437
    move-result v4

    .line 438
    if-eqz v4, :cond_1f

    .line 439
    .line 440
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 441
    .line 442
    goto :goto_7

    .line 443
    :cond_1f
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 444
    .line 445
    .line 446
    move-result v4

    .line 447
    if-lez v4, :cond_18

    .line 448
    .line 449
    iput-object v5, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 450
    .line 451
    goto :goto_7

    .line 452
    :cond_20
    :goto_8
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 453
    .line 454
    goto :goto_7

    .line 455
    :goto_9
    and-int/lit8 v4, v8, 0x1

    .line 456
    .line 457
    if-eqz v4, :cond_21

    .line 458
    .line 459
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 460
    .line 461
    const/high16 v5, 0x1000000

    .line 462
    .line 463
    or-int/2addr v4, v5

    .line 464
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 465
    .line 466
    :cond_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 467
    .line 468
    .line 469
    move-result v3

    .line 470
    if-nez v3, :cond_22

    .line 471
    .line 472
    const-string v3, "image/jpeg"

    .line 473
    .line 474
    const-string v4, "image/png"

    .line 475
    .line 476
    const-string v5, "image/gif"

    .line 477
    .line 478
    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    .line 479
    .line 480
    .line 481
    move-result-object v3

    .line 482
    iput-object v3, v1, Landroid/view/inputmethod/EditorInfo;->contentMimeTypes:[Ljava/lang/String;

    .line 483
    .line 484
    :cond_22
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 485
    .line 486
    const/16 v4, 0x1e

    .line 487
    .line 488
    if-lt v3, v4, :cond_23

    .line 489
    .line 490
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 491
    .line 492
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 493
    .line 494
    .line 495
    move-result-object v3

    .line 496
    invoke-static {v3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 497
    .line 498
    .line 499
    move-result v4

    .line 500
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 501
    .line 502
    invoke-static {v3}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 503
    .line 504
    .line 505
    move-result v4

    .line 506
    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 507
    .line 508
    invoke-virtual {v1, v3}, Landroid/view/inputmethod/EditorInfo;->setInitialSurroundingText(Ljava/lang/CharSequence;)V

    .line 509
    .line 510
    .line 511
    :cond_23
    const/4 v1, 0x0

    .line 512
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 513
    .line 514
    .line 515
    return-void
.end method

.method public onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 3
    .line 4
    .line 5
    move-result p1

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$9;

    .line 12
    .line 13
    invoke-direct {v0, p0, p2}, Lorg/mozilla/geckoview/GeckoEditable$9;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/KeyEvent;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 3
    .line 4
    .line 5
    move-result p0

    .line 6
    return p0
.end method

.method public onKeyLongPress(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public onKeyMultiple(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    if-nez p2, :cond_3

    .line 4
    .line 5
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getCharacters()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    move p3, v1

    .line 10
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 11
    .line 12
    .line 13
    move-result p4

    .line 14
    if-ge p3, p4, :cond_2

    .line 15
    .line 16
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    .line 17
    .line 18
    .line 19
    move-result p4

    .line 20
    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoEditable;->getCharKeyEvent(C)Landroid/view/KeyEvent;

    .line 21
    .line 22
    .line 23
    move-result-object p4

    .line 24
    invoke-direct {p0, p1, v1, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-eqz v2, :cond_1

    .line 29
    .line 30
    invoke-direct {p0, p1, v0, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 31
    .line 32
    .line 33
    move-result p4

    .line 34
    if-nez p4, :cond_0

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_0
    add-int/lit8 p3, p3, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    :goto_1
    return v1

    .line 41
    :cond_2
    return v0

    .line 42
    :cond_3
    move v2, v1

    .line 43
    :goto_2
    if-ge v2, p3, :cond_6

    .line 44
    .line 45
    invoke-direct {p0, p1, v1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_5

    .line 50
    .line 51
    invoke-direct {p0, p1, v0, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-nez v3, :cond_4

    .line 56
    .line 57
    goto :goto_3

    .line 58
    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_5
    :goto_3
    return v1

    .line 62
    :cond_6
    return v0
.end method

.method public onKeyPreIme(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 3
    .line 4
    .line 5
    move-result p0

    .line 6
    return p0
.end method

.method public onSelectionChange(Landroid/os/IBinder;IIZ)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 3
    .line 4
    .line 5
    move-result p1

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    goto :goto_1

    .line 9
    :cond_0
    if-eq p2, p3, :cond_1

    .line 10
    .line 11
    if-nez p4, :cond_1

    .line 12
    .line 13
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 14
    .line 15
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 16
    .line 17
    if-eqz p1, :cond_2

    .line 18
    .line 19
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 23
    .line 24
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 25
    .line 26
    .line 27
    :goto_0
    const p1, 0x7fffffff

    .line 28
    .line 29
    .line 30
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 31
    .line 32
    const/4 p1, -0x1

    .line 33
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 34
    .line 35
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 36
    .line 37
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 38
    .line 39
    if-eqz p4, :cond_3

    .line 40
    .line 41
    :goto_1
    return-void

    .line 42
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 43
    .line 44
    new-instance p2, Lorg/mozilla/geckoview/GeckoEditable$8;

    .line 45
    .line 46
    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoEditable$8;-><init>(Lorg/mozilla/geckoview/GeckoEditable;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 3
    .line 4
    .line 5
    move-result p1

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const p1, 0x3fffffff    # 1.9999999f

    .line 10
    .line 11
    .line 12
    if-lt p4, p1, :cond_1

    .line 13
    .line 14
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 17
    .line 18
    .line 19
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 20
    .line 21
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-le p4, p1, :cond_2

    .line 30
    .line 31
    move v1, p1

    .line 32
    goto :goto_0

    .line 33
    :cond_2
    move v1, p4

    .line 34
    :goto_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    add-int/2addr v2, p3

    .line 39
    const-string v3, ""

    .line 40
    .line 41
    if-nez p3, :cond_3

    .line 42
    .line 43
    if-le p4, p1, :cond_3

    .line 44
    .line 45
    if-nez p5, :cond_3

    .line 46
    .line 47
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 48
    .line 49
    invoke-virtual {p3, v0, p1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 50
    .line 51
    .line 52
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 53
    .line 54
    invoke-virtual {p1, v0, v0, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 55
    .line 56
    .line 57
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 58
    .line 59
    const p1, 0x7fffffff

    .line 60
    .line 61
    .line 62
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 63
    .line 64
    const/4 p1, -0x1

    .line 65
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 66
    .line 67
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 68
    .line 69
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 70
    .line 71
    return-void

    .line 72
    :cond_3
    invoke-direct {p0, p3, v1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->geckoIsSameText(IILjava/lang/CharSequence;)Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    const/4 p4, 0x1

    .line 77
    if-nez p1, :cond_7

    .line 78
    .line 79
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 80
    .line 81
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-static {p1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 86
    .line 87
    .line 88
    move-result p5

    .line 89
    invoke-static {p1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 90
    .line 91
    .line 92
    move-result p1

    .line 93
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 94
    .line 95
    if-lt p5, p3, :cond_4

    .line 96
    .line 97
    if-le p5, v1, :cond_5

    .line 98
    .line 99
    :cond_4
    if-lt p1, p3, :cond_6

    .line 100
    .line 101
    if-gt p1, v1, :cond_6

    .line 102
    .line 103
    :cond_5
    move v0, p4

    .line 104
    :cond_6
    or-int p1, v4, v0

    .line 105
    .line 106
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 107
    .line 108
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 109
    .line 110
    invoke-virtual {p1, p3, v1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 111
    .line 112
    .line 113
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 114
    .line 115
    invoke-virtual {p1, p3, p3, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 116
    .line 117
    .line 118
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 119
    .line 120
    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    .line 121
    .line 122
    .line 123
    move-result p1

    .line 124
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 125
    .line 126
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 127
    .line 128
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 129
    .line 130
    .line 131
    move-result p1

    .line 132
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 133
    .line 134
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 135
    .line 136
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    .line 137
    .line 138
    .line 139
    move-result p1

    .line 140
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 141
    .line 142
    return-void

    .line 143
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 144
    .line 145
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object p1

    .line 149
    check-cast p1, Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 150
    .line 151
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 152
    .line 153
    if-nez p2, :cond_8

    .line 154
    .line 155
    if-eqz p1, :cond_9

    .line 156
    .line 157
    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    .line 158
    .line 159
    if-eq p1, p4, :cond_8

    .line 160
    .line 161
    const/4 p2, 0x2

    .line 162
    if-eq p1, p2, :cond_8

    .line 163
    .line 164
    const/4 p2, 0x3

    .line 165
    if-ne p1, p2, :cond_9

    .line 166
    .line 167
    :cond_8
    move v0, p4

    .line 168
    :cond_9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 169
    .line 170
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 171
    .line 172
    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    .line 173
    .line 174
    .line 175
    move-result p1

    .line 176
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 177
    .line 178
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 179
    .line 180
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 181
    .line 182
    .line 183
    move-result p1

    .line 184
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 185
    .line 186
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 187
    .line 188
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    .line 189
    .line 190
    .line 191
    move-result p1

    .line 192
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 193
    .line 194
    return-void
.end method

.method public postToInputConnection(Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    sget-object v0, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    .line 5
    .line 6
    if-eq p1, v0, :cond_1

    .line 7
    .line 8
    sget-object v0, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    .line 9
    .line 10
    if-ne p1, v0, :cond_2

    .line 11
    .line 12
    :cond_1
    const-string v0, "GeckoEditable"

    .line 13
    .line 14
    const-string v1, "selection removed with removeSpan()"

    .line 15
    .line 16
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    :cond_2
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    const/4 v4, 0x0

    .line 121
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p0

    return-object p0
.end method

.method public replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 1
    if-ltz p4, :cond_6

    .line 2
    .line 3
    if-gt p4, p5, :cond_6

    .line 4
    .line 5
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-gt p5, v0, :cond_6

    .line 10
    .line 11
    if-nez p4, :cond_1

    .line 12
    .line 13
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eq p5, v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move-object p4, p3

    .line 21
    goto :goto_1

    .line 22
    :cond_1
    :goto_0
    invoke-interface {p3, p4, p5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 23
    .line 24
    .line 25
    move-result-object p4

    .line 26
    :goto_1
    iget-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 27
    .line 28
    if-eqz p5, :cond_4

    .line 29
    .line 30
    const/4 p5, 0x0

    .line 31
    move-object v1, p4

    .line 32
    :goto_2
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 33
    .line 34
    array-length v0, p4

    .line 35
    if-ge p5, v0, :cond_3

    .line 36
    .line 37
    aget-object v0, p4, p5

    .line 38
    .line 39
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 44
    .line 45
    const/4 v2, 0x0

    .line 46
    move v5, p1

    .line 47
    move v6, p2

    .line 48
    invoke-interface/range {v0 .. v6}, Landroid/text/InputFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    if-eqz p1, :cond_2

    .line 53
    .line 54
    move-object v1, p1

    .line 55
    :cond_2
    add-int/lit8 p5, p5, 0x1

    .line 56
    .line 57
    move p1, v5

    .line 58
    move p2, v6

    .line 59
    goto :goto_2

    .line 60
    :cond_3
    move-object p4, v1

    .line 61
    :cond_4
    move v5, p1

    .line 62
    move v6, p2

    .line 63
    if-ne p4, p3, :cond_5

    .line 64
    .line 65
    new-instance p4, Landroid/text/SpannableString;

    .line 66
    .line 67
    invoke-direct {p4, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 68
    .line 69
    .line 70
    :cond_5
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    .line 71
    .line 72
    .line 73
    move-result p1

    .line 74
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    .line 75
    .line 76
    .line 77
    move-result p2

    .line 78
    invoke-static {p4, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newReplaceText(Ljava/lang/CharSequence;II)Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 83
    .line 84
    .line 85
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 86
    .line 87
    return-object p0

    .line 88
    :cond_6
    const-string p0, " to "

    .line 89
    .line 90
    const-string p1, ", length: "

    .line 91
    .line 92
    const-string p2, "invalid replace offsets: "

    .line 93
    .line 94
    invoke-static {p4, p2, p0, p1, p5}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    const-string p1, "GeckoEditable"

    .line 110
    .line 111
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    const-string p0, "invalid replace offsets"

    .line 115
    .line 116
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    const/4 p0, 0x0

    .line 120
    return-object p0
.end method

.method public requestCursorUpdates(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCursorUpdates(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void

    .line 9
    :catch_0
    move-exception p0

    .line 10
    const-string p1, "GeckoEditable"

    .line 11
    .line 12
    const-string v0, "Remote call failed"

    .line 13
    .line 14
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V
    .locals 5

    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 202
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v1

    .line 203
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object p3

    .line 204
    sget-object v2, Lux0;->a:Ljava/lang/Thread;

    .line 205
    invoke-static {v2}, Lux0;->d(Ljava/lang/Thread;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 206
    :goto_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 207
    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move p1, v4

    goto :goto_1

    :cond_1
    const/4 v3, 0x1

    if-nez p2, :cond_2

    .line 208
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    .line 209
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    :cond_2
    if-ne p2, v3, :cond_3

    .line 210
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    .line 211
    :cond_3
    invoke-interface {v1, p1, v0, p3}, Landroid/text/method/KeyListener;->onKeyOther(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z

    move-result p1

    :goto_1
    if-nez p1, :cond_4

    .line 212
    invoke-static {v0}, Landroid/text/method/MetaKeyKeyListener;->getMetaState(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-direct {p0, p3, p2, v1}, Lorg/mozilla/geckoview/GeckoEditable;->sendKeyEvent(Landroid/view/KeyEvent;II)V

    :cond_4
    if-nez p2, :cond_6

    if-nez p1, :cond_5

    .line 213
    invoke-static {v0}, Landroid/text/method/MetaKeyKeyListener;->adjustMetaAfterKeypress(Landroid/text/Spannable;)V

    .line 214
    :cond_5
    invoke-direct {p0, v4}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    :cond_6
    return-void
.end method

.method public setBatchMode(Z)V
    .locals 6

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_4

    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    if-nez p1, :cond_1

    .line 10
    .line 11
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_1
    move v1, v0

    .line 18
    :goto_0
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 19
    .line 20
    const-string v3, "Remote call failed"

    .line 21
    .line 22
    const-string v4, "GeckoEditable"

    .line 23
    .line 24
    if-eq v2, p1, :cond_4

    .line 25
    .line 26
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 27
    .line 28
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 29
    .line 30
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz p1, :cond_2

    .line 39
    .line 40
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_2
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 44
    .line 45
    if-eqz v5, :cond_4

    .line 46
    .line 47
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 48
    .line 49
    if-eqz v5, :cond_4

    .line 50
    .line 51
    :try_start_0
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    .line 52
    .line 53
    if-nez v5, :cond_3

    .line 54
    .line 55
    if-eqz v2, :cond_5

    .line 56
    .line 57
    :cond_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 58
    .line 59
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    const/4 v5, 0x6

    .line 64
    invoke-direct {p0, v2, v5}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :catch_0
    move-exception v0

    .line 69
    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    .line 71
    .line 72
    :cond_4
    :goto_1
    move v0, v1

    .line 73
    :cond_5
    :goto_2
    if-nez p1, :cond_6

    .line 74
    .line 75
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 76
    .line 77
    if-eqz p1, :cond_6

    .line 78
    .line 79
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    if-eqz p1, :cond_6

    .line 84
    .line 85
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    .line 86
    .line 87
    .line 88
    move-result p1

    .line 89
    if-nez p1, :cond_6

    .line 90
    .line 91
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 92
    .line 93
    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 94
    .line 95
    .line 96
    goto :goto_3

    .line 97
    :catch_1
    move-exception p1

    .line 98
    invoke-static {v4, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    .line 100
    .line 101
    :cond_6
    :goto_3
    if-eqz v0, :cond_7

    .line 102
    .line 103
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 104
    .line 105
    .line 106
    :cond_7
    :goto_4
    return-void
.end method

.method public setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 2
    .line 3
    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 2
    .line 3
    return-void
.end method

.method public setInputConnectionHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$2;

    .line 7
    .line 8
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$2;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 19
    .line 20
    .line 21
    return-object p1
.end method

.method public setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 2
    .line 3
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$1;

    .line 4
    .line 5
    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$1;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 0

    .line 1
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetSpan(Ljava/lang/Object;III)Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "method must be called through mProxy"

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public toggleSoftInput(ZI)V
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 2
    .line 3
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$7;

    .line 4
    .line 5
    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$7;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZI)V

    .line 6
    .line 7
    .line 8
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    .line 3
    .line 4
    .line 5
    move-result p1

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$10;

    .line 12
    .line 13
    invoke-direct {v0, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$10;-><init>(Lorg/mozilla/geckoview/GeckoEditable;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 17
    .line 18
    .line 19
    return-void
.end method
