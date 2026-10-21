.class public final Luf1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Luf1;


# instance fields
.field private zbd:I

.field private zbe:Lte1;

.field private zbf:Lid1;

.field private zbg:Lsa1;

.field private zbh:Lpg1;

.field private zbi:Z

.field private zbj:Lld1;

.field private zbk:Lve1;

.field private zbl:Lme1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Luf1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljn1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Luf1;->zbb:Luf1;

    .line 7
    .line 8
    const-class v1, Luf1;

    .line 9
    .line 10
    invoke-static {v1, v0}, Ljn1;->d(Ljava/lang/Class;Ljn1;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 9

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
    sget-object p0, Luf1;->zbb:Luf1;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    new-instance p0, Lbf1;

    .line 23
    .line 24
    sget-object p1, Luf1;->zbb:Luf1;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    new-instance p0, Luf1;

    .line 31
    .line 32
    invoke-direct {p0}, Ljn1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_3
    const-string v7, "zbk"

    .line 37
    .line 38
    const-string v8, "zbl"

    .line 39
    .line 40
    const-string v0, "zbd"

    .line 41
    .line 42
    const-string v1, "zbf"

    .line 43
    .line 44
    const-string v2, "zbj"

    .line 45
    .line 46
    const-string v3, "zbe"

    .line 47
    .line 48
    const-string v4, "zbg"

    .line 49
    .line 50
    const-string v5, "zbh"

    .line 51
    .line 52
    const-string v6, "zbi"

    .line 53
    .line 54
    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    sget-object p1, Luf1;->zbb:Luf1;

    .line 59
    .line 60
    new-instance p2, Lgo1;

    .line 61
    .line 62
    const-string v0, "\u0001\u0008\u0000\u0001\u0001\t\u0008\u0000\u0000\u0000\u0001\u1009\u0001\u0003\u1009\u0005\u0004\u1009\u0000\u0005\u1009\u0002\u0006\u1009\u0003\u0007\u1007\u0004\u0008\u1009\u0006\t\u1009\u0007"

    .line 63
    .line 64
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    return-object p2

    .line 68
    :cond_4
    const/4 p0, 0x1

    .line 69
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    return-object p0
.end method
