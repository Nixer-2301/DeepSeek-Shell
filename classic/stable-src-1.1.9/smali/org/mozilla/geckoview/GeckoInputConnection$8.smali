.class Lorg/mozilla/geckoview/GeckoInputConnection$8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->onDefaultKeyEvent(Landroid/view/KeyEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$event:Landroid/view/KeyEvent;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/KeyEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$8;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$8;->val$event:Landroid/view/KeyEvent;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$8;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$8;->val$event:Landroid/view/KeyEvent;

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->performDefaultKeyAction(Landroid/view/KeyEvent;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
