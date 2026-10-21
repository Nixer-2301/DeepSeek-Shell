.class public final synthetic Lg62;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:Lhy1;

.field public final synthetic b:Lu42;

.field public final synthetic c:[Z


# direct methods
.method public synthetic constructor <init>(Lhy1;Lu42;[Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg62;->a:Lhy1;

    .line 5
    .line 6
    iput-object p2, p0, Lg62;->b:Lu42;

    .line 7
    .line 8
    iput-object p3, p0, Lg62;->c:[Z

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1
    check-cast p1, Ljava/lang/String;

    .line 2
    .line 3
    new-instance p1, Lq62;

    .line 4
    .line 5
    iget-object v0, p0, Lg62;->a:Lhy1;

    .line 6
    .line 7
    iget-object v1, p0, Lg62;->b:Lu42;

    .line 8
    .line 9
    invoke-direct {p1, v0, v1}, Lq62;-><init>(Lhy1;Lu42;)V

    .line 10
    .line 11
    .line 12
    new-instance v0, Lx42;

    .line 13
    .line 14
    invoke-direct {v0, p1}, Lx42;-><init>(Lq62;)V

    .line 15
    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    const/4 v1, 0x1

    .line 19
    iget-object p0, p0, Lg62;->c:[Z

    .line 20
    .line 21
    aput-boolean v1, p0, p1

    .line 22
    .line 23
    return-object v0
.end method
