.class public final Lrj1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lrj1;


# instance fields
.field private zbd:I

.field private zbe:Ljava/lang/String;

.field private zbf:Lpn1;

.field private zbg:Lpn1;

.field private zbh:Lpn1;

.field private zbi:Lpn1;

.field private zbj:Lsj1;

.field private zbk:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lrj1;

    .line 2
    .line 3
    invoke-direct {v0}, Lrj1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lrj1;->zbb:Lrj1;

    .line 7
    .line 8
    const-class v1, Lrj1;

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
    iput-byte v0, p0, Lrj1;->zbk:B

    .line 6
    .line 7
    const-string v0, ""

    .line 8
    .line 9
    iput-object v0, p0, Lrj1;->zbe:Ljava/lang/String;

    .line 10
    .line 11
    sget-object v0, Lfo1;->l:Lfo1;

    .line 12
    .line 13
    iput-object v0, p0, Lrj1;->zbf:Lpn1;

    .line 14
    .line 15
    iput-object v0, p0, Lrj1;->zbg:Lpn1;

    .line 16
    .line 17
    iput-object v0, p0, Lrj1;->zbh:Lpn1;

    .line 18
    .line 19
    iput-object v0, p0, Lrj1;->zbi:Lpn1;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 7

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
    iput-byte p1, p0, Lrj1;->zbk:B

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Lrj1;->zbb:Lrj1;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    new-instance p0, Luh1;

    .line 30
    .line 31
    sget-object p1, Lrj1;->zbb:Lrj1;

    .line 32
    .line 33
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    new-instance p0, Lrj1;

    .line 38
    .line 39
    invoke-direct {p0}, Lrj1;-><init>()V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :cond_4
    const-string v5, "zbg"

    .line 44
    .line 45
    const-string v6, "zbi"

    .line 46
    .line 47
    const-string v0, "zbd"

    .line 48
    .line 49
    const-string v1, "zbe"

    .line 50
    .line 51
    const-string v2, "zbf"

    .line 52
    .line 53
    const-string v3, "zbh"

    .line 54
    .line 55
    const-string v4, "zbj"

    .line 56
    .line 57
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    sget-object p1, Lrj1;->zbb:Lrj1;

    .line 62
    .line 63
    new-instance p2, Lgo1;

    .line 64
    .line 65
    const-string v0, "\u0001\u0006\u0000\u0001\u0001\u03eb\u0006\u0000\u0004\u0001\u0001\u1008\u0000\u0002\u001a\u0003\u001a\u0004\u1409\u0001\u03ea\u001a\u03eb\u001a"

    .line 66
    .line 67
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    return-object p2

    .line 71
    :cond_5
    iget-byte p0, p0, Lrj1;->zbk:B

    .line 72
    .line 73
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0
.end method
