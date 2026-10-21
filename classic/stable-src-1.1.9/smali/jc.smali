.class public abstract Ljc;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:[C

.field public static final b:[B


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const-string v0, "line.separator"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    const/16 v0, 0x40

    .line 7
    .line 8
    new-array v1, v0, [C

    .line 9
    .line 10
    sput-object v1, Ljc;->a:[C

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    const/16 v2, 0x41

    .line 14
    .line 15
    move v3, v1

    .line 16
    :goto_0
    const/16 v4, 0x5a

    .line 17
    .line 18
    if-gt v2, v4, :cond_0

    .line 19
    .line 20
    sget-object v4, Ljc;->a:[C

    .line 21
    .line 22
    add-int/lit8 v5, v3, 0x1

    .line 23
    .line 24
    aput-char v2, v4, v3

    .line 25
    .line 26
    add-int/lit8 v2, v2, 0x1

    .line 27
    .line 28
    int-to-char v2, v2

    .line 29
    move v3, v5

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const/16 v2, 0x61

    .line 32
    .line 33
    :goto_1
    const/16 v4, 0x7a

    .line 34
    .line 35
    if-gt v2, v4, :cond_1

    .line 36
    .line 37
    sget-object v4, Ljc;->a:[C

    .line 38
    .line 39
    add-int/lit8 v5, v3, 0x1

    .line 40
    .line 41
    aput-char v2, v4, v3

    .line 42
    .line 43
    add-int/lit8 v2, v2, 0x1

    .line 44
    .line 45
    int-to-char v2, v2

    .line 46
    move v3, v5

    .line 47
    goto :goto_1

    .line 48
    :cond_1
    const/16 v2, 0x30

    .line 49
    .line 50
    :goto_2
    const/16 v4, 0x39

    .line 51
    .line 52
    if-gt v2, v4, :cond_2

    .line 53
    .line 54
    sget-object v4, Ljc;->a:[C

    .line 55
    .line 56
    add-int/lit8 v5, v3, 0x1

    .line 57
    .line 58
    aput-char v2, v4, v3

    .line 59
    .line 60
    add-int/lit8 v2, v2, 0x1

    .line 61
    .line 62
    int-to-char v2, v2

    .line 63
    move v3, v5

    .line 64
    goto :goto_2

    .line 65
    :cond_2
    sget-object v2, Ljc;->a:[C

    .line 66
    .line 67
    add-int/lit8 v4, v3, 0x1

    .line 68
    .line 69
    const/16 v5, 0x2b

    .line 70
    .line 71
    aput-char v5, v2, v3

    .line 72
    .line 73
    const/16 v3, 0x2f

    .line 74
    .line 75
    aput-char v3, v2, v4

    .line 76
    .line 77
    const/16 v2, 0x80

    .line 78
    .line 79
    new-array v2, v2, [B

    .line 80
    .line 81
    sput-object v2, Ljc;->b:[B

    .line 82
    .line 83
    move v2, v1

    .line 84
    :goto_3
    sget-object v3, Ljc;->b:[B

    .line 85
    .line 86
    array-length v4, v3

    .line 87
    if-ge v2, v4, :cond_3

    .line 88
    .line 89
    const/4 v4, -0x1

    .line 90
    aput-byte v4, v3, v2

    .line 91
    .line 92
    add-int/lit8 v2, v2, 0x1

    .line 93
    .line 94
    goto :goto_3

    .line 95
    :cond_3
    :goto_4
    if-ge v1, v0, :cond_4

    .line 96
    .line 97
    sget-object v2, Ljc;->b:[B

    .line 98
    .line 99
    sget-object v3, Ljc;->a:[C

    .line 100
    .line 101
    aget-char v3, v3, v1

    .line 102
    .line 103
    int-to-byte v4, v1

    .line 104
    aput-byte v4, v2, v3

    .line 105
    .line 106
    add-int/lit8 v1, v1, 0x1

    .line 107
    .line 108
    goto :goto_4

    .line 109
    :cond_4
    return-void
.end method
