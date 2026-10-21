.class Lorg/mozilla/geckoview/GeckoInputConnection$6;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$caretRect:Landroid/graphics/RectF;

.field final synthetic val$composition:Ljava/lang/CharSequence;

.field final synthetic val$rects:[Landroid/graphics/RectF;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$view:Landroid/view/View;

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$rects:[Landroid/graphics/RectF;

    .line 6
    .line 7
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$caretRect:Landroid/graphics/RectF;

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$composition:Ljava/lang/CharSequence;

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
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$view:Landroid/view/View;

    .line 4
    .line 5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$rects:[Landroid/graphics/RectF;

    .line 6
    .line 7
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$caretRect:Landroid/graphics/RectF;

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$6;->val$composition:Ljava/lang/CharSequence;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2, v3, p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->updateCompositionRectsOnUi(Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
