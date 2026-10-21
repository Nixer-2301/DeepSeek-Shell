.class public final Lle0;
.super Lq2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/ActionProvider$VisibilityListener;


# instance fields
.field public final b:Landroid/view/ActionProvider;

.field public c:Lor1;


# direct methods
.method public constructor <init>(Loe0;Landroid/view/ActionProvider;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lle0;->b:Landroid/view/ActionProvider;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onActionProviderVisibilityChanged(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lle0;->c:Lor1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lke0;

    .line 8
    .line 9
    iget-object p0, p0, Lke0;->n:Lhe0;

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lhe0;->h:Z

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lhe0;->p(Z)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method
