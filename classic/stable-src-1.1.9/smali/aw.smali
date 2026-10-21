.class public final Law;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final d:Ly62;


# instance fields
.field public final a:Lcs;

.field public b:I

.field public final c:Lkn;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ly62;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-direct {v0, v1}, Ly62;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Law;->d:Ly62;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lcs;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Law;->b:I

    .line 6
    .line 7
    new-instance v0, Lkn;

    .line 8
    .line 9
    invoke-direct {v0}, Lkn;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Law;->c:Lkn;

    .line 13
    .line 14
    iput-object p1, p0, Law;->a:Lcs;

    .line 15
    .line 16
    return-void
.end method
