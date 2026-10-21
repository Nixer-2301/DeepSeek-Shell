.class Lcom/local/deepseekshell/MemorySpaceView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MemorySpaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/MemorySpaceView;-><init>(Landroid/content/Context;Lcom/local/deepseekshell/MemorySpaceModel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/MemorySpaceView;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/MemorySpaceView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView$1;->this$0:Lcom/local/deepseekshell/MemorySpaceView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceView$1;->this$0:Lcom/local/deepseekshell/MemorySpaceView;

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceView$1;->this$0:Lcom/local/deepseekshell/MemorySpaceView;

    iget v1, v1, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x40a00000    # 5.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView$1;->this$0:Lcom/local/deepseekshell/MemorySpaceView;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/local/deepseekshell/MemorySpaceView;->scaled:Z

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView$1;->this$0:Lcom/local/deepseekshell/MemorySpaceView;

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemorySpaceView;->invalidate()V

    return v0
.end method
