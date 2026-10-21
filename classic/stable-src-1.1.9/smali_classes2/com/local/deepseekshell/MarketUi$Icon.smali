.class final Lcom/local/deepseekshell/MarketUi$Icon;
.super Landroid/graphics/drawable/Drawable;
.source "MarketUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MarketUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Icon"
.end annotation


# instance fields
.field private final kind:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private final size:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 88
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 85
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    .line 89
    iput-object p2, p0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    .line 90
    const/16 p2, 0x18

    invoke-static {p1, p2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->size:I

    .line 91
    iget-object p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    sget p2, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 92
    iget-object p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 93
    iget-object p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    const p2, 0x400ccccd    # 2.2f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 94
    iget-object p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 95
    iget-object p1, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 96
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 98
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 99
    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketUi$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketUi$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 100
    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketUi$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v3, v4

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketUi$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 101
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 102
    const-string v3, "back"

    iget-object v4, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v7, 0x41900000    # 18.0f

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x41400000    # 12.0f

    if-eqz v3, :cond_0

    .line 103
    invoke-virtual {v6, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 104
    invoke-virtual {v6, v4, v10}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 105
    :cond_0
    const-string v3, "forward"

    iget-object v11, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v11, 0x41700000    # 15.0f

    const/high16 v12, 0x41100000    # 9.0f

    if-eqz v3, :cond_1

    .line 106
    invoke-virtual {v6, v12, v9}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v11, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v12, v7}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 107
    :cond_1
    const-string v3, "search"

    iget-object v13, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 108
    const/high16 v3, 0x40d00000    # 6.5f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v7, 0x41280000    # 10.5f

    invoke-virtual {v6, v7, v7, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 109
    const/high16 v3, 0x41780000    # 15.5f

    invoke-virtual {v6, v3, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v5, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 110
    :cond_2
    const-string v3, "clear"

    iget-object v13, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v13, 0x41800000    # 16.0f

    const/high16 v14, 0x41000000    # 8.0f

    if-eqz v3, :cond_3

    .line 111
    invoke-virtual {v6, v14, v14}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v13, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 112
    invoke-virtual {v6, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 113
    :cond_3
    const-string v3, "refresh"

    iget-object v15, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v15, 0x41500000    # 13.0f

    const/high16 v11, 0x41300000    # 11.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const/high16 v4, 0x40400000    # 3.0f

    if-eqz v3, :cond_4

    .line 115
    invoke-virtual {v6, v4, v11}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v12, 0x40400000    # 3.0f

    const/high16 v7, 0x40400000    # 3.0f

    const v8, 0x40d28f5c    # 6.58f

    const v9, 0x40e0f5c3    # 7.03f

    const/high16 v10, 0x40400000    # 3.0f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 116
    const/high16 v11, 0x41a80000    # 21.0f

    const/high16 v12, 0x41000000    # 8.0f

    const/high16 v7, 0x41700000    # 15.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v9, 0x418e0000    # 17.75f

    const/high16 v10, 0x40900000    # 4.5f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 117
    invoke-virtual {v6, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v5, v14}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 118
    invoke-virtual {v6, v5, v15}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v12, 0x41a80000    # 21.0f

    const/high16 v7, 0x41a80000    # 21.0f

    const v8, 0x418b5c29    # 17.42f

    const v9, 0x4187c28f    # 16.97f

    const/high16 v10, 0x41a80000    # 21.0f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 119
    const/high16 v11, 0x40400000    # 3.0f

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v8, 0x41a80000    # 21.0f

    const/high16 v9, 0x40c80000    # 6.25f

    const/high16 v10, 0x419c0000    # 19.5f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 120
    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v4, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 121
    :cond_4
    const-string v3, "vector"

    iget-object v13, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v13, 0x41980000    # 19.0f

    const/high16 v12, 0x40000000    # 2.0f

    if-eqz v3, :cond_5

    .line 122
    const/high16 v3, 0x40a00000    # 5.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v3, v9, v12, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v13, v9, v12, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v10, v13, v12, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 123
    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {v6, v3, v9}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v6, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v9, v14}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v11, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v7, v14}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_0

    .line 124
    :cond_5
    const-string v3, "space"

    iget-object v11, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 125
    invoke-virtual {v6, v10, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v6, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v3, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v10, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    goto :goto_0

    .line 126
    :cond_6
    const-string v3, "more"

    iget-object v4, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 127
    const/high16 v3, 0x40a00000    # 5.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const v5, 0x3f4ccccd    # 0.8f

    invoke-virtual {v6, v3, v10, v5, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v10, v10, v5, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v13, v10, v5, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto :goto_0

    .line 128
    :cond_7
    const-string v3, "settings"

    iget-object v4, v0, Lcom/local/deepseekshell/MarketUi$Icon;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 129
    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v6, v3, v9}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v6, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v3, v10}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v3, v7}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 130
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v6, v4, v9, v12, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v6, v5, v10, v12, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v4, v7, v12, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 132
    :cond_8
    :goto_0
    iget-object v3, v0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 133
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 134
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 136
    iget v0, p0, Lcom/local/deepseekshell/MarketUi$Icon;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 135
    iget v0, p0, Lcom/local/deepseekshell/MarketUi$Icon;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 139
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/MarketUi$Icon;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/local/deepseekshell/MarketUi$Icon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/local/deepseekshell/MarketUi$Icon;->invalidateSelf()V

    return-void
.end method
