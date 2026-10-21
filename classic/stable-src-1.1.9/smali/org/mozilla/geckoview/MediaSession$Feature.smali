.class public Lorg/mozilla/geckoview/MediaSession$Feature;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Feature"
.end annotation


# static fields
.field public static final FOCUS:J = 0x200L

.field public static final NEXT_TRACK:J = 0x80L

.field public static final NONE:J = 0x0L

.field public static final PAUSE:J = 0x2L

.field public static final PLAY:J = 0x1L

.field public static final PREVIOUS_TRACK:J = 0x100L

.field public static final SEEK_BACKWARD:J = 0x20L

.field public static final SEEK_FORWARD:J = 0x10L

.field public static final SEEK_TO:J = 0x8L

.field public static final SKIP_AD:J = 0x40L

.field public static final STOP:J = 0x4L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)J
    .locals 8

    .line 1
    const-string v0, "play"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const-wide/16 v2, 0x0

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const-wide/16 v4, 0x1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    move-wide v4, v2

    .line 16
    :goto_0
    const-string v0, "pause"

    .line 17
    .line 18
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    const-wide/16 v6, 0x2

    .line 25
    .line 26
    goto :goto_1

    .line 27
    :cond_1
    move-wide v6, v2

    .line 28
    :goto_1
    or-long/2addr v4, v6

    .line 29
    const-string v0, "stop"

    .line 30
    .line 31
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_2

    .line 36
    .line 37
    const-wide/16 v6, 0x4

    .line 38
    .line 39
    goto :goto_2

    .line 40
    :cond_2
    move-wide v6, v2

    .line 41
    :goto_2
    or-long/2addr v4, v6

    .line 42
    const-string v0, "seekto"

    .line 43
    .line 44
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-eqz v0, :cond_3

    .line 49
    .line 50
    const-wide/16 v6, 0x8

    .line 51
    .line 52
    goto :goto_3

    .line 53
    :cond_3
    move-wide v6, v2

    .line 54
    :goto_3
    or-long/2addr v4, v6

    .line 55
    const-string v0, "seekforward"

    .line 56
    .line 57
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    if-eqz v0, :cond_4

    .line 62
    .line 63
    const-wide/16 v6, 0x10

    .line 64
    .line 65
    goto :goto_4

    .line 66
    :cond_4
    move-wide v6, v2

    .line 67
    :goto_4
    or-long/2addr v4, v6

    .line 68
    const-string v0, "seekbackward"

    .line 69
    .line 70
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_5

    .line 75
    .line 76
    const-wide/16 v6, 0x20

    .line 77
    .line 78
    goto :goto_5

    .line 79
    :cond_5
    move-wide v6, v2

    .line 80
    :goto_5
    or-long/2addr v4, v6

    .line 81
    const-string v0, "nexttrack"

    .line 82
    .line 83
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    if-eqz v0, :cond_6

    .line 88
    .line 89
    const-wide/16 v6, 0x80

    .line 90
    .line 91
    goto :goto_6

    .line 92
    :cond_6
    move-wide v6, v2

    .line 93
    :goto_6
    or-long/2addr v4, v6

    .line 94
    const-string v0, "previoustrack"

    .line 95
    .line 96
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-eqz v0, :cond_7

    .line 101
    .line 102
    const-wide/16 v6, 0x100

    .line 103
    .line 104
    goto :goto_7

    .line 105
    :cond_7
    move-wide v6, v2

    .line 106
    :goto_7
    or-long/2addr v4, v6

    .line 107
    const-string v0, "skipad"

    .line 108
    .line 109
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    if-eqz v0, :cond_8

    .line 114
    .line 115
    const-wide/16 v6, 0x40

    .line 116
    .line 117
    goto :goto_8

    .line 118
    :cond_8
    move-wide v6, v2

    .line 119
    :goto_8
    or-long/2addr v4, v6

    .line 120
    const-string v0, "focus"

    .line 121
    .line 122
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 123
    .line 124
    .line 125
    move-result p0

    .line 126
    if-eqz p0, :cond_9

    .line 127
    .line 128
    const-wide/16 v2, 0x200

    .line 129
    .line 130
    :cond_9
    or-long v0, v4, v2

    .line 131
    .line 132
    return-wide v0
.end method
