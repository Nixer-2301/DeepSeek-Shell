.class public final synthetic Lgc;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lhc;

.field public final synthetic j:I

.field public final synthetic k:J

.field public final synthetic l:J


# direct methods
.method public synthetic constructor <init>(Lhc;IJJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgc;->c:Lhc;

    .line 5
    .line 6
    iput p2, p0, Lgc;->j:I

    .line 7
    .line 8
    iput-wide p3, p0, Lgc;->k:J

    .line 9
    .line 10
    iput-wide p5, p0, Lgc;->l:J

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v0, p0, Lgc;->c:Lhc;

    .line 2
    .line 3
    iget-object v0, v0, Lhc;->b:Ltm;

    .line 4
    .line 5
    iget-object v1, v0, Ltm;->d:Lh5;

    .line 6
    .line 7
    iget-object v2, v1, Lh5;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lv40;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iget-object v1, v1, Lh5;->j:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, Lv40;

    .line 22
    .line 23
    invoke-static {v1}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Lmd0;

    .line 28
    .line 29
    :goto_0
    invoke-virtual {v0, v1}, Ltm;->h(Lmd0;)Lx3;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    new-instance v2, Lpm;

    .line 34
    .line 35
    iget v4, p0, Lgc;->j:I

    .line 36
    .line 37
    iget-wide v5, p0, Lgc;->k:J

    .line 38
    .line 39
    iget-wide v7, p0, Lgc;->l:J

    .line 40
    .line 41
    invoke-direct/range {v2 .. v8}, Lpm;-><init>(Lx3;IJJ)V

    .line 42
    .line 43
    .line 44
    const/16 p0, 0x3ee

    .line 45
    .line 46
    invoke-virtual {v0, v3, p0, v2}, Ltm;->l(Lx3;ILc80;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method
