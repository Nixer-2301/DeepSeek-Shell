.class final Lcom/local/deepseekshell/ChooserFallback;
.super Ljava/lang/Object;
.source "ChooserFallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/ChooserFallback$Starter;
    }
.end annotation


# static fields
.field static final GET_CONTENT:Ljava/lang/String; = "android.intent.action.GET_CONTENT"

.field static final OPEN_DOCUMENT:Ljava/lang/String; = "android.intent.action.OPEN_DOCUMENT"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static launch(Lcom/local/deepseekshell/ChooserFallback$Starter;)V
    .locals 1

    .line 12
    :try_start_0
    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-interface {p0, v0}, Lcom/local/deepseekshell/ChooserFallback$Starter;->start(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-interface {p0, v0}, Lcom/local/deepseekshell/ChooserFallback$Starter;->start(Ljava/lang/String;)V

    .line 14
    :goto_0
    return-void
.end method
