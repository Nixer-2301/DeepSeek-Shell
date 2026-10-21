.class public final synthetic Lcom/local/deepseekshell/g0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/e0$d;

.field public final synthetic b:J

.field public final synthetic c:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic d:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

.field public final synthetic e:Z

.field public final synthetic f:Lcom/local/deepseekshell/e0$g;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;ZLcom/local/deepseekshell/e0$g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/g0;->a:Lcom/local/deepseekshell/e0$d;

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/local/deepseekshell/g0;->b:J

    .line 7
    .line 8
    iput-object p4, p0, Lcom/local/deepseekshell/g0;->c:Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    iput-object p5, p0, Lcom/local/deepseekshell/g0;->d:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 11
    .line 12
    iput-boolean p6, p0, Lcom/local/deepseekshell/g0;->e:Z

    .line 13
    .line 14
    iput-object p7, p0, Lcom/local/deepseekshell/g0;->f:Lcom/local/deepseekshell/e0$g;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 8

    .line 1
    iget-object v3, p0, Lcom/local/deepseekshell/g0;->f:Lcom/local/deepseekshell/e0$g;

    .line 2
    .line 3
    move-object v7, p1

    .line 4
    check-cast v7, [Landroid/net/Uri;

    .line 5
    .line 6
    iget-wide v0, p0, Lcom/local/deepseekshell/g0;->b:J

    .line 7
    .line 8
    iget-object v2, p0, Lcom/local/deepseekshell/g0;->a:Lcom/local/deepseekshell/e0$d;

    .line 9
    .line 10
    iget-object v4, p0, Lcom/local/deepseekshell/g0;->c:Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    iget-object v5, p0, Lcom/local/deepseekshell/g0;->d:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 13
    .line 14
    iget-boolean v6, p0, Lcom/local/deepseekshell/g0;->e:Z

    .line 15
    .line 16
    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/e0$d;->d(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
