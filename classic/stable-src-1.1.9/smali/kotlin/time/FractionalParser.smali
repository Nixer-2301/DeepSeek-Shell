.class public final Lkotlin/time/FractionalParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008B\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J@\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2!\u0010\n\u001a\u001d\u0012\u0013\u0012\u00110\t\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000e\u0012\u0004\u0012\u00020\u000f0\u000bH\u0086\u0088\u0004\u00f8\u0001\u0000JA\u0010\u0010\u001a\u00020\t*\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\t2!\u0010\n\u001a\u001d\u0012\u0013\u0012\u00110\t\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000e\u0012\u0004\u0012\u00020\u000f0\u000bH\u0082\u0088\u0004\u0082\u0002\u0007\n\u0005\u0008\u009920\u0001\u00a8\u0006\u0012"
    }
    d2 = {
        "Lkotlin/time/FractionalParser;",
        "",
        "<init>",
        "()V",
        "parse",
        "",
        "value",
        "",
        "startIndex",
        "",
        "callback",
        "Lkotlin/Function1;",
        "Lkotlin/ParameterName;",
        "name",
        "endIndex",
        "",
        "parseDigits",
        "maxDigits",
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

.annotation build Lkotlin/jvm/internal/SourceDebugExtension;
    value = {
        "SMAP\nDuration.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Duration.kt\nkotlin/time/FractionalParser\n+ 2 Strings.kt\nkotlin/text/StringsKt__StringsKt\n*L\n1#1,1629:1\n1367#1,14:1630\n1367#1,14:1644\n1665#2,3:1658\n*S KotlinDebug\n*F\n+ 1 Duration.kt\nkotlin/time/FractionalParser\n*L\n1359#1:1630,14\n1360#1:1644,14\n1361#1:1658,3\n*E\n"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lkotlin/time/FractionalParser;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lkotlin/time/FractionalParser;

    .line 2
    .line 3
    invoke-direct {v0}, Lkotlin/time/FractionalParser;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkotlin/time/FractionalParser;->INSTANCE:Lkotlin/time/FractionalParser;

    .line 7
    .line 8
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

.method private final parseDigits(Ljava/lang/String;IILkotlin/jvm/functions/Function1;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)I"
        }
    .end annotation

    .line 1
    add-int p0, p2, p3

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    const/4 v0, 0x0

    .line 12
    move v1, p2

    .line 13
    move v2, v0

    .line 14
    :goto_0
    if-ge v1, p0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/16 v4, 0x30

    .line 21
    .line 22
    if-gt v4, v3, :cond_0

    .line 23
    .line 24
    const/16 v4, 0x3a

    .line 25
    .line 26
    if-ge v3, v4, :cond_0

    .line 27
    .line 28
    shl-int/lit8 v4, v2, 0x3

    .line 29
    .line 30
    shl-int/lit8 v2, v2, 0x1

    .line 31
    .line 32
    add-int/2addr v4, v2

    .line 33
    add-int/lit8 v3, v3, -0x30

    .line 34
    .line 35
    add-int v2, v3, v4

    .line 36
    .line 37
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    sub-int p0, v1, p2

    .line 41
    .line 42
    sub-int/2addr p3, p0

    .line 43
    :goto_1
    if-ge v0, p3, :cond_1

    .line 44
    .line 45
    shl-int/lit8 p0, v2, 0x3

    .line 46
    .line 47
    shl-int/lit8 p1, v2, 0x1

    .line 48
    .line 49
    add-int v2, p0, p1

    .line 50
    .line 51
    add-int/lit8 v0, v0, 0x1

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {p4, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    return v2
.end method


# virtual methods
.method public final parse(Ljava/lang/String;ILkotlin/jvm/functions/Function1;)J
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)J"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    add-int/lit8 p0, p2, 0x6

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    const/4 v0, 0x0

    .line 18
    move v1, p2

    .line 19
    move v2, v0

    .line 20
    :goto_0
    const/16 v3, 0x3a

    .line 21
    .line 22
    const/16 v4, 0x30

    .line 23
    .line 24
    if-ge v1, p0, :cond_0

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    if-gt v4, v5, :cond_0

    .line 31
    .line 32
    if-ge v5, v3, :cond_0

    .line 33
    .line 34
    shl-int/lit8 v3, v2, 0x3

    .line 35
    .line 36
    shl-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    add-int/2addr v3, v2

    .line 39
    add-int/lit8 v5, v5, -0x30

    .line 40
    .line 41
    add-int v2, v5, v3

    .line 42
    .line 43
    add-int/lit8 v1, v1, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    sub-int p0, v1, p2

    .line 47
    .line 48
    rsub-int/lit8 p0, p0, 0x6

    .line 49
    .line 50
    move p2, v0

    .line 51
    :goto_1
    if-ge p2, p0, :cond_1

    .line 52
    .line 53
    shl-int/lit8 v5, v2, 0x3

    .line 54
    .line 55
    shl-int/lit8 v2, v2, 0x1

    .line 56
    .line 57
    add-int/2addr v2, v5

    .line 58
    add-int/lit8 p2, p2, 0x1

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_1
    add-int/lit8 p0, v1, 0x9

    .line 62
    .line 63
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 64
    .line 65
    .line 66
    move-result p2

    .line 67
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    move v5, v0

    .line 72
    move p2, v1

    .line 73
    :goto_2
    if-ge p2, p0, :cond_2

    .line 74
    .line 75
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    if-gt v4, v6, :cond_2

    .line 80
    .line 81
    if-ge v6, v3, :cond_2

    .line 82
    .line 83
    shl-int/lit8 v7, v5, 0x3

    .line 84
    .line 85
    shl-int/lit8 v5, v5, 0x1

    .line 86
    .line 87
    add-int/2addr v7, v5

    .line 88
    add-int/lit8 v6, v6, -0x30

    .line 89
    .line 90
    add-int v5, v6, v7

    .line 91
    .line 92
    add-int/lit8 p2, p2, 0x1

    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_2
    sub-int p0, p2, v1

    .line 96
    .line 97
    rsub-int/lit8 p0, p0, 0x9

    .line 98
    .line 99
    :goto_3
    if-ge v0, p0, :cond_3

    .line 100
    .line 101
    shl-int/lit8 v1, v5, 0x3

    .line 102
    .line 103
    shl-int/lit8 v5, v5, 0x1

    .line 104
    .line 105
    add-int/2addr v5, v1

    .line 106
    add-int/lit8 v0, v0, 0x1

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :cond_3
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    if-ge p2, p0, :cond_4

    .line 114
    .line 115
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-gt v4, p0, :cond_4

    .line 120
    .line 121
    if-ge p0, v3, :cond_4

    .line 122
    .line 123
    add-int/lit8 p2, p2, 0x1

    .line 124
    .line 125
    goto :goto_4

    .line 126
    :cond_4
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    int-to-long p0, v2

    .line 134
    const-wide/32 p2, 0x3b9aca00

    .line 135
    .line 136
    .line 137
    mul-long/2addr p0, p2

    .line 138
    int-to-long p2, v5

    .line 139
    add-long/2addr p0, p2

    .line 140
    return-wide p0
.end method
