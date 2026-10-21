.class public final Lq81;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lq81;


# instance fields
.field private zbd:Lpn1;

.field private zbe:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lq81;

    .line 2
    .line 3
    invoke-direct {v0}, Lq81;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lq81;->zbb:Lq81;

    .line 7
    .line 8
    const-class v1, Lq81;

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
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Lq81;->zbe:B

    .line 6
    .line 7
    sget-object v0, Lfo1;->l:Lfo1;

    .line 8
    .line 9
    iput-object v0, p0, Lq81;->zbd:Lpn1;

    .line 10
    .line 11
    return-void
.end method

.method public static o()Lq81;
    .locals 1

    .line 1
    sget-object v0, Lq81;->zbb:Lq81;

    .line 2
    .line 3
    return-object v0
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 1

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_5

    .line 4
    .line 5
    const/4 v0, 0x2

    .line 6
    if-eq p1, v0, :cond_4

    .line 7
    .line 8
    const/4 v0, 0x3

    .line 9
    if-eq p1, v0, :cond_3

    .line 10
    .line 11
    const/4 v0, 0x4

    .line 12
    if-eq p1, v0, :cond_2

    .line 13
    .line 14
    const/4 v0, 0x5

    .line 15
    if-eq p1, v0, :cond_1

    .line 16
    .line 17
    if-nez p2, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 p1, 0x1

    .line 22
    :goto_0
    iput-byte p1, p0, Lq81;->zbe:B

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Lq81;->zbb:Lq81;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    new-instance p0, Lh81;

    .line 30
    .line 31
    sget-object p1, Lq81;->zbb:Lq81;

    .line 32
    .line 33
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    new-instance p0, Lq81;

    .line 38
    .line 39
    invoke-direct {p0}, Lq81;-><init>()V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :cond_4
    const-string p0, "zbd"

    .line 44
    .line 45
    const-class p1, Lp81;

    .line 46
    .line 47
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    sget-object p1, Lq81;->zbb:Lq81;

    .line 52
    .line 53
    new-instance p2, Lgo1;

    .line 54
    .line 55
    const-string v0, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0001\u0001\u041b"

    .line 56
    .line 57
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    return-object p2

    .line 61
    :cond_5
    iget-byte p0, p0, Lq81;->zbe:B

    .line 62
    .line 63
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0
.end method

.method public final p()Lpn1;
    .locals 0

    .line 1
    iget-object p0, p0, Lq81;->zbd:Lpn1;

    .line 2
    .line 3
    return-object p0
.end method
