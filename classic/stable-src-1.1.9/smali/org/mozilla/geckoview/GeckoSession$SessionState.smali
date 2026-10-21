.class public Lorg/mozilla/geckoview/GeckoSession$SessionState;
.super Ljava/util/AbstractSequentialList;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSequentialList<",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
        ">;",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mState:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 16
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 14
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 18
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static fromString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    .line 3
    .line 4
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-static {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    .line 10
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 15
    .line 16
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    return-object v0

    .line 20
    :catch_0
    const-string p0, "GeckoSession"

    .line 21
    .line 22
    const-string v1, "String does not represent valid session state."

    .line 23
    .line 24
    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    return-object v0
.end method

.method private getHistory()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    const-string v0, "history"

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method private getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    const-string v0, "entries"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method private getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 7

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "entries"

    .line 7
    .line 8
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    const/4 v3, 0x0

    .line 13
    const-string v4, "fromIdx"

    .line 14
    .line 15
    invoke-virtual {p1, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v5

    .line 19
    new-array v3, v3, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    iget-object v6, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 22
    .line 23
    invoke-virtual {v6, v1, v3}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v6, v4}, Lvs0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v3, "history"

    .line 30
    .line 31
    invoke-virtual {v0, v3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 32
    .line 33
    .line 34
    const p1, 0x7ffffffe

    .line 35
    .line 36
    .line 37
    if-eq v5, p1, :cond_0

    .line 38
    .line 39
    add-int/lit8 v5, v5, 0x1

    .line 40
    .line 41
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-direct {p0, v5, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 50
    .line 51
    invoke-virtual {p1, v1, p0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    :cond_0
    return-object v0
.end method

.method private spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    array-length v1, p2

    .line 9
    add-int/2addr v1, p1

    .line 10
    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    invoke-static {p0, v0, v1, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    .line 14
    .line 15
    array-length p0, p2

    .line 16
    invoke-static {p2, v0, v1, p1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 17
    .line 18
    .line 19
    return-object v1

    .line 20
    :cond_0
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    if-ltz p1, :cond_0

    .line 8
    .line 9
    array-length v1, v0

    .line 10
    if-ge p1, v1, :cond_0

    .line 11
    .line 12
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;

    .line 13
    .line 14
    aget-object p1, v0, p1

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 18
    .line 19
    .line 20
    return-object v1

    .line 21
    :cond_0
    invoke-static {}, Loy;->d()V

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public getCurrentIndex()I
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    const-string v1, "index"

    .line 9
    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    add-int/lit8 p0, p0, -0x1

    .line 15
    .line 16
    return p0

    .line 17
    :cond_0
    const-string p0, "No history state exists."

    .line 18
    .line 19
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return v0
.end method

.method public hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lvs0;->hashCode()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->listIterator(I)Ljava/util/ListIterator;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;II)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "GeckoSession"

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string v0, "Can\'t reproduce session state from Parcel"

    .line 10
    .line 11
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-static {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    return-void

    .line 30
    :catch_0
    const-string p1, "Could not convert string to session state."

    .line 31
    .line 32
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 37
    .line 38
    return-void
.end method

.method public size()I
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const-string p0, "GeckoSession"

    .line 8
    .line 9
    const-string v0, "No history entries found."

    .line 10
    .line 11
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_0
    array-length p0, p0

    .line 17
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const-string v1, "GeckoSession"

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    const-string p0, "Can\'t convert SessionState with null state to string"

    .line 9
    .line 10
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    return-object p0

    .line 23
    :catch_0
    const-string p0, "Could not convert session state to string."

    .line 24
    .line 25
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method public updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p0, "GeckoSession"

    .line 4
    .line 5
    const-string p1, "Session state update has no data field."

    .line 6
    .line 7
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string v0, "historychange"

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v1, "scroll"

    .line 18
    .line 19
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    const-string v2, "formdata"

    .line 24
    .line 25
    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    const-string v3, "fromIdx"

    .line 32
    .line 33
    const/4 v4, 0x0

    .line 34
    invoke-virtual {v0, v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 39
    .line 40
    const-string v5, "history"

    .line 41
    .line 42
    const/4 v6, -0x1

    .line 43
    if-ne v3, v6, :cond_1

    .line 44
    .line 45
    invoke-virtual {v4, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v4, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 58
    .line 59
    .line 60
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 61
    .line 62
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 63
    .line 64
    const-string v3, "scrolldata"

    .line 65
    .line 66
    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 67
    .line 68
    .line 69
    :cond_3
    if-eqz p1, :cond_4

    .line 70
    .line 71
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 72
    .line 73
    invoke-virtual {p0, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 74
    .line 75
    .line 76
    :cond_4
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
