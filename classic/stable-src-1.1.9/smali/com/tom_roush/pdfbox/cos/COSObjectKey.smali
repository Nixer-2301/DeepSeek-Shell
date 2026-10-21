.class public Lcom/tom_roush/pdfbox/cos/COSObjectKey;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/tom_roush/pdfbox/cos/COSObjectKey;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:J

.field public final j:I


# direct methods
.method public constructor <init>(JI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 5
    .line 6
    iput p3, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 4

    .line 1
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 2
    .line 3
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 4
    .line 5
    iget-wide v2, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 6
    .line 7
    cmp-long v0, v0, v2

    .line 8
    .line 9
    if-gez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    if-lez v0, :cond_1

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_1
    iget p1, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 16
    .line 17
    iget p0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 18
    .line 19
    if-ge p0, p1, :cond_2

    .line 20
    .line 21
    :goto_0
    const/4 p0, -0x1

    .line 22
    return p0

    .line 23
    :cond_2
    if-le p0, p1, :cond_3

    .line 24
    .line 25
    :goto_1
    const/4 p0, 0x1

    .line 26
    return p0

    .line 27
    :cond_3
    const/4 p0, 0x0

    .line 28
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    :goto_0
    if-eqz p1, :cond_1

    .line 10
    .line 11
    iget-wide v0, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 12
    .line 13
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 14
    .line 15
    cmp-long v0, v0, v2

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    iget p1, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 20
    .line 21
    iget p0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 22
    .line 23
    if-ne p1, p0, :cond_1

    .line 24
    .line 25
    const/4 p0, 0x1

    .line 26
    return p0

    .line 27
    :cond_1
    const/4 p0, 0x0

    .line 28
    return p0
.end method

.method public final hashCode()I
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 2
    .line 3
    const/4 v2, 0x4

    .line 4
    shl-long/2addr v0, v2

    .line 5
    iget p0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 6
    .line 7
    int-to-long v2, p0

    .line 8
    add-long/2addr v0, v2

    .line 9
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Ljava/lang/Long;->hashCode()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 7
    .line 8
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, " "

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    iget p0, p0, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 17
    .line 18
    const-string v1, " R"

    .line 19
    .line 20
    invoke-static {v0, p0, v1}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method
