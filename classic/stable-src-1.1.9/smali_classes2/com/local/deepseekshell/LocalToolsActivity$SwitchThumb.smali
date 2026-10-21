.class final Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;
.super Landroid/graphics/drawable/Drawable;
.source "LocalToolsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwitchThumb"
.end annotation


# instance fields
.field private final height:I

.field private final inset:I

.field private final paint:Landroid/graphics/Paint;

.field private final width:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 224
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 223
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->paint:Landroid/graphics/Paint;

    .line 224
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {p1, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->inset:I

    const/16 v0, 0x18

    invoke-static {p1, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->width:I

    const/16 v0, 0x19

    invoke-static {p1, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->height:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 225
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    iget v3, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->inset:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v3, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 227
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->height:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 227
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->width:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 228
    const/4 v0, -0x3

    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
    .locals 3

    .line 226
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->inset:I

    const/4 v1, 0x0

    iget v2, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->inset:I

    invoke-virtual {p1, v0, v1, v2, v1}, Landroid/graphics/Rect;->set(IIII)V

    const/4 p1, 0x1

    return p1
.end method

.method public setAlpha(I)V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
