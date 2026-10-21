.class Lorg/mozilla/geckoview/GeckoEditable$6;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$reason:I

.field final synthetic val$toggleSoftInput:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    .line 4
    .line 5
    iput-boolean p3, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$toggleSoftInput:Z

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->P(Lorg/mozilla/geckoview/GeckoEditable;Z)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 8
    .line 9
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {v1}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    .line 28
    .line 29
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->restartInput(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 30
    .line 31
    .line 32
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$toggleSoftInput:Z

    .line 33
    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 38
    .line 39
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$6$1;

    .line 40
    .line 41
    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoEditable$6$1;-><init>(Lorg/mozilla/geckoview/GeckoEditable$6;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->postToInputConnection(Ljava/lang/Runnable;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method
