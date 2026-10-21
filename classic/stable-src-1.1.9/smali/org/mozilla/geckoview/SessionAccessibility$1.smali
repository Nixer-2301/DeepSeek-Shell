.class Lorg/mozilla/geckoview/SessionAccessibility$1;
.super Landroid/view/View$AccessibilityDelegate;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private mProvider:Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;

.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public getAccessibilityNodeProvider(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eq p1, v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->mProvider:Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;

    .line 12
    .line 13
    if-nez p1, :cond_1

    .line 14
    .line 15
    new-instance p1, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;

    .line 16
    .line 17
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 18
    .line 19
    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;-><init>(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->mProvider:Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;

    .line 23
    .line 24
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility$1;->mProvider:Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;

    .line 25
    .line 26
    return-object p0
.end method

.method public sendAccessibilityEvent(Landroid/view/View;I)V
    .locals 1

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    if-ne p2, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->sendAccessibilityEvent(Landroid/view/View;I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
