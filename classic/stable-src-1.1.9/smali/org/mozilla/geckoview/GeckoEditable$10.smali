.class Lorg/mozilla/geckoview/GeckoEditable$10;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$caretRect:Landroid/graphics/RectF;

.field final synthetic val$rects:[Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$rects:[Landroid/graphics/RectF;

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$caretRect:Landroid/graphics/RectF;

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
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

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
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$rects:[Landroid/graphics/RectF;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$caretRect:Landroid/graphics/RectF;

    .line 11
    .line 12
    invoke-interface {v0, v1, p0}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
