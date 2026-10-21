.class Lorg/mozilla/geckoview/GeckoInputConnection$4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->notifySelectionChange(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$compositionEnd:I

.field final synthetic val$compositionStart:I

.field final synthetic val$end:I

.field final synthetic val$start:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$start:I

    .line 4
    .line 5
    iput p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$end:I

    .line 6
    .line 7
    iput p4, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$compositionStart:I

    .line 8
    .line 9
    iput p5, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$compositionEnd:I

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 8
    .line 9
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->a(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    iget v3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$start:I

    .line 14
    .line 15
    iget v4, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$end:I

    .line 16
    .line 17
    iget v5, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$compositionStart:I

    .line 18
    .line 19
    iget v6, p0, Lorg/mozilla/geckoview/GeckoInputConnection$4;->val$compositionEnd:I

    .line 20
    .line 21
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateSelection(Lorg/mozilla/geckoview/GeckoSession;IIII)V

    .line 22
    .line 23
    .line 24
    return-void
.end method
