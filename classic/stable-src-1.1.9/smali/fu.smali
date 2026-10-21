.class public final synthetic Lfu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ldk0;


# direct methods
.method public synthetic constructor <init>(Ldk0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lfu;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lfu;->j:Ldk0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lfu;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lfu;->j:Ldk0;

    .line 4
    .line 5
    check-cast p1, Lpk0;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Ldk0;->i:Lgz0;

    .line 11
    .line 12
    iget-object p0, p0, Lgz0;->l:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Liz0;

    .line 15
    .line 16
    invoke-interface {p1, p0}, Lpk0;->onTracksChanged(Liz0;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    iget-object p0, p0, Ldk0;->f:Lzt;

    .line 21
    .line 22
    invoke-interface {p1, p0}, Lpk0;->onPlayerError(Lck0;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_1
    iget-object p0, p0, Ldk0;->f:Lzt;

    .line 27
    .line 28
    invoke-interface {p1, p0}, Lpk0;->onPlayerErrorChanged(Lck0;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_2
    iget-object p0, p0, Ldk0;->o:Lfk0;

    .line 33
    .line 34
    invoke-interface {p1, p0}, Lpk0;->onPlaybackParametersChanged(Lfk0;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_3
    invoke-virtual {p0}, Ldk0;->l()Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    invoke-interface {p1, p0}, Lpk0;->onIsPlayingChanged(Z)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :pswitch_4
    iget p0, p0, Ldk0;->n:I

    .line 47
    .line 48
    invoke-interface {p1, p0}, Lpk0;->onPlaybackSuppressionReasonChanged(I)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :pswitch_5
    iget-boolean v0, p0, Ldk0;->l:Z

    .line 53
    .line 54
    iget p0, p0, Ldk0;->m:I

    .line 55
    .line 56
    invoke-interface {p1, v0, p0}, Lpk0;->onPlayWhenReadyChanged(ZI)V

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :pswitch_6
    iget p0, p0, Ldk0;->e:I

    .line 61
    .line 62
    invoke-interface {p1, p0}, Lpk0;->onPlaybackStateChanged(I)V

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_7
    iget-boolean v0, p0, Ldk0;->l:Z

    .line 67
    .line 68
    iget p0, p0, Ldk0;->e:I

    .line 69
    .line 70
    invoke-interface {p1, v0, p0}, Lpk0;->onPlayerStateChanged(ZI)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_8
    iget-boolean v0, p0, Ldk0;->g:Z

    .line 75
    .line 76
    invoke-interface {p1, v0}, Lpk0;->onLoadingChanged(Z)V

    .line 77
    .line 78
    .line 79
    iget-boolean p0, p0, Ldk0;->g:Z

    .line 80
    .line 81
    invoke-interface {p1, p0}, Lpk0;->onIsLoadingChanged(Z)V

    .line 82
    .line 83
    .line 84
    return-void

    .line 85
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
