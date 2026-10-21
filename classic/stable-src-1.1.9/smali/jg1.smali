.class public final Ljg1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Ljg1;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/String;

.field private zbg:Lpn1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljg1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljg1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ljg1;->zbb:Ljg1;

    .line 7
    .line 8
    const-class v1, Ljg1;

    .line 9
    .line 10
    invoke-static {v1, v0}, Ljn1;->d(Ljava/lang/Class;Ljn1;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljn1;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Ljg1;->zbf:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Lfo1;->l:Lfo1;

    .line 9
    .line 10
    iput-object v0, p0, Ljg1;->zbg:Lpn1;

    .line 11
    .line 12
    return-void
.end method

.method public static p([BLxm1;)Ljg1;
    .locals 1

    .line 1
    sget-object v0, Ljg1;->zbb:Ljg1;

    .line 2
    .line 3
    invoke-static {v0, p0, p1}, Ljn1;->m(Ljn1;[BLxm1;)Ljn1;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljg1;

    .line 8
    .line 9
    return-object p0
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 2

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_4

    .line 4
    .line 5
    const/4 p0, 0x2

    .line 6
    if-eq p1, p0, :cond_3

    .line 7
    .line 8
    const/4 p0, 0x3

    .line 9
    if-eq p1, p0, :cond_2

    .line 10
    .line 11
    const/4 p0, 0x4

    .line 12
    if-eq p1, p0, :cond_1

    .line 13
    .line 14
    const/4 p0, 0x5

    .line 15
    if-eq p1, p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0

    .line 19
    :cond_0
    sget-object p0, Ljg1;->zbb:Ljg1;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    new-instance p0, Lbf1;

    .line 23
    .line 24
    sget-object p1, Ljg1;->zbb:Ljg1;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    new-instance p0, Ljg1;

    .line 31
    .line 32
    invoke-direct {p0}, Ljg1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_3
    const-string p0, "zbg"

    .line 37
    .line 38
    const-class p1, Ll91;

    .line 39
    .line 40
    const-string p2, "zbd"

    .line 41
    .line 42
    const-string v0, "zbe"

    .line 43
    .line 44
    const-string v1, "zbf"

    .line 45
    .line 46
    filled-new-array {p2, v0, v1, p0, p1}, [Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    sget-object p1, Ljg1;->zbb:Ljg1;

    .line 51
    .line 52
    new-instance p2, Lgo1;

    .line 53
    .line 54
    const-string v0, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u1004\u0000\u0002\u1008\u0001\u0003\u001b"

    .line 55
    .line 56
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    return-object p2

    .line 60
    :cond_4
    const/4 p0, 0x1

    .line 61
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0
.end method

.method public final o()I
    .locals 0

    .line 1
    iget p0, p0, Ljg1;->zbe:I

    .line 2
    .line 3
    return p0
.end method

.method public final q()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Ljg1;->zbf:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final r()Lpn1;
    .locals 0

    .line 1
    iget-object p0, p0, Ljg1;->zbg:Lpn1;

    .line 2
    .line 3
    return-object p0
.end method
