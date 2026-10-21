.class Lorg/mozilla/geckoview/GeckoInputConnection$7;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->updateCompositionRectsOnUi(Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$info:Landroid/view/inputmethod/CursorAnchorInfo;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/CursorAnchorInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->val$info:Landroid/view/inputmethod/CursorAnchorInfo;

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
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 8
    .line 9
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->a(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->val$info:Landroid/view/inputmethod/CursorAnchorInfo;

    .line 14
    .line 15
    invoke-interface {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateCursorAnchorInfo(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/CursorAnchorInfo;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
