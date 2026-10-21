.class final Lkotlin/uuid/UuidV7Generator;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\t\u0008B\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0086\u0080\u0004R\u000f\u0010\u0004\u001a\u00020\u0005X\u0082\u00d4\u0008\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u0006\u001a\u00020\u0005X\u0082\u00d4\u0008\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u0007\u001a\u00020\u0008X\u0082\u00d4\u0008\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\nX\u0082\u0084\u0008\u00a2\u0006\u0004\n\u0002\u0010\u000b\u00a8\u0006\u0010"
    }
    d2 = {
        "Lkotlin/uuid/UuidV7Generator;",
        "",
        "<init>",
        "()V",
        "TIMESTAMP_BIAS_BITS",
        "",
        "VERSION_MASK",
        "OVERFLOW_MASK",
        "",
        "timestampAndCounter",
        "Lkotlin/concurrent/atomics/AtomicLong;",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "generate",
        "Lkotlin/uuid/Uuid;",
        "clock",
        "Lkotlin/time/Clock;",
        "kotlin-stdlib"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lkotlin/uuid/UuidV7Generator;

.field private static final OVERFLOW_MASK:J = 0x8000L

.field private static final TIMESTAMP_BIAS_BITS:I = 0x10

.field private static final VERSION_MASK:I = 0x7000

.field private static final timestampAndCounter:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lkotlin/uuid/UuidV7Generator;

    .line 2
    .line 3
    invoke-direct {v0}, Lkotlin/uuid/UuidV7Generator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkotlin/uuid/UuidV7Generator;->INSTANCE:Lkotlin/uuid/UuidV7Generator;

    .line 7
    .line 8
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    .line 9
    .line 10
    const-wide/16 v1, 0x0

    .line 11
    .line 12
    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lkotlin/uuid/UuidV7Generator;->timestampAndCounter:Ljava/util/concurrent/atomic/AtomicLong;

    .line 16
    .line 17
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final generate(Lkotlin/time/Clock;)Lkotlin/uuid/Uuid;
    .locals 16

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const/16 v0, 0xa

    .line 5
    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    invoke-static {v0}, Lkotlin/uuid/UuidKt__UuidJVMKt;->secureRandomBytes([B)V

    .line 9
    .line 10
    .line 11
    const/16 v1, 0x8

    .line 12
    .line 13
    aget-byte v2, v0, v1

    .line 14
    .line 15
    and-int/lit8 v2, v2, 0x7

    .line 16
    .line 17
    shl-int/lit8 v1, v2, 0x8

    .line 18
    .line 19
    const/16 v2, 0x9

    .line 20
    .line 21
    aget-byte v2, v0, v2

    .line 22
    .line 23
    and-int/lit16 v2, v2, 0xff

    .line 24
    .line 25
    or-int/2addr v1, v2

    .line 26
    or-int/lit16 v1, v1, 0x7000

    .line 27
    .line 28
    :cond_0
    sget-object v2, Lkotlin/uuid/UuidV7Generator;->timestampAndCounter:Ljava/util/concurrent/atomic/AtomicLong;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    invoke-interface/range {p1 .. p1}, Lkotlin/time/Clock;->now()Lkotlin/time/Instant;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v5}, Lkotlin/time/Instant;->toEpochMilliseconds()J

    .line 39
    .line 40
    .line 41
    move-result-wide v5

    .line 42
    const/16 v7, 0x10

    .line 43
    .line 44
    ushr-long v8, v3, v7

    .line 45
    .line 46
    cmp-long v10, v8, v5

    .line 47
    .line 48
    if-gez v10, :cond_1

    .line 49
    .line 50
    shl-long/2addr v5, v7

    .line 51
    int-to-long v7, v1

    .line 52
    or-long/2addr v5, v7

    .line 53
    invoke-virtual {v2, v3, v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    if-eqz v2, :cond_0

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    const-wide/16 v5, 0x1

    .line 61
    .line 62
    add-long v10, v3, v5

    .line 63
    .line 64
    const-wide/32 v12, 0x8000

    .line 65
    .line 66
    .line 67
    and-long/2addr v12, v10

    .line 68
    const-wide/16 v14, 0x0

    .line 69
    .line 70
    cmp-long v12, v12, v14

    .line 71
    .line 72
    if-eqz v12, :cond_2

    .line 73
    .line 74
    add-long/2addr v8, v5

    .line 75
    shl-long v5, v8, v7

    .line 76
    .line 77
    int-to-long v7, v1

    .line 78
    or-long/2addr v5, v7

    .line 79
    goto :goto_0

    .line 80
    :cond_2
    move-wide v5, v10

    .line 81
    :goto_0
    invoke-virtual {v2, v3, v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    if-eqz v2, :cond_0

    .line 86
    .line 87
    :goto_1
    const/4 v1, 0x0

    .line 88
    aget-byte v2, v0, v1

    .line 89
    .line 90
    and-int/lit8 v2, v2, 0x3f

    .line 91
    .line 92
    int-to-byte v2, v2

    .line 93
    or-int/lit8 v2, v2, -0x80

    .line 94
    .line 95
    int-to-byte v2, v2

    .line 96
    aput-byte v2, v0, v1

    .line 97
    .line 98
    invoke-static {v0, v1}, Lkotlin/uuid/UuidKt__UuidJVMKt;->getLongAt([BI)J

    .line 99
    .line 100
    .line 101
    move-result-wide v0

    .line 102
    sget-object v2, Lkotlin/uuid/Uuid;->Companion:Lkotlin/uuid/Uuid$Companion;

    .line 103
    .line 104
    invoke-virtual {v2, v5, v6, v0, v1}, Lkotlin/uuid/Uuid$Companion;->fromLongs(JJ)Lkotlin/uuid/Uuid;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    return-object v0
.end method
