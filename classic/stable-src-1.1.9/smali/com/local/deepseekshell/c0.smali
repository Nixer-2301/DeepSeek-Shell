.class public final synthetic Lcom/local/deepseekshell/c0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lcom/local/deepseekshell/v0;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lcom/local/deepseekshell/c0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/local/deepseekshell/c0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/local/deepseekshell/c0;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/local/deepseekshell/c0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lcom/local/deepseekshell/e0;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p1, Ljava/lang/Throwable;

    .line 11
    .line 12
    invoke-static {p0, p1}, Lcom/local/deepseekshell/e0;->c(Lcom/local/deepseekshell/e0;Ljava/lang/Throwable;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    check-cast p1, Lorg/mozilla/geckoview/WebExtension;

    .line 17
    .line 18
    invoke-static {p0, p1}, Lcom/local/deepseekshell/e0;->a(Lcom/local/deepseekshell/e0;Lorg/mozilla/geckoview/WebExtension;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public postMessage(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/c0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, La60;

    .line 4
    .line 5
    check-cast p0, Lc60;

    .line 6
    .line 7
    sget-object v0, Lc41;->c:Lj4;

    .line 8
    .line 9
    invoke-virtual {v0}, Lk4;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object p0, p0, Lc60;->a:Lorg/chromium/support_lib_boundary/JsReplyProxyBoundaryInterface;

    .line 16
    .line 17
    invoke-interface {p0, p1}, Lorg/chromium/support_lib_boundary/JsReplyProxyBoundaryInterface;->postMessage(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    const-string p0, "This method is not supported by the current version of the framework and the current WebView APK"

    .line 22
    .line 23
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method
