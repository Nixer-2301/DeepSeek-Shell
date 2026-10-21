.class public final synthetic Lhu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:I


# direct methods
.method public synthetic constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lhu;->c:I

    .line 5
    .line 6
    iput p2, p0, Lhu;->j:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lhu;->j:I

    .line 2
    .line 3
    check-cast p1, Lpk0;

    .line 4
    .line 5
    iget p0, p0, Lhu;->c:I

    .line 6
    .line 7
    invoke-interface {p1, p0, v0}, Lpk0;->onSurfaceSizeChanged(II)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
