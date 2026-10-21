.class public final Ld9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final d:Ld9;


# instance fields
.field public final a:J

.field public final b:Lzx0;

.field public final c:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc9;

    .line 2
    .line 3
    invoke-direct {v0}, Lc9;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lc9;->a()Ld9;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Ld9;->d:Ld9;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lc9;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p1, Lc9;->a:J

    .line 5
    .line 6
    iput-wide v0, p0, Ld9;->a:J

    .line 7
    .line 8
    iget-object v0, p1, Lc9;->b:Lzx0;

    .line 9
    .line 10
    iput-object v0, p0, Ld9;->b:Lzx0;

    .line 11
    .line 12
    iget-object p1, p1, Lc9;->c:Ljava/lang/Object;

    .line 13
    .line 14
    iput-object p1, p0, Ld9;->c:Ljava/lang/Object;

    .line 15
    .line 16
    return-void
.end method
