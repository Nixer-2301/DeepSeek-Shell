.class Lorg/mozilla/geckoview/GeckoEditable$9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$event:Landroid/view/KeyEvent;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/KeyEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->val$event:Landroid/view/KeyEvent;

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
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->val$event:Landroid/view/KeyEvent;

    .line 9
    .line 10
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onDefaultKeyEvent(Landroid/view/KeyEvent;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method
