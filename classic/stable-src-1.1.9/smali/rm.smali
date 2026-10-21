.class public final synthetic Lrm;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lg21;


# direct methods
.method public synthetic constructor <init>(Lg21;)V
    .locals 1

    .line 10
    const/4 v0, 0x1

    iput v0, p0, Lrm;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrm;->j:Lg21;

    return-void
.end method

.method public synthetic constructor <init>(Lx3;Lg21;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lrm;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p2, p0, Lrm;->j:Lg21;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, Lrm;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lrm;->j:Lg21;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Lpk0;

    .line 9
    .line 10
    invoke-interface {p1, p0}, Lpk0;->onVideoSizeChanged(Lg21;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p1, Ly3;

    .line 15
    .line 16
    check-cast p1, Lgd0;

    .line 17
    .line 18
    iget-object v0, p1, Lgd0;->p:La0;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    iget-object v1, v0, La0;->j:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Llw;

    .line 25
    .line 26
    iget v2, v1, Llw;->w:I

    .line 27
    .line 28
    const/4 v3, -0x1

    .line 29
    if-ne v2, v3, :cond_0

    .line 30
    .line 31
    invoke-virtual {v1}, Llw;->a()Lkw;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    iget v2, p0, Lg21;->a:I

    .line 36
    .line 37
    iput v2, v1, Lkw;->u:I

    .line 38
    .line 39
    iget v2, p0, Lg21;->b:I

    .line 40
    .line 41
    iput v2, v1, Lkw;->v:I

    .line 42
    .line 43
    new-instance v2, Llw;

    .line 44
    .line 45
    invoke-direct {v2, v1}, Llw;-><init>(Lkw;)V

    .line 46
    .line 47
    .line 48
    new-instance v1, La0;

    .line 49
    .line 50
    iget v3, v0, La0;->c:I

    .line 51
    .line 52
    iget-object v0, v0, La0;->k:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v0, Ljava/lang/String;

    .line 55
    .line 56
    invoke-direct {v1, v2, v3, v0}, La0;-><init>(Ljava/lang/Object;ILjava/io/Serializable;)V

    .line 57
    .line 58
    .line 59
    iput-object v1, p1, Lgd0;->p:La0;

    .line 60
    .line 61
    :cond_0
    iget p0, p0, Lg21;->a:I

    .line 62
    .line 63
    return-void

    .line 64
    nop

    .line 65
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
