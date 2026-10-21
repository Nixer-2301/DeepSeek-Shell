.class public final Lorg/mozilla/gecko/media/GeckoHLSSample;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final b:Lorg/mozilla/gecko/media/GeckoHLSSample;


# instance fields
.field public final a:Ljava/nio/ByteBuffer;

.field public final cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public duration:J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public final formatIndex:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public final info:Landroid/media/MediaCodec$BufferInfo;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/high16 v3, -0x8000000000000000L

    .line 7
    .line 8
    const/4 v5, 0x4

    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v1, v2, v0, v2, v3}, Lorg/mozilla/gecko/media/GeckoHLSSample;-><init>(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)V

    .line 19
    .line 20
    .line 21
    sput-object v1, Lorg/mozilla/gecko/media/GeckoHLSSample;->b:Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p4, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->formatIndex:I

    .line 5
    .line 6
    const-wide v0, 0x7fffffffffffffffL

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    iput-wide v0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 12
    .line 13
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->a:Ljava/nio/ByteBuffer;

    .line 14
    .line 15
    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 16
    .line 17
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public isEOS()Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 2
    .line 3
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 4
    .line 5
    and-int/lit8 p0, p0, 0x4

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public isKeyFrame()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 2
    .line 3
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    and-int/2addr p0, v0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return v0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHLSSample;->isEOS()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-string p0, "EOS GeckoHLSSample"

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v1, "{ info={ offset="

    .line 13
    .line 14
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 18
    .line 19
    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    const-string v1, ", size="

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 30
    .line 31
    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v1, ", pts="

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 42
    .line 43
    iget-wide v1, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 44
    .line 45
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v1, ", duration="

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    iget-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 54
    .line 55
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    const-string v1, ", flags="

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 64
    .line 65
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 66
    .line 67
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    const-string p0, " } }"

    .line 75
    .line 76
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0
.end method

.method public writeToByteBuffer(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->a:Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 8
    .line 9
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 10
    .line 11
    if-lez p0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method
