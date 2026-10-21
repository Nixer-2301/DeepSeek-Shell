.class public final Lt61;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lsc;


# instance fields
.field public final c:Lzz;

.field public final j:Ln4;

.field public k:Lu20;

.field public l:Ljava/util/Set;

.field public m:Z

.field public final synthetic n:Lg00;


# direct methods
.method public constructor <init>(Lg00;Lzz;Ln4;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lt61;->n:Lg00;

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lt61;->k:Lu20;

    .line 11
    .line 12
    iput-object p1, p0, Lt61;->l:Ljava/util/Set;

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lt61;->m:Z

    .line 16
    .line 17
    iput-object p2, p0, Lt61;->c:Lzz;

    .line 18
    .line 19
    iput-object p3, p0, Lt61;->j:Ln4;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final a(Lyi;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lt61;->n:Lg00;

    .line 2
    .line 3
    iget-object v0, v0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    iget-object p0, p0, Lt61;->j:Ln4;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lr61;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lr61;->n(Lyi;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final k(Lyi;)V
    .locals 2

    .line 1
    new-instance v0, Ll2;

    .line 2
    .line 3
    const/16 v1, 0xb

    .line 4
    .line 5
    invoke-direct {v0, v1, p0, p1}, Ll2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lt61;->n:Lg00;

    .line 9
    .line 10
    iget-object p0, p0, Lg00;->u:Lt71;

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method
