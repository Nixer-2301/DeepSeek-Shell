.class public final Lorg/mozilla/gecko/gfx/GeckoSurface;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/gfx/GeckoSurface;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public c:Landroid/view/Surface;

.field public j:J

.field public k:Z

.field public volatile l:Z

.field public m:Z

.field public volatile n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lfq1;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->m:Z

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    iput-boolean v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->n:Z

    .line 9
    .line 10
    new-instance v1, Landroid/view/Surface;

    .line 11
    .line 12
    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 16
    .line 17
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->getHandle()J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    iput-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->j:J

    .line 22
    .line 23
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->isSingleBuffer()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->k:Z

    .line 28
    .line 29
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->l:Z

    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->n:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->n:Z

    .line 8
    .line 9
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->m:Z

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    iget-object p0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/view/Surface;->release()V

    .line 16
    .line 17
    .line 18
    :cond_1
    :goto_0
    return-void
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public getAvailable()Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->l:Z

    .line 2
    .line 3
    return p0
.end method

.method public getHandle()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->j:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 2
    .line 3
    return-object p0
.end method

.method public isReleased()Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->n:Z

    .line 2
    .line 3
    return p0
.end method

.method public setAvailable(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->l:Z

    .line 2
    .line 3
    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 4
    .line 5
    .line 6
    and-int/lit8 p2, p2, 0x1

    .line 7
    .line 8
    if-nez p2, :cond_0

    .line 9
    .line 10
    iget-object p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/view/Surface;->release()V

    .line 13
    .line 14
    .line 15
    :cond_0
    const/4 p2, 0x0

    .line 16
    iput-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->m:Z

    .line 17
    .line 18
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->j:J

    .line 19
    .line 20
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 21
    .line 22
    .line 23
    iget-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->k:Z

    .line 24
    .line 25
    int-to-byte p2, p2

    .line 26
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 27
    .line 28
    .line 29
    iget-boolean p0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->l:Z

    .line 30
    .line 31
    int-to-byte p0, p0

    .line 32
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByte(B)V

    .line 33
    .line 34
    .line 35
    return-void
.end method
