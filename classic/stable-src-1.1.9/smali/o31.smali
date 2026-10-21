.class public abstract Lo31;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lq40;

.field public static final b:Lq40;

.field public static final c:Lq40;

.field public static final d:Lq40;

.field public static final e:Lq40;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lq40;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    const/4 v3, 0x1

    .line 6
    filled-new-array {v1, v2, v3}, [I

    .line 7
    .line 8
    .line 9
    move-result-object v4

    .line 10
    const/4 v5, 0x3

    .line 11
    invoke-direct {v0, v5, v4}, Lq40;-><init>(I[I)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Lo31;->a:Lq40;

    .line 15
    .line 16
    new-instance v0, Lq40;

    .line 17
    .line 18
    const/4 v4, 0x5

    .line 19
    const/4 v6, 0x4

    .line 20
    filled-new-array {v1, v2, v3, v5, v6}, [I

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-direct {v0, v4, v1}, Lq40;-><init>(I[I)V

    .line 25
    .line 26
    .line 27
    sput-object v0, Lo31;->b:Lq40;

    .line 28
    .line 29
    new-instance v0, Lq40;

    .line 30
    .line 31
    const/4 v1, 0x6

    .line 32
    new-array v2, v1, [I

    .line 33
    .line 34
    fill-array-data v2, :array_0

    .line 35
    .line 36
    .line 37
    invoke-direct {v0, v1, v2}, Lq40;-><init>(I[I)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lo31;->c:Lq40;

    .line 41
    .line 42
    new-array v0, v1, [I

    .line 43
    .line 44
    fill-array-data v0, :array_1

    .line 45
    .line 46
    .line 47
    invoke-static {v0}, Lq40;->b([I)Lq40;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    sput-object v0, Lo31;->d:Lq40;

    .line 52
    .line 53
    const/4 v0, 0x7

    .line 54
    new-array v0, v0, [I

    .line 55
    .line 56
    fill-array-data v0, :array_2

    .line 57
    .line 58
    .line 59
    invoke-static {v0}, Lq40;->b([I)Lq40;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    sput-object v0, Lo31;->e:Lq40;

    .line 64
    .line 65
    return-void

    .line 66
    nop

    .line 67
    :array_0
    .array-data 4
        0x0
        0x2
        0x1
        0x5
        0x3
        0x4
    .end array-data

    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    :array_1
    .array-data 4
        0x2
        0x1
        0x6
        0x5
        0x3
        0x4
    .end array-data

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    :array_2
    .array-data 4
        0x2
        0x1
        0x7
        0x5
        0x6
        0x3
        0x4
    .end array-data
.end method
