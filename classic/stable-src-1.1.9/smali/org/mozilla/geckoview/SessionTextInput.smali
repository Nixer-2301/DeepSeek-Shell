.class public final Lorg/mozilla/geckoview/SessionTextInput;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;,
        Lorg/mozilla/geckoview/SessionTextInput$EditableClient;,
        Lorg/mozilla/geckoview/SessionTextInput$EditableListener;,
        Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field static final LOGTAG:Ljava/lang/String; = "GeckoSessionTextInput"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

.field private final mEditable:Lorg/mozilla/geckoview/GeckoEditable;

.field private mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

.field private final mQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 7
    .line 8
    new-instance p2, Lorg/mozilla/geckoview/GeckoEditable;

    .line 9
    .line 10
    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/GeckoEditable;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    sget-object v0, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->INSTANCE:Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 11
    .line 12
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 13
    .line 14
    return-object p0
.end method

.method public declared-synchronized getHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getHandler(Landroid/os/Handler;)Landroid/os/Handler;

    .line 7
    .line 8
    .line 9
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    monitor-exit p0

    .line 11
    return-object p1

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    monitor-exit p0

    .line 15
    return-object p1

    .line 16
    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 17
    throw p1
.end method

.method public getView()Landroid/view/View;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-interface {p0}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getView()Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method

.method public declared-synchronized onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 8
    .line 9
    iget-object v1, v0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 10
    .line 11
    iget-object v0, v0, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 12
    .line 13
    invoke-interface {v1, v0}, Lch0;->isAtLeast(Lch0;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 20
    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    .line 25
    .line 26
    .line 27
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    monitor-exit p0

    .line 29
    return-object p1

    .line 30
    :catchall_0
    move-exception p1

    .line 31
    goto :goto_1

    .line 32
    :cond_1
    :goto_0
    monitor-exit p0

    .line 33
    const/4 p0, 0x0

    .line 34
    return-object p0

    .line 35
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    throw p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyLongPress(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyMultiple(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyPreIme(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    iget-object v1, v0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 4
    .line 5
    iget-object v0, v0, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 6
    .line 7
    invoke-interface {v1, v0}, Lch0;->isAtLeast(Lch0;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 14
    .line 15
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachEditable(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 20
    .line 21
    const-string v3, "attachEditable"

    .line 22
    .line 23
    const-class v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 24
    .line 25
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 26
    .line 27
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    monitor-enter v1

    .line 32
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    iget-object v6, v1, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 37
    .line 38
    move-object v4, p1

    .line 39
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/gecko/NativeQueue;->d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    monitor-exit v1

    .line 43
    return-void

    .line 44
    :catchall_0
    move-exception v0

    .line 45
    move-object p0, v0

    .line 46
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    throw p0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 5
    .line 6
    return-void
.end method

.method public declared-synchronized setView(Landroid/view/View;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {}, Lux0;->c()V

    .line 3
    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :catchall_0
    move-exception p1

    .line 12
    goto :goto_1

    .line 13
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-interface {v0}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getView()Landroid/view/View;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    if-eq v0, p1, :cond_2

    .line 22
    .line 23
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 24
    .line 25
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 26
    .line 27
    invoke-static {v0, p1, v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->create(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 32
    .line 33
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 34
    .line 35
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 36
    .line 37
    check-cast v0, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 38
    .line 39
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    monitor-exit p0

    .line 43
    return-void

    .line 44
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    throw p1
.end method
