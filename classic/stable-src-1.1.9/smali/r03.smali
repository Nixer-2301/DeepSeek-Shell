.class public final Lr03;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final c:Lx03;

.field public final j:Lg23;


# direct methods
.method public constructor <init>(Lx03;Lg23;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lr03;->c:Lx03;

    .line 5
    .line 6
    iput-object p2, p0, Lr03;->j:Lg23;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lr03;->c:Lx03;

    .line 2
    .line 3
    iget-object v0, v0, Lf13;->c:Ljava/lang/Object;

    .line 4
    .line 5
    if-eq v0, p0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lr03;->j:Lg23;

    .line 9
    .line 10
    iget-object v1, p0, Lr03;->c:Lx03;

    .line 11
    .line 12
    invoke-static {v0}, Lx03;->i(Lg23;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    sget-object v2, Lf13;->o:Lok2;

    .line 17
    .line 18
    invoke-virtual {v2, v1, p0, v0}, Lok2;->g(Lf13;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    iget-object p0, p0, Lr03;->c:Lx03;

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    invoke-static {p0, v0}, Lx03;->o(Lx03;Z)V

    .line 28
    .line 29
    .line 30
    :cond_1
    :goto_0
    return-void
.end method
