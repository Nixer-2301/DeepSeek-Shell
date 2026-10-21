.class public final synthetic Lvd0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lxd0;

.field public final synthetic j:Landroid/util/Pair;

.field public final synthetic k:Ln80;

.field public final synthetic l:Lbd0;

.field public final synthetic m:I


# direct methods
.method public synthetic constructor <init>(Lxd0;Landroid/util/Pair;Ln80;Lbd0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lvd0;->c:Lxd0;

    .line 5
    .line 6
    iput-object p2, p0, Lvd0;->j:Landroid/util/Pair;

    .line 7
    .line 8
    iput-object p3, p0, Lvd0;->k:Ln80;

    .line 9
    .line 10
    iput-object p4, p0, Lvd0;->l:Lbd0;

    .line 11
    .line 12
    iput p5, p0, Lvd0;->m:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lvd0;->c:Lxd0;

    .line 2
    .line 3
    iget-object v0, v0, Lxd0;->b:Lae0;

    .line 4
    .line 5
    iget-object v1, v0, Lae0;->i:Ltm;

    .line 6
    .line 7
    iget-object v0, p0, Lvd0;->j:Landroid/util/Pair;

    .line 8
    .line 9
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Ljava/lang/Integer;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 18
    .line 19
    move-object v3, v0

    .line 20
    check-cast v3, Lmd0;

    .line 21
    .line 22
    iget-object v4, p0, Lvd0;->k:Ln80;

    .line 23
    .line 24
    iget-object v5, p0, Lvd0;->l:Lbd0;

    .line 25
    .line 26
    iget v6, p0, Lvd0;->m:I

    .line 27
    .line 28
    invoke-virtual/range {v1 .. v6}, Ltm;->f(ILmd0;Ln80;Lbd0;I)V

    .line 29
    .line 30
    .line 31
    return-void
.end method
