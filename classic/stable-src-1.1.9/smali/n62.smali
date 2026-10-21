.class public final synthetic Ln62;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo13;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Ln62;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Ln62;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Lg23;
    .locals 2

    .line 1
    iget v0, p0, Ln62;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Ln62;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/io/IOException;

    .line 9
    .line 10
    check-cast p1, Ljava/io/IOException;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 13
    .line 14
    .line 15
    throw p0

    .line 16
    :pswitch_0
    check-cast p0, Lbh2;

    .line 17
    .line 18
    check-cast p1, Llj2;

    .line 19
    .line 20
    iget-object p0, p0, Lbh2;->e:Lh5;

    .line 21
    .line 22
    invoke-virtual {p0}, Lh5;->l()Lx03;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :pswitch_1
    check-cast p0, Ls52;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Ls52;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    :pswitch_2
    check-cast p0, Lpb2;

    .line 39
    .line 40
    check-cast p1, Ljava/lang/Void;

    .line 41
    .line 42
    iget-object p0, p0, Lpb2;->d:Lwp2;

    .line 43
    .line 44
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    check-cast p0, Lg23;

    .line 49
    .line 50
    invoke-static {p0}, Lnm2;->d(Lg23;)Lg23;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :pswitch_3
    check-cast p0, Liw1;

    .line 56
    .line 57
    check-cast p1, Lqa2;

    .line 58
    .line 59
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    new-instance v0, Leq1;

    .line 63
    .line 64
    const/4 v1, 0x1

    .line 65
    invoke-direct {v0, v1, p0, p1}, Leq1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    iget-object p0, p0, Liw1;->j:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast p0, Lhy1;

    .line 71
    .line 72
    invoke-virtual {p0}, Lhy1;->a()Lk23;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    new-instance p1, Lo23;

    .line 77
    .line 78
    invoke-direct {p1, v0}, Lo23;-><init>(Ljava/util/concurrent/Callable;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 82
    .line 83
    .line 84
    return-object p1

    .line 85
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
