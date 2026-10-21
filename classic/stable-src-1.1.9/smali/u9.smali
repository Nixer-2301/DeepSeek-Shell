.class public final synthetic Lu9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lu9;->c:J

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 4

    .line 1
    check-cast p1, Lxm;

    .line 2
    .line 3
    iget-object v0, p1, Lxm;->a:Lcn;

    .line 4
    .line 5
    iget-object v1, v0, Lcn;->j:Lxm;

    .line 6
    .line 7
    if-eq p1, v1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object p1, v0, Lcn;->n:Lup0;

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget-object p1, p1, Lup0;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Lac0;

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p1, Lac0;->b1:Z

    .line 20
    .line 21
    iget-object p1, p1, Lac0;->Q0:Lm5;

    .line 22
    .line 23
    iget-object v0, p1, Lm5;->j:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Landroid/os/Handler;

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    new-instance v1, Lg9;

    .line 30
    .line 31
    iget-wide v2, p0, Lu9;->c:J

    .line 32
    .line 33
    invoke-direct {v1, p1, v2, v3}, Lg9;-><init>(Lm5;J)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 37
    .line 38
    .line 39
    :cond_1
    :goto_0
    return-void
.end method
