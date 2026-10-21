.class Lorg/mozilla/geckoview/WebPushController$EventListener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebPushController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebPushController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/WebPushController;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebPushController;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;-><init>(Lorg/mozilla/geckoview/WebPushController;)V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/WebPushSubscription;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController$EventListener;->lambda$handleMessage$3(Lorg/mozilla/geckoview/WebPushSubscription;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Ljava/lang/Void;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController$EventListener;->lambda$handleMessage$2(Ljava/lang/Void;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/WebPushSubscription;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/WebPushSubscription;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/WebPushSubscription;)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebPushSubscription;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    :goto_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private static synthetic lambda$handleMessage$2(Ljava/lang/Void;)Ljava/lang/Object;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$3(Lorg/mozilla/geckoview/WebPushSubscription;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebPushSubscription;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return-object p0
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/WebPushController;->c(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string p0, "Not allowed"

    .line 10
    .line 11
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    const/4 v1, -0x1

    .line 23
    sparse-switch v0, :sswitch_data_0

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :sswitch_0
    const-string v0, "GeckoView:PushGetSubscription"

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-nez p1, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 v1, 0x2

    .line 37
    goto :goto_0

    .line 38
    :sswitch_1
    const-string v0, "GeckoView:PushSubscribe"

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    if-nez p1, :cond_2

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    const/4 v1, 0x1

    .line 48
    goto :goto_0

    .line 49
    :sswitch_2
    const-string v0, "GeckoView:PushUnsubscribe"

    .line 50
    .line 51
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    if-nez p1, :cond_3

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_3
    const/4 v1, 0x0

    .line 59
    :goto_0
    const-string p1, "scope"

    .line 60
    .line 61
    const/4 v0, 0x0

    .line 62
    packed-switch v1, :pswitch_data_0

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_0
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    .line 67
    .line 68
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController;->c(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebPushDelegate;->onGetSubscription(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    if-nez p0, :cond_4

    .line 81
    .line 82
    invoke-interface {p3, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :cond_4
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 87
    .line 88
    const/16 p2, 0xd

    .line 89
    .line 90
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :pswitch_1
    const-string v1, "appServerKey"

    .line 102
    .line 103
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v2

    .line 107
    if-eqz v2, :cond_5

    .line 108
    .line 109
    invoke-virtual {p2, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->decode(Ljava/lang/String;)[B

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    goto :goto_1

    .line 118
    :cond_5
    move-object v1, v0

    .line 119
    :goto_1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    .line 120
    .line 121
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController;->c(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-interface {p0, p1, v1}, Lorg/mozilla/geckoview/WebPushDelegate;->onSubscribe(Ljava/lang/String;[B)Lorg/mozilla/geckoview/GeckoResult;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    if-nez p0, :cond_6

    .line 134
    .line 135
    invoke-interface {p3, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    return-void

    .line 139
    :cond_6
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 140
    .line 141
    const/16 p2, 0x15

    .line 142
    .line 143
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 144
    .line 145
    .line 146
    new-instance p2, Lorg/mozilla/geckoview/d;

    .line 147
    .line 148
    const/16 v0, 0x16

    .line 149
    .line 150
    invoke-direct {p2, p3, v0}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 154
    .line 155
    .line 156
    return-void

    .line 157
    :pswitch_2
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    .line 158
    .line 159
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController;->c(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebPushDelegate;->onUnsubscribe(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    if-nez p0, :cond_7

    .line 172
    .line 173
    invoke-interface {p3, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :cond_7
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 178
    .line 179
    const/16 p2, 0xc

    .line 180
    .line 181
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 189
    .line 190
    .line 191
    return-void

    .line 192
    nop

    .line 193
    :sswitch_data_0
    .sparse-switch
        -0x1ba37eb5 -> :sswitch_2
        0x557f8a44 -> :sswitch_1
        0x6d7d750d -> :sswitch_0
    .end sparse-switch

    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
