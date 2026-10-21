.class public final Lkl0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lk70;


# static fields
.field public static final q:Lkl0;


# instance fields
.field public c:I

.field public j:I

.field public k:Z

.field public l:Z

.field public m:Landroid/os/Handler;

.field public final n:Ln70;

.field public final o:Lx2;

.field public final p:Lor1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lkl0;

    .line 2
    .line 3
    invoke-direct {v0}, Lkl0;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkl0;->q:Lkl0;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lkl0;->k:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lkl0;->l:Z

    .line 8
    .line 9
    new-instance v0, Ln70;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Ln70;-><init>(Lk70;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lkl0;->n:Ln70;

    .line 15
    .line 16
    new-instance v0, Lx2;

    .line 17
    .line 18
    const/16 v1, 0x1b

    .line 19
    .line 20
    invoke-direct {v0, p0, v1}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lkl0;->o:Lx2;

    .line 24
    .line 25
    new-instance v0, Lor1;

    .line 26
    .line 27
    const/16 v1, 0xe

    .line 28
    .line 29
    invoke-direct {v0, p0, v1}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lkl0;->p:Lor1;

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a()Ln70;
    .locals 0

    .line 1
    iget-object p0, p0, Lkl0;->n:Ln70;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b()V
    .locals 2

    .line 1
    iget v0, p0, Lkl0;->j:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    add-int/2addr v0, v1

    .line 5
    iput v0, p0, Lkl0;->j:I

    .line 6
    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    iget-boolean v0, p0, Lkl0;->k:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lkl0;->n:Ln70;

    .line 14
    .line 15
    sget-object v1, Le70;->ON_RESUME:Le70;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ln70;->d(Le70;)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lkl0;->k:Z

    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    iget-object v0, p0, Lkl0;->m:Landroid/os/Handler;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lkl0;->o:Lx2;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 32
    .line 33
    .line 34
    :cond_1
    return-void
.end method
