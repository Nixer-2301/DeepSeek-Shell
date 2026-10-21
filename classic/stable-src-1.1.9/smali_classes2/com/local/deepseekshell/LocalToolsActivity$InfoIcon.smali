.class final Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;
.super Landroid/graphics/drawable/Drawable;
.source "LocalToolsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InfoIcon"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final size:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 232
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 231
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    .line 232
    const/16 v0, 0x18

    invoke-static {p1, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->size:I

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    const v0, -0xbe901b

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    const v0, 0x3fe66666    # 1.8f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 233
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x41080000    # 8.5f

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1, v3, v3, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v8, 0x41800000    # 16.0f

    iget-object v9, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41300000    # 11.0f

    const/high16 v7, 0x41400000    # 12.0f

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, 0x3f800000    # 1.0f

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    const v2, 0x40f33333    # 7.6f

    invoke-virtual {v4, v3, v2, p1, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v4, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 234
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 234
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 235
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
