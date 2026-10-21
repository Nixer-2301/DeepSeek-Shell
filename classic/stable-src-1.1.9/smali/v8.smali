.class public final Lv8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z

.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lu8;

    .line 2
    .line 3
    invoke-direct {v0}, Lu8;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lu8;->a()Lv8;

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lu8;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p1, Lu8;->a:Z

    .line 5
    .line 6
    iput-boolean v0, p0, Lv8;->a:Z

    .line 7
    .line 8
    iget-boolean v0, p1, Lu8;->b:Z

    .line 9
    .line 10
    iput-boolean v0, p0, Lv8;->b:Z

    .line 11
    .line 12
    iget-boolean v0, p1, Lu8;->c:Z

    .line 13
    .line 14
    iput-boolean v0, p0, Lv8;->c:Z

    .line 15
    .line 16
    iget p1, p1, Lu8;->d:I

    .line 17
    .line 18
    iput p1, p0, Lv8;->d:I

    .line 19
    .line 20
    return-void
.end method
