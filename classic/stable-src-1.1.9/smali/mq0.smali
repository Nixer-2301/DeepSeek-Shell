.class public final Lmq0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:I

.field public final b:Ljava/util/ArrayList;

.field public final c:Z

.field public d:I

.field public final e:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x1000

    .line 5
    .line 6
    iput v0, p0, Lmq0;->a:I

    .line 7
    .line 8
    new-instance v0, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lmq0;->d:I

    .line 17
    .line 18
    new-instance v0, Landroid/util/SparseArray;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 24
    .line 25
    iput-boolean p1, p0, Lmq0;->c:Z

    .line 26
    .line 27
    return-void
.end method

.method public static a(Lmq0;I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, Lorg/mozilla/gecko/media/SampleBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-object p1

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw p1
.end method

.method public static b(Lmq0;I)Lorg/mozilla/gecko/media/Sample;
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lmq0;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    iget-object v1, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    :try_start_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Lorg/mozilla/gecko/media/Sample;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    .line 23
    monitor-exit p0

    .line 24
    return-object p1

    .line 25
    :catchall_0
    move-exception p1

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :try_start_2
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->d()Lorg/mozilla/gecko/media/Sample;

    .line 28
    .line 29
    .line 30
    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 31
    monitor-exit p0

    .line 32
    return-object p1

    .line 33
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_4

    .line 42
    .line 43
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 48
    .line 49
    iget-object v2, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 50
    .line 51
    iget v3, v1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 52
    .line 53
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    check-cast v2, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 58
    .line 59
    if-eqz v2, :cond_3

    .line 60
    .line 61
    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    if-lt v3, p1, :cond_3

    .line 66
    .line 67
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    .line 69
    .line 70
    monitor-exit p0

    .line 71
    return-object v1

    .line 72
    :cond_3
    :try_start_4
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 73
    .line 74
    .line 75
    if-eqz v2, :cond_2

    .line 76
    .line 77
    invoke-virtual {p0, v1}, Lmq0;->g(Lorg/mozilla/gecko/media/Sample;)V

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_4
    invoke-virtual {p0, p1}, Lmq0;->e(I)Lorg/mozilla/gecko/media/Sample;

    .line 82
    .line 83
    .line 84
    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 85
    monitor-exit p0

    .line 86
    return-object p1

    .line 87
    :goto_1
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 88
    throw p1
.end method

.method public static c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lmq0;->c:Z

    .line 3
    .line 4
    if-nez v0, :cond_1

    .line 5
    .line 6
    iget-object v0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 7
    .line 8
    iget v1, p1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 15
    .line 16
    invoke-virtual {v0}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iget v1, p0, Lmq0;->a:I

    .line 21
    .line 22
    if-lt v0, v1, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    invoke-virtual {p0, p1}, Lmq0;->g(Lorg/mozilla/gecko/media/Sample;)V

    .line 26
    .line 27
    .line 28
    goto :goto_1

    .line 29
    :catchall_0
    move-exception p1

    .line 30
    goto :goto_2

    .line 31
    :cond_1
    :goto_0
    iget-object v0, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    .line 36
    :goto_1
    monitor-exit p0

    .line 37
    return-void

    .line 38
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    throw p1
.end method

.method public static d(Lmq0;I)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lmq0;->c:Z

    .line 3
    .line 4
    if-nez v0, :cond_4

    .line 5
    .line 6
    iget v0, p0, Lmq0;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    if-gt p1, v0, :cond_0

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-void

    .line 12
    :cond_0
    :try_start_1
    iput p1, p0, Lmq0;->a:I

    .line 13
    .line 14
    iget-object p1, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_3

    .line 25
    .line 26
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    .line 31
    .line 32
    iget-object v1, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 33
    .line 34
    iget v2, v0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 35
    .line 36
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 41
    .line 42
    if-eqz v1, :cond_2

    .line 43
    .line 44
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    iget v2, p0, Lmq0;->a:I

    .line 49
    .line 50
    if-ge v1, v2, :cond_1

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :catchall_0
    move-exception p1

    .line 54
    goto :goto_2

    .line 55
    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, v0}, Lmq0;->g(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_3
    monitor-exit p0

    .line 63
    return-void

    .line 64
    :cond_4
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 65
    .line 66
    const-string v0, "Setting buffer size of a bufferless pool is not allowed"

    .line 67
    .line 68
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw p1

    .line 72
    :goto_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 73
    throw p1
.end method


# virtual methods
.method public final e(I)Lorg/mozilla/gecko/media/Sample;
    .locals 3

    .line 1
    iget-object v0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 2
    .line 3
    iget v1, p0, Lmq0;->d:I

    .line 4
    .line 5
    add-int/lit8 v2, v1, 0x1

    .line 6
    .line 7
    iput v2, p0, Lmq0;->d:I

    .line 8
    .line 9
    :try_start_0
    new-instance v2, Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 10
    .line 11
    iget p0, p0, Lmq0;->a:I

    .line 12
    .line 13
    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    invoke-direct {v2, v1, p0}, Lorg/mozilla/gecko/mozglue/SharedMemory;-><init>(II)V

    .line 18
    .line 19
    .line 20
    new-instance p0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v2, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 26
    .line 27
    invoke-virtual {v0, v1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->d()Lorg/mozilla/gecko/media/Sample;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    iput v1, p0, Lorg/mozilla/gecko/media/Sample;->c:I
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    .line 36
    return-object p0

    .line 37
    :catch_0
    move-exception p0

    .line 38
    goto :goto_0

    .line 39
    :catch_1
    move-exception p0

    .line 40
    :goto_0
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 41
    .line 42
    .line 43
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 44
    .line 45
    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    .line 46
    .line 47
    .line 48
    throw p1
.end method

.method public final declared-synchronized f()V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const/4 v2, 0x0

    .line 9
    move v3, v2

    .line 10
    :goto_0
    if-ge v3, v1, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    add-int/lit8 v3, v3, 0x1

    .line 17
    .line 18
    check-cast v4, Lorg/mozilla/gecko/media/Sample;

    .line 19
    .line 20
    invoke-virtual {p0, v4}, Lmq0;->g(Lorg/mozilla/gecko/media/Sample;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    goto :goto_3

    .line 26
    :cond_0
    iget-object v0, p0, Lmq0;->b:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 29
    .line 30
    .line 31
    :goto_1
    iget-object v0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 32
    .line 33
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 34
    .line 35
    .line 36
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    iget-object v1, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 38
    .line 39
    if-ge v2, v0, :cond_4

    .line 40
    .line 41
    :try_start_1
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    check-cast v0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 46
    .line 47
    iget-object v1, v0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 48
    .line 49
    if-eqz v1, :cond_3

    .line 50
    .line 51
    iget-object v3, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    if-eqz v3, :cond_2

    .line 55
    .line 56
    invoke-virtual {v1}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 57
    .line 58
    .line 59
    iget-object v3, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    .line 61
    if-eqz v3, :cond_1

    .line 62
    .line 63
    :try_start_2
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :catch_0
    move-exception v3

    .line 68
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 69
    .line 70
    .line 71
    :goto_2
    iput-object v4, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 72
    .line 73
    :cond_1
    iget-object v3, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 74
    .line 75
    if-eqz v3, :cond_2

    .line 76
    .line 77
    invoke-virtual {v3}, Landroid/os/MemoryFile;->close()V

    .line 78
    .line 79
    .line 80
    iput-object v4, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 81
    .line 82
    :cond_2
    iput-object v4, v0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 83
    .line 84
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_4
    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 88
    .line 89
    .line 90
    monitor-exit p0

    .line 91
    return-void

    .line 92
    :goto_3
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 93
    throw v0
.end method

.method public final finalize()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lmq0;->f()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final g(Lorg/mozilla/gecko/media/Sample;)V
    .locals 4

    .line 1
    iget v0, p1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-eq v0, v1, :cond_3

    .line 5
    .line 6
    iget-object p0, p0, Lmq0;->e:Landroid/util/SparseArray;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 13
    .line 14
    iget-object v1, v0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 15
    .line 16
    if-eqz v1, :cond_2

    .line 17
    .line 18
    iget-object v2, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    if-eqz v2, :cond_1

    .line 22
    .line 23
    invoke-virtual {v1}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 24
    .line 25
    .line 26
    iget-object v2, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 27
    .line 28
    if-eqz v2, :cond_0

    .line 29
    .line 30
    :try_start_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catch_0
    move-exception v2

    .line 35
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 36
    .line 37
    .line 38
    :goto_0
    iput-object v3, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 39
    .line 40
    :cond_0
    iget-object v2, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 41
    .line 42
    if-eqz v2, :cond_1

    .line 43
    .line 44
    invoke-virtual {v2}, Landroid/os/MemoryFile;->close()V

    .line 45
    .line 46
    .line 47
    iput-object v3, v1, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 48
    .line 49
    :cond_1
    iput-object v3, v0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 50
    .line 51
    :cond_2
    iget v0, p1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 52
    .line 53
    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->delete(I)V

    .line 54
    .line 55
    .line 56
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V

    .line 57
    .line 58
    .line 59
    return-void
.end method
