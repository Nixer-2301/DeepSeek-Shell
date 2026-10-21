.class public final Lcom/tom_roush/pdfbox/cos/COSInteger;
.super Lcom/tom_roush/pdfbox/cos/COSNumber;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final k:[Lcom/tom_roush/pdfbox/cos/COSInteger;

.field public static final l:Lcom/tom_roush/pdfbox/cos/COSInteger;

.field public static final m:Lcom/tom_roush/pdfbox/cos/COSInteger;

.field public static final n:Lcom/tom_roush/pdfbox/cos/COSInteger;

.field public static final o:Lcom/tom_roush/pdfbox/cos/COSInteger;

.field public static final p:Lcom/tom_roush/pdfbox/cos/COSInteger;


# instance fields
.field public final c:J

.field public final j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const/16 v0, 0x165

    .line 2
    .line 3
    new-array v0, v0, [Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 4
    .line 5
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->k:[Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 6
    .line 7
    const-wide/16 v0, 0x0

    .line 8
    .line 9
    invoke-static {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->l:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 14
    .line 15
    const-wide/16 v0, 0x1

    .line 16
    .line 17
    invoke-static {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->m:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 22
    .line 23
    const-wide/16 v0, 0x2

    .line 24
    .line 25
    invoke-static {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 26
    .line 27
    .line 28
    const-wide/16 v0, 0x3

    .line 29
    .line 30
    invoke-static {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->n:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 35
    .line 36
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 37
    .line 38
    const-wide v1, 0x7fffffffffffffffL

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    const/4 v3, 0x0

    .line 44
    invoke-direct {v0, v1, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSInteger;-><init>(JZ)V

    .line 45
    .line 46
    .line 47
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->o:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 48
    .line 49
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 50
    .line 51
    const-wide/high16 v1, -0x8000000000000000L

    .line 52
    .line 53
    invoke-direct {v0, v1, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSInteger;-><init>(JZ)V

    .line 54
    .line 55
    .line 56
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSInteger;->p:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 57
    .line 58
    return-void
.end method

.method public constructor <init>(JZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 5
    .line 6
    iput-boolean p3, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->j:Z

    .line 7
    .line 8
    return-void
.end method

.method public static C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;
    .locals 4

    .line 1
    const-wide/16 v0, -0x64

    .line 2
    .line 3
    cmp-long v0, v0, p0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-gtz v0, :cond_1

    .line 7
    .line 8
    const-wide/16 v2, 0x100

    .line 9
    .line 10
    cmp-long v0, p0, v2

    .line 11
    .line 12
    if-gtz v0, :cond_1

    .line 13
    .line 14
    long-to-int v0, p0

    .line 15
    add-int/lit8 v0, v0, 0x64

    .line 16
    .line 17
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSInteger;->k:[Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 18
    .line 19
    aget-object v3, v2, v0

    .line 20
    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    new-instance v3, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 24
    .line 25
    invoke-direct {v3, p0, p1, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;-><init>(JZ)V

    .line 26
    .line 27
    .line 28
    aput-object v3, v2, v0

    .line 29
    .line 30
    :cond_0
    aget-object p0, v2, v0

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_1
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 34
    .line 35
    invoke-direct {v0, p0, p1, v1}, Lcom/tom_roush/pdfbox/cos/COSInteger;-><init>(JZ)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method


# virtual methods
.method public final A()I
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 2
    .line 3
    long-to-int p0, v0

    .line 4
    return p0
.end method

.method public final B()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final c()F
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 2
    .line 3
    long-to-float p0, v0

    .line 4
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 6
    .line 7
    iget-wide v0, p1, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 8
    .line 9
    long-to-int p1, v0

    .line 10
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 11
    .line 12
    long-to-int p0, v0

    .line 13
    if-ne p1, p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public final hashCode()I
    .locals 5

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 4
    .line 5
    shr-long v3, v1, v0

    .line 6
    .line 7
    xor-long v0, v1, v3

    .line 8
    .line 9
    long-to-int p0, v0

    .line 10
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "COSInt{"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/cos/COSInteger;->c:J

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, "}"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
