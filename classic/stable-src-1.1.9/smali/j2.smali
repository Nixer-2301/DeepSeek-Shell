.class public final Lj2;
.super Lse0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic l:I

.field public final synthetic m:Landroidx/appcompat/widget/a;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/a;Landroid/content/Context;Lcv0;Landroid/view/View;)V
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lj2;->l:I

    .line 3
    .line 4
    iput-object p1, p0, Lj2;->m:Landroidx/appcompat/widget/a;

    .line 5
    .line 6
    sget v6, Lqm0;->actionOverflowMenuStyle:I

    .line 7
    .line 8
    const/4 v7, 0x0

    .line 9
    const/4 v5, 0x0

    .line 10
    move-object v1, p0

    .line 11
    move-object v2, p2

    .line 12
    move-object v3, p3

    .line 13
    move-object v4, p4

    .line 14
    invoke-direct/range {v1 .. v7}, Lse0;-><init>(Landroid/content/Context;Lhe0;Landroid/view/View;ZII)V

    .line 15
    .line 16
    .line 17
    iget-object p0, v3, Lcv0;->A:Lke0;

    .line 18
    .line 19
    iget p0, p0, Lke0;->x:I

    .line 20
    .line 21
    const/16 p2, 0x20

    .line 22
    .line 23
    and-int/2addr p0, p2

    .line 24
    if-ne p0, p2, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object p0, p1, Landroidx/appcompat/widget/a;->q:Lm2;

    .line 28
    .line 29
    if-nez p0, :cond_1

    .line 30
    .line 31
    iget-object p0, p1, Lwc;->p:Lze0;

    .line 32
    .line 33
    check-cast p0, Landroid/view/View;

    .line 34
    .line 35
    :cond_1
    iput-object p0, v1, Lse0;->e:Landroid/view/View;

    .line 36
    .line 37
    :goto_0
    iget-object p0, p1, Landroidx/appcompat/widget/a;->E:Lup0;

    .line 38
    .line 39
    iput-object p0, v1, Lse0;->h:Lwe0;

    .line 40
    .line 41
    iget-object p1, v1, Lse0;->i:Lpe0;

    .line 42
    .line 43
    if-eqz p1, :cond_2

    .line 44
    .line 45
    invoke-interface {p1, p0}, Lxe0;->e(Lwe0;)V

    .line 46
    .line 47
    .line 48
    :cond_2
    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/widget/a;Landroid/content/Context;Lhe0;Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    iput v0, p0, Lj2;->l:I

    .line 49
    iput-object p1, p0, Lj2;->m:Landroidx/appcompat/widget/a;

    .line 50
    sget v6, Lqm0;->actionOverflowMenuStyle:I

    const/4 v7, 0x0

    const/4 v5, 0x1

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 51
    invoke-direct/range {v1 .. v7}, Lse0;-><init>(Landroid/content/Context;Lhe0;Landroid/view/View;ZII)V

    const p0, 0x800005

    .line 52
    iput p0, v1, Lse0;->f:I

    .line 53
    iget-object p0, p1, Landroidx/appcompat/widget/a;->E:Lup0;

    .line 54
    iput-object p0, v1, Lse0;->h:Lwe0;

    .line 55
    iget-object p1, v1, Lse0;->i:Lpe0;

    if-eqz p1, :cond_0

    .line 56
    invoke-interface {p1, p0}, Lxe0;->e(Lwe0;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 4

    .line 1
    iget v0, p0, Lj2;->l:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Lj2;->m:Landroidx/appcompat/widget/a;

    .line 5
    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, v2, Lwc;->k:Lhe0;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    invoke-virtual {v0, v3}, Lhe0;->c(Z)V

    .line 15
    .line 16
    .line 17
    :cond_0
    iput-object v1, v2, Landroidx/appcompat/widget/a;->A:Lj2;

    .line 18
    .line 19
    invoke-super {p0}, Lse0;->c()V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_0
    iput-object v1, v2, Landroidx/appcompat/widget/a;->B:Lj2;

    .line 24
    .line 25
    invoke-super {p0}, Lse0;->c()V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
