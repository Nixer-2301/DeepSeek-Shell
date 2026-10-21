.class public abstract La30;
.super Landroid/os/Binder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lb30;


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3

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
    const-string v1, "org.mozilla.gecko.media.ICodecCallbacks"

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    if-eq p1, v0, :cond_8

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    if-eq p1, v1, :cond_7

    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    const/4 v2, 0x0

    .line 21
    if-eq p1, v1, :cond_5

    .line 22
    .line 23
    const/4 v1, 0x4

    .line 24
    if-eq p1, v1, :cond_3

    .line 25
    .line 26
    const/4 v1, 0x5

    .line 27
    if-eq p1, v1, :cond_1

    .line 28
    .line 29
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    return p0

    .line 34
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    if-eqz p1, :cond_2

    .line 39
    .line 40
    move p1, v0

    .line 41
    goto :goto_0

    .line 42
    :cond_2
    const/4 p1, 0x0

    .line 43
    :goto_0
    check-cast p0, Lorg/mozilla/gecko/media/a;

    .line 44
    .line 45
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/a;->h(Z)V

    .line 46
    .line 47
    .line 48
    return v0

    .line 49
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 50
    .line 51
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 52
    .line 53
    .line 54
    move-result p3

    .line 55
    if-eqz p3, :cond_4

    .line 56
    .line 57
    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    :cond_4
    check-cast v2, Lorg/mozilla/gecko/media/Sample;

    .line 62
    .line 63
    check-cast p0, Lorg/mozilla/gecko/media/a;

    .line 64
    .line 65
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/media/a;->B(Lorg/mozilla/gecko/media/Sample;)V

    .line 66
    .line 67
    .line 68
    return v0

    .line 69
    :cond_5
    sget-object p1, Lmw;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 70
    .line 71
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 72
    .line 73
    .line 74
    move-result p3

    .line 75
    if-eqz p3, :cond_6

    .line 76
    .line 77
    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    :cond_6
    check-cast v2, Lmw;

    .line 82
    .line 83
    check-cast p0, Lorg/mozilla/gecko/media/a;

    .line 84
    .line 85
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/media/a;->y(Lmw;)V

    .line 86
    .line 87
    .line 88
    return v0

    .line 89
    :cond_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 90
    .line 91
    .line 92
    move-result-wide p1

    .line 93
    check-cast p0, Lorg/mozilla/gecko/media/a;

    .line 94
    .line 95
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/a;->e(J)V

    .line 96
    .line 97
    .line 98
    return v0

    .line 99
    :cond_8
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 100
    .line 101
    .line 102
    move-result-wide p1

    .line 103
    check-cast p0, Lorg/mozilla/gecko/media/a;

    .line 104
    .line 105
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/a;->w(J)V

    .line 106
    .line 107
    .line 108
    return v0
.end method
