.class public final Luv;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcy2;


# instance fields
.field public a:Z

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/SparseBooleanArray;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Luv;->b:Ljava/lang/Object;

    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Z)V
    .locals 0

    .line 13
    iput-object p1, p0, Luv;->b:Ljava/lang/Object;

    iput-boolean p2, p0, Luv;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ZLtp2;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Luv;->a:Z

    iput-object p2, p0, Luv;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Luv;->a:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    xor-int/2addr v0, v1

    .line 5
    invoke-static {v0}, Lza2;->p(Z)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Luv;->b:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Landroid/util/SparseBooleanArray;

    .line 11
    .line 12
    invoke-virtual {p0, p1, v1}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public b()Lvv;
    .locals 2

    .line 1
    iget-boolean v0, p0, Luv;->a:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    xor-int/2addr v0, v1

    .line 5
    invoke-static {v0}, Lza2;->p(Z)V

    .line 6
    .line 7
    .line 8
    iput-boolean v1, p0, Luv;->a:Z

    .line 9
    .line 10
    new-instance v0, Lvv;

    .line 11
    .line 12
    iget-object p0, p0, Luv;->b:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Landroid/util/SparseBooleanArray;

    .line 15
    .line 16
    invoke-direct {v0, p0}, Lvv;-><init>(Landroid/util/SparseBooleanArray;)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method

.method public zza()La0;
    .locals 2

    .line 1
    new-instance v0, Lh5;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-boolean v1, p0, Luv;->a:Z

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    sget-object v1, Lsp2;->k:Lsp2;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    sget-object v1, Lsp2;->j:Lsp2;

    .line 14
    .line 15
    :goto_0
    iget-object p0, p0, Luv;->b:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Ltp2;

    .line 18
    .line 19
    iput-object v1, v0, Lh5;->k:Ljava/lang/Object;

    .line 20
    .line 21
    new-instance v1, Lb62;

    .line 22
    .line 23
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p0, v1, Lb62;->c:Ljava/lang/Object;

    .line 27
    .line 28
    new-instance p0, Lvu2;

    .line 29
    .line 30
    invoke-direct {p0, v1}, Lvu2;-><init>(Lb62;)V

    .line 31
    .line 32
    .line 33
    iput-object p0, v0, Lh5;->m:Ljava/lang/Object;

    .line 34
    .line 35
    new-instance p0, La0;

    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    invoke-direct {p0, v0, v1}, La0;-><init>(Lh5;I)V

    .line 39
    .line 40
    .line 41
    return-object p0
.end method
