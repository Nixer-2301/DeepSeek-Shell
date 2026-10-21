.class public abstract Lkg2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a()Lo4;
    .locals 4

    .line 1
    new-instance v0, Lei;

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    invoke-direct {v0, v1, v1, v2, v3}, Lei;-><init>(IIIZ)V

    .line 7
    .line 8
    .line 9
    sget-object v1, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 10
    .line 11
    new-instance v1, Lo4;

    .line 12
    .line 13
    invoke-direct {v1, v0, v2}, Lo4;-><init>(Lei;Z)V

    .line 14
    .line 15
    .line 16
    iput-boolean v2, v1, Lo4;->k:Z

    .line 17
    .line 18
    iget-boolean v0, v1, Lo4;->k:Z

    .line 19
    .line 20
    new-instance v2, Lo4;

    .line 21
    .line 22
    iget-object v1, v1, Lo4;->c:Lei;

    .line 23
    .line 24
    invoke-direct {v2, v1, v3}, Lo4;-><init>(Lei;Z)V

    .line 25
    .line 26
    .line 27
    iput-boolean v0, v2, Lo4;->k:Z

    .line 28
    .line 29
    return-object v2
.end method
