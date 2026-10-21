.class public final synthetic Lcom/local/deepseekshell/f0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/e0$d;

.field public final synthetic j:[Landroid/net/Uri;

.field public final synthetic k:Z

.field public final synthetic l:J

.field public final synthetic m:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic n:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

.field public final synthetic o:Lcom/local/deepseekshell/e0$g;


# direct methods
.method public synthetic constructor <init>(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lcom/local/deepseekshell/f0;->c:Lcom/local/deepseekshell/e0$d;

    .line 5
    .line 6
    iput-object p8, p0, Lcom/local/deepseekshell/f0;->j:[Landroid/net/Uri;

    .line 7
    .line 8
    iput-boolean p7, p0, Lcom/local/deepseekshell/f0;->k:Z

    .line 9
    .line 10
    iput-wide p1, p0, Lcom/local/deepseekshell/f0;->l:J

    .line 11
    .line 12
    iput-object p5, p0, Lcom/local/deepseekshell/f0;->m:Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    iput-object p6, p0, Lcom/local/deepseekshell/f0;->n:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 15
    .line 16
    iput-object p4, p0, Lcom/local/deepseekshell/f0;->o:Lcom/local/deepseekshell/e0$g;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v5, p0, Lcom/local/deepseekshell/f0;->n:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2
    .line 3
    iget-object v3, p0, Lcom/local/deepseekshell/f0;->o:Lcom/local/deepseekshell/e0$g;

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/local/deepseekshell/f0;->l:J

    .line 6
    .line 7
    iget-object v2, p0, Lcom/local/deepseekshell/f0;->c:Lcom/local/deepseekshell/e0$d;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/local/deepseekshell/f0;->m:Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    iget-boolean v6, p0, Lcom/local/deepseekshell/f0;->k:Z

    .line 12
    .line 13
    iget-object v7, p0, Lcom/local/deepseekshell/f0;->j:[Landroid/net/Uri;

    .line 14
    .line 15
    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/e0$d;->b(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
