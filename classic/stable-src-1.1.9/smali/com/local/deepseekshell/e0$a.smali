.class Lcom/local/deepseekshell/e0$a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/e0;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/local/deepseekshell/i1;Ljava/lang/String;Lcom/local/deepseekshell/e0$g;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/e0$g;

.field final synthetic b:Lcom/local/deepseekshell/e0;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/e0$a;->a:Lcom/local/deepseekshell/e0$g;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {p0, p2}, Lcom/local/deepseekshell/e0;->v(Lcom/local/deepseekshell/e0;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebRequestError;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lcom/local/deepseekshell/e0$a;->a:Lcom/local/deepseekshell/e0$g;

    .line 10
    .line 11
    const-string p1, "\u7f51\u9875\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    .line 12
    .line 13
    invoke-interface {p0, p1}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method public onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    iget-object v0, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lcom/local/deepseekshell/e0;->K(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    iget v0, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    if-ne v0, v1, :cond_0

    .line 15
    .line 16
    iget-object p0, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 17
    .line 18
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->u(Lcom/local/deepseekshell/e0;)Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    sget-object p0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 28
    .line 29
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    :cond_0
    if-eqz p1, :cond_1

    .line 35
    .line 36
    sget-object p0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    sget-object p0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 40
    .line 41
    :goto_0
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0$a;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    const-string p2, ""

    .line 6
    .line 7
    :cond_0
    invoke-static {p0, p2}, Lcom/local/deepseekshell/e0;->w(Lcom/local/deepseekshell/e0;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
