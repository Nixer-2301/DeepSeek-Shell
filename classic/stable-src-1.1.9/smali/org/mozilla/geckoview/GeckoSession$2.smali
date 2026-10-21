.class Lorg/mozilla/geckoview/GeckoSession$2;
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
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$5(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lorg/mozilla/gecko/util/EventCallback;[Z)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;[Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$2;->lambda$handleMessage$4(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 2
    .line 3
    .line 4
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method private static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;[Z)V
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    const-string p1, "Failed to fetch visited statuses for URIs"

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private static synthetic lambda$handleMessage$4(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 2
    .line 3
    .line 4
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method private static synthetic lambda$handleMessage$5(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    const-string p1, "Failed to determine host visited status"

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 308
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 10

    .line 1
    const-string v0, "GeckoView:OnVisited"

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 12
    .line 13
    const-string p2, "url"

    .line 14
    .line 15
    invoke-virtual {p3, p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    const-string v0, "lastVisitedURL"

    .line 20
    .line 21
    invoke-virtual {p3, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-string v2, "flags"

    .line 26
    .line 27
    invoke-virtual {p3, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result p3

    .line 31
    invoke-interface {p1, p0, p2, v0, p3}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onVisited(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    if-nez p0, :cond_0

    .line 36
    .line 37
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 38
    .line 39
    invoke-interface {p4, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_0
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 44
    .line 45
    const/4 p2, 0x4

    .line 46
    invoke-direct {p1, p4, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 47
    .line 48
    .line 49
    new-instance p2, Lorg/mozilla/geckoview/d;

    .line 50
    .line 51
    const/4 p3, 0x5

    .line 52
    invoke-direct {p2, p4, p3}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_1
    const-string v0, "GeckoView:GetVisited"

    .line 60
    .line 61
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_3

    .line 66
    .line 67
    const-string p2, "urls"

    .line 68
    .line 69
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p2

    .line 73
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 74
    .line 75
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->getVisited(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    if-nez p0, :cond_2

    .line 80
    .line 81
    invoke-interface {p4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    return-void

    .line 85
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 86
    .line 87
    const/4 p2, 0x6

    .line 88
    invoke-direct {p1, p4, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 89
    .line 90
    .line 91
    new-instance p2, Lorg/mozilla/geckoview/d;

    .line 92
    .line 93
    const/4 p3, 0x7

    .line 94
    invoke-direct {p2, p4, p3}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_3
    const-string v0, "GeckoView:GetHostVisitedSince"

    .line 102
    .line 103
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eqz v0, :cond_5

    .line 108
    .line 109
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 110
    .line 111
    const-string p0, "host"

    .line 112
    .line 113
    invoke-virtual {p3, p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v5

    .line 117
    const-string p0, "after"

    .line 118
    .line 119
    const-wide/16 v0, 0x0

    .line 120
    .line 121
    invoke-virtual {p3, v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 122
    .line 123
    .line 124
    move-result-wide v6

    .line 125
    const-string p0, "before"

    .line 126
    .line 127
    invoke-virtual {p3, v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 128
    .line 129
    .line 130
    move-result-wide v8

    .line 131
    move-object v3, p1

    .line 132
    invoke-interface/range {v3 .. v9}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->hasVisitedHostSince(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;JJ)Lorg/mozilla/geckoview/GeckoResult;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    if-nez p0, :cond_4

    .line 137
    .line 138
    invoke-interface {p4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :cond_4
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 143
    .line 144
    const/16 p2, 0x8

    .line 145
    .line 146
    invoke-direct {p1, p4, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 147
    .line 148
    .line 149
    new-instance p2, Lorg/mozilla/geckoview/d;

    .line 150
    .line 151
    const/16 p3, 0x9

    .line 152
    .line 153
    invoke-direct {p2, p4, p3}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :cond_5
    move-object v3, p1

    .line 161
    const-string p1, "GeckoView:StateUpdated"

    .line 162
    .line 163
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result p1

    .line 167
    if-eqz p1, :cond_8

    .line 168
    .line 169
    const-string p1, "data"

    .line 170
    .line 171
    invoke-virtual {p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 172
    .line 173
    .line 174
    move-result-object p1

    .line 175
    if-nez p1, :cond_6

    .line 176
    .line 177
    goto/16 :goto_0

    .line 178
    .line 179
    :cond_6
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 180
    .line 181
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 182
    .line 183
    .line 184
    move-result-object p2

    .line 185
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    .line 186
    .line 187
    .line 188
    move-result p2

    .line 189
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 190
    .line 191
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 192
    .line 193
    .line 194
    move-result-object p3

    .line 195
    invoke-virtual {p3, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 196
    .line 197
    .line 198
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 199
    .line 200
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    .line 201
    .line 202
    .line 203
    move-result-object p3

    .line 204
    if-eqz p3, :cond_7

    .line 205
    .line 206
    new-instance p4, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 207
    .line 208
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 209
    .line 210
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-direct {p4, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {p4}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 218
    .line 219
    .line 220
    move-result v0

    .line 221
    if-nez v0, :cond_7

    .line 222
    .line 223
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 224
    .line 225
    invoke-interface {p3, v0, p4}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 226
    .line 227
    .line 228
    :cond_7
    const-string p3, "historychange"

    .line 229
    .line 230
    invoke-virtual {p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 231
    .line 232
    .line 233
    move-result-object p1

    .line 234
    if-eqz p1, :cond_8

    .line 235
    .line 236
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 237
    .line 238
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 239
    .line 240
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 241
    .line 242
    .line 243
    move-result-object p3

    .line 244
    invoke-direct {p1, p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 245
    .line 246
    .line 247
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 248
    .line 249
    invoke-interface {v3, p3, p1}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onHistoryStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;)V

    .line 250
    .line 251
    .line 252
    const/4 p3, 0x1

    .line 253
    if-le p2, p3, :cond_8

    .line 254
    .line 255
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    .line 256
    .line 257
    .line 258
    move-result p1

    .line 259
    if-ne p1, p3, :cond_8

    .line 260
    .line 261
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 262
    .line 263
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->o(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 264
    .line 265
    .line 266
    move-result-object p1

    .line 267
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    if-eqz p1, :cond_8

    .line 272
    .line 273
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 274
    .line 275
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->o(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 276
    .line 277
    .line 278
    move-result-object p1

    .line 279
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object p1

    .line 283
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 284
    .line 285
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 286
    .line 287
    invoke-interface {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 288
    .line 289
    .line 290
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 291
    .line 292
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->o(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 293
    .line 294
    .line 295
    move-result-object p1

    .line 296
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object p1

    .line 300
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 301
    .line 302
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 303
    .line 304
    invoke-interface {p1, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 305
    .line 306
    .line 307
    :cond_8
    :goto_0
    return-void
.end method
