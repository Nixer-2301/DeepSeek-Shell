.class public final Lot2;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lot2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:[Lfn2;

.field public final j:Lk42;

.field public final k:Lk42;

.field public final l:Ljava/lang/String;

.field public final m:F

.field public final n:Ljava/lang/String;

.field public final o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lal2;

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lal2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lot2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>([Lfn2;Lk42;Lk42;Ljava/lang/String;FLjava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lot2;->c:[Lfn2;

    .line 5
    .line 6
    iput-object p2, p0, Lot2;->j:Lk42;

    .line 7
    .line 8
    iput-object p3, p0, Lot2;->k:Lk42;

    .line 9
    .line 10
    iput-object p4, p0, Lot2;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput p5, p0, Lot2;->m:F

    .line 13
    .line 14
    iput-object p6, p0, Lot2;->n:Ljava/lang/String;

    .line 15
    .line 16
    iput-boolean p7, p0, Lot2;->o:Z

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, v0}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x2

    .line 8
    iget-object v2, p0, Lot2;->c:[Lfn2;

    .line 9
    .line 10
    invoke-static {p1, v1, v2, p2}, Lnb2;->h(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x3

    .line 14
    iget-object v2, p0, Lot2;->j:Lk42;

    .line 15
    .line 16
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 17
    .line 18
    .line 19
    iget-object v1, p0, Lot2;->k:Lk42;

    .line 20
    .line 21
    const/4 v2, 0x4

    .line 22
    invoke-static {p1, v2, v1, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 23
    .line 24
    .line 25
    const/4 p2, 0x5

    .line 26
    iget-object v1, p0, Lot2;->l:Ljava/lang/String;

    .line 27
    .line 28
    invoke-static {p1, p2, v1}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const/4 p2, 0x6

    .line 32
    invoke-static {p1, p2, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 33
    .line 34
    .line 35
    iget p2, p0, Lot2;->m:F

    .line 36
    .line 37
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 38
    .line 39
    .line 40
    const/4 p2, 0x7

    .line 41
    iget-object v1, p0, Lot2;->n:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p1, p2, v1}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const/16 p2, 0x8

    .line 47
    .line 48
    invoke-static {p1, p2, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 49
    .line 50
    .line 51
    iget-boolean p0, p0, Lot2;->o:Z

    .line 52
    .line 53
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    .line 55
    .line 56
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 57
    .line 58
    .line 59
    return-void
.end method
