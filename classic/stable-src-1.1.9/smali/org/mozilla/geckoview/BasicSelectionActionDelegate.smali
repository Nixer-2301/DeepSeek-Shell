.class public Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/ActionMode$Callback;
.implements Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;
    }
.end annotation


# static fields
.field protected static final ACTION_PROCESS_TEXT:Ljava/lang/String; = "android.intent.action.PROCESS_TEXT"

.field private static final FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final LOGTAG:Ljava/lang/String; = "BasicSelectionAction"

.field private static final MAX_INTENT_TEXT_LENGTH:I = 0x186a0


# instance fields
.field protected mActionMode:Landroid/view/ActionMode;

.field private mActionModeForClipboardPermission:Landroid/view/ActionMode;

.field protected final mActivity:Landroid/app/Activity;

.field private mExternalActionsEnabled:Z

.field protected mRepopulatedMenu:Z

.field protected mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field protected final mUseFloatingToolbar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const-string v4, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    .line 2
    .line 3
    const-string v5, "android.intent.action.PROCESS_TEXT"

    .line 4
    .line 5
    const-string v0, "org.mozilla.geckoview.CUT"

    .line 6
    .line 7
    const-string v1, "org.mozilla.geckoview.COPY"

    .line 8
    .line 9
    const-string v2, "org.mozilla.geckoview.PASTE"

    .line 10
    .line 11
    const-string v3, "org.mozilla.geckoview.SELECT_ALL"

    .line 12
    .line 13
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 18
    .line 19
    const-string v0, "org.mozilla.geckoview.COPY"

    .line 20
    .line 21
    const-string v1, "org.mozilla.geckoview.PASTE"

    .line 22
    .line 23
    const-string v2, "org.mozilla.geckoview.SELECT_ALL"

    .line 24
    .line 25
    const-string v3, "org.mozilla.geckoview.CUT"

    .line 26
    .line 27
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 32
    .line 33
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x1

    .line 12
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 5
    .line 6
    iput-boolean p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 10
    .line 11
    return-void
.end method

