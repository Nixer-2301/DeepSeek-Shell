.class public Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlockEvent"
.end annotation


# instance fields
.field private final mAntiTrackingCat:I

.field private final mCookieBehaviorCat:I

.field private final mIsBlocking:Z

.field private final mSafeBrowsingCat:I

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->uri:Ljava/lang/String;

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mAntiTrackingCat:I

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mSafeBrowsingCat:I

    .line 9
    .line 10
    iput p4, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mCookieBehaviorCat:I

    .line 11
    .line 12
    iput-boolean p5, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mIsBlocking:Z

    .line 13
    .line 14
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;
    .locals 10

    .line 1
    const-string v0, "uri"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v3

    .line 8
    const-string v0, "blockedList"

    .line 9
    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "loadedLists"

    .line 15
    .line 16
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->n(Ljava/lang/String;)[Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, ","

    .line 21
    .line 22
    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    const-wide/16 v4, 0x0

    .line 27
    .line 28
    const-string v2, "error"

    .line 29
    .line 30
    invoke-virtual {p0, v4, v5, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 31
    .line 32
    .line 33
    move-result-wide v6

    .line 34
    const-string v2, "category"

    .line 35
    .line 36
    invoke-virtual {p0, v4, v5, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 37
    .line 38
    .line 39
    move-result-wide v8

    .line 40
    if-eqz v0, :cond_0

    .line 41
    .line 42
    move-object v1, v0

    .line 43
    :cond_0
    if-nez v0, :cond_2

    .line 44
    .line 45
    cmp-long p0, v6, v4

    .line 46
    .line 47
    if-nez p0, :cond_2

    .line 48
    .line 49
    invoke-static {v8, v9}, Lorg/mozilla/geckoview/ContentBlocking;->isBlockingGeckoCbCat(J)Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-eqz p0, :cond_1

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_1
    const/4 p0, 0x0

    .line 57
    goto :goto_1

    .line 58
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 59
    :goto_1
    new-instance v2, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;

    .line 60
    .line 61
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    or-int/2addr v0, v4

    .line 70
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    or-int/2addr v0, v4

    .line 75
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    or-int/2addr v0, v4

    .line 80
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    or-int v4, v0, v1

    .line 85
    .line 86
    invoke-static {v6, v7}, Lorg/mozilla/geckoview/ContentBlocking;->errorToSbCat(J)I

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    invoke-static {v8, v9}, Lorg/mozilla/geckoview/ContentBlocking;->geckoCatToCbCat(J)I

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    move v7, p0

    .line 95
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;-><init>(Ljava/lang/String;IIIZ)V

    .line 96
    .line 97
    .line 98
    return-object v2
.end method


# virtual methods
.method public getAntiTrackingCategory()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mAntiTrackingCat:I

    .line 2
    .line 3
    return p0
.end method

.method public getCookieBehaviorCategory()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mCookieBehaviorCat:I

    .line 2
    .line 3
    return p0
.end method

.method public getSafeBrowsingCategory()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mSafeBrowsingCat:I

    .line 2
    .line 3
    return p0
.end method

.method public isBlocking()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mIsBlocking:Z

    .line 2
    .line 3
    return p0
.end method
