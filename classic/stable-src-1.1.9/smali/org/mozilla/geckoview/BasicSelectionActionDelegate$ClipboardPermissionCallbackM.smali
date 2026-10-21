.class Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;
.super Landroid/view/ActionMode$Callback2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ClipboardPermissionCallbackM"
.end annotation


# instance fields
.field private final mPoint:Landroid/graphics/Point;

.field private mResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field final synthetic this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoSession;Landroid/graphics/Point;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Landroid/graphics/Point;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/view/ActionMode$Callback2;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 1

    .line 1
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 4
    .line 5
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    const/4 p2, 0x0

    .line 9
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x1

    .line 15
    return p0
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/view/ActionMode$Callback2;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget p1, p0, Landroid/graphics/Point;->x:I

    .line 10
    .line 11
    iget p0, p0, Landroid/graphics/Point;->y:I

    .line 12
    .line 13
    add-int/lit8 p2, p1, 0x1

    .line 14
    .line 15
    add-int/lit8 v0, p0, 0x1

    .line 16
    .line 17
    invoke-virtual {p3, p1, p0, p2, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
