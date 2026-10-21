.class Lorg/mozilla/geckoview/GeckoRuntime$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$1;->lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_1

    .line 13
    .line 14
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->l()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getId()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method private static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const-string p1, " Could not open tab."

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_1

    .line 13
    .line 14
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->l()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {p1, v2}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    new-instance v2, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 22
    .line 23
    invoke-direct {v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 24
    .line 25
    .line 26
    const-string v3, "isOpen"

    .line 27
    .line 28
    invoke-virtual {v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 29
    .line 30
    .line 31
    const-string v1, "sessionId"

    .line 32
    .line 33
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getId()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {v2, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-interface {p0, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    return-object v0
.end method

.method private static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const-string p1, " Could not open tab."

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 8
    .line 9
    const-string v1, "Gecko:Exited"

    .line 10
    .line 11
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 18
    .line 19
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoRuntime;->i(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 26
    .line 27
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->i(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoRuntime$Delegate;->onShutdown()V

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 39
    .line 40
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->j(Lorg/mozilla/geckoview/GeckoRuntime;)Lzd;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    filled-new-array {v1}, [Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_0
    const-string v1, "GeckoView:Test:NewTab"

    .line 53
    .line 54
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    const-string v2, "about:blank"

    .line 59
    .line 60
    const-string v3, "url"

    .line 61
    .line 62
    if-eqz v1, :cond_1

    .line 63
    .line 64
    invoke-virtual {p2, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->m(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 73
    .line 74
    const/4 p2, 0x0

    .line 75
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 83
    .line 84
    const/4 p2, 0x1

    .line 85
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_1
    const-string v1, "GeckoView:ChildCrashReport"

    .line 93
    .line 94
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    if-eqz v1, :cond_2

    .line 99
    .line 100
    if-eqz v0, :cond_2

    .line 101
    .line 102
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-static {v0, p0, p2}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Lorg/mozilla/gecko/util/GeckoBundle;)Z

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :cond_2
    const-string v0, "GeckoView:ServiceWorkerOpenWindow"

    .line 111
    .line 112
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v0

    .line 116
    if-eqz v0, :cond_3

    .line 117
    .line 118
    invoke-virtual {p2, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->m(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 127
    .line 128
    const/4 p2, 0x2

    .line 129
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 137
    .line 138
    const/4 p2, 0x3

    .line 139
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :cond_3
    const-string p3, "GeckoView:GeckoPreferences:Change"

    .line 147
    .line 148
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result p1

    .line 152
    if-eqz p1, :cond_6

    .line 153
    .line 154
    const-string p1, "data"

    .line 155
    .line 156
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 165
    .line 166
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->k(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    const-string p2, "GeckoRuntime"

    .line 171
    .line 172
    if-nez p1, :cond_4

    .line 173
    .line 174
    const-string p0, "Could not deserialize a message for onGeckoPreferenceChange!"

    .line 175
    .line 176
    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    .line 178
    .line 179
    return-void

    .line 180
    :cond_4
    if-nez p0, :cond_5

    .line 181
    .line 182
    const-string p0, "No observer delegate is registered for onGeckoPreferenceChange!"

    .line 183
    .line 184
    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    return-void

    .line 188
    :cond_5
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;->onGeckoPreferenceChange(Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;)V

    .line 189
    .line 190
    .line 191
    :cond_6
    return-void
.end method
