.class public Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Selection"
.end annotation


# instance fields
.field public final availableActions:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final flags:I

.field private final mActionId:Ljava/lang/String;

.field private final mEventDispatcher:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field public final screenRect:Landroid/graphics/RectF;

.field public final text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->flags:I

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 74
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    .line 75
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    .line 76
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/util/Set;Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "collapsed"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const-string v2, "editable"

    .line 12
    .line 13
    invoke-virtual {p1, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    const/4 v2, 0x2

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move v2, v1

    .line 22
    :goto_0
    or-int/2addr v0, v2

    .line 23
    const-string v2, "password"

    .line 24
    .line 25
    invoke-virtual {p1, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_1

    .line 30
    .line 31
    const/4 v1, 0x4

    .line 32
    :cond_1
    or-int/2addr v0, v1

    .line 33
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->flags:I

    .line 34
    .line 35
    const-string v0, "selection"

    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 43
    .line 44
    const-string v0, "screenRect"

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->l(Ljava/lang/String;)Landroid/graphics/RectF;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 51
    .line 52
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    .line 53
    .line 54
    const-string p2, "actionId"

    .line 55
    .line 56
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    .line 61
    .line 62
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 63
    .line 64
    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    .line 68
    .line 69
    return-void
.end method


# virtual methods
.method public collapseToEnd()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_END"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public collapseToStart()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_START"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public copy()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.COPY"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public cut()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.CUT"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public delete()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.DELETE"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public execute(Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->isActionAvailable(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lorg/mozilla/gecko/EventDispatcher;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    const-string p0, "GeckoSession"

    .line 18
    .line 19
    const-string p1, "Calling execute on a stale Selection."

    .line 20
    .line 21
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 26
    .line 27
    const/4 v2, 0x2

    .line 28
    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 29
    .line 30
    .line 31
    const-string v2, "id"

    .line 32
    .line 33
    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string p1, "actionId"

    .line 37
    .line 38
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v1, p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const-string p0, "GeckoView:ExecuteSelectionAction"

    .line 44
    .line 45
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    const-string p0, "Action not available"

    .line 50
    .line 51
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public hide()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.HIDE"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public isActionAvailable(Ljava/lang/String;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public paste()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.PASTE"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public pasteAsPlainText()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public selectAll()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.SELECT_ALL"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public unselect()V
    .locals 1

    .line 1
    const-string v0, "org.mozilla.geckoview.UNSELECT"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
