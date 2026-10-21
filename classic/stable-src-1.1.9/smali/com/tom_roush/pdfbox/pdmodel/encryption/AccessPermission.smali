.class public Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:I

.field public b:Z


# direct methods
.method public constructor <init>([B)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 6
    .line 7
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 8
    .line 9
    aget-byte v0, p1, v0

    .line 10
    .line 11
    and-int/lit16 v0, v0, 0xff

    .line 12
    .line 13
    shl-int/lit8 v0, v0, 0x8

    .line 14
    .line 15
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    aget-byte v1, p1, v1

    .line 19
    .line 20
    and-int/lit16 v1, v1, 0xff

    .line 21
    .line 22
    or-int/2addr v0, v1

    .line 23
    shl-int/lit8 v0, v0, 0x8

    .line 24
    .line 25
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 26
    .line 27
    const/4 v1, 0x2

    .line 28
    aget-byte v1, p1, v1

    .line 29
    .line 30
    and-int/lit16 v1, v1, 0xff

    .line 31
    .line 32
    or-int/2addr v0, v1

    .line 33
    shl-int/lit8 v0, v0, 0x8

    .line 34
    .line 35
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 36
    .line 37
    const/4 v1, 0x3

    .line 38
    aget-byte p1, p1, v1

    .line 39
    .line 40
    and-int/lit16 p1, p1, 0xff

    .line 41
    .line 42
    or-int/2addr p1, v0

    .line 43
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 44
    .line 45
    return-void
.end method

.method public static a()Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 8
    .line 9
    const/4 v1, -0x4

    .line 10
    iput v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 11
    .line 12
    const/16 v1, 0xb

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 15
    .line 16
    .line 17
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 18
    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    const/4 v1, 0x5

    .line 22
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 23
    .line 24
    .line 25
    :cond_0
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 26
    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    const/16 v1, 0xa

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 32
    .line 33
    .line 34
    :cond_1
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 35
    .line 36
    if-nez v1, :cond_2

    .line 37
    .line 38
    const/16 v1, 0x9

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 41
    .line 42
    .line 43
    :cond_2
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 44
    .line 45
    if-nez v1, :cond_3

    .line 46
    .line 47
    const/4 v1, 0x4

    .line 48
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 49
    .line 50
    .line 51
    :cond_3
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 52
    .line 53
    if-nez v1, :cond_4

    .line 54
    .line 55
    const/4 v1, 0x6

    .line 56
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 57
    .line 58
    .line 59
    :cond_4
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 60
    .line 61
    if-nez v1, :cond_5

    .line 62
    .line 63
    const/4 v1, 0x3

    .line 64
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 65
    .line 66
    .line 67
    :cond_5
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 68
    .line 69
    if-nez v1, :cond_6

    .line 70
    .line 71
    const/16 v1, 0xc

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b(I)V

    .line 74
    .line 75
    .line 76
    :cond_6
    return-object v0
.end method


# virtual methods
.method public final b(I)V
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    sub-int/2addr p1, v1

    .line 5
    shl-int p1, v1, p1

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 9
    .line 10
    return-void
.end method
