.class Lcom/local/deepseekshell/e0$e$a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$PortDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/e0$e;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/e0$e;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0$e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/e0$e$a;Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/e0$e$a;->b(Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic b(Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_2

    .line 10
    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 12
    .line 13
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 14
    .line 15
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->s(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/WebExtension$Port;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-ne v0, p1, :cond_2

    .line 20
    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 24
    .line 25
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/e0;->I(Lorg/mozilla/geckoview/WebExtension$MessageSender;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    .line 35
    .line 36
    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    iget-object p2, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 40
    .line 41
    iget-object p2, p2, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 42
    .line 43
    invoke-static {p2}, Lcom/local/deepseekshell/e0;->g(Lcom/local/deepseekshell/e0;)Z

    .line 44
    .line 45
    .line 46
    move-result p2

    .line 47
    if-eqz p2, :cond_1

    .line 48
    .line 49
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 50
    .line 51
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 52
    .line 53
    invoke-static {p0, v0}, Lcom/local/deepseekshell/e0;->C(Lcom/local/deepseekshell/e0;Lorg/json/JSONObject;)V

    .line 54
    .line 55
    .line 56
    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    .line 57
    .line 58
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 59
    .line 60
    .line 61
    const-string p2, "type"

    .line 62
    .line 63
    const-string v1, "reply"

    .line 64
    .line 65
    invoke-virtual {p0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    const-string p2, "payload"

    .line 70
    .line 71
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {p0, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    .line 81
    .line 82
    :catch_0
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->s(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/WebExtension$Port;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-ne v0, p1, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 14
    .line 15
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->E(Lcom/local/deepseekshell/e0;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_4

    .line 10
    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 12
    .line 13
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 14
    .line 15
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->s(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/WebExtension$Port;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-ne p2, v0, :cond_4

    .line 20
    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 24
    .line 25
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/e0;->I(Lorg/mozilla/geckoview/WebExtension$MessageSender;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_4

    .line 32
    .line 33
    instance-of v0, p1, Lorg/json/JSONObject;

    .line 34
    .line 35
    if-nez v0, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    check-cast p1, Lorg/json/JSONObject;

    .line 39
    .line 40
    const-string v0, "type"

    .line 41
    .line 42
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v2, "control-result"

    .line 47
    .line 48
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    const-string v2, "payload"

    .line 53
    .line 54
    if-eqz v1, :cond_1

    .line 55
    .line 56
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 57
    .line 58
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 59
    .line 60
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->i(Lcom/local/deepseekshell/e0;)Ljava/util/Map;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    const-string p2, "id"

    .line 65
    .line 66
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    check-cast p0, Landroid/webkit/ValueCallback;

    .line 75
    .line 76
    if-eqz p0, :cond_4

    .line 77
    .line 78
    const-string p2, "null"

    .line 79
    .line 80
    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    const-string v1, "request"

    .line 93
    .line 94
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v0

    .line 98
    if-nez v0, :cond_2

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_2
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    const v1, 0xf42400

    .line 110
    .line 111
    .line 112
    if-le v0, v1, :cond_3

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_3
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e$a;->a:Lcom/local/deepseekshell/e0$e;

    .line 116
    .line 117
    iget-object v0, v0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 118
    .line 119
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->o(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/e0$g;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    new-instance v1, Lcom/local/deepseekshell/i0;

    .line 124
    .line 125
    invoke-direct {v1, p0, p2}, Lcom/local/deepseekshell/i0;-><init>(Lcom/local/deepseekshell/e0$e$a;Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 126
    .line 127
    .line 128
    invoke-interface {v0, p1, v1}, Lcom/local/deepseekshell/e0$g;->b(Ljava/lang/String;Lcom/local/deepseekshell/v0;)V

    .line 129
    .line 130
    .line 131
    :cond_4
    :goto_0
    return-void
.end method
