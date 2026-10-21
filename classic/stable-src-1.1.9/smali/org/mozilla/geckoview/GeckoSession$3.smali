.class Lorg/mozilla/geckoview/GeckoSession$3;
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
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private synthetic lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/g;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/g;-><init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string p1, "Failed to create response"

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 397
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$3;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 17
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    const-string v5, "GeckoView:ContentCrash"

    .line 12
    .line 13
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    if-eqz v5, :cond_0

    .line 18
    .line 19
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 20
    .line 21
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 22
    .line 23
    .line 24
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 25
    .line 26
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCrash(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_0
    const-string v5, "GeckoView:ContentKill"

    .line 31
    .line 32
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-eqz v5, :cond_1

    .line 37
    .line 38
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 39
    .line 40
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 41
    .line 42
    .line 43
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 44
    .line 45
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onKill(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    const-string v5, "GeckoView:ContextMenu"

    .line 50
    .line 51
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    const-string v6, "title"

    .line 56
    .line 57
    const/4 v7, 0x0

    .line 58
    const/4 v8, 0x0

    .line 59
    if-eqz v5, :cond_2

    .line 60
    .line 61
    new-instance v9, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    .line 62
    .line 63
    const-string v2, "baseUri"

    .line 64
    .line 65
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v10

    .line 69
    const-string v2, "uri"

    .line 70
    .line 71
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v11

    .line 75
    invoke-virtual {v3, v6, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v12

    .line 79
    const-string v2, "alt"

    .line 80
    .line 81
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v13

    .line 85
    const-string v2, "elementType"

    .line 86
    .line 87
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v14

    .line 91
    const-string v2, "elementSrc"

    .line 92
    .line 93
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v15

    .line 97
    const-string v2, "linkText"

    .line 98
    .line 99
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v16

    .line 103
    invoke-direct/range {v9 .. v16}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 107
    .line 108
    const-string v2, "screenX"

    .line 109
    .line 110
    invoke-virtual {v3, v7, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    const-string v4, "screenY"

    .line 115
    .line 116
    invoke-virtual {v3, v7, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 117
    .line 118
    .line 119
    move-result v3

    .line 120
    invoke-interface {v1, v0, v2, v3, v9}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_2
    const-string v5, "GeckoView:DOMMetaViewportFit"

    .line 125
    .line 126
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result v5

    .line 130
    if-eqz v5, :cond_3

    .line 131
    .line 132
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 133
    .line 134
    const-string v2, "viewportfit"

    .line 135
    .line 136
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onMetaViewportFitChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    return-void

    .line 144
    :cond_3
    const-string v5, "GeckoView:PageTitleChanged"

    .line 145
    .line 146
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result v5

    .line 150
    if-eqz v5, :cond_4

    .line 151
    .line 152
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 153
    .line 154
    invoke-virtual {v3, v6, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    return-void

    .line 162
    :cond_4
    const-string v5, "GeckoView:FocusRequest"

    .line 163
    .line 164
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result v5

    .line 168
    if-eqz v5, :cond_5

    .line 169
    .line 170
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 171
    .line 172
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFocusRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 173
    .line 174
    .line 175
    return-void

    .line 176
    :cond_5
    const-string v5, "GeckoView:DOMWindowClose"

    .line 177
    .line 178
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    if-eqz v5, :cond_7

    .line 183
    .line 184
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 185
    .line 186
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 187
    .line 188
    .line 189
    move-result-object v2

    .line 190
    if-eqz v2, :cond_6

    .line 191
    .line 192
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 193
    .line 194
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 199
    .line 200
    invoke-interface {v2, v3}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 201
    .line 202
    .line 203
    :cond_6
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 204
    .line 205
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 206
    .line 207
    .line 208
    return-void

    .line 209
    :cond_7
    const-string v5, "GeckoView:FullScreenEnter"

    .line 210
    .line 211
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    move-result v5

    .line 215
    if-eqz v5, :cond_8

    .line 216
    .line 217
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 218
    .line 219
    const/4 v2, 0x1

    .line 220
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 221
    .line 222
    .line 223
    return-void

    .line 224
    :cond_8
    const-string v5, "GeckoView:FullScreenExit"

    .line 225
    .line 226
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result v5

    .line 230
    if-eqz v5, :cond_9

    .line 231
    .line 232
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 233
    .line 234
    invoke-interface {v1, v0, v7}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 235
    .line 236
    .line 237
    return-void

    .line 238
    :cond_9
    const-string v5, "GeckoView:WebAppManifest"

    .line 239
    .line 240
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 241
    .line 242
    .line 243
    move-result v5

    .line 244
    if-eqz v5, :cond_b

    .line 245
    .line 246
    const-string v2, "manifest"

    .line 247
    .line 248
    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 249
    .line 250
    .line 251
    move-result-object v2

    .line 252
    if-nez v2, :cond_a

    .line 253
    .line 254
    goto/16 :goto_0

    .line 255
    .line 256
    :cond_a
    :try_start_0
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 257
    .line 258
    invoke-virtual {v2}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession;->t(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 263
    .line 264
    .line 265
    move-result-object v2

    .line 266
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onWebAppManifest(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    .line 268
    .line 269
    return-void

    .line 270
    :catch_0
    move-exception v0

    .line 271
    const-string v1, "GeckoSession"

    .line 272
    .line 273
    const-string v2, "Failed to convert web app manifest to JSON"

    .line 274
    .line 275
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    .line 277
    .line 278
    return-void

    .line 279
    :cond_b
    const-string v5, "GeckoView:FirstContentfulPaint"

    .line 280
    .line 281
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 282
    .line 283
    .line 284
    move-result v5

    .line 285
    if-eqz v5, :cond_c

    .line 286
    .line 287
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 288
    .line 289
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 290
    .line 291
    .line 292
    return-void

    .line 293
    :cond_c
    const-string v5, "GeckoView:PaintStatusReset"

    .line 294
    .line 295
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 296
    .line 297
    .line 298
    move-result v5

    .line 299
    if-eqz v5, :cond_d

    .line 300
    .line 301
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 302
    .line 303
    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 304
    .line 305
    .line 306
    return-void

    .line 307
    :cond_d
    const-string v5, "GeckoView:PreviewImage"

    .line 308
    .line 309
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 310
    .line 311
    .line 312
    move-result v5

    .line 313
    if-eqz v5, :cond_e

    .line 314
    .line 315
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 316
    .line 317
    const-string v2, "previewImageUrl"

    .line 318
    .line 319
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v2

    .line 323
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPreviewImage(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    return-void

    .line 327
    :cond_e
    const-string v5, "GeckoView:SavePdf"

    .line 328
    .line 329
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    if-eqz v2, :cond_10

    .line 334
    .line 335
    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 336
    .line 337
    const-string v2, "url"

    .line 338
    .line 339
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v10

    .line 343
    const-string v2, "filename"

    .line 344
    .line 345
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v11

    .line 349
    const-string v2, "originalUrl"

    .line 350
    .line 351
    invoke-virtual {v3, v2, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v12

    .line 355
    const-string v2, "skipConfirmation"

    .line 356
    .line 357
    invoke-virtual {v3, v2, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 358
    .line 359
    .line 360
    move-result v13

    .line 361
    const-string v2, "requestExternalApp"

    .line 362
    .line 363
    invoke-virtual {v3, v2, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 364
    .line 365
    .line 366
    move-result v14

    .line 367
    invoke-static/range {v9 .. v14}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    .line 368
    .line 369
    .line 370
    move-result-object v2

    .line 371
    if-nez v2, :cond_f

    .line 372
    .line 373
    if-eqz v4, :cond_10

    .line 374
    .line 375
    const-string v0, "Failed to create response"

    .line 376
    .line 377
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 378
    .line 379
    .line 380
    return-void

    .line 381
    :cond_f
    new-instance v3, Lorg/mozilla/geckoview/f;

    .line 382
    .line 383
    invoke-direct {v3, v0, v1}, Lorg/mozilla/geckoview/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 384
    .line 385
    .line 386
    new-instance v0, Lorg/mozilla/geckoview/d;

    .line 387
    .line 388
    const/16 v1, 0xa

    .line 389
    .line 390
    invoke-direct {v0, v4, v1}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v2, v3, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 394
    .line 395
    .line 396
    :cond_10
    :goto_0
    return-void
.end method
