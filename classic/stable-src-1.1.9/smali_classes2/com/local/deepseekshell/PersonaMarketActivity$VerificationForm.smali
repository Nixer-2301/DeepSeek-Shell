.class final Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;
.super Ljava/lang/Object;
.source "PersonaMarketActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/PersonaMarketActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "VerificationForm"
.end annotation


# instance fields
.field final box:Landroid/widget/LinearLayout;

.field final label:Landroid/widget/TextView;

.field final progress:Landroid/widget/ProgressBar;

.field final proof:Lcom/local/deepseekshell/MarketVerification;

.field final row:Landroid/widget/LinearLayout;

.field stopped:Z

.field final submit:Landroid/widget/TextView;

.field submitting:Z

.field task:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field final tick:Ljava/lang/Runnable;

.field waitUntil:J


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 914
    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 906
    new-instance p1, Lcom/local/deepseekshell/MarketVerification;

    invoke-direct {p1}, Lcom/local/deepseekshell/MarketVerification;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    .line 910
    new-instance p1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;)V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->tick:Ljava/lang/Runnable;

    .line 915
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->box:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->row:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->label:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->progress:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submit:Landroid/widget/TextView;

    .line 916
    return-void
.end method


# virtual methods
.method active()Z
    .locals 2

    .line 918
    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->stopped:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$900(Lcom/local/deepseekshell/PersonaMarketActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1000(Lcom/local/deepseekshell/PersonaMarketActivity;)Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    .line 919
    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1100(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "account"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 918
    :goto_0
    return v0
.end method

.method cancel()V
    .locals 3

    .line 922
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->stopped:Z

    .line 923
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v1}, Lcom/local/deepseekshell/MarketVerification;->begin()I

    .line 924
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 925
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->task:Ljava/util/concurrent/Future;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->task:Ljava/util/concurrent/Future;

    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 926
    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-local-deepseekshell-PersonaMarketActivity$VerificationForm()V
    .locals 0

    .line 910
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    return-void
.end method

.method synthetic lambda$start$0$com-local-deepseekshell-PersonaMarketActivity$VerificationForm(I)V
    .locals 7

    .line 953
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1200(Lcom/local/deepseekshell/PersonaMarketActivity;)Lcom/local/deepseekshell/MarketApi;

    move-result-object v0

    const-string v1, "/market/captcha/altcha"

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 954
    invoke-static {v0}, Lcom/local/deepseekshell/MarketChallenge;->solve(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 955
    const-string v1, "parameters"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "expiresAt"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v5, v0, v2

    .line 956
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda1;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, p0

    move v3, p1

    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;ILjava/lang/String;J)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1300(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 968
    goto :goto_1

    .line 960
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v2, p0

    move v3, p1

    :goto_0
    move-object p1, v0

    .line 961
    iget-object v0, v2, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    new-instance v1, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v3, p1}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;ILjava/lang/Exception;)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1300(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)V

    .line 969
    :goto_1
    return-void
.end method

.method synthetic lambda$start$1$com-local-deepseekshell-PersonaMarketActivity$VerificationForm(ILjava/lang/String;J)V
    .locals 1

    .line 957
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/local/deepseekshell/MarketVerification;->complete(ILjava/lang/String;J)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 958
    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    .line 959
    return-void

    .line 957
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$start$2$com-local-deepseekshell-PersonaMarketActivity$VerificationForm(ILjava/lang/Exception;)V
    .locals 4

    .line 962
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/MarketVerification;->fail(I)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 963
    :cond_0
    instance-of p1, p2, Lcom/local/deepseekshell/MarketApi$Failure;

    if-eqz p1, :cond_1

    check-cast p2, Lcom/local/deepseekshell/MarketApi$Failure;

    iget p1, p2, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    const/16 v0, 0x1ad

    if-ne p1, v0, :cond_1

    .line 964
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 p1, 0x1

    iget p2, p2, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v2, 0x3e8

    mul-long/2addr p1, v2

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->waitUntil:J

    .line 965
    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    .line 966
    iget-wide p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->waitUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-gtz p1, :cond_2

    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->label:Landroid/widget/TextView;

    const-string p2, "\u9a8c\u8bc1\u672a\u5b8c\u6210 \u00b7 \u70b9\u6b64\u91cd\u8bd5"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 967
    :cond_2
    return-void

    .line 962
    :cond_3
    :goto_0
    return-void
