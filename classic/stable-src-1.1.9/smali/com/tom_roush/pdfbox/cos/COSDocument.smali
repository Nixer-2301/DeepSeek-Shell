.class public Lcom/tom_roush/pdfbox/cos/COSDocument;
.super Lcom/tom_roush/pdfbox/cos/COSBase;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public c:F

.field public final j:Ljava/util/HashMap;

.field public final k:Ljava/util/HashMap;

.field public final l:Ljava/util/ArrayList;

.field public m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public final n:Z

.field public o:Z

.field public final p:Lcom/tom_roush/pdfbox/io/ScratchFile;

.field public q:J


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const v0, 0x3fb33333    # 1.4f

    .line 5
    .line 6
    .line 7
    iput v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->c:F

    .line 8
    .line 9
    new-instance v0, Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->j:Ljava/util/HashMap;

    .line 15
    .line 16
    new-instance v0, Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->k:Ljava/util/HashMap;

    .line 22
    .line 23
    new-instance v0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->l:Ljava/util/ArrayList;

    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->n:Z

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->o:Z

    .line 35
    .line 36
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->p:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 37
    .line 38
    return-void
.end method


# virtual methods
.method public final c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;)Lcom/tom_roush/pdfbox/cos/COSObject;
    .locals 4

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->j:Ljava/util/HashMap;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    move-object v1, v0

    .line 14
    :goto_0
    if-nez v1, :cond_1

    .line 15
    .line 16
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 17
    .line 18
    invoke-direct {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 19
    .line 20
    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-wide v2, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 24
    .line 25
    iput-wide v2, v1, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 26
    .line 27
    iget v0, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->j:I

    .line 28
    .line 29
    iput v0, v1, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 30
    .line 31
    invoke-virtual {p0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    :cond_1
    return-object v1
.end method

.method public final close()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->o:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_2

    .line 6
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->j:Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const/4 v2, 0x0

    .line 22
    const/4 v3, 0x0

    .line 23
    move v4, v2

    .line 24
    :cond_1
    :goto_0
    const-string v5, "COSStream"

    .line 25
    .line 26
    if-ge v4, v1, :cond_2

    .line 27
    .line 28
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 35
    .line 36
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 37
    .line 38
    instance-of v7, v6, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 39
    .line 40
    if-eqz v7, :cond_1

    .line 41
    .line 42
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 43
    .line 44
    invoke-static {v6, v5, v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    goto :goto_0

    .line 49
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->l:Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    :goto_1
    if-ge v2, v1, :cond_3

    .line 56
    .line 57
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 64
    .line 65
    invoke-static {v4, v5, v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    goto :goto_1

    .line 70
    :cond_3
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->p:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 71
    .line 72
    if-eqz v0, :cond_4

    .line 73
    .line 74
    const-string v1, "ScratchFile"

    .line 75
    .line 76
    invoke-static {v0, v1, v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    :cond_4
    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->o:Z

    .line 82
    .line 83
    if-nez v3, :cond_5

    .line 84
    .line 85
    :goto_2
    return-void

    .line 86
    :cond_5
    throw v3
.end method

.method public final finalize()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->o:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->n:Z

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-string v0, "PdfBox-Android"

    .line 10
    .line 11
    const-string v1, "Warning: You did not close a PDF Document"

    .line 12
    .line 13
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSDocument;->close()V

    .line 17
    .line 18
    .line 19
    :cond_1
    return-void
.end method
