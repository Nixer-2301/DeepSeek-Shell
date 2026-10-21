.class Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ClipboardPermissionCallback"
.end annotation


# instance fields
.field private mResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 1

    .line 1
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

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
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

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
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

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
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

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
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
