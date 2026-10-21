.class public Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;
.super Ljava/io/InputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

.field public j:J


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 5
    .line 6
    const-wide/16 v0, 0x0

    .line 7
    .line 8
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final available()I
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 4
    .line 5
    invoke-interface {p0, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->seek(J)V

    .line 6
    .line 7
    .line 8
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->length()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->getPosition()J

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    sub-long/2addr v0, v2

    .line 17
    const-wide/32 v2, 0x7fffffff

    .line 18
    .line 19
    .line 20
    cmp-long p0, v0, v2

    .line 21
    .line 22
    if-lez p0, :cond_0

    .line 23
    .line 24
    const p0, 0x7fffffff

    .line 25
    .line 26
    .line 27
    return p0

    .line 28
    :cond_0
    long-to-int p0, v0

    .line 29
    return p0
.end method

.method public final read()I
    .locals 5

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 4
    .line 5
    invoke-interface {v2, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->seek(J)V

    .line 6
    .line 7
    .line 8
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->a()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, -0x1

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    return v1

    .line 16
    :cond_0
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->read()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iget-wide v3, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 21
    .line 22
    if-eq v0, v1, :cond_1

    .line 23
    .line 24
    const-wide/16 v1, 0x1

    .line 25
    .line 26
    add-long/2addr v3, v1

    .line 27
    iput-wide v3, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 28
    .line 29
    return v0

    .line 30
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string v1, "read() returns -1, assumed position: "

    .line 33
    .line 34
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string v1, ", actual position: "

    .line 41
    .line 42
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->getPosition()J

    .line 46
    .line 47
    .line 48
    move-result-wide v1

    .line 49
    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    const-string v1, "PdfBox-Android"

    .line 57
    .line 58
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    return v0
.end method

.method public final read([BII)I
    .locals 3

    .line 62
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    invoke-interface {v2, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->seek(J)V

    .line 63
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->a()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 64
    :cond_0
    invoke-interface {v2, p1, p2, p3}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->read([BII)I

    move-result p1

    .line 65
    iget-wide p2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    if-eq p1, v1, :cond_1

    int-to-long v0, p1

    add-long/2addr p2, v0

    .line 66
    iput-wide p2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    return p1

    .line 67
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "read() returns -1, assumed position: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", actual position: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->getPosition()J

    move-result-wide p2

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 69
    const-string p2, "PdfBox-Android"

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method public final skip(J)J
    .locals 3

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 4
    .line 5
    invoke-interface {v2, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->seek(J)V

    .line 6
    .line 7
    .line 8
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 9
    .line 10
    add-long/2addr v0, p1

    .line 11
    invoke-interface {v2, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->seek(J)V

    .line 12
    .line 13
    .line 14
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 15
    .line 16
    add-long/2addr v0, p1

    .line 17
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->j:J

    .line 18
    .line 19
    return-wide p1
.end method
