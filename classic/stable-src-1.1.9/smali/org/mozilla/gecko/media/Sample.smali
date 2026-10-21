.class public final Lorg/mozilla/gecko/media/Sample;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field

.field public static final l:Lorg/mozilla/gecko/media/Sample;

.field public static m:Lorg/mozilla/gecko/media/Sample;

.field public static n:I


# instance fields
.field public c:I

.field public info:Landroid/media/MediaCodec$BufferInfo;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public j:Landroid/media/MediaCodec$CryptoInfo;

.field public k:Lorg/mozilla/gecko/media/Sample;

.field public session:J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    .line 7
    .line 8
    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lorg/mozilla/gecko/media/Sample;->l:Lorg/mozilla/gecko/media/Sample;

    .line 12
    .line 13
    iget-object v1, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 14
    .line 15
    const-wide/high16 v4, -0x8000000000000000L

    .line 16
    .line 17
    const/4 v6, 0x4

    .line 18
    const/4 v2, 0x0

    .line 19
    const/4 v3, 0x0

    .line 20
    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 21
    .line 22
    .line 23
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    .line 24
    .line 25
    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    .line 26
    .line 27
    .line 28
    sput-object v0, Lorg/mozilla/gecko/media/Sample;->m:Lorg/mozilla/gecko/media/Sample;

    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    sput v0, Lorg/mozilla/gecko/media/Sample;->n:I

    .line 32
    .line 33
    new-instance v0, Lfq1;

    .line 34
    .line 35
    const/16 v1, 0xa

    .line 36
    .line 37
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 41
    .line 42
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 6
    .line 7
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    .line 8
    .line 9
    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 13
    .line 14
    return-void
.end method

