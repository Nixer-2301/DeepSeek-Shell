.class Lorg/mozilla/geckoview/GeckoSession$13;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$13;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 40
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$13;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1
    const-string p4, "GeckoView:MediaRecordingStatusChanged"

    .line 2
    .line 3
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    if-eqz p2, :cond_1

    .line 8
    .line 9
    const-string p2, "devices"

    .line 10
    .line 11
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    array-length p3, p2

    .line 16
    new-array p3, p3, [Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;

    .line 17
    .line 18
    const/4 p4, 0x0

    .line 19
    :goto_0
    array-length v0, p2

    .line 20
    if-ge p4, v0, :cond_0

    .line 21
    .line 22
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;

    .line 23
    .line 24
    aget-object v1, p2, p4

    .line 25
    .line 26
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 27
    .line 28
    .line 29
    aput-object v0, p3, p4

    .line 30
    .line 31
    add-int/lit8 p4, p4, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$13;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 35
    .line 36
    invoke-interface {p1, p0, p3}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;->onRecordingStatusChanged(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V

    .line 37
    .line 38
    .line 39
    :cond_1
    return-void
.end method