.method private addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :try_start_0
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {p1, p2, p2, p2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-direct {p0, p3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-interface {p1, p0}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    .line 30
    const/4 p0, 0x1

    .line 31
    return p0

    .line 32
    :catch_0
    move-exception p0

    .line 33
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    instance-of p1, p1, Landroid/os/TransactionTooLargeException;

    .line 38
    .line 39
    if-eqz p1, :cond_0

    .line 40
    .line 41
    const-string p1, "BasicSelectionAction"

    .line 42
    .line 43
    const-string p2, "Cannot add intent option"

    .line 44
    .line 45
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    return p0

    .line 50
    :cond_0
    throw p0
.end method

.method private getProcessTextExportedActivities()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const/high16 v2, 0x10000

    .line 13
    .line 14
    invoke-virtual {v0, v1, v1, p0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivityOptions(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_1

    .line 32
    .line 33
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 38
    .line 39
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 40
    .line 41
    iget-boolean v2, v2, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 42
    .line 43
    if-eqz v2, :cond_0

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    return-object v0
.end method

.method private getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.intent.action.PROCESS_TEXT"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    new-instance v1, Landroid/content/ComponentName;

    .line 11
    .line 12
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 13
    .line 14
    iget-object v2, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 15
    .line 16
    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 17
    .line 18
    invoke-direct {v1, v2, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 22
    .line 23
    .line 24
    :cond_0
    const-string p1, "android.intent.category.DEFAULT"

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 27
    .line 28
    .line 29
    const-string p1, "text/plain"

    .line 30
    .line 31
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 32
    .line 33
    .line 34
    const p1, 0x186a0

    .line 35
    .line 36
    .line 37
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getSelectedText(I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string p1, "android.intent.extra.PROCESS_TEXT"

    .line 42
    .line 43
    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 44
    .line 45
    .line 46
    const-string p0, "android.intent.extra.PROCESS_TEXT_READONLY"

    .line 47
    .line 48
    const/4 p1, 0x1

    .line 49
    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 50
    .line 51
    .line 52
    return-object v0
.end method

.method private getSelectedText(I)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p0, ""

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_2

    .line 15
    .line 16
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 17
    .line 18
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-ge v0, p1, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 28
    .line 29
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    return-object p0

    .line 37
    :cond_2
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 38
    .line 39
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 40
    .line 41
    return-object p0
.end method


# virtual methods
.method public areExternalActionsEnabled()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 2
    .line 3
    return p0
.end method

.method public clearSelection()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_END"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 15
    .line 16
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->collapseToEnd()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    const-string v0, "org.mozilla.geckoview.UNSELECT"

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 27
    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->unselect()V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->hide()V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public enableExternalActions(Z)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/view/ActionMode;->invalidate()V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public getAllActions()[Ljava/lang/String;
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    sget-object p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 9
    .line 10
    return-object p0
.end method

.method public getSelection()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 2
    .line 3
    return-object p0
.end method

.method public isActionAvailable()Z
    .locals 2

    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 46
    :cond_0
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isActionAvailable(Ljava/lang/String;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    iget-boolean v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 8
    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    const-string v0, "android.intent.action.PROCESS_TEXT"

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    xor-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    return p0

    .line 38
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->isActionAvailable(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    return p0
.end method

.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 6

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/view/ActionMode;->getMenu()Landroid/view/Menu;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    move v2, v1

    .line 18
    :goto_0
    if-ge v2, v0, :cond_2

    .line 19
    .line 20
    invoke-interface {p1, v2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    if-eq v3, p2, :cond_1

    .line 25
    .line 26
    invoke-interface {v3}, Landroid/view/MenuItem;->getItemId()I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-ne v4, v5, :cond_0

    .line 35
    .line 36
    invoke-interface {v3}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    invoke-interface {p2}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    if-eqz v4, :cond_0

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    :goto_1
    move-object p2, v3

    .line 55
    goto :goto_2

    .line 56
    :cond_2
    const/4 p1, 0x0

    .line 57
    move-object p2, p1

    .line 58
    :cond_3
    :goto_2
    if-nez p2, :cond_4

    .line 59
    .line 60
    return v1

    .line 61
    :cond_4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    add-int/lit8 v0, v0, -0x1

    .line 70
    .line 71
    aget-object p1, p1, v0

    .line 72
    .line 73
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    return p0
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 5

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    array-length v1, v0

    .line 9
    const/4 v2, 0x0

    .line 10
    move v3, v2

    .line 11
    :goto_0
    if-ge v3, v1, :cond_2

    .line 12
    .line 13
    aget-object v4, v0, v3

    .line 14
    .line 15
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    if-eqz v4, :cond_1

    .line 20
    .line 21
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    if-nez v0, :cond_0

    .line 25
    .line 26
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 27
    .line 28
    .line 29
    :cond_0
    return v1

    .line 30
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_2
    return v2
.end method

.method public onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    .line 1
    const-string p0, ""

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    const/4 v0, 0x1

    .line 5
    invoke-interface {p2, p1, v0, v0, p0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const p1, 0x104000b

    .line 10
    .line 11
    .line 12
    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 13
    .line 14
    .line 15
    return v0
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    .line 9
    .line 10
    .line 11
    :cond_0
    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 15
    .line 16
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 17
    .line 18
    return-void
.end method

.method public onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 3
    .line 4
    return-void
.end method

.method public onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 9
    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 5
    .line 6
    if-eqz p1, :cond_1

    .line 7
    .line 8
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    new-instance p1, Landroid/graphics/Matrix;

    .line 14
    .line 15
    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 16
    .line 17
    .line 18
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 21
    .line 22
    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getScreenToWindowManagerOffsetMatrix(Landroid/app/Activity;Landroid/graphics/Matrix;)V

    .line 23
    .line 24
    .line 25
    new-instance p2, Landroid/graphics/RectF;

    .line 26
    .line 27
    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 31
    .line 32
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 33
    .line 34
    invoke-virtual {p1, p2, p0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 35
    .line 36
    .line 37
    invoke-virtual {p2, p3}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 38
    .line 39
    .line 40
    :cond_1
    :goto_0
    return-void
.end method

.method public onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    if-eqz p2, :cond_3

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    if-eq p2, v0, :cond_1

    .line 13
    .line 14
    const/4 v0, 0x2

    .line 15
    if-eq p2, v0, :cond_1

    .line 16
    .line 17
    const/4 v0, 0x3

    .line 18
    if-eq p2, v0, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 22
    .line 23
    if-eqz p0, :cond_2

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 26
    .line 27
    .line 28
    :cond_2
    :goto_0
    return-void

    .line 29
    :cond_3
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 6

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    invoke-interface {p2}, Landroid/view/Menu;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, 0x1

    .line 13
    const/4 v2, 0x0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    move v0, v1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v0, v2

    .line 19
    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    .line 20
    .line 21
    move v0, v2

    .line 22
    move v3, v0

    .line 23
    :cond_1
    :goto_1
    array-length v4, p1

    .line 24
    if-ge v0, v4, :cond_6

    .line 25
    .line 26
    aget-object v4, p1, v0

    .line 27
    .line 28
    add-int/lit8 v0, v0, 0x1

    .line 29
    .line 30
    const-string v5, "android.intent.action.PROCESS_TEXT"

    .line 31
    .line 32
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-eqz v5, :cond_4

    .line 37
    .line 38
    iget-boolean v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 39
    .line 40
    if-eqz v4, :cond_3

    .line 41
    .line 42
    iget-object v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 43
    .line 44
    if-eqz v4, :cond_3

    .line 45
    .line 46
    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-nez v4, :cond_3

    .line 53
    .line 54
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-nez v5, :cond_1

    .line 63
    .line 64
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    :cond_2
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 69
    .line 70
    .line 71
    move-result v5

    .line 72
    if-eqz v5, :cond_1

    .line 73
    .line 74
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v5

    .line 78
    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 79
    .line 80
    invoke-direct {p0, p2, v0, v5}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z

    .line 81
    .line 82
    .line 83
    move-result v5

    .line 84
    if-eqz v5, :cond_2

    .line 85
    .line 86
    move v3, v1

    .line 87
    goto :goto_2

    .line 88
    :cond_3
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    if-eqz v4, :cond_1

    .line 93
    .line 94
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeGroup(I)V

    .line 95
    .line 96
    .line 97
    :goto_3
    move v3, v1

    .line 98
    goto :goto_1

    .line 99
    :cond_4
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    .line 100
    .line 101
    .line 102
    move-result v5

    .line 103
    if-eqz v5, :cond_5

    .line 104
    .line 105
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 106
    .line 107
    .line 108
    move-result-object v5

    .line 109
    if-nez v5, :cond_1

    .line 110
    .line 111
    const-string v3, ""

    .line 112
    .line 113
    invoke-interface {p2, v2, v0, v0, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    invoke-virtual {p0, v4, v3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V

    .line 118
    .line 119
    .line 120
    goto :goto_3

    .line 121
    :cond_5
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    if-eqz v4, :cond_1

    .line 126
    .line 127
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeItem(I)V

    .line 128
    .line 129
    .line 130
    goto :goto_3

    .line 131
    :cond_6
    return v3
.end method

.method public onShowActionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 7
    .line 8
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 9
    .line 10
    if-eqz p1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable()Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 17
    .line 18
    if-eqz p1, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/view/ActionMode;->invalidate()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-virtual {p0}, Landroid/view/ActionMode;->finish()V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 29
    .line 30
    if-eqz p1, :cond_2

    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_2
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 37
    .line 38
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 39
    .line 40
    if-eqz p1, :cond_3

    .line 41
    .line 42
    new-instance p1, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;

    .line 43
    .line 44
    const/4 v0, 0x0

    .line 45
    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;I)V

    .line 46
    .line 47
    .line 48
    const/4 v0, 0x1

    .line 49
    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 54
    .line 55
    return-void

    .line 56
    :cond_3
    invoke-virtual {p2, p0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 61
    .line 62
    return-void
.end method

.method public onShowClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 15
    .line 16
    .line 17
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 18
    .line 19
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 20
    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 24
    .line 25
    .line 26
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 27
    .line 28
    :cond_1
    iget-boolean v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 29
    .line 30
    iget-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 31
    .line 32
    if-eqz v1, :cond_2

    .line 33
    .line 34
    new-instance v1, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;

    .line 35
    .line 36
    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 37
    .line 38
    invoke-direct {v1, p0, p1, p2, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoSession;Landroid/graphics/Point;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 39
    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    invoke-virtual {v2, v1, p1}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 47
    .line 48
    return-object v0

    .line 49
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;

    .line 50
    .line 51
    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, p1}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 59
    .line 60
    return-object v0
.end method

.method public performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z
    .locals 3

    .line 1
    const-string v0, "android.intent.action.PROCESS_TEXT"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 12
    .line 13
    invoke-interface {p2}, Landroid/view/MenuItem;->getIntent()Landroid/content/Intent;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    return v2

    .line 21
    :catch_0
    move-exception p0

    .line 22
    const-string p1, "BasicSelectionAction"

    .line 23
    .line 24
    const-string p2, "Cannot perform action"

    .line 25
    .line 26
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 27
    .line 28
    .line 29
    return v1

    .line 30
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 31
    .line 32
    if-nez p2, :cond_1

    .line 33
    .line 34
    return v1

    .line 35
    :cond_1
    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    const-string p2, "org.mozilla.geckoview.COPY"

    .line 39
    .line 40
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    if-eqz p1, :cond_3

    .line 45
    .line 46
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 47
    .line 48
    if-eqz p1, :cond_2

    .line 49
    .line 50
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 55
    .line 56
    invoke-virtual {p0}, Landroid/view/ActionMode;->finish()V

    .line 57
    .line 58
    .line 59
    :cond_3
    :goto_0
    return v2
.end method

.method public prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    const/4 v0, -0x1

    .line 9
    sparse-switch p0, :sswitch_data_0

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :sswitch_0
    const-string p0, "org.mozilla.geckoview.SELECT_ALL"

    .line 14
    .line 15
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-nez p0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v0, 0x5

    .line 23
    goto :goto_0

    .line 24
    :sswitch_1
    const-string p0, "org.mozilla.geckoview.PASTE"

    .line 25
    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    if-nez p0, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 v0, 0x4

    .line 34
    goto :goto_0

    .line 35
    :sswitch_2
    const-string p0, "android.intent.action.PROCESS_TEXT"

    .line 36
    .line 37
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    if-nez p0, :cond_2

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    const/4 v0, 0x3

    .line 45
    goto :goto_0

    .line 46
    :sswitch_3
    const-string p0, "org.mozilla.geckoview.COPY"

    .line 47
    .line 48
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    if-nez p0, :cond_3

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_3
    const/4 v0, 0x2

    .line 56
    goto :goto_0

    .line 57
    :sswitch_4
    const-string p0, "org.mozilla.geckoview.CUT"

    .line 58
    .line 59
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result p0

    .line 63
    if-nez p0, :cond_4

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_4
    const/4 v0, 0x1

    .line 67
    goto :goto_0

    .line 68
    :sswitch_5
    const-string p0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    .line 69
    .line 70
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result p0

    .line 74
    if-nez p0, :cond_5

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_5
    const/4 v0, 0x0

    .line 78
    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :pswitch_0
    const p0, 0x104000d

    .line 83
    .line 84
    .line 85
    invoke-interface {p2, p0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :pswitch_1
    const p0, 0x104000b

    .line 90
    .line 91
    .line 92
    invoke-interface {p2, p0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :pswitch_2
    const-string p0, "Unexpected action"

    .line 97
    .line 98
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :pswitch_3
    const p0, 0x1040001

    .line 103
    .line 104
    .line 105
    invoke-interface {p2, p0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :pswitch_4
    const p0, 0x1040003

    .line 110
    .line 111
    .line 112
    invoke-interface {p2, p0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :pswitch_5
    const p0, 0x1040019

    .line 117
    .line 118
    .line 119
    invoke-interface {p2, p0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :sswitch_data_0
    .sparse-switch
        -0x597a6065 -> :sswitch_5
        0x11f779ba -> :sswitch_4
        0x2cf7a6dd -> :sswitch_3
        0x6590ee62 -> :sswitch_2
        0x72ae140b -> :sswitch_1
        0x7c6e4926 -> :sswitch_0
    .end sparse-switch

    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
