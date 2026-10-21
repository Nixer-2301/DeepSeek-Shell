.class public Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RecordingDevice"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$Type;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$Status;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$DeviceType;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$RecordingStatus;
    }
.end annotation


# instance fields
.field public final status:J

.field public final type:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1

    .line 31
    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->status:J

    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->type:J

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "status"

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
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->getStatusFromString(Ljava/lang/String;)J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    iput-wide v2, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->status:J

    .line 16
    .line 17
    const-string v0, "type"

    .line 18
    .line 19
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->getTypeFromString(Ljava/lang/String;)J

    .line 24
    .line 25
    .line 26
    move-result-wide v0

    .line 27
    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->type:J

    .line 28
    .line 29
    return-void
.end method

.method private static getStatusFromString(Ljava/lang/String;)J
    .locals 2

    .line 1
    const-string v0, "recording"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    return-wide v0

    .line 12
    :cond_0
    const-wide/16 v0, 0x1

    .line 13
    .line 14
    return-wide v0
.end method

.method private static getTypeFromString(Ljava/lang/String;)J
    .locals 2

    .line 1
    const-string v0, "microphone"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-wide/16 v0, 0x1

    .line 10
    .line 11
    return-wide v0

    .line 12
    :cond_0
    const-string v0, "camera"

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    const-wide/16 v0, 0x0

    .line 21
    .line 22
    return-wide v0

    .line 23
    :cond_1
    const-string v0, "String: "

    .line 24
    .line 25
    const-string v1, " is not a valid recording device string"

    .line 26
    .line 27
    invoke-static {v0, p0, v1}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const-wide/16 v0, 0x0

    .line 35
    .line 36
    return-wide v0
.end method
