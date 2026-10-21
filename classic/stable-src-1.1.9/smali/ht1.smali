.class public abstract Lht1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lkx1;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    sget-object v0, Lgt1;->j:Lgt1;

    .line 2
    .line 3
    sget v1, Lor2;->k:I

    .line 4
    .line 5
    sget-object v1, Ljt2;->q:[Ljava/lang/Object;

    .line 6
    .line 7
    new-instance v1, Ltt2;

    .line 8
    .line 9
    const-string v2, "FIDO"

    .line 10
    .line 11
    invoke-direct {v1, v2}, Ltt2;-><init>(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    instance-of v2, v1, Ljava/util/SortedSet;

    .line 15
    .line 16
    if-nez v2, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-interface {v1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    array-length v2, v1

    .line 24
    invoke-static {v2, v1}, Lor2;->h(I[Ljava/lang/Object;)Lor2;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    :goto_0
    new-instance v2, Lv62;

    .line 29
    .line 30
    new-instance v3, Lu42;

    .line 31
    .line 32
    const/4 v4, 0x1

    .line 33
    invoke-direct {v3, v0, v4, v1}, Lu42;-><init>(Lyo2;ZLor2;)V

    .line 34
    .line 35
    .line 36
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v3, v2, Lv62;->a:Lu42;

    .line 40
    .line 41
    new-instance v0, Lkx1;

    .line 42
    .line 43
    invoke-direct {v0, v2, v4}, Lkx1;-><init>(Ljava/lang/Object;I)V

    .line 44
    .line 45
    .line 46
    sput-object v0, Lht1;->a:Lkx1;

    .line 47
    .line 48
    return-void
.end method
