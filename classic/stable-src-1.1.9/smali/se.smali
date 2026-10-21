.class public final synthetic Lse;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lte;

.field public final synthetic k:[B


# direct methods
.method public synthetic constructor <init>(Lte;[BI)V
    .locals 0

    .line 1
    iput p3, p0, Lse;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lse;->j:Lte;

    .line 4
    .line 5
    iput-object p2, p0, Lse;->k:[B

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lse;->c:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iget-object v2, p0, Lse;->k:[B

    .line 5
    .line 6
    iget-object p0, p0, Lse;->j:Lte;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lte;->a:Lue;

    .line 12
    .line 13
    iget v0, p0, Lue;->i:I

    .line 14
    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    iget-object p0, p0, Lue;->f:Landroid/hardware/Camera;

    .line 18
    .line 19
    invoke-virtual {p0, v2}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-void

    .line 23
    :pswitch_0
    iget-object v0, p0, Lte;->a:Lue;

    .line 24
    .line 25
    iget-object v0, v0, Lue;->a:Landroid/os/Handler;

    .line 26
    .line 27
    new-instance v3, Lse;

    .line 28
    .line 29
    invoke-direct {v3, p0, v2, v1}, Lse;-><init>(Lte;[BI)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
