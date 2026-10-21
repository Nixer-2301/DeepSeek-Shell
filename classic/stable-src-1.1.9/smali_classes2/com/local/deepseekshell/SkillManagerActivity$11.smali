.class Lcom/local/deepseekshell/SkillManagerActivity$11;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->fetchGithub(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$rawUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 366
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->val$rawUrl:Ljava/lang/String;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 368
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->val$rawUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$900(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    .line 369
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->access$1000(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/net/URL;I)Ljava/net/HttpURLConnection;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 371
    :try_start_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_3

    .line 372
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    const-wide/32 v3, 0x40000

    cmp-long v1, v1, v3

    if-gtz v1, :cond_2

    .line 374
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v2, 0x40000

    :try_start_2
    invoke-static {v1, v2}, Lcom/local/deepseekshell/SkillStore;->readUtf8(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 375
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 376
    const/16 v3, 0x2f

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "(?i)\\.md$"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 377
    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    const-string v4, "github"

    const/4 v5, 0x0

    invoke-static {v3, v5, v1, v2, v4}, Lcom/local/deepseekshell/SkillStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "name"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 378
    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    new-instance v3, Lcom/local/deepseekshell/SkillManagerActivity$11$1;

    invoke-direct {v3, p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity$11$1;-><init>(Lcom/local/deepseekshell/SkillManagerActivity$11;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 379
    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 380
    goto :goto_1

    .line 374
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2

    .line 372
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "SKILL.md \u4e0d\u80fd\u8d85\u8fc7 256 KB"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 371
    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GitHub \u8fd4\u56de HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 379
    :catchall_2
    move-exception v1

    :try_start_7
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 380
    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    new-instance v2, Lcom/local/deepseekshell/SkillManagerActivity$11$2;

    invoke-direct {v2, p0, v0}, Lcom/local/deepseekshell/SkillManagerActivity$11$2;-><init>(Lcom/local/deepseekshell/SkillManagerActivity$11;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 381
    :goto_1
    return-void
.end method
