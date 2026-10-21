.class public final Lj41;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:Lh8;


# instance fields
.field public final a:Lk41;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lh8;

    .line 2
    .line 3
    const/16 v1, 0xf

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lh8;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lj41;->c:Lh8;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Lk41;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lj41;->a:Lk41;

    .line 5
    .line 6
    iput p2, p0, Lj41;->b:I

    .line 7
    .line 8
    return-void
.end method
