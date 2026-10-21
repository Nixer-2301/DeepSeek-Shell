.class Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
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

    .line 24
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object p0

    return-object p0
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Ljava/lang/String;

    .line 14
    .line 15
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 16
    .line 17
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->readFromParcel(Landroid/os/Parcel;)V

    .line 21
    .line 22
    .line 23
    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;->newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 0

    .line 6
    new-array p0, p1, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    return-object p0
.end method
