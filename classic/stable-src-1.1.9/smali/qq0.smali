.class public final Lqq0;
.super Lqh0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final d:Ljava/lang/String;

.field public final e:Lvq;

.field public final f:Ljava/lang/String;

.field public final g:Le50;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Le50;Ljava/lang/String;Lpb0;Lpb0;Lvq;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p5, p6}, Lqh0;-><init>(Ljava/lang/String;Lpb0;Lpb0;)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lqq0;->d:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p3, p0, Lqq0;->g:Le50;

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    if-eqz p4, :cond_1

    .line 10
    .line 11
    iput-object p4, p0, Lqq0;->f:Ljava/lang/String;

    .line 12
    .line 13
    if-eqz p7, :cond_0

    .line 14
    .line 15
    iput-object p7, p0, Lqq0;->e:Lvq;

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const-string p0, "Style must be provided."

    .line 19
    .line 20
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw p1

    .line 24
    :cond_1
    const-string p0, "Value must be provided."

    .line 25
    .line 26
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw p1
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Lqh0;->a()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", tag="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lqq0;->d:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", "

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lqq0;->g:Le50;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", value="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lqq0;->f:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method

.method public final b()I
    .locals 0

    .line 1
    const/4 p0, 0x7

    .line 2
    return p0
.end method
