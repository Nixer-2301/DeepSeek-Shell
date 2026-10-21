.class Lorg/mozilla/geckoview/GeckoViewInputStream;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x1000

.field private static final LOGTAG:Ljava/lang/String; = "GeckoViewInputStream"


# instance fields
.field protected final mBuffer:Ljava/nio/ByteBuffer;

.field private mChannel:Ljava/nio/channels/ReadableByteChannel;

.field private mIs:Ljava/io/InputStream;

.field private mMustGetData:Z

.field private mPos:I

.field private mSize:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x1000

    .line 5
    .line 6
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public available()I
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_2

    .line 5
    .line 6
    iget v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    .line 7
    .line 8
    const/4 v3, -0x1

    .line 9
    if-ne v2, v3, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 17
    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    move v2, v1

    .line 21
    goto :goto_0

    .line 22
    :cond_1
    iget v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    .line 23
    .line 24
    iget p0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 25
    .line 26
    sub-int/2addr v2, p0

    .line 27
    :goto_0
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    .line 28
    .line 29
    .line 30
    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    return p0

    .line 32
    :catch_0
    move-exception p0

    .line 33
    const-string v0, "GeckoViewInputStream"

    .line 34
    .line 35
    const-string v2, "Cannot get the number of available bytes"

    .line 36
    .line 37
    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    .line 39
    .line 40
    :cond_2
    :goto_1
    return v1
.end method

.method public checkHeaders([[B)Z
    .locals 8

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoViewInputStream;->read(J)I

    .line 4
    .line 5
    .line 6
    array-length v0, p1

    .line 7
    const/4 v1, 0x0

    .line 8
    move v2, v1

    .line 9
    :goto_0
    if-ge v2, v0, :cond_4

    .line 10
    .line 11
    aget-object v3, p1, v2

    .line 12
    .line 13
    array-length v4, v3

    .line 14
    iget v5, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    .line 15
    .line 16
    if-ge v5, v4, :cond_0

    .line 17
    .line 18
    goto :goto_3

    .line 19
    :cond_0
    move v5, v1

    .line 20
    :goto_1
    if-ge v5, v4, :cond_2

    .line 21
    .line 22
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 23
    .line 24
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    aget-byte v7, v3, v5

    .line 29
    .line 30
    if-eq v6, v7, :cond_1

    .line 31
    .line 32
    goto :goto_2

    .line 33
    :cond_1
    add-int/lit8 v5, v5, 0x1

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_2
    :goto_2
    if-ne v5, v4, :cond_3

    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_4
    return v1
.end method

.method public close()V
    .locals 4

    .line 1
    const-string v0, "GeckoViewInputStream"

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    goto :goto_3

    .line 8
    :cond_0
    const/4 v1, 0x0

    .line 9
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 10
    .line 11
    invoke-interface {v2}, Ljava/nio/channels/Channel;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    :goto_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :catchall_0
    move-exception v0

    .line 18
    goto :goto_5

    .line 19
    :catch_0
    move-exception v2

    .line 20
    :try_start_1
    const-string v3, "Cannot close the channel"

    .line 21
    .line 22
    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :goto_1
    :try_start_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 27
    .line 28
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 29
    .line 30
    .line 31
    :goto_2
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 32
    .line 33
    goto :goto_3

    .line 34
    :catchall_1
    move-exception v0

    .line 35
    goto :goto_4

    .line 36
    :catch_1
    move-exception v2

    .line 37
    :try_start_3
    const-string v3, "Cannot close the stream"

    .line 38
    .line 39
    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :goto_3
    return-void

    .line 44
    :goto_4
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 45
    .line 46
    throw v0

    .line 47
    :goto_5
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 48
    .line 49
    throw v0
.end method

.method public consumedData(I)J
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 2
    .line 3
    add-int/2addr v0, p1

    .line 4
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 5
    .line 6
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    .line 7
    .line 8
    if-lt v0, p1, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 12
    .line 13
    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 15
    .line 16
    :cond_0
    iget p0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 17
    .line 18
    int-to-long p0, p0

    .line 19
    return-wide p0
.end method

.method public isClosed()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 2
    .line 3
    if-nez p0, :cond_0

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

.method public read(J)I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 2
    .line 3
    const-string v1, "GeckoViewInputStream"

    .line 4
    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    .line 12
    .line 13
    iget p0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 14
    .line 15
    sub-int/2addr v0, p0

    .line 16
    int-to-long v0, v0

    .line 17
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    .line 18
    .line 19
    .line 20
    move-result-wide p0

    .line 21
    long-to-int p0, p0

    .line 22
    return p0

    .line 23
    :cond_0
    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 25
    .line 26
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 29
    .line 30
    .line 31
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 32
    .line 33
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 34
    .line 35
    invoke-interface {v0, v2}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    const/4 p0, -0x1

    .line 42
    if-ne v0, p0, :cond_1

    .line 43
    .line 44
    return p0

    .line 45
    :cond_1
    int-to-long v0, v0

    .line 46
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    .line 47
    .line 48
    .line 49
    move-result-wide p0

    .line 50
    long-to-int p0, p0

    .line 51
    return p0

    .line 52
    :catch_0
    move-exception p0

    .line 53
    const-string p1, "Cannot read some bytes"

    .line 54
    .line 55
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    .line 57
    .line 58
    throw p0

    .line 59
    :cond_2
    const-string p0, "The stream is closed."

    .line 60
    .line 61
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    const-string p0, "Stream is closed"

    .line 65
    .line 66
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    const/4 p0, 0x0

    .line 70
    return p0
.end method

.method public setInputStream(Ljava/io/InputStream;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/InputStream;)Ljava/nio/channels/ReadableByteChannel;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 8
    .line 9
    return-void
.end method
