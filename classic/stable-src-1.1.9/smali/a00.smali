.class public final La00;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:La00;


# instance fields
.field public final a:Luf0;

.field public final b:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Luf0;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, Luf0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    new-instance v2, La00;

    .line 12
    .line 13
    invoke-direct {v2, v0, v1}, La00;-><init>(Luf0;Landroid/os/Looper;)V

    .line 14
    .line 15
    .line 16
    sput-object v2, La00;->c:La00;

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>(Luf0;Landroid/os/Looper;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La00;->a:Luf0;

    .line 5
    .line 6
    iput-object p2, p0, La00;->b:Landroid/os/Looper;

    .line 7
    .line 8
    return-void
.end method
