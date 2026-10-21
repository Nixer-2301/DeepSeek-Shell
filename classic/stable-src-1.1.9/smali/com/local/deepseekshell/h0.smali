.class public final synthetic Lcom/local/deepseekshell/h0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/e0$d;

.field public final synthetic k:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic l:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

.field public final synthetic m:J

.field public final synthetic n:Lcom/local/deepseekshell/e0$g;

.field public final synthetic o:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/local/deepseekshell/h0;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/local/deepseekshell/h0;->j:Lcom/local/deepseekshell/e0$d;

    .line 8
    .line 9
    iput-wide p2, p0, Lcom/local/deepseekshell/h0;->m:J

    .line 10
    .line 11
    iput-object p4, p0, Lcom/local/deepseekshell/h0;->k:Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    iput-object p5, p0, Lcom/local/deepseekshell/h0;->l:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 14
    .line 15
    iput-object p6, p0, Lcom/local/deepseekshell/h0;->o:Ljava/io/Serializable;

    .line 16
    .line 17
    iput-object p7, p0, Lcom/local/deepseekshell/h0;->n:Lcom/local/deepseekshell/e0$g;

    .line 18
    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/e0$d;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V
    .locals 1

    .line 20
    const/4 v0, 0x1

    iput v0, p0, Lcom/local/deepseekshell/h0;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/h0;->j:Lcom/local/deepseekshell/e0$d;

    iput-object p2, p0, Lcom/local/deepseekshell/h0;->k:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/local/deepseekshell/h0;->l:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    iput-wide p4, p0, Lcom/local/deepseekshell/h0;->m:J

    iput-object p6, p0, Lcom/local/deepseekshell/h0;->n:Lcom/local/deepseekshell/e0$g;

    iput-object p7, p0, Lcom/local/deepseekshell/h0;->o:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/local/deepseekshell/h0;->c:I

    .line 4
    .line 5
    iget-object v2, v0, Lcom/local/deepseekshell/h0;->o:Ljava/io/Serializable;

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v8, v0, Lcom/local/deepseekshell/h0;->n:Lcom/local/deepseekshell/e0$g;

    .line 11
    .line 12
    move-object v9, v2

    .line 13
    check-cast v9, Ljava/lang/Exception;

    .line 14
    .line 15
    iget-object v3, v0, Lcom/local/deepseekshell/h0;->j:Lcom/local/deepseekshell/e0$d;

    .line 16
    .line 17
    iget-object v4, v0, Lcom/local/deepseekshell/h0;->k:Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    iget-object v5, v0, Lcom/local/deepseekshell/h0;->l:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 20
    .line 21
    iget-wide v6, v0, Lcom/local/deepseekshell/h0;->m:J

    .line 22
    .line 23
    invoke-static/range {v3 .. v9}, Lcom/local/deepseekshell/e0$d;->c(Lcom/local/deepseekshell/e0$d;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :pswitch_0
    move-object v15, v2

    .line 28
    check-cast v15, [Landroid/net/Uri;

    .line 29
    .line 30
    iget-object v1, v0, Lcom/local/deepseekshell/h0;->n:Lcom/local/deepseekshell/e0$g;

    .line 31
    .line 32
    iget-object v10, v0, Lcom/local/deepseekshell/h0;->j:Lcom/local/deepseekshell/e0$d;

    .line 33
    .line 34
    iget-wide v11, v0, Lcom/local/deepseekshell/h0;->m:J

    .line 35
    .line 36
    iget-object v13, v0, Lcom/local/deepseekshell/h0;->k:Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    iget-object v14, v0, Lcom/local/deepseekshell/h0;->l:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 39
    .line 40
    move-object/from16 v16, v1

    .line 41
    .line 42
    invoke-static/range {v10 .. v16}, Lcom/local/deepseekshell/e0$d;->a(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    nop

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
