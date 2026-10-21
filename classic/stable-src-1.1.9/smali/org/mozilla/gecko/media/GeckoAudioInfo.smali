.class public final Lorg/mozilla/gecko/media/GeckoAudioInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final bitDepth:I

.field public final channels:I

.field public final codecSpecificData:[B

.field public final duration:J

.field public final mimeType:Ljava/lang/String;

.field public final profile:I

.field public final rate:I


# direct methods
.method public constructor <init>(IIIIJLjava/lang/String;[B)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->rate:I

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->channels:I

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->bitDepth:I

    .line 9
    .line 10
    iput p4, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->profile:I

    .line 11
    .line 12
    iput-wide p5, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->duration:J

    .line 13
    .line 14
    iput-object p7, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->mimeType:Ljava/lang/String;

    .line 15
    .line 16
    iput-object p8, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->codecSpecificData:[B

    .line 17
    .line 18
    return-void
.end method
