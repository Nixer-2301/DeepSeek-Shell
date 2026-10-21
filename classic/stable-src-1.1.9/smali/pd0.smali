.class public final synthetic Lpd0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lkj;


# instance fields
.field public final synthetic c:Ljq;

.field public final synthetic j:Ln80;

.field public final synthetic k:Lbd0;

.field public final synthetic l:Ljava/io/IOException;

.field public final synthetic m:Z


# direct methods
.method public synthetic constructor <init>(Ljq;Ln80;Lbd0;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lpd0;->c:Ljq;

    .line 5
    .line 6
    iput-object p2, p0, Lpd0;->j:Ln80;

    .line 7
    .line 8
    iput-object p3, p0, Lpd0;->k:Lbd0;

    .line 9
    .line 10
    iput-object p4, p0, Lpd0;->l:Ljava/io/IOException;

    .line 11
    .line 12
    iput-boolean p5, p0, Lpd0;->m:Z

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Lrd0;

    .line 3
    .line 4
    iget-object p1, p0, Lpd0;->c:Ljq;

    .line 5
    .line 6
    iget v1, p1, Ljq;->a:I

    .line 7
    .line 8
    iget-object v2, p1, Ljq;->b:Lmd0;

    .line 9
    .line 10
    iget-object v3, p0, Lpd0;->j:Ln80;

    .line 11
    .line 12
    iget-object v4, p0, Lpd0;->k:Lbd0;

    .line 13
    .line 14
    iget-object v5, p0, Lpd0;->l:Ljava/io/IOException;

    .line 15
    .line 16
    iget-boolean v6, p0, Lpd0;->m:Z

    .line 17
    .line 18
    invoke-interface/range {v0 .. v6}, Lrd0;->e(ILmd0;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 19
    .line 20
    .line 21
    return-void
.end method
