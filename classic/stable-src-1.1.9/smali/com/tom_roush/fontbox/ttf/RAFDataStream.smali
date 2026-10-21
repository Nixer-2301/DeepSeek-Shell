.class Lcom/tom_roush/fontbox/ttf/RAFDataStream;
.super Lcom/tom_roush/fontbox/ttf/TTFDataStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

.field public final j:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 6
    .line 7
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->j:Ljava/io/File;

    .line 8
    .line 9
    new-instance v0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 10
    .line 11
    invoke-direct {v0, p1}, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;-><init>(Ljava/io/File;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 15
    .line 16
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->j:Ljava/io/File;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final b()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->getFilePointer()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final c()Ljava/io/InputStream;
    .locals 1

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->j:Ljava/io/File;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final close()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->j:Ljava/io/File;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/io/File;->length()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final o()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->readLong()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final p()S
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->readShort()S

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final read()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->read()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final read([BII)I
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->read([BII)I

    move-result p0

    return p0
.end method

.method public final seek(J)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->seek(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final w()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->c:Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
