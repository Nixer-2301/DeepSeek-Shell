.class public final Lorg/mozilla/gecko/media/GeckoVideoInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final codecSpecificData:[B

.field public final displayHeight:I

.field public final displayWidth:I

.field public final duration:J

.field public final extraData:[B

.field public final mimeType:Ljava/lang/String;

.field public final pictureHeight:I

.field public final pictureWidth:I

.field public final rotation:I

.field public final stereoMode:I


# direct methods
.method public constructor <init>(IIIIIIJLjava/lang/String;[B[B)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->displayWidth:I

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->displayHeight:I

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->pictureWidth:I

    .line 9
    .line 10
    iput p4, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->pictureHeight:I

    .line 11
    .line 12
    iput p5, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->rotation:I

    .line 13
    .line 14
    iput p6, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->stereoMode:I

    .line 15
    .line 16
    iput-wide p7, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->duration:J

    .line 17
    .line 18
    iput-object p9, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->mimeType:Ljava/lang/String;

    .line 19
    .line 20
    iput-object p10, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->extraData:[B

    .line 21
    .line 22
    iput-object p11, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->codecSpecificData:[B

    .line 23
    .line 24
    return-void
.end method
