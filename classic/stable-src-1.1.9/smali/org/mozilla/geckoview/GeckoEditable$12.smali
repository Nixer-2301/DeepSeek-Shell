.class Lorg/mozilla/geckoview/GeckoEditable$12;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$action:I

.field final synthetic val$event:Landroid/view/KeyEvent;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/View;ILandroid/view/KeyEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$view:Landroid/view/View;

    .line 4
    .line 5
    iput p3, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$action:I

    .line 6
    .line 7
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$event:Landroid/view/KeyEvent;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$view:Landroid/view/View;

    .line 4
    .line 5
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$action:I

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$12;->val$event:Landroid/view/KeyEvent;

    .line 8
    .line 9
    invoke-virtual {v0, v1, v2, p0}, Lorg/mozilla/geckoview/GeckoEditable;->sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
