.class public Lorg/mozilla/geckoview/WebExtension$Download;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Download"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$Download$Info;,
        Lorg/mozilla/geckoview/WebExtension$Download$DownloadInterruptReason;,
        Lorg/mozilla/geckoview/WebExtension$Download$DownloadState;,
        Lorg/mozilla/geckoview/WebExtension$Download$Delegate;
    }
.end annotation


# static fields
.field public static final INTERRUPT_REASON_CRASH:I = 0x18

.field public static final INTERRUPT_REASON_FILE_ACCESS_DENIED:I = 0x2

.field public static final INTERRUPT_REASON_FILE_BLOCKED:I = 0x8

.field public static final INTERRUPT_REASON_FILE_FAILED:I = 0x1

.field public static final INTERRUPT_REASON_FILE_NAME_TOO_LONG:I = 0x4

.field public static final INTERRUPT_REASON_FILE_NO_SPACE:I = 0x3

.field public static final INTERRUPT_REASON_FILE_SECURITY_CHECK_FAILED:I = 0x9

.field public static final INTERRUPT_REASON_FILE_TOO_LARGE:I = 0x5

.field public static final INTERRUPT_REASON_FILE_TOO_SHORT:I = 0xa

.field public static final INTERRUPT_REASON_FILE_TRANSIENT_ERROR:I = 0x7

.field public static final INTERRUPT_REASON_FILE_VIRUS_INFECTED:I = 0x6

.field public static final INTERRUPT_REASON_NETWORK_DISCONNECTED:I = 0xd

.field public static final INTERRUPT_REASON_NETWORK_FAILED:I = 0xb

.field public static final INTERRUPT_REASON_NETWORK_INVALID_REQUEST:I = 0xf

.field public static final INTERRUPT_REASON_NETWORK_SERVER_DOWN:I = 0xe

.field public static final INTERRUPT_REASON_NETWORK_TIMEOUT:I = 0xc

.field public static final INTERRUPT_REASON_NO_INTERRUPT:I = 0x0

.field public static final INTERRUPT_REASON_SERVER_BAD_CONTENT:I = 0x12

.field public static final INTERRUPT_REASON_SERVER_CERT_PROBLEM:I = 0x14

.field public static final INTERRUPT_REASON_SERVER_FAILED:I = 0x10

.field public static final INTERRUPT_REASON_SERVER_FORBIDDEN:I = 0x15

.field public static final INTERRUPT_REASON_SERVER_NO_RANGE:I = 0x11

.field public static final INTERRUPT_REASON_SERVER_UNAUTHORIZED:I = 0x13

.field public static final INTERRUPT_REASON_USER_CANCELED:I = 0x16

.field public static final INTERRUPT_REASON_USER_SHUTDOWN:I = 0x17

.field public static final STATE_COMPLETE:I = 0x2

.field public static final STATE_INTERRUPTED:I = 0x1

.field public static final STATE_IN_PROGRESS:I


