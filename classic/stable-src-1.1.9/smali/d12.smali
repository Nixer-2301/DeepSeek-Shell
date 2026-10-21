.class public abstract Ld12;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Landroid/content/Context;)Ljv;
    .locals 5

    .line 1
    new-instance v0, Ljv;

    .line 2
    .line 3
    sget-object v1, Ljv;->k:Lm5;

    .line 4
    .line 5
    new-instance v2, Luf0;

    .line 6
    .line 7
    const/4 v3, 0x4

    .line 8
    invoke-direct {v2, v3}, Luf0;-><init>(I)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    new-instance v4, La00;

    .line 16
    .line 17
    invoke-direct {v4, v2, v3}, La00;-><init>(Luf0;Landroid/os/Looper;)V

    .line 18
    .line 19
    .line 20
    sget-object v2, Lg4;->a:Lf4;

    .line 21
    .line 22
    invoke-direct {v0, p0, v1, v2, v4}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 23
    .line 24
    .line 25
    return-object v0
.end method
