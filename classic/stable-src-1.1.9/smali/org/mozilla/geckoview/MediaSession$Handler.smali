.class Lorg/mozilla/geckoview/MediaSession$Handler;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/MediaSession$Delegate;",
        ">;"
    }
.end annotation


# instance fields
.field private final mMediaSession:Lorg/mozilla/geckoview/MediaSession;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 10

    .line 1
    const-string v8, "GeckoView:MediaSession:Features"

    .line 2
    .line 3
    const-string v9, "GeckoView:MediaSession:AudioSessionType"

    .line 4
    .line 5
    const-string v0, "GeckoView:MediaSession:Activated"

    .line 6
    .line 7
    const-string v1, "GeckoView:MediaSession:Deactivated"

    .line 8
    .line 9
    const-string v2, "GeckoView:MediaSession:Metadata"

    .line 10
    .line 11
    const-string v3, "GeckoView:MediaSession:Fullscreen"

    .line 12
    .line 13
    const-string v4, "GeckoView:MediaSession:PositionState"

    .line 14
    .line 15
    const-string v5, "GeckoView:MediaSession:Playback:None"

    .line 16
    .line 17
    const-string v6, "GeckoView:MediaSession:Playback:Paused"

    .line 18
    .line 19
    const-string v7, "GeckoView:MediaSession:Playback:Playing"

    .line 20
    .line 21
    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-string v1, "GeckoViewMediaControl"

    .line 26
    .line 27
    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 31
    .line 32
    new-instance v0, Lorg/mozilla/geckoview/MediaSession;

    .line 33
    .line 34
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/MediaSession;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 38
    .line 39
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 244
    check-cast p1, Lorg/mozilla/geckoview/MediaSession$Delegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/MediaSession$Handler;->handleMessage(Lorg/mozilla/geckoview/MediaSession$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/MediaSession$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    .line 1
    const-string v0, "GeckoView:MediaSession:Activated"

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 10
    .line 11
    const/4 p3, 0x1

    .line 12
    invoke-virtual {p2, p3}, Lorg/mozilla/geckoview/MediaSession;->setActive(Z)V

    .line 13
    .line 14
    .line 15
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 16
    .line 17
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 18
    .line 19
    invoke-interface {p1, p2, p0}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string v0, "GeckoView:MediaSession:Deactivated"

    .line 24
    .line 25
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    const/4 v1, 0x0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 33
    .line 34
    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/MediaSession;->setActive(Z)V

    .line 35
    .line 36
    .line 37
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 38
    .line 39
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 40
    .line 41
    invoke-interface {p1, p2, p0}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_1
    const-string v0, "GeckoView:MediaSession:Metadata"

    .line 46
    .line 47
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    const-string v2, "metadata"

    .line 52
    .line 53
    if-eqz v0, :cond_2

    .line 54
    .line 55
    invoke-virtual {p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$Metadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$Metadata;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 64
    .line 65
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 66
    .line 67
    invoke-interface {p1, p3, p0, p2}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onMetadata(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$Metadata;)V

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    const-string v0, "GeckoView:MediaSession:PositionState"

    .line 72
    .line 73
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_3

    .line 78
    .line 79
    const-string p2, "state"

    .line 80
    .line 81
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$PositionState;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;

    .line 86
    .line 87
    .line 88
    move-result-object p2

    .line 89
    iget-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 90
    .line 91
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 92
    .line 93
    invoke-interface {p1, p3, p0, p2}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :cond_3
    const-string v0, "GeckoView:MediaSession:Playback:None"

    .line 98
    .line 99
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_4

    .line 104
    .line 105
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 106
    .line 107
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 108
    .line 109
    invoke-interface {p1, p2, p0}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onStop(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_4
    const-string v0, "GeckoView:MediaSession:Playback:Paused"

    .line 114
    .line 115
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    if-eqz v0, :cond_5

    .line 120
    .line 121
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 122
    .line 123
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 124
    .line 125
    invoke-interface {p1, p2, p0}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPause(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    .line 126
    .line 127
    .line 128
    return-void

    .line 129
    :cond_5
    const-string v0, "GeckoView:MediaSession:Playback:Playing"

    .line 130
    .line 131
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    if-eqz v0, :cond_6

    .line 136
    .line 137
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 138
    .line 139
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 140
    .line 141
    invoke-interface {p1, p2, p0}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V

    .line 142
    .line 143
    .line 144
    return-void

    .line 145
    :cond_6
    const-string v0, "GeckoView:MediaSession:Features"

    .line 146
    .line 147
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    move-result v0

    .line 151
    if-eqz v0, :cond_7

    .line 152
    .line 153
    const-string p2, "features"

    .line 154
    .line 155
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 156
    .line 157
    .line 158
    move-result-object p2

    .line 159
    invoke-static {p2}, Lorg/mozilla/geckoview/MediaSession$Feature;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)J

    .line 160
    .line 161
    .line 162
    move-result-wide p2

    .line 163
    iget-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 164
    .line 165
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 166
    .line 167
    invoke-interface {p1, p4, p0, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onFeatures(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;J)V

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :cond_7
    const-string v0, "GeckoView:MediaSession:Fullscreen"

    .line 172
    .line 173
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    if-eqz v0, :cond_9

    .line 178
    .line 179
    const-string p2, "enabled"

    .line 180
    .line 181
    invoke-virtual {p3, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 182
    .line 183
    .line 184
    move-result p2

    .line 185
    invoke-virtual {p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 186
    .line 187
    .line 188
    move-result-object p3

    .line 189
    invoke-static {p3}, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    .line 190
    .line 191
    .line 192
    move-result-object p3

    .line 193
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 194
    .line 195
    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->isActive()Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-nez v0, :cond_8

    .line 200
    .line 201
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 202
    .line 203
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    return-void

    .line 207
    :cond_8
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 208
    .line 209
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 210
    .line 211
    invoke-interface {p1, v0, p0, p2, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onFullscreen(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;ZLorg/mozilla/geckoview/MediaSession$ElementMetadata;)V

    .line 212
    .line 213
    .line 214
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 215
    .line 216
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 217
    .line 218
    .line 219
    return-void

    .line 220
    :cond_9
    const-string p4, "GeckoView:MediaSession:AudioSessionType"

    .line 221
    .line 222
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    move-result p2

    .line 226
    if-eqz p2, :cond_a

    .line 227
    .line 228
    iget-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 229
    .line 230
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession$Handler;->mMediaSession:Lorg/mozilla/geckoview/MediaSession;

    .line 231
    .line 232
    const-string p4, "type"

    .line 233
    .line 234
    const-string v0, "auto"

    .line 235
    .line 236
    invoke-virtual {p3, p4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object p3

    .line 240
    invoke-interface {p1, p2, p0, p3}, Lorg/mozilla/geckoview/MediaSession$Delegate;->onAudioSessionTypeChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    :cond_a
    return-void
.end method