# instance fields
.field public final id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebExtension$Download;->lambda$update$0(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "bytesReceived"

    .line 7
    .line 8
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->bytesReceived()J

    .line 9
    .line 10
    .line 11
    move-result-wide v2

    .line 12
    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string v1, "canResume"

    .line 16
    .line 17
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->canResume()Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 22
    .line 23
    .line 24
    const-string v1, "exists"

    .line 25
    .line 26
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileExists()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 31
    .line 32
    .line 33
    const-string v1, "filename"

    .line 34
    .line 35
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->filename()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    const-string v1, "fileSize"

    .line 43
    .line 44
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileSize()J

    .line 45
    .line 46
    .line 47
    move-result-wide v2

    .line 48
    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v1, "mime"

    .line 52
    .line 53
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->mime()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    const-string v1, "paused"

    .line 61
    .line 62
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->paused()Z

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 67
    .line 68
    .line 69
    const-string v1, "referrer"

    .line 70
    .line 71
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->referrer()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->startTime()J

    .line 79
    .line 80
    .line 81
    move-result-wide v1

    .line 82
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    const-string v2, "startTime"

    .line 87
    .line 88
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const-string v1, "state"

    .line 92
    .line 93
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->state()I

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 98
    .line 99
    .line 100
    const-string v1, "totalBytes"

    .line 101
    .line 102
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->totalBytes()J

    .line 103
    .line 104
    .line 105
    move-result-wide v2

    .line 106
    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    if-eqz v1, :cond_0

    .line 114
    .line 115
    const-string v2, "endTime"

    .line 116
    .line 117
    invoke-virtual {v1}, Ljava/lang/Long;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->error()Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    if-eqz v1, :cond_1

    .line 129
    .line 130
    const-string v2, "error"

    .line 131
    .line 132
    iget-object v3, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 133
    .line 134
    invoke-virtual {v3, v2, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->estimatedEndTime()Ljava/lang/Long;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    if-eqz p0, :cond_2

    .line 142
    .line 143
    const-string v1, "estimatedEndTime"

    .line 144
    .line 145
    invoke-virtual {p0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    :cond_2
    return-object v0
.end method

.method private static synthetic lambda$update$0(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2

    .line 1
    instance-of v0, p0, Lnt;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p0

    .line 6
    check-cast v0, Lnt;

    .line 7
    .line 8
    iget-object v0, v0, Lnt;->c:Ljava/lang/Object;

    .line 9
    .line 10
    instance-of v1, v0, Ljava/lang/String;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 15
    .line 16
    check-cast v0, Ljava/lang/String;

    .line 17
    .line 18
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    return-object p0
.end method


# virtual methods
.method public setDelegate(Lorg/mozilla/geckoview/WebExtension$Download$Delegate;)V
    .locals 0

    .line 1
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension$Download$Info;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/16 v1, 0xc

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const-string v1, "downloadItemId"

    .line 9
    .line 10
    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    .line 11
    .line 12
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p0, "filename"

    .line 16
    .line 17
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->filename()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-string p0, "mime"

    .line 25
    .line 26
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->mime()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->startTime()J

    .line 34
    .line 35
    .line 36
    move-result-wide v1

    .line 37
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string v1, "startTime"

    .line 42
    .line 43
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    const/4 v1, 0x0

    .line 51
    if-nez p0, :cond_0

    .line 52
    .line 53
    move-object p0, v1

    .line 54
    goto :goto_0

    .line 55
    :cond_0
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    :goto_0
    const-string v2, "endTime"

    .line 64
    .line 65
    invoke-virtual {v0, v2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    const-string p0, "state"

    .line 69
    .line 70
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->state()I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    invoke-virtual {v0, v2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string p0, "canResume"

    .line 78
    .line 79
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->canResume()Z

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    invoke-virtual {v0, p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 84
    .line 85
    .line 86
    const-string p0, "paused"

    .line 87
    .line 88
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->paused()Z

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    invoke-virtual {v0, p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 93
    .line 94
    .line 95
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->error()Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    if-eqz p0, :cond_1

    .line 100
    .line 101
    const-string v2, "error"

    .line 102
    .line 103
    iget-object v3, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 104
    .line 105
    invoke-virtual {v3, v2, p0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    :cond_1
    const-string p0, "totalBytes"

    .line 109
    .line 110
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->totalBytes()J

    .line 111
    .line 112
    .line 113
    move-result-wide v2

    .line 114
    invoke-virtual {v0, v2, v3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 115
    .line 116
    .line 117
    const-string p0, "fileSize"

    .line 118
    .line 119
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileSize()J

    .line 120
    .line 121
    .line 122
    move-result-wide v2

    .line 123
    invoke-virtual {v0, v2, v3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    const-string p0, "exists"

    .line 127
    .line 128
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileExists()Z

    .line 129
    .line 130
    .line 131
    move-result p1

    .line 132
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 133
    .line 134
    .line 135
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    const-string p1, "GeckoView:WebExtension:DownloadChanged"

    .line 140
    .line 141
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    new-instance p1, Ls31;

    .line 146
    .line 147
    const/4 v0, 0x6

    .line 148
    invoke-direct {p1, v0}, Ls31;-><init>(I)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    return-object p0
.end method
