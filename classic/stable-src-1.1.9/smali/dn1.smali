.class public abstract Ldn1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public final c:Ljn1;

.field public j:Ljn1;


# direct methods
.method public constructor <init>(Ljn1;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ldn1;->c:Ljn1;

    .line 5
    .line 6
    invoke-virtual {p1}, Ljn1;->g()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, 0x0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x4

    .line 14
    invoke-virtual {p1, v0, v1}, Ljn1;->i(ILjn1;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p1, Ljn1;

    .line 19
    .line 20
    iput-object p1, p0, Ldn1;->j:Ljn1;

    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "Default instance must be immutable."

    .line 24
    .line 25
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw v1
.end method


# virtual methods
.method public final a()Ljn1;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ldn1;->c()Ljn1;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x1

    .line 6
    invoke-static {p0, v0}, Ljn1;->f(Ljn1;Z)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return-object p0

    .line 13
    :cond_0
    new-instance p0, Lno1;

    .line 14
    .line 15
    invoke-direct {p0}, Lno1;-><init>()V

    .line 16
    .line 17
    .line 18
    throw p0
.end method

.method public c()Ljn1;
    .locals 3

    .line 1
    iget-object v0, p0, Ldn1;->j:Ljn1;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljn1;->g()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Ldn1;->j:Ljn1;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-object v1

    .line 12
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    sget-object v0, Leo1;->c:Leo1;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v0, v2}, Leo1;->a(Ljava/lang/Class;)Lho1;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {v0, v1}, Lho1;->g(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Ljn1;->c()V

    .line 29
    .line 30
    .line 31
    iget-object p0, p0, Ldn1;->j:Ljn1;

    .line 32
    .line 33
    return-object p0
.end method

.method public final clone()Ljava/lang/Object;
    .locals 3

    .line 1
    const/4 v0, 0x5

    .line 2
    const/4 v1, 0x0

    .line 3
    iget-object v2, p0, Ldn1;->c:Ljn1;

    .line 4
    .line 5
    invoke-virtual {v2, v0, v1}, Ljn1;->i(ILjn1;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Ldn1;

    .line 10
    .line 11
    invoke-virtual {p0}, Ldn1;->c()Ljn1;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iput-object p0, v0, Ldn1;->j:Ljn1;

    .line 16
    .line 17
    return-object v0
.end method

.method public bridge d()Llm1;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ldn1;->c()Ljn1;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final e()V
    .locals 1

    .line 1
    iget-object v0, p0, Ldn1;->j:Ljn1;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljn1;->g()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Ldn1;->f()V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public f()V
    .locals 4

    .line 1
    const/4 v0, 0x4

    .line 2
    const/4 v1, 0x0

    .line 3
    iget-object v2, p0, Ldn1;->c:Ljn1;

    .line 4
    .line 5
    invoke-virtual {v2, v0, v1}, Ljn1;->i(ILjn1;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Ljn1;

    .line 10
    .line 11
    iget-object v1, p0, Ldn1;->j:Ljn1;

    .line 12
    .line 13
    sget-object v2, Leo1;->c:Leo1;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    invoke-virtual {v2, v3}, Leo1;->a(Ljava/lang/Class;)Lho1;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-interface {v2, v0, v1}, Lho1;->e(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Ldn1;->j:Ljn1;

    .line 27
    .line 28
    return-void
.end method
