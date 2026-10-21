.class public final Llo0;
.super Landroid/os/Binder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ln30;


# instance fields
.field public final c:Lgy;


# direct methods
.method public constructor <init>(Lgy;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Llo0;->c:Lgy;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final onRejectPromise(ILjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lgy;->onRejectPromise(ILjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lgy;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionClosed(I[B)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lgy;->onSessionClosed(I[B)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionCreated(II[B[B)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2, p3, p4}, Lgy;->onSessionCreated(II[B[B)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionError([BLjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lgy;->onSessionError([BLjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionMessage([BI[B)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2, p3}, Lgy;->onSessionMessage([BI[B)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSessionUpdated(I[B)V
    .locals 0

    .line 1
    iget-object p0, p0, Llo0;->c:Lgy;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lgy;->onSessionUpdated(I[B)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lt p1, v0, :cond_0

    .line 3
    .line 4
    const v1, 0xffffff

    .line 5
    .line 6
    .line 7
    if-gt p1, v1, :cond_0

    .line 8
    .line 9
    const-string v1, "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks"

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0

    .line 22
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    invoke-virtual {p0, p1, p2}, Llo0;->onRejectPromise(ILjava/lang/String;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :pswitch_1
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    sget-object p3, Lorg/mozilla/gecko/media/SessionKeyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 39
    .line 40
    invoke-virtual {p2, p3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p2

    .line 44
    check-cast p2, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 45
    .line 46
    invoke-virtual {p0, p1, p2}, Llo0;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-virtual {p0, p1, p2}, Llo0;->onSessionError([BLjava/lang/String;)V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 67
    .line 68
    .line 69
    move-result p3

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0, p1, p3, p2}, Llo0;->onSessionMessage([BI[B)V

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    invoke-virtual {p0, p1, p2}, Llo0;->onSessionClosed(I[B)V

    .line 87
    .line 88
    .line 89
    goto :goto_0

    .line 90
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 91
    .line 92
    .line 93
    move-result p1

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 95
    .line 96
    .line 97
    move-result-object p2

    .line 98
    invoke-virtual {p0, p1, p2}, Llo0;->onSessionUpdated(I[B)V

    .line 99
    .line 100
    .line 101
    goto :goto_0

    .line 102
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 107
    .line 108
    .line 109
    move-result p3

    .line 110
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 111
    .line 112
    .line 113
    move-result-object p4

    .line 114
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-virtual {p0, p1, p3, p4, p2}, Llo0;->onSessionCreated(II[B[B)V

    .line 119
    .line 120
    .line 121
    :goto_0
    return v0

    .line 122
    nop

    .line 123
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
