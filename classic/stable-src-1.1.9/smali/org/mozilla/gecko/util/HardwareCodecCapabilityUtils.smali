.class public final Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/lang/String;

.field public static final c:[Ljava/lang/String;

.field public static final d:[Ljava/lang/String;

.field public static final e:[I

.field public static final f:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    const-string v0, "OMX.qcom."

    .line 2
    .line 3
    const-string v1, "OMX.Intel."

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    sput-object v2, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->a:[Ljava/lang/String;

    .line 10
    .line 11
    const-string v2, "OMX.Exynos."

    .line 12
    .line 13
    const-string v3, "c2.exynos"

    .line 14
    .line 15
    const-string v4, "OMX.Nvidia."

    .line 16
    .line 17
    filled-new-array {v0, v4, v2, v3, v1}, [Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b:[Ljava/lang/String;

    .line 22
    .line 23
    const-string v7, "OMX.Nvidia."

    .line 24
    .line 25
    const-string v8, "OMX.rk."

    .line 26
    .line 27
    const-string v1, "OMX.qcom."

    .line 28
    .line 29
    const-string v2, "OMX.Exynos."

    .line 30
    .line 31
    const-string v3, "c2.exynos"

    .line 32
    .line 33
    const-string v4, "OMX.allwinner."

    .line 34
    .line 35
    const-string v5, "OMX.amlogic."

    .line 36
    .line 37
    const-string v6, "OMX.MTK."

    .line 38
    .line 39
    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->c:[Ljava/lang/String;

    .line 44
    .line 45
    const-string v13, "OMX.amlogic."

    .line 46
    .line 47
    const-string v14, "OMX.rk."

    .line 48
    .line 49
    const-string v1, "OMX.qcom."

    .line 50
    .line 51
    const-string v2, "OMX.Intel."

    .line 52
    .line 53
    const-string v3, "OMX.Exynos."

    .line 54
    .line 55
    const-string v4, "c2.exynos"

    .line 56
    .line 57
    const-string v5, "OMX.Nvidia"

    .line 58
    .line 59
    const-string v6, "OMX.SEC."

    .line 60
    .line 61
    const-string v7, "OMX.IMG."

    .line 62
    .line 63
    const-string v8, "OMX.k3."

    .line 64
    .line 65
    const-string v9, "OMX.hisi."

    .line 66
    .line 67
    const-string v10, "OMX.TI."

    .line 68
    .line 69
    const-string v11, "OMX.MTK."

    .line 70
    .line 71
    const-string v12, "OMX.allwinner."

    .line 72
    .line 73
    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->d:[Ljava/lang/String;

    .line 78
    .line 79
    const v0, 0x7fa30c00

    .line 80
    .line 81
    .line 82
    const v1, 0x7fa30c04

    .line 83
    .line 84
    .line 85
    const/16 v2, 0x13

    .line 86
    .line 87
    const/16 v3, 0x15

    .line 88
    .line 89
    filled-new-array {v2, v3, v0, v1}, [I

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->e:[I

    .line 94
    .line 95
    const-string v13, "300E5EV/300E4EV/270E5EV/270E4EV/2470EV/2470EE"

    .line 96
    .line 97
    const-string v14, "LG-D605"

    .line 98
    .line 99
    const-string v1, "GT-I9300"

    .line 100
    .line 101
    const-string v2, "SCH-I535"

    .line 102
    .line 103
    const-string v3, "SGH-T999"

    .line 104
    .line 105
    const-string v4, "SAMSUNG-SGH-T999"

    .line 106
    .line 107
    const-string v5, "SGH-M919"

    .line 108
    .line 109
    const-string v6, "GT-I9505"

    .line 110
    .line 111
    const-string v7, "GT-I9515"

    .line 112
    .line 113
    const-string v8, "SCH-R970"

    .line 114
    .line 115
    const-string v9, "SGH-I337"

    .line 116
    .line 117
    const-string v10, "SPH-L720"

    .line 118
    .line 119
    const-string v11, "SAMSUNG-SGH-I337"

    .line 120
    .line 121
    const-string v12, "GT-I9195"

    .line 122
    .line 123
    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->f:[Ljava/lang/String;

    .line 128
    .line 129
    return-void
.end method

.method public static a()[Landroid/media/MediaCodecInfo;
    .locals 7

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    :try_start_0
    new-instance v2, Landroid/media/MediaCodecList;

    .line 8
    .line 9
    invoke-direct {v2, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    .line 13
    .line 14
    .line 15
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    goto :goto_0

    .line 17
    :catch_0
    move-exception v2

    .line 18
    const-string v3, "HardwareCodecCapability"

    .line 19
    .line 20
    const-string v4, "Failed to retrieve media codec support list"

    .line 21
    .line 22
    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    new-array v2, v1, [Landroid/media/MediaCodecInfo;

    .line 26
    .line 27
    :goto_0
    array-length v3, v2

    .line 28
    move v4, v1

    .line 29
    :goto_1
    if-ge v4, v3, :cond_1

    .line 30
    .line 31
    aget-object v5, v2, v4

    .line 32
    .line 33
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    if-nez v6, :cond_0

    .line 38
    .line 39
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    new-array v1, v1, [Landroid/media/MediaCodecInfo;

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    check-cast v0, [Landroid/media/MediaCodecInfo;

    .line 52
    .line 53
    return-object v0
.end method

.method public static b(Ljava/lang/String;Z)Z
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v2, p1

    .line 4
    .line 5
    const-string v3, "HardwareCodecCapability"

    .line 6
    .line 7
    const/4 v4, 0x0

    .line 8
    :try_start_0
    new-instance v0, Landroid/media/MediaCodecList;

    .line 9
    .line 10
    invoke-direct {v0, v4}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    .line 14
    .line 15
    .line 16
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    goto :goto_0

    .line 18
    :catch_0
    move-exception v0

    .line 19
    const-string v5, "Failed to retrieve media codec support list"

    .line 20
    .line 21
    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 22
    .line 23
    .line 24
    new-array v0, v4, [Landroid/media/MediaCodecInfo;

    .line 25
    .line 26
    :goto_0
    array-length v5, v0

    .line 27
    move v6, v4

    .line 28
    :goto_1
    if-ge v6, v5, :cond_a

    .line 29
    .line 30
    aget-object v7, v0, v6

    .line 31
    .line 32
    invoke-virtual {v7}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    .line 33
    .line 34
    .line 35
    move-result v8

    .line 36
    if-eq v8, v2, :cond_0

    .line 37
    .line 38
    :goto_2
    move/from16 v16, v4

    .line 39
    .line 40
    goto/16 :goto_8

    .line 41
    .line 42
    :cond_0
    invoke-virtual {v7}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v8

    .line 46
    array-length v9, v8

    .line 47
    move v10, v4

    .line 48
    :goto_3
    if-ge v10, v9, :cond_2

    .line 49
    .line 50
    aget-object v11, v8, v10

    .line 51
    .line 52
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v11

    .line 56
    if-eqz v11, :cond_1

    .line 57
    .line 58
    invoke-virtual {v7}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    goto :goto_4

    .line 63
    :cond_1
    add-int/lit8 v10, v10, 0x1

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_2
    const/4 v8, 0x0

    .line 67
    :goto_4
    if-nez v8, :cond_3

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v10, "Found candidate"

    .line 73
    .line 74
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string v10, " decoder "

    .line 78
    .line 79
    const-string v11, " encoder "

    .line 80
    .line 81
    if-eqz v2, :cond_4

    .line 82
    .line 83
    move-object v12, v11

    .line 84
    goto :goto_5

    .line 85
    :cond_4
    move-object v12, v10

    .line 86
    :goto_5
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v9

    .line 96
    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    invoke-static/range {p0 .. p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->c(Ljava/lang/String;Z)[Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v9

    .line 103
    invoke-static {v7, v9}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->e(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v9

    .line 107
    if-nez v9, :cond_5

    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_5
    invoke-virtual {v7, v1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 111
    .line 112
    .line 113
    move-result-object v7

    .line 114
    iget-object v9, v7, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    .line 115
    .line 116
    array-length v12, v9

    .line 117
    move v13, v4

    .line 118
    :goto_6
    if-ge v13, v12, :cond_6

    .line 119
    .line 120
    aget v14, v9, v13

    .line 121
    .line 122
    new-instance v15, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    move/from16 v16, v4

    .line 125
    .line 126
    const-string v4, "   Color: 0x"

    .line 127
    .line 128
    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-static {v14}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v4

    .line 135
    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v4

    .line 142
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    add-int/lit8 v13, v13, 0x1

    .line 146
    .line 147
    move/from16 v4, v16

    .line 148
    .line 149
    goto :goto_6

    .line 150
    :cond_6
    move/from16 v16, v4

    .line 151
    .line 152
    iget-object v4, v7, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 153
    .line 154
    array-length v9, v4

    .line 155
    move/from16 v12, v16

    .line 156
    .line 157
    :goto_7
    if-ge v12, v9, :cond_7

    .line 158
    .line 159
    aget-object v13, v4, v12

    .line 160
    .line 161
    new-instance v14, Ljava/lang/StringBuilder;

    .line 162
    .line 163
    const-string v15, "   Profile: 0x"

    .line 164
    .line 165
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    iget v15, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 169
    .line 170
    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v15

    .line 174
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    const-string v15, "/Level=0x"

    .line 178
    .line 179
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    iget v13, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    .line 183
    .line 184
    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v13

    .line 188
    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v13

    .line 195
    invoke-static {v3, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    .line 197
    .line 198
    add-int/lit8 v12, v12, 0x1

    .line 199
    .line 200
    goto :goto_7

    .line 201
    :cond_7
    invoke-static {v7}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->d(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    .line 202
    .line 203
    .line 204
    move-result v4

    .line 205
    const/4 v7, -0x1

    .line 206
    if-eq v4, v7, :cond_9

    .line 207
    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    .line 209
    .line 210
    const-string v1, "Found target"

    .line 211
    .line 212
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    if-eqz v2, :cond_8

    .line 216
    .line 217
    move-object v10, v11

    .line 218
    :cond_8
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    const-string v1, ". Color: 0x"

    .line 225
    .line 226
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v1

    .line 233
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .line 242
    .line 243
    const/4 v0, 0x1

    .line 244
    return v0

    .line 245
    :cond_9
    :goto_8
    add-int/lit8 v6, v6, 0x1

    .line 246
    .line 247
    move/from16 v4, v16

    .line 248
    .line 249
    goto/16 :goto_1

    .line 250
    .line 251
    :cond_a
    move/from16 v16, v4

    .line 252
    .line 253
    return v16
.end method

.method public static c(Ljava/lang/String;Z)[Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "video/avc"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_4

    .line 8
    .line 9
    const-string v0, "video/hevc"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_4

    .line 16
    .line 17
    const-string v0, "video/av01"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const-string v0, "video/x-vnd.on2.vp9"

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->c:[Ljava/lang/String;

    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_1
    const-string v0, "video/x-vnd.on2.vp8"

    .line 38
    .line 39
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-eqz p0, :cond_3

    .line 44
    .line 45
    if-eqz p1, :cond_2

    .line 46
    .line 47
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->a:[Ljava/lang/String;

    .line 48
    .line 49
    return-object p0

    .line 50
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b:[Ljava/lang/String;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_3
    const/4 p0, 0x0

    .line 54
    return-object p0

    .line 55
    :cond_4
    :goto_0
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->d:[Ljava/lang/String;

    .line 56
    .line 57
    return-object p0
.end method

.method public static d(Landroid/media/MediaCodecInfo$CodecCapabilities;)I
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    const/4 v2, 0x4

    .line 4
    if-ge v1, v2, :cond_2

    .line 5
    .line 6
    sget-object v2, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->e:[I

    .line 7
    .line 8
    aget v2, v2, v1

    .line 9
    .line 10
    iget-object v3, p0, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    .line 11
    .line 12
    array-length v4, v3

    .line 13
    move v5, v0

    .line 14
    :goto_1
    if-ge v5, v4, :cond_1

    .line 15
    .line 16
    aget v6, v3, v5

    .line 17
    .line 18
    if-ne v6, v2, :cond_0

    .line 19
    .line 20
    return v6

    .line 21
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_2
    const/4 p0, -0x1

    .line 28
    return p0
.end method

.method public static decodes10Bit(Ljava/lang/String;)Z
    .locals 15
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Landroid/media/MediaCodecList;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    array-length v2, v0

    .line 12
    move v3, v1

    .line 13
    :goto_0
    if-ge v3, v2, :cond_11

    .line 14
    .line 15
    aget-object v4, v0, v3

    .line 16
    .line 17
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    if-eqz v5, :cond_0

    .line 22
    .line 23
    goto/16 :goto_7

    .line 24
    .line 25
    :cond_0
    :try_start_0
    invoke-virtual {v4, p0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    iget-object v4, v4, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 30
    .line 31
    array-length v5, v4

    .line 32
    move v6, v1

    .line 33
    :goto_1
    if-ge v6, v5, :cond_10

    .line 34
    .line 35
    aget-object v7, v4, v6

    .line 36
    .line 37
    const-string v8, "video/avc"

    .line 38
    .line 39
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v8

    .line 43
    const/4 v9, 0x1

    .line 44
    if-eqz v8, :cond_1

    .line 45
    .line 46
    iget v8, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 47
    .line 48
    const/16 v10, 0x10

    .line 49
    .line 50
    if-eq v8, v10, :cond_e

    .line 51
    .line 52
    :cond_1
    const-string v8, "video/x-vnd.on2.vp9"

    .line 53
    .line 54
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v8

    .line 58
    const/16 v10, 0x1d

    .line 59
    .line 60
    const/16 v11, 0x2000

    .line 61
    .line 62
    const/16 v12, 0x1000

    .line 63
    .line 64
    if-eqz v8, :cond_5

    .line 65
    .line 66
    iget v8, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 67
    .line 68
    const/4 v13, 0x4

    .line 69
    if-eq v8, v13, :cond_3

    .line 70
    .line 71
    const/16 v13, 0x8

    .line 72
    .line 73
    if-eq v8, v13, :cond_3

    .line 74
    .line 75
    if-eq v8, v12, :cond_3

    .line 76
    .line 77
    if-ne v8, v11, :cond_2

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_2
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 81
    .line 82
    if-lt v13, v10, :cond_4

    .line 83
    .line 84
    const/16 v13, 0x4000

    .line 85
    .line 86
    if-eq v8, v13, :cond_3

    .line 87
    .line 88
    const v13, 0x8000

    .line 89
    .line 90
    .line 91
    if-ne v8, v13, :cond_4

    .line 92
    .line 93
    :cond_3
    :goto_2
    move v8, v9

    .line 94
    goto :goto_3

    .line 95
    :cond_4
    move v8, v1

    .line 96
    :goto_3
    if-nez v8, :cond_e

    .line 97
    .line 98
    :cond_5
    const-string v8, "video/hevc"

    .line 99
    .line 100
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    const/4 v13, 0x2

    .line 105
    if-eqz v8, :cond_a

    .line 106
    .line 107
    iget v8, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 108
    .line 109
    if-ne v8, v13, :cond_7

    .line 110
    .line 111
    :cond_6
    :goto_4
    move v8, v9

    .line 112
    goto :goto_5

    .line 113
    :cond_7
    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 114
    .line 115
    if-ge v14, v10, :cond_9

    .line 116
    .line 117
    if-ne v8, v12, :cond_8

    .line 118
    .line 119
    goto :goto_4

    .line 120
    :cond_8
    move v8, v1

    .line 121
    goto :goto_5

    .line 122
    :cond_9
    if-eq v8, v12, :cond_6

    .line 123
    .line 124
    if-ne v8, v11, :cond_8

    .line 125
    .line 126
    goto :goto_4

    .line 127
    :goto_5
    if-nez v8, :cond_e

    .line 128
    .line 129
    :cond_a
    const-string v8, "video/av01"

    .line 130
    .line 131
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v8

    .line 135
    if-eqz v8, :cond_f

    .line 136
    .line 137
    iget v7, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 138
    .line 139
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    .line 141
    if-ge v8, v10, :cond_c

    .line 142
    .line 143
    :cond_b
    move v7, v1

    .line 144
    goto :goto_6

    .line 145
    :cond_c
    if-eq v7, v13, :cond_d

    .line 146
    .line 147
    if-eq v7, v12, :cond_d

    .line 148
    .line 149
    if-ne v7, v11, :cond_b

    .line 150
    .line 151
    :cond_d
    move v7, v9

    .line 152
    :goto_6
    if-eqz v7, :cond_f

    .line 153
    .line 154
    :cond_e
    return v9

    .line 155
    :cond_f
    add-int/lit8 v6, v6, 0x1

    .line 156
    .line 157
    goto :goto_1

    .line 158
    :catch_0
    :cond_10
    :goto_7
    add-int/lit8 v3, v3, 0x1

    .line 159
    .line 160
    goto/16 :goto_0

    .line 161
    .line 162
    :cond_11
    return v1
.end method

.method public static e(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z
    .locals 5

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    if-nez p1, :cond_1

    .line 14
    .line 15
    return v0

    .line 16
    :cond_1
    array-length v1, p1

    .line 17
    move v2, v0

    .line 18
    :goto_0
    if-ge v2, v1, :cond_3

    .line 19
    .line 20
    aget-object v3, p1, v2

    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_2

    .line 31
    .line 32
    const/4 p0, 0x1

    .line 33
    return p0

    .line 34
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_3
    return v0
.end method

.method public static getDecoderSupportedMimeTypes()[Ljava/lang/String;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->a()[Landroid/media/MediaCodecInfo;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    array-length v2, v1

    .line 11
    const/4 v3, 0x0

    .line 12
    move v4, v3

    .line 13
    :goto_0
    if-ge v4, v2, :cond_0

    .line 14
    .line 15
    aget-object v5, v1, v4

    .line 16
    .line 17
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    invoke-interface {v0, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v4, v4, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, [Ljava/lang/String;

    .line 38
    .line 39
    return-object v0
.end method

.method public static getDecoderSupportedMimeTypesWithAccelInfo()[Ljava/lang/String;
    .locals 14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/HashSet;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 9
    .line 10
    .line 11
    const-string v2, "video/x-vnd.on2.vp8"

    .line 12
    .line 13
    const-string v3, "video/x-vnd.on2.vp9"

    .line 14
    .line 15
    const-string v4, "video/avc"

    .line 16
    .line 17
    const-string v5, "video/hevc"

    .line 18
    .line 19
    const-string v6, "video/av01"

    .line 20
    .line 21
    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const/4 v3, 0x0

    .line 26
    move v4, v3

    .line 27
    :goto_0
    const/4 v5, 0x5

    .line 28
    if-ge v4, v5, :cond_0

    .line 29
    .line 30
    aget-object v5, v2, v4

    .line 31
    .line 32
    invoke-static {v5, v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->c(Ljava/lang/String;Z)[Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    invoke-interface {v1, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 41
    .line 42
    .line 43
    add-int/lit8 v4, v4, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    new-array v2, v3, [Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v1, [Ljava/lang/String;

    .line 53
    .line 54
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->a()[Landroid/media/MediaCodecInfo;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    array-length v4, v2

    .line 59
    move v5, v3

    .line 60
    :goto_1
    if-ge v5, v4, :cond_4

    .line 61
    .line 62
    aget-object v6, v2, v5

    .line 63
    .line 64
    invoke-static {v6, v1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->e(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v8

    .line 75
    array-length v9, v8

    .line 76
    move v10, v3

    .line 77
    :goto_2
    if-ge v10, v9, :cond_3

    .line 78
    .line 79
    aget-object v11, v8, v10

    .line 80
    .line 81
    if-nez v7, :cond_1

    .line 82
    .line 83
    new-instance v12, Ljava/lang/StringBuilder;

    .line 84
    .line 85
    const-string v13, "SW "

    .line 86
    .line 87
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v11

    .line 97
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    goto :goto_3

    .line 101
    :cond_1
    invoke-virtual {v6, v11}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 102
    .line 103
    .line 104
    move-result-object v12

    .line 105
    invoke-static {v12}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->d(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    .line 106
    .line 107
    .line 108
    move-result v12

    .line 109
    const/4 v13, -0x1

    .line 110
    if-eq v12, v13, :cond_2

    .line 111
    .line 112
    new-instance v12, Ljava/lang/StringBuilder;

    .line 113
    .line 114
    const-string v13, "HW "

    .line 115
    .line 116
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v11

    .line 126
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    :cond_2
    :goto_3
    add-int/lit8 v10, v10, 0x1

    .line 130
    .line 131
    goto :goto_2

    .line 132
    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    if-eqz v2, :cond_5

    .line 144
    .line 145
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    check-cast v2, Ljava/lang/String;

    .line 150
    .line 151
    new-instance v4, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    const-string v5, "MIME support: "

    .line 154
    .line 155
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    const-string v4, "HardwareCodecCapability"

    .line 166
    .line 167
    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    goto :goto_4

    .line 171
    :cond_5
    new-array v1, v3, [Ljava/lang/String;

    .line 172
    .line 173
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    check-cast v0, [Ljava/lang/String;

    .line 178
    .line 179
    return-object v0
.end method

.method public static hasHWAV1(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "video/av01"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static hasHWH264()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "video/avc"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 5
    .line 6
    .line 7
    move-result v2

    .line 8
    const/4 v3, 0x0

    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    invoke-static {v0, v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    return v1

    .line 18
    :cond_0
    return v3
.end method

.method public static hasHWH264(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 19
    const-string v0, "video/avc"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWHEVC(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "video/hevc"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static hasHWVP8(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "video/x-vnd.on2.vp8"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static hasHWVP9(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "video/x-vnd.on2.vp9"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->b(Ljava/lang/String;Z)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
