.class public final Lsy;
.super Luy;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static p:I


# instance fields
.field public n:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

.field public final o:I


# direct methods
.method public constructor <init>(Lls0;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    invoke-direct {p0, p1, v0}, Luy;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 4
    .line 5
    .line 6
    sget p1, Lsy;->p:I

    .line 7
    .line 8
    if-nez p1, :cond_0

    .line 9
    .line 10
    add-int/lit8 p1, p1, 0x1

    .line 11
    .line 12
    sput p1, Lsy;->p:I

    .line 13
    .line 14
    :cond_0
    sget p1, Lsy;->p:I

    .line 15
    .line 16
    add-int/lit8 v0, p1, 0x1

    .line 17
    .line 18
    sput v0, Lsy;->p:I

    .line 19
    .line 20
    iput p1, p0, Lsy;->o:I

    .line 21
    .line 22
    return-void
.end method
