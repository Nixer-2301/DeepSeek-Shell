.class public final synthetic Liu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lqk0;

.field public final synthetic k:Lqk0;


# direct methods
.method public synthetic constructor <init>(Lqk0;Lqk0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Liu;->c:I

    .line 5
    .line 6
    iput-object p1, p0, Liu;->j:Lqk0;

    .line 7
    .line 8
    iput-object p2, p0, Liu;->k:Lqk0;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Lpk0;

    .line 2
    .line 3
    iget v0, p0, Liu;->c:I

    .line 4
    .line 5
    invoke-interface {p1, v0}, Lpk0;->onPositionDiscontinuity(I)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Liu;->j:Lqk0;

    .line 9
    .line 10
    iget-object p0, p0, Liu;->k:Lqk0;

    .line 11
    .line 12
    invoke-interface {p1, v1, p0, v0}, Lpk0;->onPositionDiscontinuity(Lqk0;Lqk0;I)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
