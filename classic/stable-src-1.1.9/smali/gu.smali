.class public final synthetic Lgu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ld80;
.implements Lc80;


# instance fields
.field public final synthetic c:Lqu;


# direct methods
.method public synthetic constructor <init>(Lqu;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lgu;->c:Lqu;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Lvv;)V
    .locals 1

    .line 1
    check-cast p1, Lpk0;

    .line 2
    .line 3
    iget-object p0, p0, Lgu;->c:Lqu;

    .line 4
    .line 5
    iget-object p0, p0, Lqu;->f:Lqu;

    .line 6
    .line 7
    new-instance v0, Lok0;

    .line 8
    .line 9
    invoke-direct {v0, p2}, Lok0;-><init>(Lvv;)V

    .line 10
    .line 11
    .line 12
    invoke-interface {p1, p0, v0}, Lpk0;->onEvents(Lrk0;Lok0;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lpk0;

    .line 2
    .line 3
    iget-object p0, p0, Lgu;->c:Lqu;

    .line 4
    .line 5
    iget-object p0, p0, Lqu;->L:Lnk0;

    .line 6
    .line 7
    invoke-interface {p1, p0}, Lpk0;->onAvailableCommandsChanged(Lnk0;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
