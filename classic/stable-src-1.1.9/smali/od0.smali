.class public final synthetic Lod0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lkj;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljq;

.field public final synthetic k:Ln80;

.field public final synthetic l:Lbd0;


# direct methods
.method public synthetic constructor <init>(Ljq;Ln80;Lbd0;I)V
    .locals 0

    .line 1
    iput p4, p0, Lod0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lod0;->j:Ljq;

    .line 4
    .line 5
    iput-object p2, p0, Lod0;->k:Ln80;

    .line 6
    .line 7
    iput-object p3, p0, Lod0;->l:Lbd0;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget v0, p0, Lod0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lod0;->l:Lbd0;

    .line 4
    .line 5
    iget-object v2, p0, Lod0;->k:Ln80;

    .line 6
    .line 7
    iget-object p0, p0, Lod0;->j:Ljq;

    .line 8
    .line 9
    check-cast p1, Lrd0;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    iget v0, p0, Ljq;->a:I

    .line 15
    .line 16
    iget-object p0, p0, Ljq;->b:Lmd0;

    .line 17
    .line 18
    invoke-interface {p1, v0, p0, v2, v1}, Lrd0;->c(ILmd0;Ln80;Lbd0;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    iget v0, p0, Ljq;->a:I

    .line 23
    .line 24
    iget-object p0, p0, Ljq;->b:Lmd0;

    .line 25
    .line 26
    invoke-interface {p1, v0, p0, v2, v1}, Lrd0;->d(ILmd0;Ln80;Lbd0;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    nop

    .line 31
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
