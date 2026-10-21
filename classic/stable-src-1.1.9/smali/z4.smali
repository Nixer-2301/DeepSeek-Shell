.class public final Lz4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/Window$Callback;


# instance fields
.field public final c:Landroid/view/Window$Callback;

.field public j:Z

.field public k:Z

.field public l:Z

.field public final synthetic m:Lf5;


# direct methods
.method public constructor <init>(Lf5;Landroid/view/Window$Callback;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lz4;->m:Lf5;

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    iput-object p2, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "Window callback may not be null"

    .line 12
    .line 13
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    throw p0
.end method


# virtual methods
.method public final a(Landroid/view/Window$Callback;)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lz4;->j:Z

    .line 4
    .line 5
    invoke-interface {p1}, Landroid/view/Window$Callback;->onContentChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    .line 7
    .line 8
    iput-boolean v1, p0, Lz4;->j:Z

    .line 9
    .line 10
    return-void

    .line 11
    :catchall_0
    move-exception p1

    .line 12
    iput-boolean v1, p0, Lz4;->j:Z

    .line 13
    .line 14
    throw p1
.end method

.method public final b(ILandroid/view/Menu;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final c(ILandroid/view/Menu;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final d(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-static {p0, p1, p2, p3}, Lr41;->a(Landroid/view/Window$Callback;Ljava/util/List;Landroid/view/Menu;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lz4;->k:Z

    .line 2
    .line 3
    iget-object v1, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    iget-object p0, p0, Lz4;->m:Lf5;

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lf5;->k(Landroid/view/KeyEvent;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_2

    .line 19
    .line 20
    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-eqz p0, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    const/4 p0, 0x0

    .line 28
    return p0

    .line 29
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 30
    return p0
.end method

.method public final dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-nez v0, :cond_8

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    iget-object p0, p0, Lz4;->m:Lf5;

    .line 15
    .line 16
    invoke-virtual {p0}, Lf5;->r()Lv41;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const/4 v3, 0x0

    .line 21
    if-eqz v2, :cond_4

    .line 22
    .line 23
    iget-object v2, v2, Lv41;->i:Lu41;

    .line 24
    .line 25
    if-nez v2, :cond_1

    .line 26
    .line 27
    :cond_0
    move v0, v3

    .line 28
    goto :goto_1

    .line 29
    :cond_1
    iget-object v2, v2, Lu41;->l:Lhe0;

    .line 30
    .line 31
    if-eqz v2, :cond_0

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    invoke-static {v4}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    invoke-virtual {v4}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    if-eq v4, v1, :cond_2

    .line 46
    .line 47
    move v4, v1

    .line 48
    goto :goto_0

    .line 49
    :cond_2
    move v4, v3

    .line 50
    :goto_0
    invoke-virtual {v2, v4}, Lhe0;->setQwertyMode(Z)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2, v0, p1, v3}, Lhe0;->performShortcut(ILandroid/view/KeyEvent;I)Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    :goto_1
    if-eqz v0, :cond_4

    .line 58
    .line 59
    :cond_3
    :goto_2
    move p0, v1

    .line 60
    goto :goto_3

    .line 61
    :cond_4
    iget-object v0, p0, Lf5;->N:Le5;

    .line 62
    .line 63
    if-eqz v0, :cond_5

    .line 64
    .line 65
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    invoke-virtual {p0, v0, v2, p1}, Lf5;->v(Le5;ILandroid/view/KeyEvent;)Z

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    if-eqz v0, :cond_5

    .line 74
    .line 75
    iget-object p0, p0, Lf5;->N:Le5;

    .line 76
    .line 77
    if-eqz p0, :cond_3

    .line 78
    .line 79
    iput-boolean v1, p0, Le5;->l:Z

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_5
    iget-object v0, p0, Lf5;->N:Le5;

    .line 83
    .line 84
    if-nez v0, :cond_6

    .line 85
    .line 86
    invoke-virtual {p0, v3}, Lf5;->q(I)Le5;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-virtual {p0, v0, p1}, Lf5;->w(Le5;Landroid/view/KeyEvent;)Z

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    invoke-virtual {p0, v0, v2, p1}, Lf5;->v(Le5;ILandroid/view/KeyEvent;)Z

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    iput-boolean v3, v0, Le5;->k:Z

    .line 102
    .line 103
    if-eqz p0, :cond_6

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_6
    move p0, v3

    .line 107
    :goto_3
    if-eqz p0, :cond_7

    .line 108
    .line 109
    goto :goto_4

    .line 110
    :cond_7
    return v3

    .line 111
    :cond_8
    :goto_4
    return v1
.end method

.method public final dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onActionModeFinished(Landroid/view/ActionMode;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onActionModeStarted(Landroid/view/ActionMode;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/Window$Callback;->onAttachedToWindow()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onContentChanged()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lz4;->j:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 6
    .line 7
    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public final onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    instance-of v0, p2, Lhe0;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 10
    .line 11
    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method

.method public final onCreatePanelView(I)Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/Window$Callback;->onDetachedFromWindow()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Lz4;->b(ILandroid/view/Menu;)Z

    .line 2
    .line 3
    .line 4
    const/16 p2, 0x6c

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    if-ne p1, p2, :cond_2

    .line 8
    .line 9
    iget-object p0, p0, Lz4;->m:Lf5;

    .line 10
    .line 11
    invoke-virtual {p0}, Lf5;->r()Lv41;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-eqz p0, :cond_2

    .line 16
    .line 17
    iget-object p1, p0, Lv41;->m:Ljava/util/ArrayList;

    .line 18
    .line 19
    iget-boolean p2, p0, Lv41;->l:Z

    .line 20
    .line 21
    if-ne v0, p2, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    iput-boolean v0, p0, Lv41;->l:Z

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    if-gtz p0, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 p0, 0x0

    .line 34
    invoke-static {p0, p1}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    throw p0

    .line 39
    :cond_2
    :goto_0
    return v0
.end method

.method public final onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lz4;->l:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 6
    .line 7
    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-virtual {p0, p1, p2}, Lz4;->c(ILandroid/view/Menu;)V

    .line 12
    .line 13
    .line 14
    const/16 p2, 0x6c

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iget-object p0, p0, Lz4;->m:Lf5;

    .line 18
    .line 19
    if-ne p1, p2, :cond_3

    .line 20
    .line 21
    invoke-virtual {p0}, Lf5;->r()Lv41;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    if-eqz p0, :cond_4

    .line 26
    .line 27
    iget-object p1, p0, Lv41;->m:Ljava/util/ArrayList;

    .line 28
    .line 29
    iget-boolean p2, p0, Lv41;->l:Z

    .line 30
    .line 31
    if-nez p2, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    iput-boolean v0, p0, Lv41;->l:Z

    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-gtz p0, :cond_2

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    invoke-static {v0, p1}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    throw p0

    .line 48
    :cond_3
    if-nez p1, :cond_4

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Lf5;->q(I)Le5;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    iget-boolean p2, p1, Le5;->m:Z

    .line 55
    .line 56
    if-eqz p2, :cond_4

    .line 57
    .line 58
    invoke-virtual {p0, p1, v0}, Lf5;->j(Le5;Z)V

    .line 59
    .line 60
    .line 61
    :cond_4
    :goto_0
    return-void
.end method

.method public final onPointerCaptureChanged(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-static {p0, p1}, Ls41;->a(Landroid/view/Window$Callback;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 3

    .line 1
    instance-of v0, p3, Lhe0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lhe0;

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    const/4 v1, 0x0

    .line 11
    if-nez p1, :cond_1

    .line 12
    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    return v1

    .line 16
    :cond_1
    if-eqz v0, :cond_2

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    iput-boolean v2, v0, Lhe0;->x:Z

    .line 20
    .line 21
    :cond_2
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 22
    .line 23
    invoke-interface {p0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz v0, :cond_3

    .line 28
    .line 29
    iput-boolean v1, v0, Lhe0;->x:Z

    .line 30
    .line 31
    :cond_3
    return p0
.end method

.method public final onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lz4;->m:Lf5;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Lf5;->q(I)Le5;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object v0, v0, Le5;->h:Lhe0;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, p1, v0, p3}, Lz4;->d(Ljava/util/List;Landroid/view/Menu;I)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lz4;->d(Ljava/util/List;Landroid/view/Menu;I)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final onSearchRequested()Z
    .locals 0

    .line 8
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    invoke-interface {p0}, Landroid/view/Window$Callback;->onSearchRequested()Z

    move-result p0

    return p0
.end method

.method public final onSearchRequested(Landroid/view/SearchEvent;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lq41;->a(Landroid/view/Window$Callback;Landroid/view/SearchEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onWindowFocusChanged(Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 0

    .line 480
    const/4 p0, 0x0

    return-object p0
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 8

    .line 1
    iget-object v0, p0, Lz4;->m:Lf5;

    .line 2
    .line 3
    iget-object v1, v0, Lf5;->m:Landroid/content/Context;

    .line 4
    .line 5
    iget-boolean v2, v0, Lf5;->z:Z

    .line 6
    .line 7
    if-eqz v2, :cond_12

    .line 8
    .line 9
    if-eqz p2, :cond_0

    .line 10
    .line 11
    goto/16 :goto_6

    .line 12
    .line 13
    :cond_0
    new-instance p0, Lk9;

    .line 14
    .line 15
    invoke-direct {p0, v1, p1}, Lk9;-><init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V

    .line 16
    .line 17
    .line 18
    iget-object p1, v0, Lf5;->u:Lp2;

    .line 19
    .line 20
    if-eqz p1, :cond_1

    .line 21
    .line 22
    invoke-virtual {p1}, Lp2;->a()V

    .line 23
    .line 24
    .line 25
    :cond_1
    new-instance p1, Lm5;

    .line 26
    .line 27
    invoke-direct {p1, v0, p0}, Lm5;-><init>(Lf5;Lk9;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lf5;->r()Lv41;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    const/4 v2, 0x0

    .line 35
    const/4 v3, 0x1

    .line 36
    const/4 v4, 0x0

    .line 37
    if-eqz p2, :cond_4

    .line 38
    .line 39
    iget-object v5, p2, Lv41;->i:Lu41;

    .line 40
    .line 41
    if-eqz v5, :cond_2

    .line 42
    .line 43
    invoke-virtual {v5}, Lu41;->a()V

    .line 44
    .line 45
    .line 46
    :cond_2
    iget-object v5, p2, Lv41;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 47
    .line 48
    invoke-virtual {v5, v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    .line 49
    .line 50
    .line 51
    iget-object v5, p2, Lv41;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 52
    .line 53
    invoke-virtual {v5}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    .line 54
    .line 55
    .line 56
    new-instance v5, Lu41;

    .line 57
    .line 58
    iget-object v6, p2, Lv41;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 59
    .line 60
    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    invoke-direct {v5, p2, v6, p1}, Lu41;-><init>(Lv41;Landroid/content/Context;Lm5;)V

    .line 65
    .line 66
    .line 67
    iget-object v6, v5, Lu41;->l:Lhe0;

    .line 68
    .line 69
    invoke-virtual {v6}, Lhe0;->w()V

    .line 70
    .line 71
    .line 72
    :try_start_0
    iget-object v7, v5, Lu41;->m:Lm5;

    .line 73
    .line 74
    iget-object v7, v7, Lm5;->j:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v7, Lk9;

    .line 77
    .line 78
    invoke-virtual {v7, v5, v6}, Lk9;->g(Lp2;Landroid/view/Menu;)Z

    .line 79
    .line 80
    .line 81
    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    invoke-virtual {v6}, Lhe0;->v()V

    .line 83
    .line 84
    .line 85
    if-eqz v7, :cond_3

    .line 86
    .line 87
    iput-object v5, p2, Lv41;->i:Lu41;

    .line 88
    .line 89
    invoke-virtual {v5}, Lu41;->h()V

    .line 90
    .line 91
    .line 92
    iget-object v6, p2, Lv41;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 93
    .line 94
    invoke-virtual {v6, v5}, Landroidx/appcompat/widget/ActionBarContextView;->c(Lp2;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p2, v3}, Lv41;->a(Z)V

    .line 98
    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_3
    move-object v5, v4

    .line 102
    :goto_0
    iput-object v5, v0, Lf5;->u:Lp2;

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :catchall_0
    move-exception p0

    .line 106
    invoke-virtual {v6}, Lhe0;->v()V

    .line 107
    .line 108
    .line 109
    throw p0

    .line 110
    :cond_4
    :goto_1
    iget-object p2, v0, Lf5;->u:Lp2;

    .line 111
    .line 112
    if-nez p2, :cond_10

    .line 113
    .line 114
    iget-object p2, v0, Lf5;->y:Lf31;

    .line 115
    .line 116
    if-eqz p2, :cond_5

    .line 117
    .line 118
    invoke-virtual {p2}, Lf31;->b()V

    .line 119
    .line 120
    .line 121
    :cond_5
    iget-object p2, v0, Lf5;->u:Lp2;

    .line 122
    .line 123
    if-eqz p2, :cond_6

    .line 124
    .line 125
    invoke-virtual {p2}, Lp2;->a()V

    .line 126
    .line 127
    .line 128
    :cond_6
    iget-object p2, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 129
    .line 130
    if-nez p2, :cond_9

    .line 131
    .line 132
    iget-boolean p2, v0, Lf5;->J:Z

    .line 133
    .line 134
    if-eqz p2, :cond_8

    .line 135
    .line 136
    new-instance p2, Landroid/util/TypedValue;

    .line 137
    .line 138
    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 142
    .line 143
    .line 144
    move-result-object v5

    .line 145
    sget v6, Lqm0;->actionBarTheme:I

    .line 146
    .line 147
    invoke-virtual {v5, v6, p2, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 148
    .line 149
    .line 150
    iget v6, p2, Landroid/util/TypedValue;->resourceId:I

    .line 151
    .line 152
    if-eqz v6, :cond_7

    .line 153
    .line 154
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 155
    .line 156
    .line 157
    move-result-object v6

    .line 158
    invoke-virtual {v6}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 159
    .line 160
    .line 161
    move-result-object v6

    .line 162
    invoke-virtual {v6, v5}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 163
    .line 164
    .line 165
    iget v5, p2, Landroid/util/TypedValue;->resourceId:I

    .line 166
    .line 167
    invoke-virtual {v6, v5, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 168
    .line 169
    .line 170
    new-instance v5, Lyj;

    .line 171
    .line 172
    invoke-direct {v5, v1, v2}, Lyj;-><init>(Landroid/content/Context;I)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v5}, Lyj;->getTheme()Landroid/content/res/Resources$Theme;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    invoke-virtual {v1, v6}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 180
    .line 181
    .line 182
    move-object v1, v5

    .line 183
    :cond_7
    new-instance v5, Landroidx/appcompat/widget/ActionBarContextView;

    .line 184
    .line 185
    invoke-direct {v5, v1}, Landroidx/appcompat/widget/ActionBarContextView;-><init>(Landroid/content/Context;)V

    .line 186
    .line 187
    .line 188
    iput-object v5, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 189
    .line 190
    new-instance v5, Landroid/widget/PopupWindow;

    .line 191
    .line 192
    sget v6, Lqm0;->actionModePopupWindowStyle:I

    .line 193
    .line 194
    invoke-direct {v5, v1, v4, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 195
    .line 196
    .line 197
    iput-object v5, v0, Lf5;->w:Landroid/widget/PopupWindow;

    .line 198
    .line 199
    const/4 v6, 0x2

    .line 200
    invoke-virtual {v5, v6}, Landroid/widget/PopupWindow;->setWindowLayoutType(I)V

    .line 201
    .line 202
    .line 203
    iget-object v5, v0, Lf5;->w:Landroid/widget/PopupWindow;

    .line 204
    .line 205
    iget-object v6, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 206
    .line 207
    invoke-virtual {v5, v6}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 208
    .line 209
    .line 210
    iget-object v5, v0, Lf5;->w:Landroid/widget/PopupWindow;

    .line 211
    .line 212
    const/4 v6, -0x1

    .line 213
    invoke-virtual {v5, v6}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 214
    .line 215
    .line 216
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 217
    .line 218
    .line 219
    move-result-object v5

    .line 220
    sget v6, Lqm0;->actionBarSize:I

    .line 221
    .line 222
    invoke-virtual {v5, v6, p2, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 223
    .line 224
    .line 225
    iget p2, p2, Landroid/util/TypedValue;->data:I

    .line 226
    .line 227
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 232
    .line 233
    .line 234
    move-result-object v1

    .line 235
    invoke-static {p2, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    .line 236
    .line 237
    .line 238
    move-result p2

    .line 239
    iget-object v1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 240
    .line 241
    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/ActionBarContextView;->setContentHeight(I)V

    .line 242
    .line 243
    .line 244
    iget-object p2, v0, Lf5;->w:Landroid/widget/PopupWindow;

    .line 245
    .line 246
    const/4 v1, -0x2

    .line 247
    invoke-virtual {p2, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 248
    .line 249
    .line 250
    new-instance p2, Lt4;

    .line 251
    .line 252
    invoke-direct {p2, v0, v3}, Lt4;-><init>(Lf5;I)V

    .line 253
    .line 254
    .line 255
    iput-object p2, v0, Lf5;->x:Lt4;

    .line 256
    .line 257
    goto :goto_2

    .line 258
    :cond_8
    iget-object p2, v0, Lf5;->B:Landroid/view/ViewGroup;

    .line 259
    .line 260
    sget v1, Lan0;->action_mode_bar_stub:I

    .line 261
    .line 262
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 263
    .line 264
    .line 265
    move-result-object p2

    .line 266
    check-cast p2, Landroidx/appcompat/widget/ViewStubCompat;

    .line 267
    .line 268
    if-eqz p2, :cond_9

    .line 269
    .line 270
    invoke-virtual {v0}, Lf5;->o()Landroid/content/Context;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    invoke-virtual {p2, v1}, Landroidx/appcompat/widget/ViewStubCompat;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {p2}, Landroidx/appcompat/widget/ViewStubCompat;->a()Landroid/view/View;

    .line 282
    .line 283
    .line 284
    move-result-object p2

    .line 285
    check-cast p2, Landroidx/appcompat/widget/ActionBarContextView;

    .line 286
    .line 287
    iput-object p2, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 288
    .line 289
    :cond_9
    :goto_2
    iget-object p2, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 290
    .line 291
    if-eqz p2, :cond_f

    .line 292
    .line 293
    iget-object p2, v0, Lf5;->y:Lf31;

    .line 294
    .line 295
    if-eqz p2, :cond_a

    .line 296
    .line 297
    invoke-virtual {p2}, Lf31;->b()V

    .line 298
    .line 299
    .line 300
    :cond_a
    iget-object p2, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 301
    .line 302
    invoke-virtual {p2}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    .line 303
    .line 304
    .line 305
    new-instance p2, Ldu0;

    .line 306
    .line 307
    iget-object v1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 308
    .line 309
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    iget-object v5, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 314
    .line 315
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 316
    .line 317
    .line 318
    iput-object v1, p2, Ldu0;->k:Landroid/content/Context;

    .line 319
    .line 320
    iput-object v5, p2, Ldu0;->l:Landroidx/appcompat/widget/ActionBarContextView;

    .line 321
    .line 322
    iput-object p1, p2, Ldu0;->m:Lm5;

    .line 323
    .line 324
    new-instance p1, Lhe0;

    .line 325
    .line 326
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 327
    .line 328
    .line 329
    move-result-object v1

    .line 330
    invoke-direct {p1, v1}, Lhe0;-><init>(Landroid/content/Context;)V

    .line 331
    .line 332
    .line 333
    iput v3, p1, Lhe0;->l:I

    .line 334
    .line 335
    iput-object p1, p2, Ldu0;->p:Lhe0;

    .line 336
    .line 337
    iput-object p2, p1, Lhe0;->e:Lfe0;

    .line 338
    .line 339
    invoke-virtual {p0, p2, p1}, Lk9;->g(Lp2;Landroid/view/Menu;)Z

    .line 340
    .line 341
    .line 342
    move-result p1

    .line 343
    if-eqz p1, :cond_e

    .line 344
    .line 345
    invoke-virtual {p2}, Ldu0;->h()V

    .line 346
    .line 347
    .line 348
    iget-object p1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 349
    .line 350
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/ActionBarContextView;->c(Lp2;)V

    .line 351
    .line 352
    .line 353
    iput-object p2, v0, Lf5;->u:Lp2;

    .line 354
    .line 355
    iget-boolean p1, v0, Lf5;->A:Z

    .line 356
    .line 357
    if-eqz p1, :cond_b

    .line 358
    .line 359
    iget-object p1, v0, Lf5;->B:Landroid/view/ViewGroup;

    .line 360
    .line 361
    if-eqz p1, :cond_b

    .line 362
    .line 363
    sget-object p2, Lt21;->a:Ljava/util/WeakHashMap;

    .line 364
    .line 365
    invoke-virtual {p1}, Landroid/view/View;->isLaidOut()Z

    .line 366
    .line 367
    .line 368
    move-result p1

    .line 369
    if-eqz p1, :cond_b

    .line 370
    .line 371
    move p1, v3

    .line 372
    goto :goto_3

    .line 373
    :cond_b
    move p1, v2

    .line 374
    :goto_3
    iget-object p2, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 375
    .line 376
    const/high16 v1, 0x3f800000    # 1.0f

    .line 377
    .line 378
    if-eqz p1, :cond_c

    .line 379
    .line 380
    const/4 p1, 0x0

    .line 381
    invoke-virtual {p2, p1}, Landroid/view/View;->setAlpha(F)V

    .line 382
    .line 383
    .line 384
    iget-object p1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 385
    .line 386
    invoke-static {p1}, Lt21;->a(Landroid/view/View;)Lf31;

    .line 387
    .line 388
    .line 389
    move-result-object p1

    .line 390
    invoke-virtual {p1, v1}, Lf31;->a(F)V

    .line 391
    .line 392
    .line 393
    iput-object p1, v0, Lf5;->y:Lf31;

    .line 394
    .line 395
    new-instance p2, Lv4;

    .line 396
    .line 397
    invoke-direct {p2, v0, v3}, Lv4;-><init>(Ljava/lang/Object;I)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {p1, p2}, Lf31;->d(Lh31;)V

    .line 401
    .line 402
    .line 403
    goto :goto_4

    .line 404
    :cond_c
    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 405
    .line 406
    .line 407
    iget-object p1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 408
    .line 409
    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 410
    .line 411
    .line 412
    iget-object p1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 413
    .line 414
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 415
    .line 416
    .line 417
    move-result-object p1

    .line 418
    instance-of p1, p1, Landroid/view/View;

    .line 419
    .line 420
    if-eqz p1, :cond_d

    .line 421
    .line 422
    iget-object p1, v0, Lf5;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 423
    .line 424
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 425
    .line 426
    .line 427
    move-result-object p1

    .line 428
    check-cast p1, Landroid/view/View;

    .line 429
    .line 430
    sget-object p2, Lt21;->a:Ljava/util/WeakHashMap;

    .line 431
    .line 432
    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    .line 433
    .line 434
    .line 435
    :cond_d
    :goto_4
    iget-object p1, v0, Lf5;->w:Landroid/widget/PopupWindow;

    .line 436
    .line 437
    if-eqz p1, :cond_f

    .line 438
    .line 439
    iget-object p1, v0, Lf5;->n:Landroid/view/Window;

    .line 440
    .line 441
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 442
    .line 443
    .line 444
    move-result-object p1

    .line 445
    iget-object p2, v0, Lf5;->x:Lt4;

    .line 446
    .line 447
    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 448
    .line 449
    .line 450
    goto :goto_5

    .line 451
    :cond_e
    iput-object v4, v0, Lf5;->u:Lp2;

    .line 452
    .line 453
    :cond_f
    :goto_5
    invoke-virtual {v0}, Lf5;->y()V

    .line 454
    .line 455
    .line 456
    iget-object p1, v0, Lf5;->u:Lp2;

    .line 457
    .line 458
    iput-object p1, v0, Lf5;->u:Lp2;

    .line 459
    .line 460
    :cond_10
    invoke-virtual {v0}, Lf5;->y()V

    .line 461
    .line 462
    .line 463
    iget-object p1, v0, Lf5;->u:Lp2;

    .line 464
    .line 465
    if-eqz p1, :cond_11

    .line 466
    .line 467
    invoke-virtual {p0, p1}, Lk9;->e(Lp2;)Luv0;

    .line 468
    .line 469
    .line 470
    move-result-object p0

    .line 471
    return-object p0

    .line 472
    :cond_11
    return-object v4

    .line 473
    :cond_12
    :goto_6
    iget-object p0, p0, Lz4;->c:Landroid/view/Window$Callback;

    .line 474
    .line 475
    invoke-static {p0, p1, p2}, Lq41;->b(Landroid/view/Window$Callback;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    .line 476
    .line 477
    .line 478
    move-result-object p0

    .line 479
    return-object p0
.end method
