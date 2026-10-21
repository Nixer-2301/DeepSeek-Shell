.class public final enum Lk03;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final enum c:Lk03;

.field public static final synthetic j:[Lk03;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lk03;

    .line 2
    .line 3
    const-string v1, "INSTANCE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lk03;->c:Lk03;

    .line 10
    .line 11
    filled-new-array {v0}, [Lk03;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lk03;->j:[Lk03;

    .line 16
    .line 17
    return-void
.end method

.method public static values()[Lk03;
    .locals 1

    .line 1
    sget-object v0, Lk03;->j:[Lk03;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lk03;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lk03;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 3

    .line 1
    check-cast p1, [B

    .line 2
    .line 3
    check-cast p2, [B

    .line 4
    .line 5
    array-length p0, p1

    .line 6
    array-length v0, p2

    .line 7
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    const/4 v0, 0x0

    .line 12
    :goto_0
    if-ge v0, p0, :cond_1

    .line 13
    .line 14
    aget-byte v1, p1, v0

    .line 15
    .line 16
    aget-byte v2, p2, v0

    .line 17
    .line 18
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    invoke-static {v2}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    sub-int/2addr v1, v2

    .line 27
    if-eqz v1, :cond_0

    .line 28
    .line 29
    return v1

    .line 30
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    array-length p0, p1

    .line 34
    array-length p1, p2

    .line 35
    sub-int/2addr p0, p1

    .line 36
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "UnsignedBytes.lexicographicalComparator() (pure Java version)"

    .line 2
    .line 3
    return-object p0
.end method
