.class public final Lhx;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/location/LocationListener;


# virtual methods
.method public final onLocationChanged(Landroid/location/Location;)V
    .locals 12

    .line 1
    invoke-virtual {p1}, Landroid/location/Location;->hasAltitude()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    :goto_0
    move-wide v6, v0

    .line 12
    goto :goto_1

    .line 13
    :cond_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :goto_1
    invoke-virtual {p1}, Landroid/location/Location;->hasAccuracy()Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 21
    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    move v8, p0

    .line 29
    goto :goto_2

    .line 30
    :cond_1
    move v8, v0

    .line 31
    :goto_2
    invoke-virtual {p1}, Landroid/location/Location;->hasVerticalAccuracy()Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-eqz p0, :cond_2

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    move v9, p0

    .line 42
    goto :goto_3

    .line 43
    :cond_2
    move v9, v0

    .line 44
    :goto_3
    invoke-virtual {p1}, Landroid/location/Location;->hasSpeed()Z

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    if-eqz p0, :cond_3

    .line 49
    .line 50
    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    move v11, p0

    .line 55
    goto :goto_4

    .line 56
    :cond_3
    move v11, v0

    .line 57
    :goto_4
    invoke-virtual {p1}, Landroid/location/Location;->hasBearing()Z

    .line 58
    .line 59
    .line 60
    move-result p0

    .line 61
    if-eqz p0, :cond_4

    .line 62
    .line 63
    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    :cond_4
    move v10, v0

    .line 68
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    .line 69
    .line 70
    .line 71
    move-result-wide v2

    .line 72
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    .line 73
    .line 74
    .line 75
    move-result-wide v4

    .line 76
    invoke-static/range {v2 .. v11}, Lorg/mozilla/gecko/GeckoAppShell;->onLocationChanged(DDDFFFF)V

    .line 77
    .line 78
    .line 79
    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 1
    return-void
.end method
