.class Lorg/mozilla/geckoview/PanZoomController$MotionEventData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MotionEventData"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final action:I

.field public final actionIndex:I

.field public final historicalOrientation:[F

.field public final historicalPressure:[F

.field public final historicalTime:[J

.field public final historicalToolMajor:[F

.field public final historicalToolMinor:[F

.field public final historicalX:[F

.field public final historicalY:[F

.field public final historySize:I

.field public final metaState:I

.field public final orientation:[F

.field public final pointerId:[I

.field public final pressure:[F

.field public final tilt:[F

.field public final time:J

.field public final toolMajor:[F

.field public final toolMinor:[F

.field public final toolType:I

.field public final x:[F

.field public final y:[F


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->action:I

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->actionIndex:I

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v1

    .line 24
    iput-wide v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->time:J

    .line 25
    .line 26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->metaState:I

    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    iput v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolType:I

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    iput v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    .line 44
    .line 45
    new-array v3, v2, [J

    .line 46
    .line 47
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    .line 48
    .line 49
    mul-int v3, v2, v0

    .line 50
    .line 51
    new-array v3, v3, [F

    .line 52
    .line 53
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    .line 54
    .line 55
    mul-int v3, v2, v0

    .line 56
    .line 57
    new-array v3, v3, [F

    .line 58
    .line 59
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    .line 60
    .line 61
    mul-int v3, v2, v0

    .line 62
    .line 63
    new-array v3, v3, [F

    .line 64
    .line 65
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    .line 66
    .line 67
    mul-int v3, v2, v0

    .line 68
    .line 69
    new-array v3, v3, [F

    .line 70
    .line 71
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    .line 72
    .line 73
    mul-int v3, v2, v0

    .line 74
    .line 75
    new-array v3, v3, [F

    .line 76
    .line 77
    iput-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    .line 78
    .line 79
    mul-int/2addr v2, v0

    .line 80
    new-array v2, v2, [F

    .line 81
    .line 82
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    .line 83
    .line 84
    new-array v2, v0, [I

    .line 85
    .line 86
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    .line 87
    .line 88
    new-array v2, v0, [F

    .line 89
    .line 90
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    .line 91
    .line 92
    new-array v2, v0, [F

    .line 93
    .line 94
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    .line 95
    .line 96
    new-array v2, v0, [F

    .line 97
    .line 98
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    .line 99
    .line 100
    new-array v2, v0, [F

    .line 101
    .line 102
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    .line 103
    .line 104
    new-array v2, v0, [F

    .line 105
    .line 106
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->tilt:[F

    .line 107
    .line 108
    new-array v2, v0, [F

    .line 109
    .line 110
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    .line 111
    .line 112
    new-array v2, v0, [F

    .line 113
    .line 114
    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    .line 115
    .line 116
    move v2, v1

    .line 117
    :goto_0
    iget v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    .line 118
    .line 119
    if-ge v2, v3, :cond_0

    .line 120
    .line 121
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    .line 122
    .line 123
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    .line 124
    .line 125
    .line 126
    move-result-wide v4

    .line 127
    aput-wide v4, v3, v2

    .line 128
    .line 129
    add-int/lit8 v2, v2, 0x1

    .line 130
    .line 131
    goto :goto_0

    .line 132
    :cond_0
    new-instance v2, Landroid/view/MotionEvent$PointerCoords;

    .line 133
    .line 134
    invoke-direct {v2}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 135
    .line 136
    .line 137
    move v3, v1

    .line 138
    :goto_1
    if-ge v3, v0, :cond_2

    .line 139
    .line 140
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    .line 141
    .line 142
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 143
    .line 144
    .line 145
    move-result v5

    .line 146
    aput v5, v4, v3

    .line 147
    .line 148
    move v4, v1

    .line 149
    :goto_2
    iget v5, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    .line 150
    .line 151
    if-ge v4, v5, :cond_1

    .line 152
    .line 153
    invoke-virtual {p1, v3, v4, v2}, Landroid/view/MotionEvent;->getHistoricalPointerCoords(IILandroid/view/MotionEvent$PointerCoords;)V

    .line 154
    .line 155
    .line 156
    mul-int v5, v4, v0

    .line 157
    .line 158
    add-int/2addr v5, v3

    .line 159
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    .line 160
    .line 161
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 162
    .line 163
    aput v7, v6, v5

    .line 164
    .line 165
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    .line 166
    .line 167
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 168
    .line 169
    aput v7, v6, v5

    .line 170
    .line 171
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    .line 172
    .line 173
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 174
    .line 175
    aput v7, v6, v5

    .line 176
    .line 177
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    .line 178
    .line 179
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 180
    .line 181
    aput v7, v6, v5

    .line 182
    .line 183
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    .line 184
    .line 185
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 186
    .line 187
    aput v7, v6, v5

    .line 188
    .line 189
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    .line 190
    .line 191
    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 192
    .line 193
    aput v7, v6, v5

    .line 194
    .line 195
    add-int/lit8 v4, v4, 0x1

    .line 196
    .line 197
    goto :goto_2

    .line 198
    :cond_1
    invoke-virtual {p1, v3, v2}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 199
    .line 200
    .line 201
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    .line 202
    .line 203
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 204
    .line 205
    aput v5, v4, v3

    .line 206
    .line 207
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    .line 208
    .line 209
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 210
    .line 211
    aput v5, v4, v3

    .line 212
    .line 213
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    .line 214
    .line 215
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 216
    .line 217
    aput v5, v4, v3

    .line 218
    .line 219
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    .line 220
    .line 221
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 222
    .line 223
    aput v5, v4, v3

    .line 224
    .line 225
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->tilt:[F

    .line 226
    .line 227
    const/16 v5, 0x19

    .line 228
    .line 229
    invoke-virtual {v2, v5}, Landroid/view/MotionEvent$PointerCoords;->getAxisValue(I)F

    .line 230
    .line 231
    .line 232
    move-result v5

    .line 233
    aput v5, v4, v3

    .line 234
    .line 235
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    .line 236
    .line 237
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 238
    .line 239
    aput v5, v4, v3

    .line 240
    .line 241
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    .line 242
    .line 243
    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 244
    .line 245
    aput v5, v4, v3

    .line 246
    .line 247
    add-int/lit8 v3, v3, 0x1

    .line 248
    .line 249
    goto :goto_1

    .line 250
    :cond_2
    return-void
.end method
