.class Lcom/local/deepseekshell/e0$f$a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$PortDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/e0$f;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/e0$f;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0$f;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$f$a;->a:Lcom/local/deepseekshell/e0$f;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 1
    invoke-static {}, Lcom/local/deepseekshell/e0;->G()Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-ne p1, p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->H(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/local/deepseekshell/e0;->F()Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {}, Lcom/local/deepseekshell/e0;->G()Lorg/mozilla/geckoview/WebExtension$Port;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-ne p2, v0, :cond_4

    .line 10
    .line 11
    if-eqz p0, :cond_4

    .line 12
    .line 13
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 14
    .line 15
    .line 16
    move-result p2

    .line 17
    if-nez p2, :cond_4

    .line 18
    .line 19
    instance-of p2, p1, Lorg/json/JSONObject;

    .line 20
    .line 21
    if-nez p2, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    check-cast p1, Lorg/json/JSONObject;

    .line 25
    .line 26
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->h(Lcom/local/deepseekshell/e0;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    const-string v0, "id"

    .line 31
    .line 32
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    if-nez p2, :cond_1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    const-string p2, "ready"

    .line 44
    .line 45
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result p2

    .line 49
    if-eqz p2, :cond_3

    .line 50
    .line 51
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->t(Lcom/local/deepseekshell/e0;)Z

    .line 52
    .line 53
    .line 54
    move-result p2

    .line 55
    if-nez p2, :cond_3

    .line 56
    .line 57
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->B(Lcom/local/deepseekshell/e0;)V

    .line 58
    .line 59
    .line 60
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->x(Lcom/local/deepseekshell/e0;)V

    .line 61
    .line 62
    .line 63
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->u(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/GeckoSession;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->g(Lcom/local/deepseekshell/e0;)Z

    .line 68
    .line 69
    .line 70
    move-result p2

    .line 71
    if-eqz p2, :cond_2

    .line 72
    .line 73
    new-instance p2, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->n(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/i1;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    iget-object p0, p0, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 83
    .line 84
    const-string v0, "/"

    .line 85
    .line 86
    invoke-static {p2, p0, v0}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    goto :goto_0

    .line 91
    :cond_2
    const-string p0, "https://chat.deepseek.com/"

    .line 92
    .line 93
    :goto_0
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :cond_3
    const-string p2, "failed"

    .line 98
    .line 99
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    if-eqz p1, :cond_4

    .line 104
    .line 105
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->o(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/e0$g;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    const-string p1, "\u6388\u6743\u529f\u80fd\u521d\u59cb\u5316\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u9875\u9762"

    .line 110
    .line 111
    invoke-interface {p0, p1}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    :cond_4
    :goto_1
    return-void
.end method
