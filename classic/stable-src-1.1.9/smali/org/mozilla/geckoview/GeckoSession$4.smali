.class Lorg/mozilla/geckoview/GeckoSession$4;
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
        "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$4;->lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$4;->lambda$handleMessage$1(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$4;->lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private convertGeckoTarget(I)I
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    if-eqz p1, :cond_0

    .line 3
    .line 4
    if-eq p1, p0, :cond_0

    .line 5
    .line 6
    const/4 p0, 0x2

    .line 7
    :cond_0
    return p0
.end method

.method private static synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 5
    .line 6
    if-ne p0, v0, :cond_0

    .line 7
    .line 8
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 12
    .line 13
    if-ne p0, v0, :cond_1

    .line 14
    .line 15
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_1
    const-string p0, "Invalid response"

    .line 19
    .line 20
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$1(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_1

    .line 3
    .line 4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 5
    .line 6
    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, "http"

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-nez v2, :cond_0

    .line 17
    .line 18
    const-string v2, "https"

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-nez v1, :cond_0

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_0
    const-string p0, "Unsupported URI scheme for an error page"

    .line 28
    .line 29
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-object v0

    .line 33
    :cond_1
    const-string p0, "abort"

    .line 34
    .line 35
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method

.method private synthetic lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    if-nez p2, :cond_0

    .line 5
    .line 6
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x0

    .line 14
    if-nez v0, :cond_2

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 17
    .line 18
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 19
    .line 20
    if-eqz p0, :cond_1

    .line 21
    .line 22
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 23
    .line 24
    invoke-virtual {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_1
    const-string p0, "Session is not attached to a window"

    .line 31
    .line 32
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return-object v1

    .line 36
    :cond_2
    const-string p0, "Must use an unopened GeckoSession instance"

    .line 37
    .line 38
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    return-object v1
.end method


# virtual methods
.method public handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    const-string v0, "GeckoView:OnLoadRequest"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 10
    .line 11
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const-string v0, "GeckoView:OnLoadError"

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_1

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSessionHandler;->handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongThread"
        }
    .end annotation

    .line 334
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$4;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 18
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongThread"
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
    new-instance v5, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v6, "handleMessage "

    .line 14
    .line 15
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v6, " uri="

    .line 22
    .line 23
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string v6, "uri"

    .line 27
    .line 28
    const/4 v7, 0x0

    .line 29
    invoke-virtual {v3, v6, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v8

    .line 33
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    const-string v8, "GeckoSession"

    .line 41
    .line 42
    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    const-string v5, "GeckoView:LocationChange"

    .line 46
    .line 47
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    const-string v8, "hasUserGesture"

    .line 52
    .line 53
    const/4 v9, 0x0

    .line 54
    if-eqz v5, :cond_1

    .line 55
    .line 56
    const-string v2, "isTopLevel"

    .line 57
    .line 58
    invoke-virtual {v3, v2, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_0

    .line 63
    .line 64
    const-string v2, "permissions"

    .line 65
    .line 66
    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 75
    .line 76
    invoke-virtual {v3, v6, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-virtual {v3, v8, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 81
    .line 82
    .line 83
    move-result v6

    .line 84
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    invoke-interface {v1, v4, v5, v2, v6}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V

    .line 89
    .line 90
    .line 91
    :cond_0
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 92
    .line 93
    const-string v4, "canGoBack"

    .line 94
    .line 95
    invoke-virtual {v3, v4, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    invoke-interface {v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 100
    .line 101
    .line 102
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 103
    .line 104
    const-string v2, "canGoForward"

    .line 105
    .line 106
    invoke-virtual {v3, v2, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :cond_1
    const-string v5, "GeckoView:OnLoadRequest"

    .line 115
    .line 116
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    move-result v5

    .line 120
    const/4 v10, 0x5

    .line 121
    if-eqz v5, :cond_4

    .line 122
    .line 123
    new-instance v11, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 124
    .line 125
    invoke-virtual {v3, v6, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v12

    .line 129
    const-string v2, "triggerUri"

    .line 130
    .line 131
    invoke-virtual {v3, v2, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v13

    .line 135
    const-string v2, "where"

    .line 136
    .line 137
    invoke-virtual {v3, v9, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 138
    .line 139
    .line 140
    move-result v14

    .line 141
    const-string v2, "flags"

    .line 142
    .line 143
    invoke-virtual {v3, v9, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 144
    .line 145
    .line 146
    move-result v15

    .line 147
    invoke-virtual {v3, v8, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 148
    .line 149
    .line 150
    move-result v16

    .line 151
    const/16 v17, 0x0

    .line 152
    .line 153
    invoke-direct/range {v11 .. v17}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 154
    .line 155
    .line 156
    iget-object v2, v11, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 157
    .line 158
    invoke-static {v2}, Ln1;->d(Ljava/lang/String;)Z

    .line 159
    .line 160
    .line 161
    move-result v2

    .line 162
    if-nez v2, :cond_2

    .line 163
    .line 164
    const-string v2, "Blocked unsafe intent URI"

    .line 165
    .line 166
    invoke-interface {v4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 170
    .line 171
    iget-object v2, v11, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 172
    .line 173
    new-instance v3, Lorg/mozilla/geckoview/WebRequestError;

    .line 174
    .line 175
    const/16 v4, 0x35

    .line 176
    .line 177
    invoke-direct {v3, v4, v10, v7}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    .line 178
    .line 179
    .line 180
    invoke-interface {v1, v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 181
    .line 182
    .line 183
    return-void

    .line 184
    :cond_2
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 185
    .line 186
    invoke-interface {v1, v0, v11}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 187
    .line 188
    .line 189
    move-result-object v0

    .line 190
    if-nez v0, :cond_3

    .line 191
    .line 192
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 193
    .line 194
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :cond_3
    new-instance v1, Lorg/mozilla/geckoview/a;

    .line 199
    .line 200
    const/4 v2, 0x4

    .line 201
    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 209
    .line 210
    .line 211
    return-void

    .line 212
    :cond_4
    const-string v5, "GeckoView:OnLoadError"

    .line 213
    .line 214
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    move-result v5

    .line 218
    if-eqz v5, :cond_6

    .line 219
    .line 220
    invoke-virtual {v3, v6, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    const-string v5, "error"

    .line 225
    .line 226
    const-wide/16 v11, 0x0

    .line 227
    .line 228
    invoke-virtual {v3, v11, v12, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 229
    .line 230
    .line 231
    move-result-wide v5

    .line 232
    const-string v8, "errorModule"

    .line 233
    .line 234
    invoke-virtual {v3, v9, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 235
    .line 236
    .line 237
    move-result v8

    .line 238
    const-string v11, "errorClass"

    .line 239
    .line 240
    invoke-virtual {v3, v9, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 241
    .line 242
    .line 243
    move-result v3

    .line 244
    invoke-static {v5, v6, v8, v3, v7}, Lorg/mozilla/geckoview/WebRequestError;->fromGeckoError(JII[B)Lorg/mozilla/geckoview/WebRequestError;

    .line 245
    .line 246
    .line 247
    move-result-object v3

    .line 248
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 249
    .line 250
    invoke-interface {v1, v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 251
    .line 252
    .line 253
    move-result-object v0

    .line 254
    if-nez v0, :cond_5

    .line 255
    .line 256
    const-string v0, "abort"

    .line 257
    .line 258
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 259
    .line 260
    .line 261
    return-void

    .line 262
    :cond_5
    new-instance v1, Lorg/mozilla/geckoview/a;

    .line 263
    .line 264
    invoke-direct {v1, v10}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 272
    .line 273
    .line 274
    return-void

    .line 275
    :cond_6
    const-string v5, "GeckoView:OnNewSession"

    .line 276
    .line 277
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v2

    .line 281
    if-eqz v2, :cond_9

    .line 282
    .line 283
    invoke-virtual {v3, v6, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v2

    .line 287
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 288
    .line 289
    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 290
    .line 291
    .line 292
    move-result v5

    .line 293
    if-nez v5, :cond_7

    .line 294
    .line 295
    const-string v0, "Parent session is closed or isn\'t opened yet"

    .line 296
    .line 297
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 298
    .line 299
    .line 300
    return-void

    .line 301
    :cond_7
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 302
    .line 303
    invoke-interface {v1, v5, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 304
    .line 305
    .line 306
    move-result-object v1

    .line 307
    if-nez v1, :cond_8

    .line 308
    .line 309
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 310
    .line 311
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 312
    .line 313
    .line 314
    return-void

    .line 315
    :cond_8
    const-string v2, "newSessionId"

    .line 316
    .line 317
    invoke-virtual {v3, v2, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object v2

    .line 321
    new-instance v3, Lorg/mozilla/geckoview/f;

    .line 322
    .line 323
    invoke-direct {v3, v0, v2}, Lorg/mozilla/geckoview/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    invoke-interface {v4, v0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 331
    .line 332
    .line 333
    :cond_9
    return-void
.end method
