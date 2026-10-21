.class public Lorg/mozilla/gecko/GeckoBatteryManager;
.super Landroid/content/BroadcastReceiver;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static c:J = 0x0L

.field public static d:Z = false

.field public static e:D = 1.0

.field public static f:Z = true

.field public static g:D

.field public static final h:Lorg/mozilla/gecko/GeckoBatteryManager;


# instance fields
.field public final a:Landroid/content/IntentFilter;

.field public b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/GeckoBatteryManager;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoBatteryManager;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/GeckoBatteryManager;->h:Lorg/mozilla/gecko/GeckoBatteryManager;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/content/IntentFilter;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->a:Landroid/content/IntentFilter;

    .line 10
    .line 11
    const-string p0, "android.intent.action.BATTERY_CHANGED"

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private static native onBatteryChange(DZD)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 19

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const-string v2, "android.intent.action.BATTERY_CHANGED"

    .line 8
    .line 9
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const-string v2, "GeckoBatteryManager"

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    const-string v0, "Got an unexpected intent!"

    .line 18
    .line 19
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    sget-boolean v1, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 24
    .line 25
    sget-wide v3, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 26
    .line 27
    const-string v5, "present"

    .line 28
    .line 29
    const/4 v6, 0x0

    .line 30
    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    const/4 v7, 0x1

    .line 35
    const-wide/16 v8, 0x0

    .line 36
    .line 37
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    .line 38
    .line 39
    if-nez v5, :cond_2

    .line 40
    .line 41
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 42
    .line 43
    const-string v12, "Galaxy Nexus"

    .line 44
    .line 45
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v5

    .line 49
    if-eqz v5, :cond_1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    sput-wide v10, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 53
    .line 54
    sput-boolean v7, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 55
    .line 56
    sput-wide v8, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 57
    .line 58
    goto/16 :goto_5

    .line 59
    .line 60
    :cond_2
    :goto_0
    const-string v5, "plugged"

    .line 61
    .line 62
    const/4 v12, -0x1

    .line 63
    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    if-ne v5, v12, :cond_3

    .line 68
    .line 69
    sput-boolean v7, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 70
    .line 71
    const-string v5, "Failed to get the plugged status!"

    .line 72
    .line 73
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    if-eqz v5, :cond_4

    .line 78
    .line 79
    move v6, v7

    .line 80
    :cond_4
    sput-boolean v6, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 81
    .line 82
    :goto_1
    sget-boolean v5, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 83
    .line 84
    const-wide/16 v6, 0x0

    .line 85
    .line 86
    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    .line 87
    .line 88
    if-eq v5, v1, :cond_5

    .line 89
    .line 90
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 91
    .line 92
    sput-wide v6, Lorg/mozilla/gecko/GeckoBatteryManager;->c:J

    .line 93
    .line 94
    :cond_5
    const-string v5, "level"

    .line 95
    .line 96
    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 97
    .line 98
    .line 99
    move-result v5

    .line 100
    move-wide/from16 p0, v6

    .line 101
    .line 102
    int-to-double v6, v5

    .line 103
    const-string v5, "scale"

    .line 104
    .line 105
    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    move-wide v15, v8

    .line 110
    int-to-double v8, v0

    .line 111
    cmpl-double v0, v6, v13

    .line 112
    .line 113
    if-eqz v0, :cond_7

    .line 114
    .line 115
    cmpl-double v0, v8, v13

    .line 116
    .line 117
    if-nez v0, :cond_6

    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_6
    div-double/2addr v6, v8

    .line 121
    sput-wide v6, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 122
    .line 123
    goto :goto_3

    .line 124
    :cond_7
    :goto_2
    const-string v0, "Failed to get battery level!"

    .line 125
    .line 126
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    sput-wide v10, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 130
    .line 131
    :goto_3
    sget-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 132
    .line 133
    cmpl-double v0, v5, v10

    .line 134
    .line 135
    if-nez v0, :cond_8

    .line 136
    .line 137
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 138
    .line 139
    if-eqz v0, :cond_8

    .line 140
    .line 141
    sput-wide v15, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 142
    .line 143
    goto :goto_5

    .line 144
    :cond_8
    cmpl-double v0, v5, v3

    .line 145
    .line 146
    if-eqz v0, :cond_d

    .line 147
    .line 148
    sget-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->c:J

    .line 149
    .line 150
    cmp-long v0, v5, p0

    .line 151
    .line 152
    if-eqz v0, :cond_c

    .line 153
    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 155
    .line 156
    .line 157
    move-result-wide v5

    .line 158
    sget-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->c:J

    .line 159
    .line 160
    sub-long v7, v5, v7

    .line 161
    .line 162
    const-wide/16 v17, 0x3e8

    .line 163
    .line 164
    div-long v7, v7, v17

    .line 165
    .line 166
    sget-wide v17, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 167
    .line 168
    move-wide/from16 p0, v10

    .line 169
    .line 170
    sub-double v10, v17, v3

    .line 171
    .line 172
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 173
    .line 174
    if-eqz v0, :cond_a

    .line 175
    .line 176
    cmpg-double v0, v10, v15

    .line 177
    .line 178
    if-gez v0, :cond_9

    .line 179
    .line 180
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 181
    .line 182
    goto :goto_4

    .line 183
    :cond_9
    long-to-double v7, v7

    .line 184
    div-double/2addr v7, v10

    .line 185
    sub-double v10, p0, v17

    .line 186
    .line 187
    mul-double/2addr v10, v7

    .line 188
    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    .line 189
    .line 190
    .line 191
    move-result-wide v7

    .line 192
    long-to-double v7, v7

    .line 193
    sput-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 194
    .line 195
    goto :goto_4

    .line 196
    :cond_a
    cmpl-double v0, v10, v15

    .line 197
    .line 198
    if-lez v0, :cond_b

    .line 199
    .line 200
    const-string v0, "When discharging, level should decrease!"

    .line 201
    .line 202
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    .line 204
    .line 205
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 206
    .line 207
    goto :goto_4

    .line 208
    :cond_b
    long-to-double v7, v7

    .line 209
    neg-double v9, v10

    .line 210
    div-double/2addr v7, v9

    .line 211
    mul-double v7, v7, v17

    .line 212
    .line 213
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    .line 214
    .line 215
    .line 216
    move-result-wide v7

    .line 217
    long-to-double v7, v7

    .line 218
    sput-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 219
    .line 220
    :goto_4
    sput-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->c:J

    .line 221
    .line 222
    goto :goto_5

    .line 223
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 224
    .line 225
    .line 226
    move-result-wide v5

    .line 227
    sput-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->c:J

    .line 228
    .line 229
    :cond_d
    :goto_5
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->d:Z

    .line 230
    .line 231
    if-eqz v0, :cond_f

    .line 232
    .line 233
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->f:Z

    .line 234
    .line 235
    if-ne v1, v0, :cond_e

    .line 236
    .line 237
    sget-wide v1, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 238
    .line 239
    cmpl-double v1, v3, v1

    .line 240
    .line 241
    if-eqz v1, :cond_f

    .line 242
    .line 243
    :cond_e
    sget-wide v1, Lorg/mozilla/gecko/GeckoBatteryManager;->e:D

    .line 244
    .line 245
    sget-wide v3, Lorg/mozilla/gecko/GeckoBatteryManager;->g:D

    .line 246
    .line 247
    invoke-static {v1, v2, v0, v3, v4}, Lorg/mozilla/gecko/GeckoBatteryManager;->onBatteryChange(DZD)V

    .line 248
    .line 249
    .line 250
    :cond_f
    return-void
.end method
