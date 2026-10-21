.class final Lcom/local/deepseekshell/MemorySpaceView$Hit;
.super Ljava/lang/Object;
.source "MemorySpaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemorySpaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hit"
.end annotation


# instance fields
.field index:I

.field rect:Landroid/graphics/RectF;

.field x:F

.field y:F

.field z:F


# direct methods
.method constructor <init>(IFFFLandroid/graphics/RectF;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    iput p2, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iput p3, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iput p4, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->z:F

    iput-object p5, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->rect:Landroid/graphics/RectF;

    return-void
.end method
