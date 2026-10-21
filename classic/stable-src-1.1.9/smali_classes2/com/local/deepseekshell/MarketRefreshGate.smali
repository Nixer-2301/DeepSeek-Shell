.class final Lcom/local/deepseekshell/MarketRefreshGate;
.super Ljava/lang/Object;
.source "MarketRefreshGate.java"


# static fields
.field static final COOLDOWN_MS:J = 0x1388L


# instance fields
.field private availableAt:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method begin(JZ)Z
    .locals 4

    .line 8
    if-nez p3, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/MarketRefreshGate;->remaining(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-lez p3, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    const-wide/16 v0, 0x1388

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/local/deepseekshell/MarketRefreshGate;->availableAt:J

    .line 10
    const/4 p1, 0x1

    return p1

    .line 8
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method rateLimited(JI)V
    .locals 6

    .line 14
    iget-wide v0, p0, Lcom/local/deepseekshell/MarketRefreshGate;->availableAt:J

    const v2, 0x15180

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v2, 0x1

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-long v2, p3

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr p1, v2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/local/deepseekshell/MarketRefreshGate;->availableAt:J

    .line 15
    return-void
.end method

.method remaining(J)J
    .locals 2

    .line 12
    iget-wide v0, p0, Lcom/local/deepseekshell/MarketRefreshGate;->availableAt:J

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method
