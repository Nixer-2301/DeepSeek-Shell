.class public final Lrx0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/webrtc/VideoFrame$Buffer;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:Landroid/graphics/Matrix;

.field public final e:Landroid/os/Handler;

.field public final f:Lk9;

.field public final g:Lm5;

.field public final h:Lqx0;


# direct methods
.method public constructor <init>(IIILandroid/graphics/Matrix;Landroid/os/Handler;Lk9;Lqx0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lrx0;->a:I

    .line 5
    .line 6
    iput p2, p0, Lrx0;->b:I

    .line 7
    .line 8
    iput p3, p0, Lrx0;->c:I

    .line 9
    .line 10
    iput-object p4, p0, Lrx0;->d:Landroid/graphics/Matrix;

    .line 11
    .line 12
    iput-object p5, p0, Lrx0;->e:Landroid/os/Handler;

    .line 13
    .line 14
    iput-object p6, p0, Lrx0;->f:Lk9;

    .line 15
    .line 16
    new-instance p1, Lm5;

    .line 17
    .line 18
    new-instance p2, Lnw0;

    .line 19
    .line 20
    invoke-direct {p2, p0, p7}, Lnw0;-><init>(Lrx0;Lqx0;)V

    .line 21
    .line 22
    .line 23
    invoke-direct {p1, p2}, Lm5;-><init>(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lrx0;->g:Lm5;

    .line 27
    .line 28
    iput-object p7, p0, Lrx0;->h:Lqx0;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lrx0;->h:Lqx0;

    .line 2
    .line 3
    invoke-interface {v0}, Lqx0;->onRelease()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lrx0;->g:Lm5;

    .line 7
    .line 8
    invoke-virtual {p0}, Lm5;->v()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final b()I
    .locals 0

    .line 1
    iget p0, p0, Lrx0;->b:I

    .line 2
    .line 3
    return p0
.end method

.method public final c()Lorg/webrtc/JavaI420Buffer;
    .locals 2

    .line 1
    new-instance v0, Lb60;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, Lb60;-><init>(Ljava/lang/Object;I)V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lrx0;->e:Landroid/os/Handler;

    .line 8
    .line 9
    invoke-static {p0, v0}, Lzc2;->b(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Lorg/webrtc/JavaI420Buffer;

    .line 14
    .line 15
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lrx0;->a:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()V
    .locals 1

    .line 1
    iget-object v0, p0, Lrx0;->h:Lqx0;

    .line 2
    .line 3
    invoke-interface {v0}, Lqx0;->l()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lrx0;->g:Lm5;

    .line 7
    .line 8
    invoke-virtual {p0}, Lm5;->w()V

    .line 9
    .line 10
    .line 11
    return-void
.end method
