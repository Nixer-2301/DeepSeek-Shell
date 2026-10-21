.class public Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation


# instance fields
.field public final selectedTypes:J

.field public final sinceUnixTimestamp:I

.field public final toggleableTypes:J


# direct methods
.method public constructor <init>(IJJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toggleableTypes:J

    .line 5
    .line 6
    iput-wide p4, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->selectedTypes:J

    .line 7
    .line 8
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->sinceUnixTimestamp:I

    .line 9
    .line 10
    return-void
.end method

.method private fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 7

    .line 1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v0, 0x7

    .line 4
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-wide/16 v0, 0x1

    .line 8
    .line 9
    and-long/2addr v0, p1

    .line 10
    const-wide/16 v2, 0x0

    .line 11
    .line 12
    cmp-long v0, v0, v2

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v4, 0x1

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    move v0, v4

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move v0, v1

    .line 21
    :goto_0
    const-string v5, "cache"

    .line 22
    .line 23
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 24
    .line 25
    .line 26
    const-wide/16 v5, 0x2

    .line 27
    .line 28
    and-long/2addr v5, p1

    .line 29
    cmp-long v0, v5, v2

    .line 30
    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    move v0, v4

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    move v0, v1

    .line 36
    :goto_1
    const-string v5, "cookies"

    .line 37
    .line 38
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 39
    .line 40
    .line 41
    const-wide/16 v5, 0x4

    .line 42
    .line 43
    and-long/2addr v5, p1

    .line 44
    cmp-long v0, v5, v2

    .line 45
    .line 46
    if-eqz v0, :cond_2

    .line 47
    .line 48
    move v0, v4

    .line 49
    goto :goto_2

    .line 50
    :cond_2
    move v0, v1

    .line 51
    :goto_2
    const-string v5, "downloads"

    .line 52
    .line 53
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 54
    .line 55
    .line 56
    const-wide/16 v5, 0x8

    .line 57
    .line 58
    and-long/2addr v5, p1

    .line 59
    cmp-long v0, v5, v2

    .line 60
    .line 61
    if-eqz v0, :cond_3

    .line 62
    .line 63
    move v0, v4

    .line 64
    goto :goto_3

    .line 65
    :cond_3
    move v0, v1

    .line 66
    :goto_3
    const-string v5, "formData"

    .line 67
    .line 68
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 69
    .line 70
    .line 71
    const-wide/16 v5, 0x10

    .line 72
    .line 73
    and-long/2addr v5, p1

    .line 74
    cmp-long v0, v5, v2

    .line 75
    .line 76
    if-eqz v0, :cond_4

    .line 77
    .line 78
    move v0, v4

    .line 79
    goto :goto_4

    .line 80
    :cond_4
    move v0, v1

    .line 81
    :goto_4
    const-string v5, "history"

    .line 82
    .line 83
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 84
    .line 85
    .line 86
    const-wide/16 v5, 0x20

    .line 87
    .line 88
    and-long/2addr v5, p1

    .line 89
    cmp-long v0, v5, v2

    .line 90
    .line 91
    if-eqz v0, :cond_5

    .line 92
    .line 93
    move v0, v4

    .line 94
    goto :goto_5

    .line 95
    :cond_5
    move v0, v1

    .line 96
    :goto_5
    const-string v5, "localStorage"

    .line 97
    .line 98
    invoke-virtual {p0, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 99
    .line 100
    .line 101
    const-wide/16 v5, 0x40

    .line 102
    .line 103
    and-long/2addr p1, v5

    .line 104
    cmp-long p1, p1, v2

    .line 105
    .line 106
    if-eqz p1, :cond_6

    .line 107
    .line 108
    move v1, v4

    .line 109
    :cond_6
    const-string p1, "passwords"

    .line 110
    .line 111
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 112
    .line 113
    .line 114
    return-object p0
.end method


# virtual methods
.method public toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget v1, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->sinceUnixTimestamp:I

    .line 8
    .line 9
    int-to-long v1, v1

    .line 10
    const-string v3, "since"

    .line 11
    .line 12
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    const/4 v2, 0x3

    .line 18
    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const-string v2, "options"

    .line 22
    .line 23
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->selectedTypes:J

    .line 27
    .line 28
    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    const-string v2, "dataToRemove"

    .line 33
    .line 34
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 35
    .line 36
    .line 37
    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toggleableTypes:J

    .line 38
    .line 39
    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    const-string v0, "dataRemovalPermitted"

    .line 44
    .line 45
    invoke-virtual {v1, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 46
    .line 47
    .line 48
    return-object v1
.end method
