.class final Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "PageIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/tom_roush/pdfbox/pdmodel/PDPage;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Ljava/util/ArrayDeque;

.field public final j:Ljava/util/HashSet;

.field public final synthetic k:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->k:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 5
    .line 6
    new-instance p1, Ljava/util/ArrayDeque;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->c:Ljava/util/ArrayDeque;

    .line 12
    .line 13
    new-instance p1, Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->j:Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 21
    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->j:Ljava/util/HashSet;

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 7

    .line 1
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->f(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-string v1, "PdfBox-Android"

    .line 6
    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->e(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Ljava/util/ArrayList;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_0
    if-ge v2, v0, :cond_2

    .line 19
    .line 20
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    add-int/lit8 v2, v2, 0x1

    .line 25
    .line 26
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 27
    .line 28
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->j:Ljava/util/HashSet;

    .line 29
    .line 30
    invoke-virtual {v4, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-eqz v5, :cond_0

    .line 35
    .line 36
    const-string v3, "This page tree node has already been visited"

    .line 37
    .line 38
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->D2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 43
    .line 44
    iget-object v6, v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 45
    .line 46
    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    if-eqz v5, :cond_1

    .line 51
    .line 52
    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    :cond_1
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    return-void

    .line 60
    :cond_3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->J3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 61
    .line 62
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 63
    .line 64
    invoke-virtual {p1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-eqz v0, :cond_4

    .line 73
    .line 74
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->c:Ljava/util/ArrayDeque;

    .line 75
    .line 76
    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    .line 81
    .line 82
    const-string v0, "Page skipped due to an invalid or missing type "

    .line 83
    .line 84
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    .line 100
    .line 101
    return-void
.end method

.method public final hasNext()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->c:Ljava/util/ArrayDeque;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    xor-int/lit8 p0, p0, 0x1

    .line 8
    .line 9
    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->hasNext()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->c:Ljava/util/ArrayDeque;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 15
    .line 16
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->h(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 17
    .line 18
    .line 19
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->k:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 22
    .line 23
    if-eqz p0, :cond_0

    .line 24
    .line 25
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->o:Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 26
    .line 27
    :cond_0
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 28
    .line 29
    invoke-direct {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;)V

    .line 30
    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_1
    invoke-static {}, Loy;->d()V

    .line 34
    .line 35
    .line 36
    return-object v1
.end method

.method public final remove()V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method
