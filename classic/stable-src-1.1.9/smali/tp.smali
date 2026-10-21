.class public final Ltp;
.super Let;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lpb0;Lpb0;I)V
    .locals 0

    .line 1
    iput p3, p0, Ltp;->c:I

    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Let;-><init>(Lpb0;Lpb0;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    .line 1
    iget p0, p0, Ltp;->c:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const/16 p0, 0xb

    .line 7
    .line 8
    return p0

    .line 9
    :pswitch_0
    const/16 p0, 0xa

    .line 10
    .line 11
    return p0

    .line 12
    :pswitch_1
    const/4 p0, 0x4

    .line 13
    return p0

    .line 14
    :pswitch_2
    const/4 p0, 0x3

    .line 15
    return p0

    .line 16
    nop

    .line 17
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
