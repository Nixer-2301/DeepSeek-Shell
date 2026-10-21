.class public Lorg/mozilla/gecko/mozglue/SharedMemory;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "DiscouragedPrivateApi"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/mozglue/SharedMemory;",
            ">;"
        }
    .end annotation
.end field

.field public static final o:Ljava/lang/reflect/Method;


# instance fields
.field public c:Landroid/os/ParcelFileDescriptor;

.field public j:I

.field public k:I

.field public l:J

.field public m:Z

.field public n:Landroid/os/MemoryFile;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    const-class v1, Landroid/os/MemoryFile;

    .line 3
    .line 4
    const-string v2, "getFileDescriptor"

    .line 5
    .line 6
    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 7
    .line 8
    .line 9
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    goto :goto_0

    .line 11
    :catch_0
    move-exception v1

    .line 12
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 13
    .line 14
    .line 15
    :goto_0
    sput-object v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->o:Ljava/lang/reflect/Method;

    .line 16
    .line 17
    new-instance v0, Lfq1;

    .line 18
    .line 19
    const/16 v1, 0xd

    .line 20
    .line 21
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 25
    .line 26
    return-void
.end method

.method public constructor <init>(II)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->o:Ljava/lang/reflect/Method;

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    new-instance v1, Landroid/os/MemoryFile;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, v2, p2}, Landroid/os/MemoryFile;-><init>(Ljava/lang/String;I)V

    .line 12
    .line 13
    .line 14
    iput-object v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 15
    .line 16
    :try_start_0
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Ljava/io/FileDescriptor;

    .line 21
    .line 22
    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 27
    .line 28
    iput p2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 29
    .line 30
    iput p1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 31
    .line 32
    iget-object p1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 33
    .line 34
    const/4 p2, 0x0

    .line 35
    invoke-virtual {p1, p2}, Landroid/os/MemoryFile;->allowPurging(Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catch_0
    move-exception p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 44
    .line 45
    .line 46
    iget-object p2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 47
    .line 48
    if-eqz p2, :cond_0

    .line 49
    .line 50
    :try_start_1
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :catch_1
    move-exception p2

    .line 55
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 56
    .line 57
    .line 58
    :goto_0
    iput-object v2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 59
    .line 60
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw v2

    .line 68
    :cond_1
    new-instance p0, Ljava/lang/NoSuchMethodException;

    .line 69
    .line 70
    const-string p1, "MemoryFile.getFileDescriptor() doesn\'t exist."

    .line 71
    .line 72
    invoke-direct {p0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0
.end method

.method private native map(II)J
.end method

.method private native unmap(JI)V
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->m:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->l:J

    .line 7
    .line 8
    iget v2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 9
    .line 10
    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/gecko/mozglue/SharedMemory;->unmap(JI)V

    .line 11
    .line 12
    .line 13
    const-wide/16 v0, 0x0

    .line 14
    .line 15
    iput-wide v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->l:J

    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->m:Z

    .line 19
    .line 20
    return-void
.end method

.method public final b()J
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    if-eqz v0, :cond_3

    .line 6
    .line 7
    iget-boolean v3, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->m:Z

    .line 8
    .line 9
    if-nez v3, :cond_2

    .line 10
    .line 11
    const/4 v3, 0x1

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    move v4, v3

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v4, 0x0

    .line 17
    :goto_0
    if-eqz v4, :cond_1

    .line 18
    .line 19
    :try_start_0
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    goto :goto_1

    .line 24
    :catch_0
    move-exception v0

    .line 25
    goto :goto_2

    .line 26
    :cond_1
    const/4 v0, -0x1

    .line 27
    :goto_1
    iget v4, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 28
    .line 29
    invoke-direct {p0, v0, v4}, Lorg/mozilla/gecko/mozglue/SharedMemory;->map(II)J

    .line 30
    .line 31
    .line 32
    move-result-wide v4

    .line 33
    iput-wide v4, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->l:J
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    cmp-long v0, v4, v1

    .line 36
    .line 37
    if-eqz v0, :cond_2

    .line 38
    .line 39
    iput-boolean v3, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->m:Z

    .line 40
    .line 41
    goto :goto_3

    .line 42
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v2, "SharedMemory#"

    .line 45
    .line 46
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    iget p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 50
    .line 51
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string p0, " error."

    .line 55
    .line 56
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const-string v1, "GeckoShmem"

    .line 64
    .line 65
    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    .line 67
    .line 68
    throw v0

    .line 69
    :cond_2
    :goto_3
    iget-wide v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->l:J

    .line 70
    .line 71
    return-wide v0

    .line 72
    :cond_3
    return-wide v1
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    if-eq p0, p1, :cond_1

    .line 2
    .line 3
    instance-of v0, p1, Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-ne p0, p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0

    .line 18
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 19
    return p0
.end method

.method public final finalize()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string v0, "GeckoShmem"

    .line 6
    .line 7
    const-string v1, "dispose() not called before finalizing"

    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 13
    .line 14
    if-eqz v0, :cond_2

    .line 15
    .line 16
    invoke-virtual {p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    :try_start_0
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catch_0
    move-exception v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 30
    .line 31
    .line 32
    :goto_0
    iput-object v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 33
    .line 34
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 35
    .line 36
    if-eqz v0, :cond_2

    .line 37
    .line 38
    invoke-virtual {v0}, Landroid/os/MemoryFile;->close()V

    .line 39
    .line 40
    .line 41
    iput-object v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 42
    .line 43
    :cond_2
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 2
    .line 3
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SHM("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, " bytes): id="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", backing="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ",fd="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFileDescriptor(Ljava/io/FileDescriptor;)V

    .line 8
    .line 9
    .line 10
    iget p2, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 11
    .line 12
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 13
    .line 14
    .line 15
    iget p0, p0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 16
    .line 17
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