.method public static a(Ljava/nio/ByteBuffer;I)[B
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/nio/Buffer;->capacity()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    array-length v0, v0

    .line 21
    if-ne v0, p1, :cond_1

    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :cond_1
    invoke-virtual {p0}, Ljava/nio/Buffer;->capacity()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    new-array p1, p1, [B

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 43
    .line 44
    .line 45
    return-object p1

    .line 46
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 47
    return-object p0
.end method

.method public static b(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/media/MediaCodec$CryptoInfo;->getPattern()Landroid/media/MediaCodec$CryptoInfo$Pattern;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    :try_start_0
    const-class v0, Landroid/media/MediaCodec$CryptoInfo;

    .line 13
    .line 14
    const-string v1, "pattern"

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Landroid/media/MediaCodec$CryptoInfo$Pattern;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    .line 30
    return-object p0

    .line 31
    :catch_0
    const/4 p0, 0x0

    .line 32
    return-object p0
.end method

.method public static d()Lorg/mozilla/gecko/media/Sample;
    .locals 4

    .line 1
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget v1, Lorg/mozilla/gecko/media/Sample;->n:I

    .line 5
    .line 6
    if-lez v1, :cond_0

    .line 7
    .line 8
    sget-object v2, Lorg/mozilla/gecko/media/Sample;->m:Lorg/mozilla/gecko/media/Sample;

    .line 9
    .line 10
    iget-object v3, v2, Lorg/mozilla/gecko/media/Sample;->k:Lorg/mozilla/gecko/media/Sample;

    .line 11
    .line 12
    sput-object v3, Lorg/mozilla/gecko/media/Sample;->m:Lorg/mozilla/gecko/media/Sample;

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    iput-object v3, v2, Lorg/mozilla/gecko/media/Sample;->k:Lorg/mozilla/gecko/media/Sample;

    .line 16
    .line 17
    add-int/lit8 v1, v1, -0x1

    .line 18
    .line 19
    sput v1, Lorg/mozilla/gecko/media/Sample;->n:I

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :catchall_0
    move-exception v1

    .line 23
    goto :goto_1

    .line 24
    :cond_0
    new-instance v2, Lorg/mozilla/gecko/media/Sample;

    .line 25
    .line 26
    invoke-direct {v2}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    .line 27
    .line 28
    .line 29
    :goto_0
    monitor-exit v0

    .line 30
    return-object v2

    .line 31
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    throw v1
.end method


# virtual methods
.method public final c()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->l:Lorg/mozilla/gecko/media/Sample;

    .line 2
    .line 3
    if-eq p0, v0, :cond_1

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 6
    .line 7
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 8
    .line 9
    and-int/lit8 p0, p0, 0x4

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public dispose()V
    .locals 14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 10
    .line 11
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 12
    .line 13
    const-wide/16 v4, 0x0

    .line 14
    .line 15
    const/4 v6, 0x0

    .line 16
    const/4 v2, 0x0

    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 19
    .line 20
    .line 21
    iget-object v7, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 22
    .line 23
    if-eqz v7, :cond_1

    .line 24
    .line 25
    const/4 v12, 0x0

    .line 26
    const/4 v13, 0x0

    .line 27
    const/4 v8, 0x0

    .line 28
    const/4 v9, 0x0

    .line 29
    const/4 v10, 0x0

    .line 30
    const/4 v11, 0x0

    .line 31
    invoke-virtual/range {v7 .. v13}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 32
    .line 33
    .line 34
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 35
    .line 36
    monitor-enter v1

    .line 37
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->m:Lorg/mozilla/gecko/media/Sample;

    .line 38
    .line 39
    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->k:Lorg/mozilla/gecko/media/Sample;

    .line 40
    .line 41
    sput-object p0, Lorg/mozilla/gecko/media/Sample;->m:Lorg/mozilla/gecko/media/Sample;

    .line 42
    .line 43
    sget p0, Lorg/mozilla/gecko/media/Sample;->n:I

    .line 44
    .line 45
    add-int/lit8 p0, p0, 0x1

    .line 46
    .line 47
    sput p0, Lorg/mozilla/gecko/media/Sample;->n:I

    .line 48
    .line 49
    monitor-exit v1

    .line 50
    return-void

    .line 51
    :catchall_0
    move-exception v0

    .line 52
    move-object p0, v0

    .line 53
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    throw p0
.end method

.method public final e(Landroid/media/MediaCodec$CryptoInfo;)V
    .locals 10

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 5
    .line 6
    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 17
    .line 18
    :cond_1
    iget v2, p1, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    .line 19
    .line 20
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 21
    .line 22
    if-lez v2, :cond_2

    .line 23
    .line 24
    iget-object v3, p1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    .line 25
    .line 26
    iget-object v4, p1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    .line 27
    .line 28
    iget-object v5, p1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    .line 29
    .line 30
    iget-object v6, p1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    .line 31
    .line 32
    iget v7, p1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    .line 33
    .line 34
    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    const/4 v0, 0x0

    .line 39
    filled-new-array {v0}, [I

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 44
    .line 45
    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 46
    .line 47
    filled-new-array {v0}, [I

    .line 48
    .line 49
    .line 50
    move-result-object v6

    .line 51
    iget-object v7, p1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    .line 52
    .line 53
    iget-object v8, p1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    .line 54
    .line 55
    iget v9, p1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    .line 56
    .line 57
    const/4 v4, 0x1

    .line 58
    move-object v3, v1

    .line 59
    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 60
    .line 61
    .line 62
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/media/Sample;->b(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    if-nez p1, :cond_3

    .line 67
    .line 68
    return-void

    .line 69
    :cond_3
    iget-object p0, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 70
    .line 71
    invoke-virtual {p0, p1}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-string p0, "EOS sample"

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v1, "{ session#:"

    .line 13
    .line 14
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-wide v1, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 18
    .line 19
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v1, ", buffer#"

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    iget v1, p0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string v1, ", info={ offset="

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 38
    .line 39
    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 40
    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string v1, ", size="

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 50
    .line 51
    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 52
    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v1, ", pts="

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 62
    .line 63
    iget-wide v1, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 64
    .line 65
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    const-string v1, ", flags="

    .line 69
    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    iget-object p0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 74
    .line 75
    iget p0, p0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 76
    .line 77
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string p0, " } }"

    .line 85
    .line 86
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 2
    .line 3
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 4
    .line 5
    .line 6
    iget p2, p0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 7
    .line 8
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 9
    .line 10
    .line 11
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 12
    .line 13
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 14
    .line 15
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 16
    .line 17
    .line 18
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 19
    .line 20
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 23
    .line 24
    .line 25
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 26
    .line 27
    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 28
    .line 29
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 30
    .line 31
    .line 32
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 33
    .line 34
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 35
    .line 36
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 37
    .line 38
    .line 39
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 40
    .line 41
    const/4 v0, 0x0

    .line 42
    if-eqz p2, :cond_1

    .line 43
    .line 44
    const/4 p2, 0x1

    .line 45
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    .line 47
    .line 48
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 49
    .line 50
    iget-object p2, p2, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    .line 51
    .line 52
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 53
    .line 54
    .line 55
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 56
    .line 57
    iget-object p2, p2, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    .line 58
    .line 59
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 60
    .line 61
    .line 62
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 63
    .line 64
    iget p2, p2, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    .line 65
    .line 66
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    .line 68
    .line 69
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 70
    .line 71
    iget-object p2, p2, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    .line 72
    .line 73
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 74
    .line 75
    .line 76
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 77
    .line 78
    iget-object p2, p2, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    .line 79
    .line 80
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 81
    .line 82
    .line 83
    iget-object p2, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 84
    .line 85
    iget p2, p2, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    .line 86
    .line 87
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    .line 89
    .line 90
    iget-object p0, p0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 91
    .line 92
    invoke-static {p0}, Lorg/mozilla/gecko/media/Sample;->b(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    if-eqz p0, :cond_0

    .line 97
    .line 98
    invoke-virtual {p0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getEncryptBlocks()I

    .line 99
    .line 100
    .line 101
    move-result p2

    .line 102
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getSkipBlocks()I

    .line 106
    .line 107
    .line 108
    move-result p0

    .line 109
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_0
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :cond_1
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    .line 122
    .line 123
    return-void
.end method
