.class public final Lit1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lwp2;


# static fields
.field public static final j:Lit1;


# instance fields
.field public final c:Lhq2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lit1;

    .line 2
    .line 3
    invoke-direct {v0}, Lit1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lit1;->j:Lit1;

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
    new-instance v0, Ljt1;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lhq2;

    .line 10
    .line 11
    invoke-direct {v1, v0}, Lhq2;-><init>(Ljt1;)V

    .line 12
    .line 13
    .line 14
    iput-object v1, p0, Lit1;->c:Lhq2;

    .line 15
    .line 16
    return-void
.end method

.method public static a()Z
    .locals 5

    .line 1
    sget-object v0, Lit1;->j:Lit1;

    .line 2
    .line 3
    iget-object v0, v0, Lit1;->c:Lhq2;

    .line 4
    .line 5
    iget-object v0, v0, Lhq2;->c:Ljt1;

    .line 6
    .line 7
    sget-object v0, Ljt1;->a:Lqz0;

    .line 8
    .line 9
    iget-object v1, v0, Lqz0;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    .line 12
    .line 13
    const/16 v2, 0xb

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    check-cast v3, Lu32;

    .line 20
    .line 21
    if-nez v3, :cond_2

    .line 22
    .line 23
    iget-object v0, v0, Lqz0;->k:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Lkx1;

    .line 26
    .line 27
    iget-object v0, v0, Lkx1;->j:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v0, Lv62;

    .line 30
    .line 31
    new-instance v4, Lu32;

    .line 32
    .line 33
    invoke-direct {v4, v0}, Lu32;-><init>(Lv62;)V

    .line 34
    .line 35
    .line 36
    const/4 v0, -0x1

    .line 37
    iput v0, v4, Lu32;->j:I

    .line 38
    .line 39
    :cond_0
    const/4 v0, 0x0

    .line 40
    invoke-virtual {v1, v2, v0, v4}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_1

    .line 45
    .line 46
    move-object v3, v4

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    if-eqz v0, :cond_0

    .line 53
    .line 54
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    move-object v3, v0

    .line 59
    check-cast v3, Lu32;

    .line 60
    .line 61
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    :cond_2
    :goto_0
    invoke-virtual {v3}, Lu32;->g()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    check-cast v0, Ljava/lang/Boolean;

    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    return v0
.end method


# virtual methods
.method public final g()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lit1;->c:Lhq2;

    .line 2
    .line 3
    iget-object p0, p0, Lhq2;->c:Ljt1;

    .line 4
    .line 5
    return-object p0
.end method
