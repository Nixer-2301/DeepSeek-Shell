.class final Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Tree;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tree"
.end annotation


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 5
    .line 6
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Tree;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a(III)V
    .locals 6

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Tree;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    move v1, v0

    .line 5
    :goto_0
    if-ge v1, p1, :cond_7

    .line 6
    .line 7
    add-int/lit8 v2, p1, -0x1

    .line 8
    .line 9
    sub-int v3, v2, v1

    .line 10
    .line 11
    shr-int v3, p2, v3

    .line 12
    .line 13
    const/4 v4, 0x1

    .line 14
    and-int/2addr v3, v4

    .line 15
    if-ne v3, v4, :cond_0

    .line 16
    .line 17
    move v3, v4

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    move v3, v0

    .line 20
    :goto_1
    if-eqz v3, :cond_1

    .line 21
    .line 22
    iget-object v5, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->b:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 23
    .line 24
    goto :goto_2

    .line 25
    :cond_1
    iget-object v5, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 26
    .line 27
    :goto_2
    if-nez v5, :cond_5

    .line 28
    .line 29
    new-instance v5, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 30
    .line 31
    invoke-direct {v5}, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;-><init>()V

    .line 32
    .line 33
    .line 34
    if-ne v1, v2, :cond_2

    .line 35
    .line 36
    iput p3, v5, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->c:I

    .line 37
    .line 38
    iput-boolean v4, v5, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->e:Z

    .line 39
    .line 40
    :cond_2
    if-nez p2, :cond_3

    .line 41
    .line 42
    iput-boolean v4, v5, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->d:Z

    .line 43
    .line 44
    :cond_3
    if-nez v3, :cond_4

    .line 45
    .line 46
    iput-object v5, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 47
    .line 48
    goto :goto_3

    .line 49
    :cond_4
    iput-object v5, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->b:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 50
    .line 51
    :goto_3
    move-object p0, v5

    .line 52
    goto :goto_4

    .line 53
    :cond_5
    iget-boolean p0, v5, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->e:Z

    .line 54
    .line 55
    if-nez p0, :cond_6

    .line 56
    .line 57
    goto :goto_3

    .line 58
    :goto_4
    add-int/lit8 v1, v1, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_6
    const-string p0, "node is leaf, no other following"

    .line 62
    .line 63
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    :cond_7
    return-void
.end method

.method public final b(ILcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;)V
    .locals 5

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Tree;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    move v1, v0

    .line 5
    :goto_0
    const/16 v2, 0xc

    .line 6
    .line 7
    if-ge v1, v2, :cond_7

    .line 8
    .line 9
    rsub-int/lit8 v2, v1, 0xb

    .line 10
    .line 11
    shr-int v2, p1, v2

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    and-int/2addr v2, v3

    .line 15
    if-ne v2, v3, :cond_0

    .line 16
    .line 17
    move v2, v3

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    move v2, v0

    .line 20
    :goto_1
    if-eqz v2, :cond_1

    .line 21
    .line 22
    iget-object v4, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->b:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 23
    .line 24
    goto :goto_2

    .line 25
    :cond_1
    iget-object v4, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 26
    .line 27
    :goto_2
    if-nez v4, :cond_5

    .line 28
    .line 29
    const/16 v4, 0xb

    .line 30
    .line 31
    if-ne v1, v4, :cond_2

    .line 32
    .line 33
    move-object v4, p2

    .line 34
    goto :goto_3

    .line 35
    :cond_2
    new-instance v4, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 36
    .line 37
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;-><init>()V

    .line 38
    .line 39
    .line 40
    :goto_3
    if-nez p1, :cond_3

    .line 41
    .line 42
    iput-boolean v3, v4, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->d:Z

    .line 43
    .line 44
    :cond_3
    if-nez v2, :cond_4

    .line 45
    .line 46
    iput-object v4, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->a:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 47
    .line 48
    goto :goto_4

    .line 49
    :cond_4
    iput-object v4, p0, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->b:Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;

    .line 50
    .line 51
    :goto_4
    move-object p0, v4

    .line 52
    goto :goto_5

    .line 53
    :cond_5
    iget-boolean p0, v4, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream$Node;->e:Z

    .line 54
    .line 55
    if-nez p0, :cond_6

    .line 56
    .line 57
    goto :goto_4

    .line 58
    :goto_5
    add-int/lit8 v1, v1, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_6
    const-string p0, "node is leaf, no other following"

    .line 62
    .line 63
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    :cond_7
    return-void
.end method
