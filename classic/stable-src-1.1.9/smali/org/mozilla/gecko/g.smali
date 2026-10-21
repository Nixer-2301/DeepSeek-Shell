.class public final Lorg/mozilla/gecko/g;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# virtual methods
.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 11

    .line 1
    iget-object p0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getType()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    iget-wide v0, p1, Landroid/hardware/SensorEvent;->timestamp:J

    .line 8
    .line 9
    const-wide/16 v2, 0x3e8

    .line 10
    .line 11
    div-long v9, v0, v2

    .line 12
    .line 13
    const/16 v0, 0xa

    .line 14
    .line 15
    const/4 v1, 0x2

    .line 16
    const/4 v2, 0x3

    .line 17
    const/4 v3, 0x0

    .line 18
    const/4 v4, 0x0

    .line 19
    const/4 v5, 0x1

    .line 20
    if-eq p0, v5, :cond_6

    .line 21
    .line 22
    const/16 v6, 0xf

    .line 23
    .line 24
    const/16 v7, 0xb

    .line 25
    .line 26
    const/4 v8, 0x4

    .line 27
    if-eq p0, v6, :cond_2

    .line 28
    .line 29
    if-eq p0, v2, :cond_6

    .line 30
    .line 31
    if-eq p0, v8, :cond_1

    .line 32
    .line 33
    const/4 v6, 0x5

    .line 34
    if-eq p0, v6, :cond_0

    .line 35
    .line 36
    if-eq p0, v0, :cond_6

    .line 37
    .line 38
    if-eq p0, v7, :cond_2

    .line 39
    .line 40
    move v5, v4

    .line 41
    move v6, v5

    .line 42
    move v7, v6

    .line 43
    move v8, v7

    .line 44
    move v4, v3

    .line 45
    goto/16 :goto_3

    .line 46
    .line 47
    :cond_0
    iget-object p0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 48
    .line 49
    aget p0, p0, v3

    .line 50
    .line 51
    move v5, p0

    .line 52
    move v7, v4

    .line 53
    move v8, v7

    .line 54
    move v4, v6

    .line 55
    move v6, v8

    .line 56
    goto/16 :goto_3

    .line 57
    .line 58
    :cond_1
    iget-object p0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 59
    .line 60
    aget p0, p0, v3

    .line 61
    .line 62
    float-to-double v2, p0

    .line 63
    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    .line 64
    .line 65
    .line 66
    move-result-wide v2

    .line 67
    double-to-float p0, v2

    .line 68
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 69
    .line 70
    aget v0, v0, v5

    .line 71
    .line 72
    float-to-double v2, v0

    .line 73
    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    double-to-float v0, v2

    .line 78
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 79
    .line 80
    aget p1, p1, v1

    .line 81
    .line 82
    float-to-double v1, p1

    .line 83
    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    .line 84
    .line 85
    .line 86
    move-result-wide v1

    .line 87
    double-to-float p1, v1

    .line 88
    move v5, v8

    .line 89
    move v8, v4

    .line 90
    move v4, v5

    .line 91
    move v5, p0

    .line 92
    move v7, p1

    .line 93
    move v6, v0

    .line 94
    goto :goto_3

    .line 95
    :cond_2
    if-ne p0, v7, :cond_3

    .line 96
    .line 97
    const/4 p0, 0x6

    .line 98
    goto :goto_0

    .line 99
    :cond_3
    const/4 p0, 0x7

    .line 100
    :goto_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 101
    .line 102
    aget v0, p1, v3

    .line 103
    .line 104
    aget v3, p1, v5

    .line 105
    .line 106
    aget v1, p1, v1

    .line 107
    .line 108
    array-length v5, p1

    .line 109
    if-lt v5, v8, :cond_5

    .line 110
    .line 111
    aget v4, p1, v2

    .line 112
    .line 113
    :cond_4
    :goto_1
    move v5, v0

    .line 114
    move v7, v1

    .line 115
    move v6, v3

    .line 116
    move v8, v4

    .line 117
    move v4, p0

    .line 118
    goto :goto_3

    .line 119
    :cond_5
    const/high16 p1, 0x3f800000    # 1.0f

    .line 120
    .line 121
    mul-float v2, v0, v0

    .line 122
    .line 123
    sub-float/2addr p1, v2

    .line 124
    mul-float v2, v3, v3

    .line 125
    .line 126
    sub-float/2addr p1, v2

    .line 127
    mul-float v2, v1, v1

    .line 128
    .line 129
    sub-float/2addr p1, v2

    .line 130
    cmpl-float v2, p1, v4

    .line 131
    .line 132
    if-lez v2, :cond_4

    .line 133
    .line 134
    float-to-double v4, p1

    .line 135
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    .line 136
    .line 137
    .line 138
    move-result-wide v4

    .line 139
    double-to-float v4, v4

    .line 140
    goto :goto_1

    .line 141
    :cond_6
    if-ne p0, v5, :cond_7

    .line 142
    .line 143
    move v2, v5

    .line 144
    goto :goto_2

    .line 145
    :cond_7
    if-ne p0, v0, :cond_8

    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_8
    move v2, v3

    .line 149
    :goto_2
    iget-object p0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 150
    .line 151
    aget p1, p0, v3

    .line 152
    .line 153
    aget v0, p0, v5

    .line 154
    .line 155
    aget p0, p0, v1

    .line 156
    .line 157
    move v7, p0

    .line 158
    move v5, p1

    .line 159
    move v6, v0

    .line 160
    move v8, v4

    .line 161
    move v4, v2

    .line 162
    :goto_3
    invoke-static/range {v4 .. v10}, Lorg/mozilla/gecko/GeckoSensor;->onSensorChanged(IFFFFJ)V

    .line 163
    .line 164
    .line 165
    return-void
.end method
