.class Lcom/local/deepseekshell/e0$e;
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
    iput-object p1, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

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
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 10
    .line 11
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/e0;->I(Lorg/mozilla/geckoview/WebExtension$MessageSender;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->E(Lcom/local/deepseekshell/e0;)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 26
    .line 27
    invoke-static {v0, p1}, Lcom/local/deepseekshell/e0;->A(Lcom/local/deepseekshell/e0;Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 28
    .line 29
    .line 30
    new-instance v0, Lcom/local/deepseekshell/e0$e$a;

    .line 31
    .line 32
    invoke-direct {v0, p0}, Lcom/local/deepseekshell/e0$e$a;-><init>(Lcom/local/deepseekshell/e0$e;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 39
    .line 40
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->r(Lcom/local/deepseekshell/e0;)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    if-eqz p1, :cond_1

    .line 45
    .line 46
    iget-object p0, p0, Lcom/local/deepseekshell/e0$e;->a:Lcom/local/deepseekshell/e0;

    .line 47
    .line 48
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->r(Lcom/local/deepseekshell/e0;)Lorg/json/JSONObject;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    const/4 v0, 0x0

    .line 53
    const-string v1, "appearance"

    .line 54
    .line 55
    invoke-virtual {p0, v1, p1, v0}, Lcom/local/deepseekshell/e0;->O(Ljava/lang/String;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V

    .line 56
    .line 57
    .line 58
    :cond_1
    return-void

    .line 59
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnect()V

    .line 60
    .line 61
    .line 62
    return-void
.end method
