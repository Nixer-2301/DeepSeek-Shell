.class public Lorg/mozilla/gecko/AndroidGamepadManager;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static a:Z

.field public static final b:Landroid/util/SparseArray;

.field public static final c:Landroid/util/SparseArray;

.field public static d:Ld4;

.field public static final e:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 7
    .line 8
    new-instance v0, Landroid/util/SparseArray;

    .line 9
    .line 10
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->c:Landroid/util/SparseArray;

    .line 14
    .line 15
    const v0, 0x3c23d70a    # 0.01f

    .line 16
    .line 17
    .line 18
    sput v0, Lorg/mozilla/gecko/AndroidGamepadManager;->e:F

    .line 19
    .line 20
    return-void
.end method

.method public static a(Landroid/view/InputDevice;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/view/InputDevice;->getId()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->c:Landroid/util/SparseArray;

    .line 11
    .line 12
    invoke-virtual {v2, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-static {v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->nativeAddGamepad(Ljava/lang/String;)[B

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    if-nez v0, :cond_0

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    new-instance v1, Ll2;

    .line 27
    .line 28
    const/4 v2, 0x4

    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-direct {v1, p0, v0, v2, v3}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 31
    .line 32
    .line 33
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public static b(Landroid/view/MotionEvent;I)F
    .locals 3

    .line 1
    sget v0, Lorg/mozilla/gecko/AndroidGamepadManager;->e:F

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    cmpl-float v2, v0, v1

    .line 5
    .line 6
    if-ltz v2, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p0}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0, p1}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getFlat()F

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getFuzz()F

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    add-float/2addr v0, v2

    .line 26
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    cmpg-float v0, v2, v0

    .line 35
    .line 36
    if-gez v0, :cond_1

    .line 37
    .line 38
    return v1

    .line 39
    :cond_1
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    return p0
.end method

.method public static c(Landroid/view/KeyEvent;)Z
    .locals 11

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto/16 :goto_3

    .line 10
    .line 11
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDeviceId()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->c:Landroid/util/SparseArray;

    .line 16
    .line 17
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    check-cast v3, Ljava/util/List;

    .line 22
    .line 23
    const/4 v4, 0x1

    .line 24
    if-eqz v3, :cond_1

    .line 25
    .line 26
    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    return v4

    .line 30
    :cond_1
    sget-object v3, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 31
    .line 32
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    if-nez v5, :cond_2

    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    if-eqz v3, :cond_5

    .line 43
    .line 44
    invoke-virtual {v3}, Landroid/view/InputDevice;->getSources()I

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    const/16 v6, 0x401

    .line 49
    .line 50
    and-int/2addr v5, v6

    .line 51
    if-ne v5, v6, :cond_5

    .line 52
    .line 53
    invoke-static {v3}, Lorg/mozilla/gecko/AndroidGamepadManager;->a(Landroid/view/InputDevice;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Ljava/util/List;

    .line 61
    .line 62
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    return v4

    .line 66
    :cond_2
    const/16 v2, 0x10

    .line 67
    .line 68
    invoke-static {v2}, Lqt0;->y(I)[I

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    array-length v5, v2

    .line 73
    move v6, v1

    .line 74
    :goto_0
    const/4 v7, -0x1

    .line 75
    if-ge v6, v5, :cond_4

    .line 76
    .line 77
    aget v8, v2, v6

    .line 78
    .line 79
    packed-switch v8, :pswitch_data_0

    .line 80
    .line 81
    .line 82
    const/4 p0, 0x0

    .line 83
    throw p0

    .line 84
    :pswitch_0
    const/16 v9, 0x16

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :pswitch_1
    const/16 v9, 0x15

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :pswitch_2
    const/16 v9, 0x14

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :pswitch_3
    const/16 v9, 0x13

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :pswitch_4
    const/16 v9, 0x6b

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :pswitch_5
    const/16 v9, 0x6a

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :pswitch_6
    const/16 v9, 0x6c

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :pswitch_7
    const/16 v9, 0x6d

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :pswitch_8
    const/16 v9, 0x69

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :pswitch_9
    const/16 v9, 0x68

    .line 112
    .line 113
    goto :goto_1

    .line 114
    :pswitch_a
    const/16 v9, 0x67

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :pswitch_b
    const/16 v9, 0x66

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :pswitch_c
    const/16 v9, 0x64

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :pswitch_d
    const/16 v9, 0x63

    .line 124
    .line 125
    goto :goto_1

    .line 126
    :pswitch_e
    const/16 v9, 0x61

    .line 127
    .line 128
    goto :goto_1

    .line 129
    :pswitch_f
    const/16 v9, 0x60

    .line 130
    .line 131
    :goto_1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 132
    .line 133
    .line 134
    move-result v10

    .line 135
    if-ne v9, v10, :cond_3

    .line 136
    .line 137
    invoke-static {v8}, Lqt0;->x(I)I

    .line 138
    .line 139
    .line 140
    move-result v2

    .line 141
    goto :goto_2

    .line 142
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 143
    .line 144
    goto :goto_0

    .line 145
    :cond_4
    move v2, v7

    .line 146
    :goto_2
    if-ne v2, v7, :cond_6

    .line 147
    .line 148
    :cond_5
    :goto_3
    return v1

    .line 149
    :cond_6
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 150
    .line 151
    .line 152
    move-result v5

    .line 153
    if-lez v5, :cond_7

    .line 154
    .line 155
    return v4

    .line 156
    :cond_7
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    check-cast v0, Le4;

    .line 161
    .line 162
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    .line 163
    .line 164
    .line 165
    move-result p0

    .line 166
    if-nez p0, :cond_8

    .line 167
    .line 168
    move v1, v4

    .line 169
    :cond_8
    iget-object p0, v0, Le4;->a:[B

    .line 170
    .line 171
    if-eqz v1, :cond_9

    .line 172
    .line 173
    const/high16 v0, 0x3f800000    # 1.0f

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_9
    const/4 v0, 0x0

    .line 177
    :goto_4
    invoke-static {p0, v2, v1, v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 178
    .line 179
    .line 180
    return v4

    .line 181
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static d(Landroid/view/MotionEvent;)Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-static {}, Lux0;->c()V

    .line 4
    .line 5
    .line 6
    sget-boolean v1, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getDeviceId()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Le4;

    .line 23
    .line 24
    if-nez v1, :cond_1

    .line 25
    .line 26
    :goto_0
    return v2

    .line 27
    :cond_1
    iget-object v3, v1, Le4;->c:[Z

    .line 28
    .line 29
    iget-object v4, v1, Le4;->a:[B

    .line 30
    .line 31
    iget-object v5, v1, Le4;->d:[I

    .line 32
    .line 33
    const/4 v6, 0x4

    .line 34
    invoke-static {v6}, Lqt0;->y(I)[I

    .line 35
    .line 36
    .line 37
    move-result-object v7

    .line 38
    array-length v7, v7

    .line 39
    new-array v7, v7, [Z

    .line 40
    .line 41
    invoke-static {v6}, Lqt0;->y(I)[I

    .line 42
    .line 43
    .line 44
    move-result-object v8

    .line 45
    array-length v8, v8

    .line 46
    new-array v8, v8, [F

    .line 47
    .line 48
    invoke-static {v6}, Lqt0;->y(I)[I

    .line 49
    .line 50
    .line 51
    move-result-object v9

    .line 52
    array-length v10, v9

    .line 53
    move v11, v2

    .line 54
    move v12, v11

    .line 55
    :goto_1
    const/4 v13, 0x3

    .line 56
    const/4 v15, 0x2

    .line 57
    const/4 v2, 0x1

    .line 58
    if-ge v11, v10, :cond_7

    .line 59
    .line 60
    const/16 v16, 0x0

    .line 61
    .line 62
    aget v14, v9, v11

    .line 63
    .line 64
    if-eq v14, v2, :cond_5

    .line 65
    .line 66
    if-eq v14, v15, :cond_4

    .line 67
    .line 68
    if-eq v14, v13, :cond_3

    .line 69
    .line 70
    if-ne v14, v6, :cond_2

    .line 71
    .line 72
    const/16 v13, 0xe

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_2
    throw v16

    .line 76
    :cond_3
    const/16 v13, 0xb

    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_4
    move v13, v2

    .line 80
    goto :goto_2

    .line 81
    :cond_5
    const/4 v13, 0x0

    .line 82
    :goto_2
    invoke-static {v0, v13}, Lorg/mozilla/gecko/AndroidGamepadManager;->b(Landroid/view/MotionEvent;I)F

    .line 83
    .line 84
    .line 85
    move-result v13

    .line 86
    invoke-static {v14}, Lqt0;->x(I)I

    .line 87
    .line 88
    .line 89
    move-result v14

    .line 90
    iget-object v15, v1, Le4;->b:[F

    .line 91
    .line 92
    aget v16, v15, v14

    .line 93
    .line 94
    cmpl-float v16, v13, v16

    .line 95
    .line 96
    if-eqz v16, :cond_6

    .line 97
    .line 98
    aput v13, v8, v14

    .line 99
    .line 100
    aput v13, v15, v14

    .line 101
    .line 102
    aput-boolean v2, v7, v14

    .line 103
    .line 104
    move v12, v2

    .line 105
    :cond_6
    add-int/lit8 v11, v11, 0x1

    .line 106
    .line 107
    const/4 v2, 0x0

    .line 108
    goto :goto_1

    .line 109
    :cond_7
    const/16 v16, 0x0

    .line 110
    .line 111
    if-eqz v12, :cond_8

    .line 112
    .line 113
    invoke-static {v4, v7, v8}, Lorg/mozilla/gecko/AndroidGamepadManager;->onAxisChange([B[Z[F)V

    .line 114
    .line 115
    .line 116
    :cond_8
    if-eqz v5, :cond_d

    .line 117
    .line 118
    invoke-static {v15}, Lqt0;->y(I)[I

    .line 119
    .line 120
    .line 121
    move-result-object v6

    .line 122
    array-length v7, v6

    .line 123
    const/4 v8, 0x0

    .line 124
    :goto_3
    if-ge v8, v7, :cond_d

    .line 125
    .line 126
    aget v9, v6, v8

    .line 127
    .line 128
    invoke-static {v9}, Lqt0;->x(I)I

    .line 129
    .line 130
    .line 131
    move-result v10

    .line 132
    aget v11, v5, v10

    .line 133
    .line 134
    invoke-static {v0, v11}, Lorg/mozilla/gecko/AndroidGamepadManager;->b(Landroid/view/MotionEvent;I)F

    .line 135
    .line 136
    .line 137
    move-result v11

    .line 138
    iget-object v12, v1, Le4;->e:[F

    .line 139
    .line 140
    aget v14, v12, v10

    .line 141
    .line 142
    cmpl-float v14, v11, v14

    .line 143
    .line 144
    if-eqz v14, :cond_c

    .line 145
    .line 146
    aput v11, v12, v10

    .line 147
    .line 148
    const/high16 v10, 0x3e800000    # 0.25f

    .line 149
    .line 150
    cmpl-float v10, v11, v10

    .line 151
    .line 152
    if-lez v10, :cond_9

    .line 153
    .line 154
    move v10, v2

    .line 155
    goto :goto_4

    .line 156
    :cond_9
    const/4 v10, 0x0

    .line 157
    :goto_4
    if-eq v9, v2, :cond_b

    .line 158
    .line 159
    if-ne v9, v15, :cond_a

    .line 160
    .line 161
    const/4 v9, 0x7

    .line 162
    goto :goto_5

    .line 163
    :cond_a
    throw v16

    .line 164
    :cond_b
    const/4 v9, 0x6

    .line 165
    :goto_5
    invoke-static {v4, v9, v10, v11}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 166
    .line 167
    .line 168
    :cond_c
    add-int/lit8 v8, v8, 0x1

    .line 169
    .line 170
    goto :goto_3

    .line 171
    :cond_d
    invoke-static {v15}, Lqt0;->y(I)[I

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    array-length v5, v1

    .line 176
    const/4 v6, 0x0

    .line 177
    :goto_6
    if-ge v6, v5, :cond_18

    .line 178
    .line 179
    aget v7, v1, v6

    .line 180
    .line 181
    if-eq v7, v2, :cond_f

    .line 182
    .line 183
    if-ne v7, v15, :cond_e

    .line 184
    .line 185
    const/16 v8, 0xf

    .line 186
    .line 187
    goto :goto_7

    .line 188
    :cond_e
    throw v16

    .line 189
    :cond_f
    const/16 v8, 0x10

    .line 190
    .line 191
    :goto_7
    invoke-static {v0, v8}, Lorg/mozilla/gecko/AndroidGamepadManager;->b(Landroid/view/MotionEvent;I)F

    .line 192
    .line 193
    .line 194
    move-result v8

    .line 195
    const/4 v9, 0x0

    .line 196
    cmpg-float v10, v8, v9

    .line 197
    .line 198
    if-gez v10, :cond_10

    .line 199
    .line 200
    move v10, v2

    .line 201
    goto :goto_8

    .line 202
    :cond_10
    const/4 v10, 0x0

    .line 203
    :goto_8
    if-eq v7, v2, :cond_12

    .line 204
    .line 205
    if-ne v7, v15, :cond_11

    .line 206
    .line 207
    move v11, v15

    .line 208
    goto :goto_9

    .line 209
    :cond_11
    throw v16

    .line 210
    :cond_12
    const/4 v11, 0x0

    .line 211
    :goto_9
    aget-boolean v12, v3, v11

    .line 212
    .line 213
    if-eq v10, v12, :cond_13

    .line 214
    .line 215
    aput-boolean v10, v3, v11

    .line 216
    .line 217
    add-int/lit8 v11, v11, 0xc

    .line 218
    .line 219
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    .line 220
    .line 221
    .line 222
    move-result v12

    .line 223
    invoke-static {v4, v11, v10, v12}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 224
    .line 225
    .line 226
    :cond_13
    cmpl-float v9, v8, v9

    .line 227
    .line 228
    if-lez v9, :cond_14

    .line 229
    .line 230
    move v9, v2

    .line 231
    goto :goto_a

    .line 232
    :cond_14
    const/4 v9, 0x0

    .line 233
    :goto_a
    if-eq v7, v2, :cond_16

    .line 234
    .line 235
    if-ne v7, v15, :cond_15

    .line 236
    .line 237
    move v7, v13

    .line 238
    goto :goto_b

    .line 239
    :cond_15
    throw v16

    .line 240
    :cond_16
    move v7, v2

    .line 241
    :goto_b
    aget-boolean v10, v3, v7

    .line 242
    .line 243
    if-eq v9, v10, :cond_17

    .line 244
    .line 245
    aput-boolean v9, v3, v7

    .line 246
    .line 247
    add-int/lit8 v7, v7, 0xc

    .line 248
    .line 249
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    .line 250
    .line 251
    .line 252
    move-result v8

    .line 253
    invoke-static {v4, v7, v9, v8}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 254
    .line 255
    .line 256
    :cond_17
    add-int/lit8 v6, v6, 0x1

    .line 257
    .line 258
    goto :goto_6

    .line 259
    :cond_18
    return v2
.end method

.method public static e(I)V
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Le4;

    .line 8
    .line 9
    iget-object v1, v1, Le4;->a:[B

    .line 10
    .line 11
    invoke-static {v1}, Lorg/mozilla/gecko/AndroidGamepadManager;->nativeRemoveGamepad([B)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->remove(I)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method private static native nativeAddGamepad(Ljava/lang/String;)[B
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native nativeRemoveGamepad([B)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native onAxisChange([B[Z[F)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native onButtonChange([BIZF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static start(Landroid/content/Context;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lc4;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lc4;-><init>(Landroid/content/Context;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private static stop(Landroid/content/Context;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lc4;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, Lc4;-><init>(Landroid/content/Context;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
