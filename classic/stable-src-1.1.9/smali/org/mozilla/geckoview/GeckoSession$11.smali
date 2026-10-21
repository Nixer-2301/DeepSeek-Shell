.class Lorg/mozilla/geckoview/GeckoSession$11;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 221
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$11;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 11

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "handleMessage: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "GeckoSession"

    .line 16
    .line 17
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    if-nez p1, :cond_0

    .line 21
    .line 22
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    const-string v0, "GeckoView:AndroidPermission"

    .line 29
    .line 30
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    const/4 v1, 0x0

    .line 35
    if-eqz v0, :cond_2

    .line 36
    .line 37
    const-string p2, "perms"

    .line 38
    .line 39
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 48
    .line 49
    const/16 v0, 0x1f

    .line 50
    .line 51
    if-lt p3, v0, :cond_1

    .line 52
    .line 53
    const-string p3, "android.permission.ACCESS_FINE_LOCATION"

    .line 54
    .line 55
    invoke-interface {p2, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    if-eqz p3, :cond_1

    .line 60
    .line 61
    const-string p3, "android.permission.ACCESS_COARSE_LOCATION"

    .line 62
    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-nez v0, :cond_1

    .line 68
    .line 69
    new-instance v0, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-object p2, v0

    .line 78
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 79
    .line 80
    new-array p3, v1, [Ljava/lang/String;

    .line 81
    .line 82
    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    check-cast p2, [Ljava/lang/String;

    .line 87
    .line 88
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;

    .line 89
    .line 90
    const-string v0, "android"

    .line 91
    .line 92
    invoke-direct {p3, v0, p4}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 93
    .line 94
    .line 95
    invoke-interface {p1, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :cond_2
    const-string v0, "GeckoView:ContentPermission"

    .line 100
    .line 101
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-eqz v0, :cond_4

    .line 106
    .line 107
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 108
    .line 109
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    .line 110
    .line 111
    invoke-direct {p2, v1, p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 112
    .line 113
    .line 114
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    if-nez p0, :cond_3

    .line 119
    .line 120
    const/4 p0, 0x3

    .line 121
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    return-void

    .line 129
    :cond_3
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :cond_4
    const-string v0, "GeckoView:MediaPermission"

    .line 134
    .line 135
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    if-eqz p2, :cond_9

    .line 140
    .line 141
    const-string p2, "video"

    .line 142
    .line 143
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    const-string v0, "audio"

    .line 148
    .line 149
    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    const/4 v2, 0x0

    .line 154
    if-eqz p2, :cond_6

    .line 155
    .line 156
    array-length v3, p2

    .line 157
    new-array v3, v3, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 158
    .line 159
    move v4, v1

    .line 160
    :goto_0
    array-length v5, p2

    .line 161
    if-ge v4, v5, :cond_5

    .line 162
    .line 163
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 164
    .line 165
    aget-object v6, p2, v4

    .line 166
    .line 167
    invoke-direct {v5, v6}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 168
    .line 169
    .line 170
    aput-object v5, v3, v4

    .line 171
    .line 172
    add-int/lit8 v4, v4, 0x1

    .line 173
    .line 174
    goto :goto_0

    .line 175
    :cond_5
    move-object v8, v3

    .line 176
    goto :goto_1

    .line 177
    :cond_6
    move-object v8, v2

    .line 178
    :goto_1
    if-eqz v0, :cond_8

    .line 179
    .line 180
    array-length p2, v0

    .line 181
    new-array p2, p2, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 182
    .line 183
    :goto_2
    array-length v3, v0

    .line 184
    if-ge v1, v3, :cond_7

    .line 185
    .line 186
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 187
    .line 188
    aget-object v4, v0, v1

    .line 189
    .line 190
    invoke-direct {v3, v4}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 191
    .line 192
    .line 193
    aput-object v3, p2, v1

    .line 194
    .line 195
    add-int/lit8 v1, v1, 0x1

    .line 196
    .line 197
    goto :goto_2

    .line 198
    :cond_7
    move-object v9, p2

    .line 199
    goto :goto_3

    .line 200
    :cond_8
    move-object v9, v2

    .line 201
    :goto_3
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 202
    .line 203
    const-string p0, "uri"

    .line 204
    .line 205
    invoke-virtual {p3, p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v7

    .line 209
    new-instance v10, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;

    .line 210
    .line 211
    const-string p0, "media"

    .line 212
    .line 213
    invoke-direct {v10, p0, p4}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 214
    .line 215
    .line 216
    move-object v5, p1

    .line 217
    invoke-interface/range {v5 .. v10}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V

    .line 218
    .line 219
    .line 220
    :cond_9
    return-void
.end method
