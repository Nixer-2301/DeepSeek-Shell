.class public final Lfy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final c:J

.field public final j:I

.field public final k:I

.field public l:Z

.field public final m:Ljava/util/ArrayList;

.field public final n:[Lorg/mozilla/gecko/d;

.field public o:I


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;II)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    iput-wide v0, p0, Lfy;->c:J

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lfy;->l:Z

    .line 20
    .line 21
    iput-object p1, p0, Lfy;->m:Ljava/util/ArrayList;

    .line 22
    .line 23
    const/4 p1, 0x1

    .line 24
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    iput p1, p0, Lfy;->j:I

    .line 29
    .line 30
    iput p3, p0, Lfy;->k:I

    .line 31
    .line 32
    new-array p1, p3, [Lorg/mozilla/gecko/d;

    .line 33
    .line 34
    iput-object p1, p0, Lfy;->n:[Lorg/mozilla/gecko/d;

    .line 35
    .line 36
    iput v0, p0, Lfy;->o:I

    .line 37
    .line 38
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 1
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    move v2, v1

    .line 6
    :goto_0
    :try_start_0
    iget-object v3, p0, Lfy;->m:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    if-ge v2, v3, :cond_2

    .line 13
    .line 14
    iget-object v3, p0, Lfy;->m:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    check-cast v3, Ljava/lang/Thread;

    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    array-length v5, v4

    .line 27
    if-nez v5, :cond_0

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_0
    iget-object v5, p0, Lfy;->n:[Lorg/mozilla/gecko/d;

    .line 31
    .line 32
    iget v6, p0, Lfy;->o:I

    .line 33
    .line 34
    new-instance v7, Lorg/mozilla/gecko/d;

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    .line 37
    .line 38
    .line 39
    move-result-wide v8

    .line 40
    invoke-direct {v7, v8, v9, v4}, Lorg/mozilla/gecko/d;-><init>(J[Ljava/lang/StackTraceElement;)V

    .line 41
    .line 42
    .line 43
    aput-object v7, v5, v6

    .line 44
    .line 45
    iget v3, p0, Lfy;->o:I

    .line 46
    .line 47
    const/4 v4, 0x1

    .line 48
    add-int/2addr v3, v4

    .line 49
    iput v3, p0, Lfy;->o:I

    .line 50
    .line 51
    iget v5, p0, Lfy;->k:I

    .line 52
    .line 53
    if-ne v3, v5, :cond_1

    .line 54
    .line 55
    iput v1, p0, Lfy;->o:I

    .line 56
    .line 57
    iput-boolean v4, p0, Lfy;->l:Z

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :catchall_0
    move-exception p0

    .line 61
    goto :goto_2

    .line 62
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_2
    monitor-exit v0

    .line 66
    return-void

    .line 67
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    throw p0
.end method
