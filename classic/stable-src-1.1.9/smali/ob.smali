.class public final Lob;
.super Lb;


# instance fields
.field public final synthetic n:I


# direct methods
.method public synthetic constructor <init>(Lc0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lob;->n:I

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lb;-><init>(Lc0;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public p()Lv;
    .locals 1

    .line 1
    iget v0, p0, Lob;->n:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Lb;->p()Lv;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :pswitch_0
    return-object p0

    .line 11
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public q()Lv;
    .locals 1

    .line 1
    iget v0, p0, Lob;->n:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Lb;->q()Lv;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :pswitch_0
    return-object p0

    .line 11
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
