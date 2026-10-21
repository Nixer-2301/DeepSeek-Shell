.class Lorg/mozilla/geckoview/WebNotificationAction$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebNotificationAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/WebNotificationAction;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 8
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotificationAction$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotificationAction;

    move-result-object p0

    return-object p0
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotificationAction;
    .locals 1

    .line 1
    new-instance p0, Lorg/mozilla/geckoview/WebNotificationAction;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/WebNotificationAction;-><init>(Landroid/os/Parcel;I)V

    .line 5
    .line 6
    .line 7
    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotificationAction$1;->newArray(I)[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/WebNotificationAction;
    .locals 0

    .line 6
    new-array p0, p1, [Lorg/mozilla/geckoview/WebNotificationAction;

    return-object p0
.end method
