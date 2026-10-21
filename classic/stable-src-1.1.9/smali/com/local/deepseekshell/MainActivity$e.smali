.class Lcom/local/deepseekshell/MainActivity$e;
.super Landroid/webkit/WebChromeClient;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/MainActivity;->k4(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/MainActivity;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/local/deepseekshell/MainActivity;->j1(Lcom/local/deepseekshell/MainActivity;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    const/4 v0, 0x1

    .line 8
    const/4 v1, 0x0

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return v0

    .line 15
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 16
    .line 17
    invoke-static {p1}, Lcom/local/deepseekshell/MainActivity;->q1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/ValueCallback;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 24
    .line 25
    invoke-static {p1}, Lcom/local/deepseekshell/MainActivity;->q1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/ValueCallback;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-interface {p1, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 33
    .line 34
    invoke-static {p1, p2}, Lcom/local/deepseekshell/MainActivity;->u1(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 35
    .line 36
    .line 37
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 38
    .line 39
    const/16 v2, 0xfc9

    invoke-static {p1, p3, v2}, Lcom/local/deepseekshell/AttachmentPicker;->start(Landroid/app/Activity;Landroid/webkit/WebChromeClient$FileChooserParams;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :catch_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 50
    .line 51
    invoke-static {p1, v1}, Lcom/local/deepseekshell/MainActivity;->u1(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 52
    .line 53
    .line 54
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$e;->a:Lcom/local/deepseekshell/MainActivity;

    .line 58
    .line 59
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u6587\u4ef6\u9009\u62e9\u5668"

    .line 60
    .line 61
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    :goto_0
    return v0
.end method
