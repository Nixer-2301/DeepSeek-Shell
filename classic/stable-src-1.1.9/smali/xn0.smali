.class public final Lxn0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Li70;


# instance fields
.field public final synthetic c:I

.field public final j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lxn0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lxn0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final c(Lk70;Le70;)V
    .locals 2

    .line 1
    iget v0, p0, Lxn0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lxn0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance p0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    check-cast v1, [Lqz;

    .line 14
    .line 15
    array-length p0, v1

    .line 16
    const/4 p1, 0x0

    .line 17
    const/4 p2, 0x0

    .line 18
    if-gtz p0, :cond_1

    .line 19
    .line 20
    array-length p0, v1

    .line 21
    if-gtz p0, :cond_0

    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    aget-object p0, v1, p2

    .line 25
    .line 26
    throw p1

    .line 27
    :cond_1
    aget-object p0, v1, p2

    .line 28
    .line 29
    throw p1

    .line 30
    :pswitch_0
    sget-object v0, Le70;->ON_CREATE:Le70;

    .line 31
    .line 32
    if-ne p2, v0, :cond_2

    .line 33
    .line 34
    invoke-interface {p1}, Lk70;->a()Ln70;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1, p0}, Ln70;->e(Lj70;)V

    .line 39
    .line 40
    .line 41
    check-cast v1, Llp;

    .line 42
    .line 43
    iget-object p0, v1, Llp;->k:Lup0;

    .line 44
    .line 45
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lor1;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 53
    .line 54
    const-string p1, "You can \'consumeRestoredStateForKey\' only after the corresponding component has moved to the \'CREATED\' state"

    .line 55
    .line 56
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p0

    .line 60
    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    .line 61
    .line 62
    const-string p1, "Next event must be ON_CREATE"

    .line 63
    .line 64
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    throw p0

    .line 68
    nop

    .line 69
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