.end method

.method start()V
    .locals 4

    .line 947
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketVerification;->solving()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 948
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->waitUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    return-void

    .line 949
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MarketVerification;->begin()I

    move-result v0

    .line 950
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->update()V

    .line 951
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$1400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->task:Ljava/util/concurrent/Future;

    .line 970
    return-void

    .line 947
    :cond_2
    :goto_0
    return-void
.end method

.method update()V
    .locals 11

    .line 928
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 929
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->active()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 930
    :cond_0
    iget-wide v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->waitUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 931
    iget-boolean v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-nez v4, :cond_1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/local/deepseekshell/MarketVerification;->expired(J)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 932
    invoke-virtual {p0}, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->start()V

    .line 933
    return-void

    .line 935
    :cond_1
    iget-object v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/local/deepseekshell/MarketVerification;->ready(J)Z

    move-result v4

    .line 936
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submit:Landroid/widget/TextView;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    iget-boolean v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-nez v8, :cond_2

    cmp-long v8, v0, v2

    if-nez v8, :cond_2

    move v8, v6

    goto :goto_0

    :cond_2
    move v8, v7

    :goto_0
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 937
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submit:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submit:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->isEnabled()Z

    move-result v8

    if-eqz v8, :cond_3

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    const/high16 v8, 0x3f000000    # 0.5f

    :goto_1
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 938
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->progress:Landroid/widget/ProgressBar;

    iget-object v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v8}, Lcom/local/deepseekshell/MarketVerification;->solving()Z

    move-result v8

    if-nez v8, :cond_5

    iget-boolean v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-eqz v8, :cond_4

    goto :goto_2

    :cond_4
    const/16 v8, 0x8

    goto :goto_3

    :cond_5
    :goto_2
    move v8, v7

    :goto_3
    invoke-virtual {v5, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 939
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->row:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v8}, Lcom/local/deepseekshell/MarketVerification;->solving()Z

    move-result v8

    if-nez v8, :cond_6

    iget-boolean v8, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    if-nez v8, :cond_6

    cmp-long v8, v0, v2

    if-nez v8, :cond_6

    goto :goto_4

    :cond_6
    move v6, v7

    :goto_4
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 940
    iget-object v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->label:Landroid/widget/TextView;

    iget-boolean v6, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->submitting:Z

    const-wide/16 v7, 0x3e8

    if-eqz v6, :cond_7

    const-string v6, "\u6b63\u5728\u63d0\u4ea4\u2026"

    goto :goto_5

    :cond_7
    cmp-long v6, v0, v2

    if-lez v6, :cond_8

    .line 941
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8bf7\u6c42\u8fc7\u4e8e\u9891\u7e41\uff0c"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-wide/16 v9, 0x3e7

    add-long/2addr v9, v0

    div-long/2addr v9, v7

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " \u79d2\u540e\u70b9\u6b64\u91cd\u8bd5"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    .line 942
    :cond_8
    iget-object v6, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->proof:Lcom/local/deepseekshell/MarketVerification;

    invoke-virtual {v6}, Lcom/local/deepseekshell/MarketVerification;->solving()Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v6, "\u6b63\u5728\u8fdb\u884c\u5b89\u5168\u9a8c\u8bc1\u2026"

    goto :goto_5

    :cond_9
    if-eqz v4, :cond_a

    const-string v6, "\u5b89\u5168\u9a8c\u8bc1\u5df2\u5c31\u7eea"

    goto :goto_5

    .line 943
    :cond_a
    const-string v6, "\u9a8c\u8bc1\u5f85\u5237\u65b0 \u00b7 \u70b9\u6b64\u91cd\u8bd5"

    .line 940
    :goto_5
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 944
    cmp-long v0, v0, v2

    if-gtz v0, :cond_b

    if-eqz v4, :cond_c

    :cond_b
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 945
    :cond_c
    return-void
.end method
