.class public final Ldw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Lsr;

.field public final synthetic b:Landroid/os/Handler;

.field public final synthetic c:Lk9;


# direct methods
.method public constructor <init>(Lsr;Landroid/os/Handler;Lk9;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ldw0;->a:Lsr;

    .line 5
    .line 6
    iput-object p2, p0, Ldw0;->b:Landroid/os/Handler;

    .line 7
    .line 8
    iput-object p3, p0, Ldw0;->c:Lk9;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Lew0;

    .line 2
    .line 3
    iget-object v1, p0, Ldw0;->a:Lsr;

    .line 4
    .line 5
    iget-object v2, p0, Ldw0;->b:Landroid/os/Handler;

    .line 6
    .line 7
    iget-object p0, p0, Ldw0;->c:Lk9;

    .line 8
    .line 9
    invoke-direct {v0, v1, v2, p0}, Lew0;-><init>(Lsr;Landroid/os/Handler;Lk9;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-object v0

    .line 13
    :catch_0
    move-exception p0

    .line 14
    const-string v0, "SurfaceTextureHelper"

    .line 15
    .line 16
    const-string v1, "VideoCaptureAndroidSurfaceTextureHelper create failure"

    .line 17
    .line 18
    invoke-static {v0, v1, p0}, Lorg/webrtc/Logging;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method
