.class public final synthetic Lxo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lm5;


# direct methods
.method public synthetic constructor <init>(ILm5;)V
    .locals 0

    .line 1
    iput p1, p0, Lxo;->c:I

    .line 2
    .line 3
    iput-object p2, p0, Lxo;->j:Lm5;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget v0, p0, Lxo;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lxo;->j:Lm5;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lm5;->k:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lyo;

    .line 11
    .line 12
    iget-object p0, p0, Lyo;->i:Ld21;

    .line 13
    .line 14
    invoke-interface {p0}, Ld21;->b()V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    iget-object p0, p0, Lm5;->k:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Lyo;

    .line 21
    .line 22
    iget-object p0, p0, Lyo;->i:Ld21;

    .line 23
    .line 24
    invoke-interface {p0}, Ld21;->a()V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    nop

    .line 29
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
