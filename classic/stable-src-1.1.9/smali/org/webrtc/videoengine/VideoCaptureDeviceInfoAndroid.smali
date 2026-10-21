.class public Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Lkf;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;
    .locals 13

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-interface {p0}, Lkf;->c()[Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    array-length v3, v2

    .line 16
    const/4 v4, 0x0

    .line 17
    move v5, v4

    .line 18
    :goto_0
    if-ge v5, v3, :cond_9

    .line 19
    .line 20
    aget-object v6, v2, v5

    .line 21
    .line 22
    invoke-interface {p0, v6}, Lkf;->d(Ljava/lang/String;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v7

    .line 26
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 27
    .line 28
    .line 29
    move-result v8

    .line 30
    if-gtz v8, :cond_0

    .line 31
    .line 32
    goto/16 :goto_3

    .line 33
    .line 34
    :cond_0
    new-instance v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    .line 35
    .line 36
    invoke-direct {v9}, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;-><init>()V

    .line 37
    .line 38
    .line 39
    new-instance v10, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string v11, "Facing "

    .line 42
    .line 43
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-interface {p0, v6}, Lkf;->e(Ljava/lang/String;)Z

    .line 47
    .line 48
    .line 49
    move-result v11

    .line 50
    if-eqz v11, :cond_1

    .line 51
    .line 52
    const-string v11, "front"

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_1
    const-string v11, "back"

    .line 56
    .line 57
    :goto_1
    const-string v12, ":"

    .line 58
    .line 59
    invoke-static {v10, v11, v12, v6}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v10

    .line 63
    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    .line 64
    .line 65
    invoke-interface {p0, v6}, Lkf;->b(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v10

    .line 69
    iput-boolean v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->infrared:Z

    .line 70
    .line 71
    if-eqz v10, :cond_2

    .line 72
    .line 73
    new-instance v10, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    .line 79
    .line 80
    const-string v12, " (infrared)"

    .line 81
    .line 82
    invoke-static {v10, v11, v12}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v10

    .line 86
    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    .line 87
    .line 88
    :cond_2
    iput v4, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->orientation:I

    .line 89
    .line 90
    new-array v10, v8, [I

    .line 91
    .line 92
    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->width:[I

    .line 93
    .line 94
    new-array v8, v8, [I

    .line 95
    .line 96
    iput-object v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->height:[I

    .line 97
    .line 98
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    check-cast v8, Lgf;

    .line 103
    .line 104
    iget-object v8, v8, Lgf;->c:Lff;

    .line 105
    .line 106
    iget v8, v8, Lff;->a:I

    .line 107
    .line 108
    iput v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    .line 109
    .line 110
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    check-cast v8, Lgf;

    .line 115
    .line 116
    iget-object v8, v8, Lgf;->c:Lff;

    .line 117
    .line 118
    iget v8, v8, Lff;->b:I

    .line 119
    .line 120
    iput v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    .line 121
    .line 122
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 123
    .line 124
    .line 125
    move-result-object v7

    .line 126
    move v8, v4

    .line 127
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 128
    .line 129
    .line 130
    move-result v10

    .line 131
    if-eqz v10, :cond_5

    .line 132
    .line 133
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v10

    .line 137
    check-cast v10, Lgf;

    .line 138
    .line 139
    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->width:[I

    .line 140
    .line 141
    iget v12, v10, Lgf;->a:I

    .line 142
    .line 143
    aput v12, v11, v8

    .line 144
    .line 145
    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->height:[I

    .line 146
    .line 147
    iget v12, v10, Lgf;->b:I

    .line 148
    .line 149
    aput v12, v11, v8

    .line 150
    .line 151
    iget-object v10, v10, Lgf;->c:Lff;

    .line 152
    .line 153
    iget v11, v10, Lff;->a:I

    .line 154
    .line 155
    iget v12, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    .line 156
    .line 157
    if-ge v11, v12, :cond_3

    .line 158
    .line 159
    iput v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    .line 160
    .line 161
    :cond_3
    iget v10, v10, Lff;->b:I

    .line 162
    .line 163
    iget v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    .line 164
    .line 165
    if-le v10, v11, :cond_4

    .line 166
    .line 167
    iput v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    .line 168
    .line 169
    :cond_4
    add-int/lit8 v8, v8, 0x1

    .line 170
    .line 171
    goto :goto_2

    .line 172
    :cond_5
    invoke-interface {p0, v6}, Lkf;->e(Ljava/lang/String;)Z

    .line 173
    .line 174
    .line 175
    move-result v6

    .line 176
    iput-boolean v6, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->frontFacing:Z

    .line 177
    .line 178
    iget-boolean v7, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->infrared:Z

    .line 179
    .line 180
    if-nez v7, :cond_7

    .line 181
    .line 182
    if-eqz v6, :cond_6

    .line 183
    .line 184
    invoke-virtual {v0, v4, v9}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 185
    .line 186
    .line 187
    goto :goto_3

    .line 188
    :cond_6
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    goto :goto_3

    .line 192
    :cond_7
    if-eqz v6, :cond_8

    .line 193
    .line 194
    invoke-virtual {v1, v4, v9}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    goto :goto_3

    .line 198
    :cond_8
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 202
    .line 203
    goto/16 :goto_0

    .line 204
    .line 205
    :cond_9
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 206
    .line 207
    .line 208
    new-array p0, v4, [Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    .line 209
    .line 210
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object p0

    .line 214
    check-cast p0, [Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    .line 215
    .line 216
    return-object p0
.end method

.method private static getDeviceInfo()[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;
    .locals 3
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lwe;->h(Landroid/content/Context;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    new-instance v1, Lwe;

    .line 12
    .line 13
    invoke-direct {v1, v0}, Lwe;-><init>(Landroid/content/Context;)V

    .line 14
    .line 15
    .line 16
    invoke-static {v1}, Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;->a(Lkf;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    return-object v0

    .line 21
    :cond_0
    new-instance v0, Lqe;

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    const/4 v2, 0x0

    .line 25
    invoke-direct {v0, v2, v1}, Lqe;-><init>(IZ)V

    .line 26
    .line 27
    .line 28
    invoke-static {v0}, Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;->a(Lkf;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    return-object v0
.end method
