.class public final Lorg/mozilla/geckoview/SessionFinder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSessionFinder"

.field private static final sFlagNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private mDisplayFlags:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "forward"

    .line 9
    .line 10
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    new-instance v1, Landroid/util/Pair;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const-string v3, "backwards"

    .line 21
    .line 22
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    new-instance v2, Landroid/util/Pair;

    .line 26
    .line 27
    const/16 v3, 0x8

    .line 28
    .line 29
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    const-string v4, "linksOnly"

    .line 34
    .line 35
    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    new-instance v3, Landroid/util/Pair;

    .line 39
    .line 40
    const/4 v4, 0x2

    .line 41
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    const-string v5, "matchCase"

    .line 46
    .line 47
    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    new-instance v4, Landroid/util/Pair;

    .line 51
    .line 52
    const/4 v5, 0x4

    .line 53
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    const-string v6, "wholeWord"

    .line 58
    .line 59
    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    filled-new-array {v0, v1, v2, v3, v4}, [Landroid/util/Pair;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    sput-object v0, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    .line 71
    .line 72
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionFinder;->setDisplayFlags(I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$FinderResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/SessionFinder;->lambda$find$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static addFlagsToBundle(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Landroid/util/Pair;

    .line 18
    .line 19
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v2, Ljava/lang/Integer;

    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    and-int/2addr v2, p0

    .line 28
    if-eqz v2, :cond_0

    .line 29
    .line 30
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Ljava/lang/String;

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    return-void
.end method

.method public static getFlagsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)I
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    sget-object v1, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    move v2, v0

    .line 12
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-eqz v3, :cond_2

    .line 17
    .line 18
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    check-cast v3, Landroid/util/Pair;

    .line 23
    .line 24
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v4, Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p0, v4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-eqz v4, :cond_1

    .line 33
    .line 34
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v3, Ljava/lang/Integer;

    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    or-int/2addr v2, v3

    .line 43
    goto :goto_0

    .line 44
    :cond_2
    return v2
.end method

.method private static synthetic lambda$find$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$FinderResult;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$FinderResult;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:ClearMatches"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public find(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$FinderResult;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    .line 4
    .line 5
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    add-int/lit8 v1, v1, 0x1

    .line 10
    .line 11
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 12
    .line 13
    .line 14
    const-string v1, "searchString"

    .line 15
    .line 16
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p2, v0}, Lorg/mozilla/geckoview/SessionFinder;->addFlagsToBundle(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    const-string p1, "GeckoView:FindInPage"

    .line 25
    .line 26
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    new-instance p1, Lyf0;

    .line 31
    .line 32
    const/16 p2, 0x14

    .line 33
    .line 34
    invoke-direct {p1, p2}, Lyf0;-><init>(I)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method public getDisplayFlags()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDisplayFlags:I

    .line 2
    .line 3
    return p0
.end method

.method public setDisplayFlags(I)V
    .locals 5

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDisplayFlags:I

    .line 2
    .line 3
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    const/4 v1, 0x3

    .line 6
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 7
    .line 8
    .line 9
    and-int/lit8 v1, p1, 0x1

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    move v1, v3

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move v1, v2

    .line 18
    :goto_0
    const-string v4, "highlightAll"

    .line 19
    .line 20
    invoke-virtual {v0, v4, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 21
    .line 22
    .line 23
    and-int/lit8 v1, p1, 0x2

    .line 24
    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    move v1, v3

    .line 28
    goto :goto_1

    .line 29
    :cond_1
    move v1, v2

    .line 30
    :goto_1
    const-string v4, "dimPage"

    .line 31
    .line 32
    invoke-virtual {v0, v4, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 33
    .line 34
    .line 35
    and-int/lit8 p1, p1, 0x4

    .line 36
    .line 37
    if-eqz p1, :cond_2

    .line 38
    .line 39
    move v2, v3

    .line 40
    :cond_2
    const-string p1, "drawOutline"

    .line 41
    .line 42
    invoke-virtual {v0, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 46
    .line 47
    const-string p1, "GeckoView:DisplayMatches"

    .line 48
    .line 49
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 50
    .line 51
    .line 52
    return-void
.end method
