.class final Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;
.super Landroid/graphics/drawable/Drawable;
.source "LocalToolsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwitchTrack"
.end annotation


# instance fields
.field private final height:I

.field private final inset:I

.field private final paint:Landroid/graphics/Paint;

.field private final width:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 213
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 212
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    .line 213
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    const v2, -0x262017

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {p1, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->inset:I

    const/16 v0, 0x2a

    invoke-static {p1, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->width:I

    const/16 v0, 0x19

    invoke-static {p1, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->height:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 214
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float v8, v0, v2

    iget-object v9, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 218
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->height:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 218
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->width:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 219
    const/4 v0, -0x3

    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
    .locals 3

    .line 217
    iget v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->inset:I

    const/4 v1, 0x0

    iget v2, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->inset:I

    invoke-virtual {p1, v0, v1, v2, v1}, Landroid/graphics/Rect;->set(IIII)V

    const/4 p1, 0x1

    return p1
.end method

.method public isStateful()Z
    .locals 1

    .line 215
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 6

    .line 216
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v1, v0, :cond_1

    aget v4, p1, v1

    const v5, 0x10100a0

    if-ne v4, v5, :cond_0

    move v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    if-eqz v2, :cond_2

    const v0, -0xbe901b

    goto :goto_1

    :cond_2
    const v0, -0x262017

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->invalidateSelf()V

    return v3
.end method

.method public setAlpha(I)V
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
