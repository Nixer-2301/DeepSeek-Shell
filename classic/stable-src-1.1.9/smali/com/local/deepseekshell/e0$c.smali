.class Lcom/local/deepseekshell/e0$c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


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
    iput-object p1, p0, Lcom/local/deepseekshell/e0$c;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/e0$c;->a:Lcom/local/deepseekshell/e0$g;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$c;->b:Lcom/local/deepseekshell/e0;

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
    iget-object p0, p0, Lcom/local/deepseekshell/e0$c;->a:Lcom/local/deepseekshell/e0$g;

    .line 10
    .line 11
    const-string p1, "\u6d4f\u89c8\u5185\u6838\u5f02\u5e38\u9000\u51fa\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u9875\u9762"

    .line 12
    .line 13
    invoke-interface {p0, p1}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0$c;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    invoke-static {p0}, Lcom/local/deepseekshell/ModeTiming;->visible(Landroid/view/View;)V
    invoke-static {p0, p1}, Lcom/local/deepseekshell/e0;->z(Lcom/local/deepseekshell/e0;Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$c;->b:Lcom/local/deepseekshell/e0;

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
    iget-object p0, p0, Lcom/local/deepseekshell/e0$c;->a:Lcom/local/deepseekshell/e0$g;

    .line 10
    .line 11
    const-string p1, "\u6d4f\u89c8\u5185\u6838\u5df2\u88ab\u7cfb\u7edf\u56de\u6536\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u9875\u9762"

    .line 12
    .line 13
    invoke-interface {p0, p1}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/e0$c;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-static {p0, p1}, Lcom/local/deepseekshell/e0;->z(Lcom/local/deepseekshell/e0;Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
