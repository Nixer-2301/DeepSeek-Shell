.class public final Ls60;
.super Lrn0;


# instance fields
.field public final c:Ld61;


# direct methods
.method public constructor <init>(Lb61;Ljava/math/BigInteger;[B)V
    .locals 1

    .line 1
    new-instance v0, Ld61;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2, p3}, Ld61;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, v0}, Ls60;-><init>(Ld61;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ld61;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Ls60;->c:Ld61;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lu60;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lu60;

    .line 6
    .line 7
    iget-object p1, p1, Lun0;->a:Lrn0;

    .line 8
    .line 9
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0

    .line 14
    :cond_0
    iget-object p0, p0, Ls60;->c:Ld61;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ld61;->b(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0
.end method

.method public final clone()Ljava/lang/Object;
    .locals 1

    .line 1
    new-instance v0, Ls60;

    .line 2
    .line 3
    iget-object p0, p0, Ls60;->c:Ld61;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ls60;-><init>(Ld61;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Ls60;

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
    check-cast p1, Ls60;

    .line 8
    .line 9
    iget-object p0, p0, Ls60;->c:Ld61;

    .line 10
    .line 11
    iget-object p1, p1, Ls60;->c:Ld61;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ld61;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Ls60;->c:Ld61;

    .line 2
    .line 3
    invoke-virtual {p0}, Ld61;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
