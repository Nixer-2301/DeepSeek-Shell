.class public final Lqg2;
.super Lp61;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic j:I

.field public final synthetic k:Lyw0;


# direct methods
.method public constructor <init>(Ljv;Lyw0;I)V
    .locals 0

    .line 1
    iput p3, p0, Lqg2;->j:I

    .line 2
    .line 3
    iput-object p2, p0, Lqg2;->k:Lyw0;

    .line 4
    .line 5
    const-string p1, "com.google.android.gms.fido.fido2.internal.privileged.IFido2PrivilegedCallbacks"

    .line 6
    .line 7
    const/4 p2, 0x2

    .line 8
    invoke-direct {p0, p1, p2}, Lp61;-><init>(Ljava/lang/String;I)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final N(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 2

    .line 1
    const/4 p3, 0x1

    .line 2
    if-ne p1, p3, :cond_0

    .line 3
    .line 4
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 5
    .line 6
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 11
    .line 12
    sget-object v0, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 13
    .line 14
    invoke-static {p2, v0}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Landroid/app/PendingIntent;

    .line 19
    .line 20
    sget-object v1, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 21
    .line 22
    invoke-static {p2, v1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Lo4;

    .line 27
    .line 28
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 29
    .line 30
    .line 31
    iget p2, p0, Lqg2;->j:I

    .line 32
    .line 33
    iget-object p0, p0, Lqg2;->k:Lyw0;

    .line 34
    .line 35
    packed-switch p2, :pswitch_data_0

    .line 36
    .line 37
    .line 38
    invoke-static {p1, v0, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :pswitch_0
    invoke-static {p1, v0, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 43
    .line 44
    .line 45
    :goto_0
    return p3

    .line 46
    :cond_0
    const/4 p0, 0x0

    .line 47
    return p0

    .line 48
    nop

    .line 49
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
