.class public Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field final mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;I)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method


# virtual methods
.method public advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public varargs lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->a([Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method
