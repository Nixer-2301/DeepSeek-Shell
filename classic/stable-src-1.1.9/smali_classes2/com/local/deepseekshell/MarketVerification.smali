.class final Lcom/local/deepseekshell/MarketVerification;
.super Ljava/lang/Object;
.source "MarketVerification.java"


# instance fields
.field private expiresAt:J

.field private generation:I

.field private proof:Ljava/lang/String;

.field private solving:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method begin()I
    .locals 2

    .line 10
    iget v0, p0, Lcom/local/deepseekshell/MarketVerification;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/local/deepseekshell/MarketVerification;->generation:I

    iput-boolean v1, p0, Lcom/local/deepseekshell/MarketVerification;->solving:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/local/deepseekshell/MarketVerification;->expiresAt:J

    iget v0, p0, Lcom/local/deepseekshell/MarketVerification;->generation:I

    return v0
.end method

.method complete(ILjava/lang/String;J)Z
    .locals 2

    .line 12
    iget v0, p0, Lcom/local/deepseekshell/MarketVerification;->generation:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    iget-boolean p1, p0, Lcom/local/deepseekshell/MarketVerification;->solving:Z

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 13
    :cond_0
    iput-object p2, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    iput-wide p3, p0, Lcom/local/deepseekshell/MarketVerification;->expiresAt:J

    iput-boolean v1, p0, Lcom/local/deepseekshell/MarketVerification;->solving:Z

    const/4 p1, 0x1

    return p1

    .line 12
    :cond_1
    :goto_0
    return v1
.end method

.method expired(J)Z
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/MarketVerification;->ready(J)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method fail(I)Z
    .locals 2

    .line 16
    iget v0, p0, Lcom/local/deepseekshell/MarketVerification;->generation:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    return v1

    .line 17
    :cond_0
    iput-boolean v1, p0, Lcom/local/deepseekshell/MarketVerification;->solving:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/local/deepseekshell/MarketVerification;->expiresAt:J

    const/4 p1, 0x1

    return p1
.end method

.method ready(J)Z
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x3a98

    add-long/2addr p1, v0

    iget-wide v0, p0, Lcom/local/deepseekshell/MarketVerification;->expiresAt:J

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method solving()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/local/deepseekshell/MarketVerification;->solving:Z

    return v0
.end method

.method take(J)Ljava/lang/String;
    .locals 2

    .line 23
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/MarketVerification;->ready(J)Z

    move-result p1

    const-string p2, ""

    if-nez p1, :cond_0

    return-object p2

    .line 24
    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    iput-object p2, p0, Lcom/local/deepseekshell/MarketVerification;->proof:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/local/deepseekshell/MarketVerification;->expiresAt:J

    return-object p1
.end method
