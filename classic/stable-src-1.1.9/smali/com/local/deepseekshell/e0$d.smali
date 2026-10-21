.class Lcom/local/deepseekshell/e0$d;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;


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

.field final synthetic b:Z

.field final synthetic c:Lcom/local/deepseekshell/e0;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/e0$d;->a:Lcom/local/deepseekshell/e0$g;

    .line 4
    .line 5
    iput-boolean p3, p0, Lcom/local/deepseekshell/e0$d;->b:Z

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/e0$d;->e(JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V
    .locals 2

    .line 1
    move-wide v0, p0

    .line 2
    move-object p0, p2

    .line 3
    move p2, p6

    .line 4
    move-object p1, p7

    .line 5
    move-object p7, p3

    .line 6
    move-object p6, p5

    .line 7
    move-object p5, p4

    .line 8
    move-wide p3, v0

    .line 9
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/e0$d;->g([Landroid/net/Uri;ZJLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Lcom/local/deepseekshell/e0$g;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/e0$d;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/local/deepseekshell/e0$d;->f(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V
    .locals 2

    .line 1
    move-wide v0, p0

    .line 2
    move-object p0, p2

    .line 3
    move-wide p1, v0

    .line 4
    move v0, p6

    .line 5
    move-object p6, p3

    .line 6
    move-object p3, p4

    .line 7
    move-object p4, p5

    .line 8
    move p5, v0

    .line 9
    invoke-direct/range {p0 .. p7}, Lcom/local/deepseekshell/e0$d;->h(JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;ZLcom/local/deepseekshell/e0$g;[Landroid/net/Uri;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private synthetic e(JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 10
    .line 11
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->q(Lcom/local/deepseekshell/e0;)J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    cmp-long p1, p1, v0

    .line 16
    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p4, p0, p5}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :catch_0
    invoke-virtual {p4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    const-string p0, "\u9644\u4ef6\u8bfb\u53d6\u5931\u8d25\uff0c\u539f\u6587\u4ef6\u672a\u66f4\u6539"

    .line 42
    .line 43
    invoke-interface {p6, p0}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_1
    :goto_0
    invoke-virtual {p4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method private synthetic f(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 9
    .line 10
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    iget-object p0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 17
    .line 18
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->q(Lcom/local/deepseekshell/e0;)J

    .line 19
    .line 20
    .line 21
    move-result-wide p0

    .line 22
    cmp-long p0, p3, p0

    .line 23
    .line 24
    if-nez p0, :cond_0

    .line 25
    .line 26
    invoke-virtual {p6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-interface {p5, p0}, Lcom/local/deepseekshell/e0$g;->c(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    :cond_0
    return-void
.end method

.method private synthetic g([Landroid/net/Uri;ZJLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Lcom/local/deepseekshell/e0$g;)V
    .locals 9

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->m(Lcom/local/deepseekshell/e0;)Lcom/local/deepseekshell/v;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0, p1, p2}, Lcom/local/deepseekshell/v;->d([Landroid/net/Uri;Z)[Landroid/net/Uri;

    .line 8
    .line 9
    .line 10
    move-result-object v6

    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 12
    .line 13
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->p(Lcom/local/deepseekshell/e0;)Landroid/os/Handler;

    .line 14
    .line 15
    .line 16
    move-result-object v8

    .line 17
    new-instance v0, Lcom/local/deepseekshell/h0;

    .line 18
    .line 19
    move-object v1, p0

    .line 20
    move-wide v2, p3

    .line 21
    move-object v4, p5

    .line 22
    move-object v5, p6

    .line 23
    move-object/from16 v7, p7

    .line 24
    .line 25
    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/h0;-><init>(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;[Landroid/net/Uri;Lcom/local/deepseekshell/e0$g;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :catch_0
    move-exception v0

    .line 33
    move-object v7, v0

    .line 34
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 35
    .line 36
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->p(Lcom/local/deepseekshell/e0;)Landroid/os/Handler;

    .line 37
    .line 38
    .line 39
    move-result-object v8

    .line 40
    new-instance v0, Lcom/local/deepseekshell/h0;

    .line 41
    .line 42
    move-object v1, p0

    .line 43
    move-wide v4, p3

    .line 44
    move-object v2, p5

    .line 45
    move-object v3, p6

    .line 46
    move-object/from16 v6, p7

    .line 47
    .line 48
    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/h0;-><init>(Lcom/local/deepseekshell/e0$d;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;JLcom/local/deepseekshell/e0$g;Ljava/lang/Exception;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method private synthetic h(JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;ZLcom/local/deepseekshell/e0$g;[Landroid/net/Uri;)V
    .locals 10

    .line 1
    move-object/from16 v8, p7

    .line 2
    .line 3
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 12
    .line 13
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->q(Lcom/local/deepseekshell/e0;)J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    cmp-long v0, p1, v0

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    if-eqz v8, :cond_1

    .line 22
    .line 23
    array-length v0, v8

    .line 24
    if-nez v0, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 28
    .line 29
    invoke-static {v0}, Lcom/local/deepseekshell/e0;->l(Lcom/local/deepseekshell/e0;)Ljava/util/concurrent/ExecutorService;

    .line 30
    .line 31
    .line 32
    move-result-object v9

    .line 33
    new-instance v0, Lcom/local/deepseekshell/f0;

    .line 34
    .line 35
    move-object v3, p0

    .line 36
    move-wide v1, p1

    .line 37
    move-object v5, p3

    .line 38
    move-object v6, p4

    .line 39
    move v7, p5

    .line 40
    move-object/from16 v4, p6

    .line 41
    .line 42
    invoke-direct/range {v0 .. v8}, Lcom/local/deepseekshell/f0;-><init>(JLcom/local/deepseekshell/e0$d;Lcom/local/deepseekshell/e0$g;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;Z[Landroid/net/Uri;)V

    .line 43
    .line 44
    .line 45
    invoke-interface {v9, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    :goto_0
    invoke-virtual {p4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method


# virtual methods
.method public onFilePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v4, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 7
    .line 8
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->j(Lcom/local/deepseekshell/e0;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 15
    .line 16
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->k(Lcom/local/deepseekshell/e0;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-virtual {p1, v0}, Lcom/local/deepseekshell/e0;->K(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-nez p1, :cond_1

    .line 25
    .line 26
    :cond_0
    move-object v5, p2

    .line 27
    goto :goto_1

    .line 28
    :cond_1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$d;->c:Lcom/local/deepseekshell/e0;

    .line 29
    .line 30
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->q(Lcom/local/deepseekshell/e0;)J

    .line 31
    .line 32
    .line 33
    move-result-wide v2

    .line 34
    iget-object v7, p0, Lcom/local/deepseekshell/e0$d;->a:Lcom/local/deepseekshell/e0$g;

    .line 35
    .line 36
    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    .line 37
    .line 38
    const/4 v0, 0x2

    .line 39
    if-ne p1, v0, :cond_2

    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    goto :goto_0

    .line 43
    :cond_2
    const/4 p1, 0x0

    .line 44
    :goto_0
    iget-boolean v6, p0, Lcom/local/deepseekshell/e0$d;->b:Z

    .line 45
    .line 46
    new-instance v0, Lcom/local/deepseekshell/g0;

    .line 47
    .line 48
    move-object v1, p0

    .line 49
    move-object v5, p2

    .line 50
    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/g0;-><init>(Lcom/local/deepseekshell/e0$d;JLorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;ZLcom/local/deepseekshell/e0$g;)V

    .line 51
    .line 52
    .line 53
    invoke-interface {v7, p1, v0}, Lcom/local/deepseekshell/e0$g;->d(ZLandroid/webkit/ValueCallback;)V

    .line 54
    .line 55
    .line 56
    return-object v4

    .line 57
    :goto_1
    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-virtual {v4, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    return-object v4
.end method
