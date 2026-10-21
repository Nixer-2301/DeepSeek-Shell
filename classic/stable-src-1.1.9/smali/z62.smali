.class public final Lz62;
.super Lhq1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic g:Ltc;


# direct methods
.method public constructor <init>(Ltc;ILandroid/os/Bundle;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lz62;->g:Ltc;

    .line 2
    .line 3
    invoke-direct {p0, p1, p2, p3}, Lhq1;-><init>(Ltc;ILandroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lz62;->g:Ltc;

    .line 2
    .line 3
    iget-object p0, p0, Ltc;->i:Lsc;

    .line 4
    .line 5
    sget-object v0, Lyi;->n:Lyi;

    .line 6
    .line 7
    invoke-interface {p0, v0}, Lsc;->k(Lyi;)V

    .line 8
    .line 9
    .line 10
    const/4 p0, 0x1

    .line 11
    return p0
.end method

.method public final b(Lyi;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz62;->g:Ltc;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Ltc;->i:Lsc;

    .line 7
    .line 8
    invoke-interface {p0, p1}, Lsc;->k(Lyi;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    return-void
.end method
