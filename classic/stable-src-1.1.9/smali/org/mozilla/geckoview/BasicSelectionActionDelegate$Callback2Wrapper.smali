.class Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;
.super Landroid/view/ActionMode$Callback2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Callback2Wrapper"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/view/ActionMode$Callback2;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;)V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onDestroyActionMode(Landroid/view/ActionMode;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/view/ActionMode$Callback2;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 5
    .line 6
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
