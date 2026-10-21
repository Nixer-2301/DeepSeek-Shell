.class public final Lvk0;
.super Lpw;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lyx0;


# direct methods
.method public constructor <init>(Lzx0;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lpw;-><init>(Lzx0;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Lyx0;

    .line 5
    .line 6
    invoke-direct {p1}, Lyx0;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lvk0;->c:Lyx0;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final f(ILxx0;Z)Lxx0;
    .locals 6

    .line 1
    iget-object v0, p0, Lpw;->b:Lzx0;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3}, Lzx0;->f(ILxx0;Z)Lxx0;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget p3, p1, Lxx0;->c:I

    .line 8
    .line 9
    iget-object p0, p0, Lvk0;->c:Lyx0;

    .line 10
    .line 11
    const-wide/16 v1, 0x0

    .line 12
    .line 13
    invoke-virtual {v0, p3, p0, v1, v2}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0}, Lyx0;->a()Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    const/4 p3, 0x1

    .line 22
    if-eqz p0, :cond_0

    .line 23
    .line 24
    iget-object p0, p2, Lxx0;->a:Ljava/lang/Object;

    .line 25
    .line 26
    iget-object v0, p2, Lxx0;->b:Ljava/lang/Object;

    .line 27
    .line 28
    iget v1, p2, Lxx0;->c:I

    .line 29
    .line 30
    iget-wide v2, p2, Lxx0;->d:J

    .line 31
    .line 32
    iget-wide v4, p2, Lxx0;->e:J

    .line 33
    .line 34
    sget-object p2, Lc3;->c:Lc3;

    .line 35
    .line 36
    iput-object p0, p1, Lxx0;->a:Ljava/lang/Object;

    .line 37
    .line 38
    iput-object v0, p1, Lxx0;->b:Ljava/lang/Object;

    .line 39
    .line 40
    iput v1, p1, Lxx0;->c:I

    .line 41
    .line 42
    iput-wide v2, p1, Lxx0;->d:J

    .line 43
    .line 44
    iput-wide v4, p1, Lxx0;->e:J

    .line 45
    .line 46
    iput-object p2, p1, Lxx0;->g:Lc3;

    .line 47
    .line 48
    iput-boolean p3, p1, Lxx0;->f:Z

    .line 49
    .line 50
    return-object p1

    .line 51
    :cond_0
    iput-boolean p3, p1, Lxx0;->f:Z

    .line 52
    .line 53
    return-object p1
.end method
