.class Lorg/mozilla/gecko/GeckoSensor;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static a:Lorg/mozilla/gecko/g;

.field public static b:Landroid/hardware/Sensor;

.field public static c:Landroid/hardware/Sensor;

.field public static d:Landroid/hardware/Sensor;

.field public static e:Landroid/hardware/Sensor;

.field public static f:Landroid/hardware/Sensor;

.field public static g:Landroid/hardware/Sensor;

.field public static h:Landroid/hardware/Sensor;


# direct methods
.method private static disableSensor(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto/16 :goto_0

    .line 6
    .line 7
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "sensor"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Landroid/hardware/SensorManager;

    .line 18
    .line 19
    if-eqz p0, :cond_7

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    if-eq p0, v1, :cond_6

    .line 23
    .line 24
    const/4 v1, 0x3

    .line 25
    if-eq p0, v1, :cond_5

    .line 26
    .line 27
    const/4 v1, 0x4

    .line 28
    if-eq p0, v1, :cond_4

    .line 29
    .line 30
    const/4 v1, 0x5

    .line 31
    if-eq p0, v1, :cond_3

    .line 32
    .line 33
    const/4 v1, 0x6

    .line 34
    if-eq p0, v1, :cond_2

    .line 35
    .line 36
    const/4 v1, 0x7

    .line 37
    if-eq p0, v1, :cond_1

    .line 38
    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string v1, "Error! Can\'t disable unknown SENSOR type "

    .line 42
    .line 43
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    const-string v0, "GeckoSensor"

    .line 54
    .line 55
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 60
    .line 61
    if-eqz p0, :cond_2

    .line 62
    .line 63
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 64
    .line 65
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->g:Landroid/hardware/Sensor;

    .line 70
    .line 71
    if-eqz p0, :cond_7

    .line 72
    .line 73
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 74
    .line 75
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->f:Landroid/hardware/Sensor;

    .line 80
    .line 81
    if-eqz p0, :cond_8

    .line 82
    .line 83
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 84
    .line 85
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_4
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 90
    .line 91
    if-eqz p0, :cond_8

    .line 92
    .line 93
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 94
    .line 95
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->c:Landroid/hardware/Sensor;

    .line 100
    .line 101
    if-eqz p0, :cond_8

    .line 102
    .line 103
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 104
    .line 105
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->b:Landroid/hardware/Sensor;

    .line 110
    .line 111
    if-eqz p0, :cond_8

    .line 112
    .line 113
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 114
    .line 115
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->e:Landroid/hardware/Sensor;

    .line 120
    .line 121
    if-eqz p0, :cond_8

    .line 122
    .line 123
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 124
    .line 125
    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 126
    .line 127
    .line 128
    :cond_8
    :goto_0
    return-void
.end method

.method private static enableSensor(I)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/gecko/g;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 11
    .line 12
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "sensor"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Landroid/hardware/SensorManager;

    .line 23
    .line 24
    const/4 v1, 0x3

    .line 25
    const/16 v2, 0x411a

    .line 26
    .line 27
    if-eqz p0, :cond_f

    .line 28
    .line 29
    const/4 v3, 0x1

    .line 30
    if-eq p0, v3, :cond_d

    .line 31
    .line 32
    if-eq p0, v1, :cond_b

    .line 33
    .line 34
    const/4 v3, 0x4

    .line 35
    if-eq p0, v3, :cond_9

    .line 36
    .line 37
    const/4 v4, 0x5

    .line 38
    if-eq p0, v4, :cond_7

    .line 39
    .line 40
    const/4 v4, 0x6

    .line 41
    if-eq p0, v4, :cond_5

    .line 42
    .line 43
    const/4 v4, 0x7

    .line 44
    if-eq p0, v4, :cond_1

    .line 45
    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string v1, "Error! Can\'t enable unknown SENSOR type "

    .line 49
    .line 50
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    const-string v0, "GeckoSensor"

    .line 61
    .line 62
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 67
    .line 68
    if-nez p0, :cond_2

    .line 69
    .line 70
    const/16 p0, 0xf

    .line 71
    .line 72
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 77
    .line 78
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 79
    .line 80
    if-eqz p0, :cond_5

    .line 81
    .line 82
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 83
    .line 84
    if-nez p0, :cond_3

    .line 85
    .line 86
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 91
    .line 92
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 93
    .line 94
    if-eqz p0, :cond_4

    .line 95
    .line 96
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 97
    .line 98
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 99
    .line 100
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 101
    .line 102
    .line 103
    return-void

    .line 104
    :cond_4
    const/4 p0, 0x0

    .line 105
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->h:Landroid/hardware/Sensor;

    .line 106
    .line 107
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->g:Landroid/hardware/Sensor;

    .line 108
    .line 109
    if-nez p0, :cond_6

    .line 110
    .line 111
    const/16 p0, 0xb

    .line 112
    .line 113
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->g:Landroid/hardware/Sensor;

    .line 118
    .line 119
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->g:Landroid/hardware/Sensor;

    .line 120
    .line 121
    if-eqz p0, :cond_f

    .line 122
    .line 123
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 124
    .line 125
    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 126
    .line 127
    .line 128
    return-void

    .line 129
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->f:Landroid/hardware/Sensor;

    .line 130
    .line 131
    if-nez p0, :cond_8

    .line 132
    .line 133
    invoke-virtual {v0, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->f:Landroid/hardware/Sensor;

    .line 138
    .line 139
    :cond_8
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->f:Landroid/hardware/Sensor;

    .line 140
    .line 141
    if-eqz p0, :cond_11

    .line 142
    .line 143
    sget-object v2, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 144
    .line 145
    invoke-virtual {v0, v2, p0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 146
    .line 147
    .line 148
    return-void

    .line 149
    :cond_9
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 150
    .line 151
    if-nez p0, :cond_a

    .line 152
    .line 153
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 158
    .line 159
    :cond_a
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->d:Landroid/hardware/Sensor;

    .line 160
    .line 161
    if-eqz p0, :cond_11

    .line 162
    .line 163
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 164
    .line 165
    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 166
    .line 167
    .line 168
    return-void

    .line 169
    :cond_b
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->c:Landroid/hardware/Sensor;

    .line 170
    .line 171
    if-nez p0, :cond_c

    .line 172
    .line 173
    const/16 p0, 0xa

    .line 174
    .line 175
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 176
    .line 177
    .line 178
    move-result-object p0

    .line 179
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->c:Landroid/hardware/Sensor;

    .line 180
    .line 181
    :cond_c
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->c:Landroid/hardware/Sensor;

    .line 182
    .line 183
    if-eqz p0, :cond_11

    .line 184
    .line 185
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 186
    .line 187
    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 188
    .line 189
    .line 190
    return-void

    .line 191
    :cond_d
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->b:Landroid/hardware/Sensor;

    .line 192
    .line 193
    if-nez p0, :cond_e

    .line 194
    .line 195
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->b:Landroid/hardware/Sensor;

    .line 200
    .line 201
    :cond_e
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->b:Landroid/hardware/Sensor;

    .line 202
    .line 203
    if-eqz p0, :cond_11

    .line 204
    .line 205
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 206
    .line 207
    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 208
    .line 209
    .line 210
    return-void

    .line 211
    :cond_f
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->e:Landroid/hardware/Sensor;

    .line 212
    .line 213
    if-nez p0, :cond_10

    .line 214
    .line 215
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->e:Landroid/hardware/Sensor;

    .line 220
    .line 221
    :cond_10
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->e:Landroid/hardware/Sensor;

    .line 222
    .line 223
    if-eqz p0, :cond_11

    .line 224
    .line 225
    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->a:Lorg/mozilla/gecko/g;

    .line 226
    .line 227
    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 228
    .line 229
    .line 230
    :cond_11
    return-void
.end method

.method public static native onSensorChanged(IFFFFJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method
