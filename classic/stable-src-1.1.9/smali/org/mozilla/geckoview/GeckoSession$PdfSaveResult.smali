.class public Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PdfSaveResult"
.end annotation


# instance fields
.field public final bytes:[B

.field public final filename:Ljava/lang/String;

.field public final isPrivate:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->filename:Ljava/lang/String;

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->isPrivate:Z

    .line 51
    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->bytes:[B

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "filename"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->filename:Ljava/lang/String;

    .line 12
    .line 13
    const-string v0, "isPrivate"

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-virtual {p1, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->isPrivate:Z

    .line 21
    .line 22
    const-string v0, "bytes"

    .line 23
    .line 24
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 25
    .line 26
    invoke-virtual {p1, v0}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    if-nez p1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_1

    .line 38
    .line 39
    sget-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->j:[B

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    move-object v1, p1

    .line 43
    check-cast v1, [B

    .line 44
    .line 45
    :goto_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->bytes:[B

    .line 46
    .line 47
    return-void
.end method
