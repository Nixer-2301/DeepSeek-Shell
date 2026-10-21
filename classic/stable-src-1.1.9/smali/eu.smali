.class public final synthetic Leu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, Leu;->c:I

    .line 2
    .line 3
    iput-object p3, p0, Leu;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iput p1, p0, Leu;->j:I

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Leu;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Leu;->k:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lzc0;

    .line 9
    .line 10
    iget p0, p0, Leu;->j:I

    .line 11
    .line 12
    check-cast p1, Lpk0;

    .line 13
    .line 14
    invoke-interface {p1, v0, p0}, Lpk0;->onMediaItemTransition(Lzc0;I)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    iget-object v0, p0, Leu;->k:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Ldk0;

    .line 21
    .line 22
    check-cast p1, Lpk0;

    .line 23
    .line 24
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 25
    .line 26
    iget p0, p0, Leu;->j:I

    .line 27
    .line 28
    invoke-interface {p1, v0, p0}, Lpk0;->onTimelineChanged(Lzx0;I)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
