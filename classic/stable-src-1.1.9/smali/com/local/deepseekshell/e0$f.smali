.class Lcom/local/deepseekshell/e0$f;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/e0;->d0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/e0;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$f;->a:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 3

    .line 1
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v1, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    if-nez v1, :cond_2

    .line 8
    .line 9
    iget v1, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    if-ne v1, v2, :cond_2

    .line 13
    .line 14
    iget-object v1, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 15
    .line 16
    if-eqz v1, :cond_2

    .line 17
    .line 18
    const-string v2, "shell-engine@local.deepseekshell"

    .line 19
    .line 20
    iget-object v1, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-eqz v1, :cond_2

    .line 27
    .line 28
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 29
    .line 30
    const-string v1, "moz-extension://"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_0

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->H(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 40
    .line 41
    .line 42
    new-instance v0, Lcom/local/deepseekshell/e0$f$a;

    .line 43
    .line 44
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/e0$f$a;-><init>(Lcom/local/deepseekshell/e0$f;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V

    .line 48
    .line 49
    .line 50
    invoke-static {}, Lcom/local/deepseekshell/e0;->F()Lcom/local/deepseekshell/e0;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    if-eqz p0, :cond_1

    .line 55
    .line 56
    invoke-static {}, Lcom/local/deepseekshell/e0;->F()Lcom/local/deepseekshell/e0;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->D(Lcom/local/deepseekshell/e0;)V

    .line 61
    .line 62
    .line 63
    :cond_1
    return-void

    .line 64
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnect()V

    .line 65
    .line 66
    .line 67
    return-void
.end method
