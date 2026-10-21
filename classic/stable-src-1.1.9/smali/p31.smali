.class public final synthetic Lp31;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lr31;

.field public final synthetic j:Z

.field public final synthetic k:Z


# direct methods
.method public synthetic constructor <init>(Lr31;ZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lp31;->c:Lr31;

    .line 5
    .line 6
    iput-boolean p2, p0, Lp31;->j:Z

    .line 7
    .line 8
    iput-boolean p3, p0, Lp31;->k:Z

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lp31;->c:Lr31;

    .line 2
    .line 3
    iget-object v0, v0, Lr31;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lqz0;

    .line 6
    .line 7
    iget-boolean v1, p0, Lp31;->j:Z

    .line 8
    .line 9
    iget-boolean p0, p0, Lp31;->k:Z

    .line 10
    .line 11
    invoke-static {v0, v1, p0}, Lqz0;->a(Lqz0;ZZ)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
