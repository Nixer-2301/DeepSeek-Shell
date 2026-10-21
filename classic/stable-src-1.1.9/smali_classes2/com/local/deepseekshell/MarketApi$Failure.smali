.class public final Lcom/local/deepseekshell/MarketApi$Failure;
.super Ljava/lang/Exception;
.source "MarketApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MarketApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Failure"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final retryAfter:I

.field public final status:I


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 36
    iput p1, p0, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    .line 37
    iput-object p2, p0, Lcom/local/deepseekshell/MarketApi$Failure;->code:Ljava/lang/String;

    .line 38
    iput p4, p0, Lcom/local/deepseekshell/MarketApi$Failure;->retryAfter:I

    .line 39
    return-void
.end method
