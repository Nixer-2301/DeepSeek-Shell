.class public final Lorg/mozilla/gecko/media/SampleBuffer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public c:Lorg/mozilla/gecko/mozglue/SharedMemory;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lfq1;

    .line 2
    .line 3
    const/16 v1, 0xb

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lorg/mozilla/gecko/media/SampleBuffer;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method private static native nativeMemcpy(JJI)V
.end method

.method private static native nativeReadFromDirectBuffer(Ljava/nio/ByteBuffer;JII)V
.end method

.method private static native nativeWriteToDirectBuffer(JLjava/nio/ByteBuffer;II)V
.end method


# virtual methods
.method public final a()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    iget p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 6
    .line 7
    return p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public final b(IIII)V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 2
    .line 3
    if-eqz p0, :cond_2

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 6
    .line 7
    if-eqz p0, :cond_2

    .line 8
    .line 9
    if-ltz p1, :cond_1

    .line 10
    .line 11
    if-ltz p2, :cond_1

    .line 12
    .line 13
    int-to-long p0, p1

    .line 14
    int-to-long v0, p2

    .line 15
    add-long/2addr p0, v0

    .line 16
    int-to-long v0, p3

    .line 17
    cmp-long p0, p0, v0

    .line 18
    .line 19
    if-gtz p0, :cond_0

    .line 20
    .line 21
    if-gt p2, p4, :cond_0

    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    const-string p0, "Out-of-bound: buffer too small."

    .line 25
    .line 26
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    const-string p0, "Illegal source offset/size"

    .line 31
    .line 32
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_2
    const-string p0, "Invalid state."

    .line 37
    .line 38
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final c(Ljava/nio/ByteBuffer;II)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {p0, p2, p3, v0, v1}, Lorg/mozilla/gecko/media/SampleBuffer;->b(IIII)V

    .line 16
    .line 17
    .line 18
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 19
    .line 20
    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->b()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    invoke-static {p1, v0, v1, p2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeReadFromDirectBuffer(Ljava/nio/ByteBuffer;JII)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 28
    .line 29
    invoke-virtual {p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :catch_0
    move-exception p0

    .line 34
    new-instance p1, Ljava/io/IOException;

    .line 35
    .line 36
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 37
    .line 38
    .line 39
    throw p1

    .line 40
    :cond_0
    const-string p0, "SharedMemBuffer only support reading from direct byte buffer."

    .line 41
    .line 42
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public isValid()Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 2
    .line 3
    if-eqz p0, :cond_0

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

.method public nativeCopy(JIII)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v2, p1, v0

    .line 4
    .line 5
    if-eqz v2, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    invoke-virtual {p0, p4, p5, v2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->b(IIII)V

    .line 12
    .line 13
    .line 14
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 15
    .line 16
    invoke-virtual {p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->b()J

    .line 17
    .line 18
    .line 19
    move-result-wide v2

    .line 20
    cmp-long p0, v2, v0

    .line 21
    .line 22
    if-eqz p0, :cond_0

    .line 23
    .line 24
    int-to-long p3, p4

    .line 25
    add-long/2addr v2, p3

    .line 26
    invoke-static {p1, p2, v2, v3, p5}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeMemcpy(JJI)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 31
    .line 32
    const-string p1, "Shared memory not mapped."

    .line 33
    .line 34
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    throw p0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    :catch_0
    move-exception p0

    .line 39
    new-instance p1, Ljava/io/IOException;

    .line 40
    .line 41
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 42
    .line 43
    .line 44
    throw p1

    .line 45
    :cond_1
    const-string p0, "Null destination pointer."

    .line 46
    .line 47
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Buffer: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public writeToByteBuffer(Ljava/nio/ByteBuffer;II)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {p0, p2, p3, v0, v1}, Lorg/mozilla/gecko/media/SampleBuffer;->b(IIII)V

    .line 16
    .line 17
    .line 18
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->b()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    invoke-static {v0, v1, p1, p2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeWriteToDirectBuffer(JLjava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :catch_0
    move-exception p0

    .line 29
    new-instance p1, Ljava/io/IOException;

    .line 30
    .line 31
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 32
    .line 33
    .line 34
    throw p1

    .line 35
    :cond_0
    const-string p0, "SharedMemBuffer only support writing to direct byte buffer."

    .line 36
    .line 37
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 2
    .line 3
    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
