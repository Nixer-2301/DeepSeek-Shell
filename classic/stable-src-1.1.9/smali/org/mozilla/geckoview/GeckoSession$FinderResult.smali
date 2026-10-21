.class public Lorg/mozilla/geckoview/GeckoSession$FinderResult;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FinderResult"
.end annotation


# instance fields
.field public final clientRect:Landroid/graphics/RectF;

.field public final current:I

.field public final flags:I

.field public final found:Z

.field public final linkUri:Ljava/lang/String;

.field public final searchString:Ljava/lang/String;

.field public final total:I

.field public final wrapped:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->found:Z

    .line 78
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->wrapped:Z

    .line 79
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->current:I

    .line 80
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    .line 81
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->flags:I

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->searchString:Ljava/lang/String;

    .line 83
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->linkUri:Ljava/lang/String;

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->clientRect:Landroid/graphics/RectF;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "found"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->found:Z

    .line 12
    .line 13
    const-string v0, "wrapped"

    .line 14
    .line 15
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->wrapped:Z

    .line 20
    .line 21
    const-string v0, "current"

    .line 22
    .line 23
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->current:I

    .line 28
    .line 29
    const-string v0, "total"

    .line 30
    .line 31
    const/4 v1, -0x1

    .line 32
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    .line 37
    .line 38
    const-string v0, "searchString"

    .line 39
    .line 40
    const/4 v1, 0x0

    .line 41
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->searchString:Ljava/lang/String;

    .line 46
    .line 47
    const-string v0, "flags"

    .line 48
    .line 49
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionFinder;->getFlagsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->flags:I

    .line 58
    .line 59
    const-string v0, "linkURL"

    .line 60
    .line 61
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->linkUri:Ljava/lang/String;

    .line 66
    .line 67
    const-string v0, "clientRect"

    .line 68
    .line 69
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->l(Ljava/lang/String;)Landroid/graphics/RectF;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->clientRect:Landroid/graphics/RectF;

    .line 74
    .line 75
    return-void
.end method
