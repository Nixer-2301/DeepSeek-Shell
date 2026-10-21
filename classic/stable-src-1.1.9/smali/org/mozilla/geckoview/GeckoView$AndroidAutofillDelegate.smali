.class Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/Autofill$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AndroidAutofillDelegate"
.end annotation


# instance fields
.field mAutofillManager:Landroid/view/autofill/AutofillManager;

.field mDisabled:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;I)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method private displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;
    .locals 1

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    new-instance p0, Landroid/graphics/Rect;

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-direct {p0, p1, p1, p1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 7
    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {p0}, Landroid/graphics/Rect;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_1
    new-instance p0, Landroid/graphics/Matrix;

    .line 26
    .line 27
    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 28
    .line 29
    .line 30
    new-instance v0, Landroid/graphics/RectF;

    .line 31
    .line 32
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession;->getPageToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 43
    .line 44
    .line 45
    new-instance p0, Landroid/graphics/Rect;

    .line 46
    .line 47
    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, p0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 51
    .line 52
    .line 53
    return-object p0
.end method

.method private ensureAutofillManager()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-class v1, Landroid/view/autofill/AutofillManager;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Landroid/view/autofill/AutofillManager;

    .line 23
    .line 24
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 25
    .line 26
    if-nez v0, :cond_1

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 30
    .line 31
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 3

    .line 1
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    .line 6
    .line 7
    .line 8
    move-result-object p3

    .line 9
    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    .line 10
    .line 11
    .line 12
    move-result p2

    .line 13
    if-nez p2, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 17
    .line 18
    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 32
    .line 33
    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 34
    .line 35
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    .line 36
    .line 37
    .line 38
    move-result-object p3

    .line 39
    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 40
    .line 41
    .line 42
    move-result-object p3

    .line 43
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 47
    .line 48
    .line 49
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 50
    .line 51
    if-nez v0, :cond_1

    .line 52
    .line 53
    :goto_0
    return-void

    .line 54
    :cond_1
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 55
    .line 56
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    invoke-virtual {v0, v1, v2}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V

    .line 61
    .line 62
    .line 63
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 64
    .line 65
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 66
    .line 67
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    .line 68
    .line 69
    .line 70
    move-result p3

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {v0, v1, p3, p0}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :catch_0
    move-exception p0

    .line 80
    const-string p1, "GeckoView"

    .line 81
    .line 82
    const-string p2, "Failed to call AutofillManager.notifyViewExited or AutofillManager.notifyViewEntered: "

    .line 83
    .line 84
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    .line 86
    .line 87
    return-void
.end method

.method public onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 10
    .line 11
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    invoke-virtual {p1, p0, p2}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :catch_0
    move-exception p0

    .line 20
    const-string p1, "GeckoView"

    .line 21
    .line 22
    const-string p2, "Failed to call AutofillManager.notifyViewExited: "

    .line 23
    .line 24
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 10
    .line 11
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    .line 12
    .line 13
    .line 14
    move-result p3

    .line 15
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {v0, v1, p3, p0}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :catch_0
    move-exception p0

    .line 24
    const-string p1, "GeckoView"

    .line 25
    .line 26
    const-string p2, "Failed to call AutofillManager.notifyViewEntered: "

    .line 27
    .line 28
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public onNodeRemove(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 10
    .line 11
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getValue()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p3

    .line 19
    invoke-static {p3}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    .line 20
    .line 21
    .line 22
    move-result-object p3

    .line 23
    invoke-virtual {p1, p0, p2, p3}, Landroid/view/autofill/AutofillManager;->notifyValueChanged(Landroid/view/View;ILandroid/view/autofill/AutofillValue;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :catch_0
    move-exception p0

    .line 28
    const-string p1, "GeckoView"

    .line 29
    .line 30
    const-string p2, "Failed to call AutofillManager.notifyValueChanged: "

    .line 31
    .line 32
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_0
    move-exception p0

    .line 14
    const-string p1, "GeckoView"

    .line 15
    .line 16
    const-string v0, "Failed to call AutofillManager.cancel: "

    .line 17
    .line 18
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/autofill/AutofillManager;->commit()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_0
    move-exception p0

    .line 14
    const-string p1, "GeckoView"

    .line 15
    .line 16
    const-string p2, "Failed to call AutofillManager.commit: "

    .line 17
    .line 18
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_0
    move-exception p0

    .line 14
    const-string p1, "GeckoView"

    .line 15
    .line 16
    const-string v0, "Failed to call AutofillManager.cancel: "

    .line 17
    .line 18
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    return-void
.end method
