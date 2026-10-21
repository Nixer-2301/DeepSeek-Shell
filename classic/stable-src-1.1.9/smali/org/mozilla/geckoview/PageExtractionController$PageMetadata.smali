.class public Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PageMetadata"
.end annotation


# instance fields
.field public final isReaderable:Z

.field public final language:Ljava/lang/String;

.field public final structuredDataTypes:[Ljava/lang/String;

.field public final wordCount:I


# direct methods
.method public constructor <init>([Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->structuredDataTypes:[Ljava/lang/String;

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->wordCount:I

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->language:Ljava/lang/String;

    .line 9
    .line 10
    iput-boolean p4, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->isReaderable:Z

    .line 11
    .line 12
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
    .locals 5

    .line 1
    const-string v0, "structuredDataTypes"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "wordCount"

    .line 8
    .line 9
    const/4 v2, -0x1

    .line 10
    invoke-virtual {p0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const-string v2, "language"

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    const-string v3, "isReaderable"

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    invoke-virtual {p0, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    new-instance v3, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;

    .line 29
    .line 30
    invoke-direct {v3, v0, v1, v2, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;-><init>([Ljava/lang/String;ILjava/lang/String;Z)V

    .line 31
    .line 32
    .line 33
    return-object v3
.end method
