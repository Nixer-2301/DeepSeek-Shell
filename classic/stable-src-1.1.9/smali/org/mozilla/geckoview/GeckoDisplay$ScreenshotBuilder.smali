.class public final Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenshotBuilder"
.end annotation


# static fields
.field private static final ASPECT:I = 0x2

.field private static final FULL:I = 0x3

.field private static final NONE:I = 0x0

.field private static final RECYCLE:I = 0x4

.field private static final SCALE:I = 0x1


# instance fields
.field private mAspectPreservingWidth:I

.field private mOffsetX:I

.field private mOffsetY:I

.field private mOutHeight:I

.field private mOutWidth:I

.field private mRecycle:Landroid/graphics/Bitmap;

.field private mScale:F

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSizeType:I

.field private mSrcHeight:I

.field private mSrcWidth:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 6
    .line 7
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    return-void
.end method

.method private checkAndSetSizeType(I)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const-string p0, "Size has already been set."

    .line 9
    .line 10
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public aspectPreservingSize(I)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 3
    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    .line 6
    .line 7
    return-object p0
.end method

.method public bitmap(Landroid/graphics/Bitmap;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    const/4 v0, 0x4

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    .line 6
    .line 7
    return-object p0
.end method

.method public capture()Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 13
    .line 14
    const-string v0, "Compositor must be ready before pixels can be captured"

    .line 15
    .line 16
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 27
    .line 28
    .line 29
    new-instance v0, Landroid/graphics/Rect;

    .line 30
    .line 31
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 32
    .line 33
    .line 34
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 35
    .line 36
    if-eqz v2, :cond_1

    .line 37
    .line 38
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 39
    .line 40
    if-nez v2, :cond_2

    .line 41
    .line 42
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 43
    .line 44
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 52
    .line 53
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 58
    .line 59
    :cond_2
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 60
    .line 61
    if-eqz v2, :cond_6

    .line 62
    .line 63
    const/4 v3, 0x1

    .line 64
    if-eq v2, v3, :cond_5

    .line 65
    .line 66
    const/4 v3, 0x2

    .line 67
    if-eq v2, v3, :cond_4

    .line 68
    .line 69
    const/4 v0, 0x4

    .line 70
    if-eq v2, v0, :cond_3

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    .line 74
    .line 75
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 80
    .line 81
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    .line 82
    .line 83
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_4
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 91
    .line 92
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 93
    .line 94
    .line 95
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    .line 96
    .line 97
    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 98
    .line 99
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    int-to-double v2, v2

    .line 104
    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    .line 105
    .line 106
    int-to-double v4, v4

    .line 107
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    int-to-double v6, v0

    .line 112
    div-double/2addr v4, v6

    .line 113
    mul-double/2addr v4, v2

    .line 114
    double-to-int v0, v4

    .line 115
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 116
    .line 117
    goto :goto_0

    .line 118
    :cond_5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 119
    .line 120
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    int-to-float v2, v2

    .line 128
    iget v3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    .line 129
    .line 130
    mul-float/2addr v2, v3

    .line 131
    float-to-int v2, v2

    .line 132
    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 133
    .line 134
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    int-to-float v0, v0

    .line 139
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    .line 140
    .line 141
    mul-float/2addr v0, v2

    .line 142
    float-to-int v0, v0

    .line 143
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 144
    .line 145
    goto :goto_0

    .line 146
    :cond_6
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 147
    .line 148
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 149
    .line 150
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 151
    .line 152
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 153
    .line 154
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    .line 155
    .line 156
    if-nez v0, :cond_7

    .line 157
    .line 158
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 159
    .line 160
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 161
    .line 162
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 163
    .line 164
    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 165
    .line 166
    .line 167
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    :cond_7
    move-object v2, v0

    .line 169
    goto :goto_2

    .line 170
    :catchall_0
    move-exception v0

    .line 171
    move-object p0, v0

    .line 172
    nop

    .line 173
    instance-of v0, p0, Ljava/lang/NullPointerException;

    .line 174
    .line 175
    if-nez v0, :cond_9

    .line 176
    .line 177
    instance-of v0, p0, Ljava/lang/OutOfMemoryError;

    .line 178
    .line 179
    if-eqz v0, :cond_8

    .line 180
    .line 181
    goto :goto_1

    .line 182
    :cond_8
    new-instance v0, Ljava/lang/Throwable;

    .line 183
    .line 184
    const-string v1, "Failed to create bitmap"

    .line 185
    .line 186
    invoke-direct {v0, v1, p0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 187
    .line 188
    .line 189
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    return-object p0

    .line 194
    :cond_9
    :goto_1
    new-instance p0, Ljava/lang/OutOfMemoryError;

    .line 195
    .line 196
    const-string v0, "Not enough memory to allocate for bitmap"

    .line 197
    .line 198
    invoke-direct {p0, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    return-object p0

    .line 206
    :goto_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 207
    .line 208
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 209
    .line 210
    iget v3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 211
    .line 212
    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 213
    .line 214
    iget v5, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 215
    .line 216
    iget v6, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 217
    .line 218
    iget v7, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 219
    .line 220
    iget v8, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 221
    .line 222
    invoke-virtual/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->requestScreenPixels(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIII)V

    .line 223
    .line 224
    .line 225
    return-object v1
.end method

.method public scale(F)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 3
    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    .line 6
    .line 7
    return-object p0
.end method

.method public size(II)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 3
    .line 4
    .line 5
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 6
    .line 7
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 8
    .line 9
    return-object p0
.end method

.method public source(IIII)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 0

    .line 22
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 23
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 24
    iput p3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 25
    iput p4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    return-object p0
.end method

.method public source(Landroid/graphics/Rect;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    iget v0, p1, Landroid/graphics/Rect;->left:I

    .line 2
    .line 3
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 4
    .line 5
    iget v0, p1, Landroid/graphics/Rect;->top:I

    .line 6
    .line 7
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 20
    .line 21
    return-object p0
.end method
