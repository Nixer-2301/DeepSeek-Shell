.class public final Lgz2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final b:Lw21;

.field public static final c:Lgz2;


# instance fields
.field public final a:Lez2;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lw21;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, Lw21;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lgz2;->b:Lw21;

    .line 8
    .line 9
    new-instance v0, Lgz2;

    .line 10
    .line 11
    new-instance v1, Lez2;

    .line 12
    .line 13
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 14
    .line 15
    invoke-direct {v1}, Lez2;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-direct {v0, v1}, Lgz2;-><init>(Lez2;)V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lgz2;->c:Lgz2;

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>(Lez2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgz2;->a:Lez2;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lgz2;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lgz2;

    .line 6
    .line 7
    iget-object p1, p1, Lgz2;->a:Lez2;

    .line 8
    .line 9
    iget-object p0, p0, Lgz2;->a:Lez2;

    .line 10
    .line 11
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lgz2;->a:Lez2;

    .line 2
    .line 3
    invoke-virtual {p0}, Lez2;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    not-int p0, p0

    .line 8
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lgz2;->a:Lez2;

    .line 2
    .line 3
    invoke-virtual {p0}, Lez2;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
