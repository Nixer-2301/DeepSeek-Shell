.class final Lcom/local/deepseekshell/LocalToolData$Arithmetic;
.super Ljava/lang/Object;
.source "LocalToolData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Arithmetic"
.end annotation


# instance fields
.field at:I

.field depth:I

.field final s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-gt v0, v1, :cond_0

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "\u8868\u8fbe\u5f0f\u8fc7\u957f"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method atom()D
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->sum()D

    move-result-wide v0

    const/16 v2, 0x29

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_0

    return-wide v0

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u7f3a\u5c11\u53f3\u62ec\u53f7"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->space()V

    iget v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    :goto_0
    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    iget v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    iget v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_3

    :cond_2
    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    if-eq v0, v1, :cond_4

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    iget v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    :cond_4
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u9700\u8981\u6570\u5b57"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method product()D
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v0

    :goto_0
    const/16 v2, 0x2a

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v2

    mul-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_1
    const/16 v2, 0x25

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v2

    rem-double/2addr v0, v2

    goto :goto_0

    :cond_2
    return-wide v0
.end method

.method result()D
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->sum()D

    move-result-wide v0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->space()V

    iget v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    iget-object v3, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_0

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_0

    return-wide v0

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u7b97\u5f0f\u65e0\u6548\u6216\u7ed3\u679c\u975e\u6709\u9650\u6570"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method space()V
    .locals 2

    .line 85
    nop

    :goto_0
    iget v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method sum()D
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->product()D

    move-result-wide v0

    :goto_0
    const/16 v2, 0x2b

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->product()D

    move-result-wide v2

    add-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const/16 v2, 0x2d

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->product()D

    move-result-wide v2

    sub-double/2addr v0, v2

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method take(C)Z
    .locals 2

    .line 85
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->space()V

    iget v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->s:Ljava/lang/String;

    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->at:I

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method unary()D
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    iget v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    const/16 v1, 0x40

    if-gt v0, v1, :cond_3

    const/16 v0, 0x2b

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :goto_0
    iget v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    return-wide v0

    :cond_1
    const/16 v0, 0x2d

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v0

    neg-double v0, v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->atom()D

    move-result-wide v0

    const/16 v2, 0x5e

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->take(C)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->unary()D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/local/deepseekshell/LocalToolData$Arithmetic;->depth:I

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u8868\u8fbe\u5f0f\u5d4c\u5957\u8fc7\u6df1"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
