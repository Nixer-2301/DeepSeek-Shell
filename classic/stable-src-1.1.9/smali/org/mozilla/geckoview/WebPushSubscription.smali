.class public Lorg/mozilla/geckoview/WebPushSubscription;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/WebPushSubscription;",
            ">;"
        }
    .end annotation
.end field

.field private static final P256_PUBLIC_KEY_LENGTH:I = 0x41


# instance fields
.field public final appServerKey:[B

.field public final authSecret:[B

.field public final browserPublicKey:[B

.field public final endpoint:Ljava/lang/String;

.field public final scope:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebPushSubscription$1;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/WebPushSubscription$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/WebPushSubscription;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 78
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    const/16 v1, 0x41

    if-eqz v0, :cond_0

    .line 79
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 80
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 82
    :goto_0
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 83
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    const/16 v0, 0x10

    .line 84
    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 85
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/os/Parcel;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebPushSubscription;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B[B[B)V
    .locals 2

    .line 1
    const/16 v0, 0x41

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p3, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 15
    .line 16
    iput-object p4, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 17
    .line 18
    iput-object p5, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    if-eqz p3, :cond_2

    .line 22
    .line 23
    array-length p1, p3

    .line 24
    if-ne p1, v0, :cond_1

    .line 25
    .line 26
    invoke-static {p3, p4}, Ljava/util/Arrays;->equals([B[B)Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-nez p1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-string p1, "appServerKey and browserPublicKey must differ"

    .line 34
    .line 35
    invoke-static {p1}, Lw9;->i(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p0

    .line 39
    :cond_1
    const-string p1, "appServerKey should be %d bytes"

    .line 40
    .line 41
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    invoke-static {p1, p2}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    throw p0

    .line 49
    :cond_2
    :goto_0
    array-length p1, p4

    .line 50
    if-ne p1, v0, :cond_4

    .line 51
    .line 52
    array-length p1, p5

    .line 53
    const/16 p2, 0x10

    .line 54
    .line 55
    if-ne p1, p2, :cond_3

    .line 56
    .line 57
    return-void

    .line 58
    :cond_3
    const-string p1, "authSecret must be 128 bits"

    .line 59
    .line 60
    invoke-static {p1}, Lw9;->i(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    throw p0

    .line 64
    :cond_4
    const-string p1, "browserPublicKey should be %d bytes"

    .line 65
    .line 66
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-static {p1, p2}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    throw p0
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "scope"

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "endpoint"

    .line 15
    .line 16
    iget-object v2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 22
    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    const-string v2, "appServerKey"

    .line 26
    .line 27
    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 35
    .line 36
    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    const-string v2, "browserPublicKey"

    .line 41
    .line 42
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 46
    .line 47
    invoke-static {p0}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    const-string v1, "authSecret"

    .line 52
    .line 53
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 12
    .line 13
    if-eqz p2, :cond_0

    .line 14
    .line 15
    const/4 p2, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 p2, 0x0

    .line 18
    :goto_0
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 19
    .line 20
    .line 21
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 22
    .line 23
    if-eqz p2, :cond_1

    .line 24
    .line 25
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 26
    .line 27
    .line 28
    :cond_1
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 34
    .line 35
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 36
    .line 37
    .line 38
    return-void
.end method
