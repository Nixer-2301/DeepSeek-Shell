.class public final Lcom/tom_roush/pdfbox/cos/COSBoolean;
.super Lcom/tom_roush/pdfbox/cos/COSBase;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final j:[B

.field public static final k:[B

.field public static final l:Lcom/tom_roush/pdfbox/cos/COSBoolean;

.field public static final m:Lcom/tom_roush/pdfbox/cos/COSBoolean;


# instance fields
.field public final c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v0, v0, [B

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->j:[B

    .line 8
    .line 9
    const/4 v0, 0x5

    .line 10
    new-array v0, v0, [B

    .line 11
    .line 12
    fill-array-data v0, :array_1

    .line 13
    .line 14
    .line 15
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->k:[B

    .line 16
    .line 17
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 18
    .line 19
    const/4 v1, 0x1

    .line 20
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSBoolean;-><init>(Z)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->l:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 24
    .line 25
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSBoolean;-><init>(Z)V

    .line 29
    .line 30
    .line 31
    sput-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->m:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 32
    .line 33
    return-void

    .line 34
    nop

    .line 35
    :array_0
    .array-data 1
        0x74t
        0x72t
        0x75t
        0x65t
    .end array-data

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    :array_1
    .array-data 1
        0x66t
        0x61t
        0x6ct
        0x73t
        0x65t
    .end array-data
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->c:Z

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->c:Z

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
