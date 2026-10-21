.class public final Lj;
.super Lv;


# static fields
.field public static final j:[Lj;


# instance fields
.field public final c:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/16 v0, 0xc

    .line 2
    .line 3
    new-array v0, v0, [Lj;

    .line 4
    .line 5
    sput-object v0, Lj;->j:[Lj;

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>([BZ)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ln;->u([B)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x0

    .line 9
    if-nez v0, :cond_3

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    aget-byte v2, p1, v0

    .line 13
    .line 14
    and-int/lit16 v2, v2, 0x80

    .line 15
    .line 16
    if-nez v2, :cond_2

    .line 17
    .line 18
    if-eqz p2, :cond_0

    .line 19
    .line 20
    invoke-static {p1}, Low1;->a([B)[B

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move-object p2, p1

    .line 26
    :goto_0
    iput-object p2, p0, Lj;->c:[B

    .line 27
    .line 28
    array-length p0, p1

    .line 29
    add-int/lit8 p0, p0, -0x1

    .line 30
    .line 31
    :goto_1
    if-ge v0, p0, :cond_1

    .line 32
    .line 33
    aget-byte p2, p1, v0

    .line 34
    .line 35
    add-int/lit8 v0, v0, 0x1

    .line 36
    .line 37
    aget-byte v1, p1, v0

    .line 38
    .line 39
    shr-int/lit8 v1, v1, 0x7

    .line 40
    .line 41
    if-ne p2, v1, :cond_1

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    return-void

    .line 45
    :cond_2
    const-string p0, "enumerated must be non-negative"

    .line 46
    .line 47
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw v1

    .line 51
    :cond_3
    const-string p0, "malformed enumerated"

    .line 52
    .line 53
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v1
.end method


# virtual methods
.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lj;->c:[B

    .line 2
    .line 3
    invoke-static {p0}, Low1;->b([B)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final i(Lv;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lj;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    check-cast p1, Lj;

    .line 8
    .line 9
    iget-object p0, p0, Lj;->c:[B

    .line 10
    .line 11
    iget-object p1, p1, Lj;->c:[B

    .line 12
    .line 13
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final j(Ly31;Z)V
    .locals 1

    .line 1
    const/16 v0, 0xa

    .line 2
    .line 3
    iget-object p0, p0, Lj;->c:[B

    .line 4
    .line 5
    invoke-virtual {p1, v0, p2, p0}, Ly31;->w(IZ[B)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final k()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final l(Z)I
    .locals 0

    .line 1
    iget-object p0, p0, Lj;->c:[B

    .line 2
    .line 3
    array-length p0, p0

    .line 4
    invoke-static {p0, p1}, Ly31;->k(IZ)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    return p0
.end method
