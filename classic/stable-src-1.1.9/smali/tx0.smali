.class public final Ltx0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Ltx0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Ltx0;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 1
    iget v0, p0, Ltx0;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Ltx0;->b:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Ldy2;

    .line 10
    .line 11
    sget-object v0, Lb70;->c:Lb70;

    .line 12
    .line 13
    iget-object p0, p0, Ldy2;->g:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Lb70;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :pswitch_0
    iget-object p0, p0, Ltx0;->b:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lmv2;

    .line 23
    .line 24
    sget-object v0, Lb70;->c:Lb70;

    .line 25
    .line 26
    iget-object p0, p0, Lmv2;->a:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v0, p0}, Lb70;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0

    .line 33
    :pswitch_1
    iget-object p0, p0, Ltx0;->b:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, Lvl2;

    .line 36
    .line 37
    sget-object v0, Lb70;->c:Lb70;

    .line 38
    .line 39
    iget-object p0, p0, Lvl2;->g:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v0, p0}, Lb70;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :pswitch_2
    iget-object p0, p0, Ltx0;->b:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast p0, Lqz0;

    .line 49
    .line 50
    iget-object v0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v0, Lbh2;

    .line 53
    .line 54
    iget-object v0, v0, Lbh2;->g:Ljava/lang/Object;

    .line 55
    .line 56
    monitor-enter v0

    .line 57
    :try_start_0
    iput-object v1, p0, Lqz0;->j:Ljava/lang/Object;

    .line 58
    .line 59
    monitor-exit v0

    .line 60
    return-object v1

    .line 61
    :catchall_0
    move-exception p0

    .line 62
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    throw p0

    .line 64
    :pswitch_3
    iget-object p0, p0, Ltx0;->b:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p0, Lbw0;

    .line 67
    .line 68
    invoke-virtual {p0}, Lbw0;->run()V

    .line 69
    .line 70
    .line 71
    return-object v1

    .line 72
    nop

    .line 73
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
