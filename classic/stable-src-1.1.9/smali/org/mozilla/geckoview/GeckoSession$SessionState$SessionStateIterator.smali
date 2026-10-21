.class Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/ListIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SessionState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SessionStateIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
        ">;"
    }
.end annotation


# instance fields
.field private mIndex:I

.field private final mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession$SessionState;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    const/4 v0, 0x0

    .line 11
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;I)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->this$0:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 7
    .line 8
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 9
    .line 10
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;II)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->add(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public add(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;)V
    .locals 0

    .line 7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public hasNext()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->b(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const-string p0, "GeckoSession"

    .line 11
    .line 12
    const-string v0, "No history entries found."

    .line 13
    .line 14
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return v1

    .line 18
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 21
    .line 22
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->b(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    array-length p0, p0

    .line 27
    if-ge v0, p0, :cond_1

    .line 28
    .line 29
    const/4 p0, 0x1

    .line 30
    return p0

    .line 31
    :cond_1
    return v1
.end method

.method public hasPrevious()Z
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 2
    .line 3
    if-lez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->next()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    move-result-object p0

    return-object p0
.end method

.method public next()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->hasNext()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 8
    .line 9
    add-int/lit8 v0, v0, 0x1

    .line 10
    .line 11
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;

    .line 14
    .line 15
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->this$0:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 16
    .line 17
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 18
    .line 19
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->b(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 24
    .line 25
    add-int/lit8 p0, p0, -0x1

    .line 26
    .line 27
    aget-object p0, v2, p0

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    invoke-direct {v0, v1, p0, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 31
    .line 32
    .line 33
    return-object v0

    .line 34
    :cond_0
    invoke-static {}, Loy;->d()V

    .line 35
    .line 36
    .line 37
    const/4 p0, 0x0

    .line 38
    return-object p0
.end method

.method public nextIndex()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 2
    .line 3
    return p0
.end method

.method public bridge synthetic previous()Ljava/lang/Object;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->previous()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    move-result-object p0

    return-object p0
.end method

.method public previous()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->hasPrevious()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 8
    .line 9
    add-int/lit8 v0, v0, -0x1

    .line 10
    .line 11
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;

    .line 14
    .line 15
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->this$0:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 16
    .line 17
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 18
    .line 19
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->b(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 24
    .line 25
    aget-object p0, v2, p0

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-direct {v0, v1, p0, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 29
    .line 30
    .line 31
    return-object v0

    .line 32
    :cond_0
    invoke-static {}, Loy;->d()V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return-object p0
.end method

.method public previousIndex()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->mIndex:I

    .line 2
    .line 3
    add-int/lit8 p0, p0, -0x1

    .line 4
    .line 5
    return p0
.end method

.method public remove()V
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

.method public bridge synthetic set(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;->set(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public set(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;)V
    .locals 0

    .line 7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
