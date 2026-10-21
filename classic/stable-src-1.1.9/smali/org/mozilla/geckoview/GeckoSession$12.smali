.class Lorg/mozilla/geckoview/GeckoSession$12;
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
        "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$12;->lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p0, v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 9
    .line 10
    if-ne p0, v0, :cond_1

    .line 11
    .line 12
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_1
    const-string p0, "Invalid response"

    .line 16
    .line 17
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    return-object p0
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 267
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$12;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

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
    const-string v0, "GeckoView:ShowSelectionAction"

    .line 21
    .line 22
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    new-instance p2, Ljava/util/HashSet;

    .line 29
    .line 30
    const-string p4, "actions"

    .line 31
    .line 32
    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p4

    .line 36
    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object p4

    .line 40
    invoke-direct {p2, p4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 41
    .line 42
    .line 43
    new-instance p4, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 46
    .line 47
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-direct {p4, p3, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/util/Set;Lorg/mozilla/gecko/EventDispatcher;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 55
    .line 56
    invoke-interface {p1, p0, p4}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onShowActionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;)V

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :cond_0
    const-string v0, "GeckoView:HideSelectionAction"

    .line 61
    .line 62
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    const/4 v1, 0x3

    .line 67
    const/4 v2, 0x0

    .line 68
    const/4 v3, 0x0

    .line 69
    if-eqz v0, :cond_5

    .line 70
    .line 71
    const-string p2, "reason"

    .line 72
    .line 73
    invoke-virtual {p3, p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    const-string p3, "invisibleselection"

    .line 78
    .line 79
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result p3

    .line 83
    if-eqz p3, :cond_1

    .line 84
    .line 85
    const/4 v1, 0x1

    .line 86
    goto :goto_0

    .line 87
    :cond_1
    const-string p3, "presscaret"

    .line 88
    .line 89
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result p3

    .line 93
    if-eqz p3, :cond_2

    .line 94
    .line 95
    const/4 v1, 0x2

    .line 96
    goto :goto_0

    .line 97
    :cond_2
    const-string p3, "scroll"

    .line 98
    .line 99
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result p3

    .line 103
    if-eqz p3, :cond_3

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_3
    const-string p3, "visibilitychange"

    .line 107
    .line 108
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result p2

    .line 112
    if-eqz p2, :cond_4

    .line 113
    .line 114
    move v1, v2

    .line 115
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 116
    .line 117
    invoke-interface {p1, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 118
    .line 119
    .line 120
    return-void

    .line 121
    :cond_4
    invoke-static {}, Lyf0;->d()V

    .line 122
    .line 123
    .line 124
    return-void

    .line 125
    :cond_5
    const-string v0, "GeckoView:ShowMagnifier"

    .line 126
    .line 127
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-eqz v0, :cond_8

    .line 132
    .line 133
    const-string p1, "screenPoint"

    .line 134
    .line 135
    invoke-virtual {p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    if-nez p1, :cond_6

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_6
    new-instance v3, Landroid/graphics/PointF;

    .line 143
    .line 144
    const-string p2, "x"

    .line 145
    .line 146
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 147
    .line 148
    .line 149
    move-result-wide p2

    .line 150
    double-to-float p2, p2

    .line 151
    const-string p3, "y"

    .line 152
    .line 153
    invoke-virtual {p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 154
    .line 155
    .line 156
    move-result-wide p3

    .line 157
    double-to-float p1, p3

    .line 158
    invoke-direct {v3, p2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 159
    .line 160
    .line 161
    :goto_1
    if-eqz v3, :cond_7

    .line 162
    .line 163
    iget p1, v3, Landroid/graphics/PointF;->x:F

    .line 164
    .line 165
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 166
    .line 167
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->n(Lorg/mozilla/geckoview/GeckoSession;)I

    .line 168
    .line 169
    .line 170
    move-result p2

    .line 171
    int-to-float p2, p2

    .line 172
    sub-float/2addr p1, p2

    .line 173
    iput p1, v3, Landroid/graphics/PointF;->x:F

    .line 174
    .line 175
    iget p1, v3, Landroid/graphics/PointF;->y:F

    .line 176
    .line 177
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 178
    .line 179
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->k(Lorg/mozilla/geckoview/GeckoSession;)I

    .line 180
    .line 181
    .line 182
    move-result p2

    .line 183
    int-to-float p2, p2

    .line 184
    sub-float/2addr p1, p2

    .line 185
    iput p1, v3, Landroid/graphics/PointF;->y:F

    .line 186
    .line 187
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 188
    .line 189
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    invoke-interface {p0, v3}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->show(Landroid/graphics/PointF;)V

    .line 194
    .line 195
    .line 196
    return-void

    .line 197
    :cond_7
    const-string p0, "Invalid argument"

    .line 198
    .line 199
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    return-void

    .line 203
    :cond_8
    const-string v0, "GeckoView:HideMagnifier"

    .line 204
    .line 205
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    if-eqz v0, :cond_9

    .line 210
    .line 211
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 212
    .line 213
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 214
    .line 215
    .line 216
    move-result-object p0

    .line 217
    invoke-interface {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->dismiss()V

    .line 218
    .line 219
    .line 220
    return-void

    .line 221
    :cond_9
    const-string v0, "GeckoView:ClipboardPermissionRequest"

    .line 222
    .line 223
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    if-eqz v0, :cond_a

    .line 228
    .line 229
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;

    .line 230
    .line 231
    invoke-direct {p2, v2, p3}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 232
    .line 233
    .line 234
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 235
    .line 236
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onShowClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;)Lorg/mozilla/geckoview/GeckoResult;

    .line 237
    .line 238
    .line 239
    move-result-object p0

    .line 240
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 241
    .line 242
    invoke-direct {p1, v1}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 246
    .line 247
    .line 248
    move-result-object p0

    .line 249
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 250
    .line 251
    .line 252
    return-void

    .line 253
    :cond_a
    const-string p3, "GeckoView:DismissClipboardPermissionRequest"

    .line 254
    .line 255
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result p2

    .line 259
    if-eqz p2, :cond_b

    .line 260
    .line 261
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 262
    .line 263
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 264
    .line 265
    .line 266
    :cond_b
    return-void
.end method
