.class Lorg/mozilla/geckoview/GeckoInputConnection$3;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->onTextChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$extractedText:Landroid/view/inputmethod/ExtractedText;

.field final synthetic val$request:Landroid/view/inputmethod/ExtractedTextRequest;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$request:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$extractedText:Landroid/view/inputmethod/ExtractedText;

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
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 8
    .line 9
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->a(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$request:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$extractedText:Landroid/view/inputmethod/ExtractedText;

    .line 16
    .line 17
    invoke-interface {v0, v1, v2, p0}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateExtractedText(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
