.class public final Lm70;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Lf70;

.field public b:Li70;


# virtual methods
.method public final a(Lk70;Le70;)V
    .locals 3

    .line 1
    invoke-virtual {p2}, Le70;->a()Lf70;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lm70;->a:Lf70;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-gez v2, :cond_0

    .line 12
    .line 13
    move-object v1, v0

    .line 14
    :cond_0
    iput-object v1, p0, Lm70;->a:Lf70;

    .line 15
    .line 16
    iget-object v1, p0, Lm70;->b:Li70;

    .line 17
    .line 18
    invoke-interface {v1, p1, p2}, Li70;->c(Lk70;Le70;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lm70;->a:Lf70;

    .line 22
    .line 23
    return-void
.end method
