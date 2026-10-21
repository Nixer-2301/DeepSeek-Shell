.class final Lcom/local/deepseekshell/c1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/c1$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static a(IIIIIIIIIII)Lcom/local/deepseekshell/c1$a;
    .locals 3

    .line 1
    sub-int v0, p2, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-static {p8, v0}, Ljava/lang/Math;->min(II)I

    .line 9
    .line 10
    .line 11
    move-result p8

    .line 12
    sub-int v0, p3, p1

    .line 13
    .line 14
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-static {p9, v0}, Ljava/lang/Math;->min(II)I

    .line 19
    .line 20
    .line 21
    move-result p9

    .line 22
    sub-int v0, p6, p8

    .line 23
    .line 24
    div-int/lit8 v0, v0, 0x2

    .line 25
    .line 26
    add-int/2addr v0, p4

    .line 27
    add-int/2addr p6, p4

    .line 28
    sub-int v1, p2, p6

    .line 29
    .line 30
    add-int v2, p8, p10

    .line 31
    .line 32
    if-lt v1, v2, :cond_0

    .line 33
    .line 34
    add-int v0, p6, p10

    .line 35
    .line 36
    sub-int/2addr p7, p9

    .line 37
    div-int/lit8 p7, p7, 0x2

    .line 38
    .line 39
    :goto_0
    add-int/2addr p7, p5

    .line 40
    goto :goto_1

    .line 41
    :cond_0
    sub-int p6, p4, p0

    .line 42
    .line 43
    if-lt p6, v2, :cond_1

    .line 44
    .line 45
    sub-int/2addr p4, p8

    .line 46
    sub-int v0, p4, p10

    .line 47
    .line 48
    sub-int/2addr p7, p9

    .line 49
    div-int/lit8 p7, p7, 0x2

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    add-int p4, p5, p7

    .line 53
    .line 54
    sub-int p6, p3, p4

    .line 55
    .line 56
    add-int v1, p9, p10

    .line 57
    .line 58
    if-lt p6, v1, :cond_2

    .line 59
    .line 60
    add-int p7, p4, p10

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    sub-int p4, p5, p1

    .line 64
    .line 65
    if-lt p4, v1, :cond_3

    .line 66
    .line 67
    sub-int/2addr p5, p9

    .line 68
    sub-int p7, p5, p10

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_3
    sub-int/2addr p7, p9

    .line 72
    div-int/lit8 p7, p7, 0x2

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :goto_1
    new-instance p4, Lcom/local/deepseekshell/c1$a;

    .line 76
    .line 77
    sub-int/2addr p2, p8

    .line 78
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    .line 79
    .line 80
    .line 81
    move-result p2

    .line 82
    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    sub-int/2addr p3, p9

    .line 87
    invoke-static {p3, p7}, Ljava/lang/Math;->min(II)I

    .line 88
    .line 89
    .line 90
    move-result p2

    .line 91
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    invoke-direct {p4, p0, p1, p8, p9}, Lcom/local/deepseekshell/c1$a;-><init>(IIII)V

    .line 96
    .line 97
    .line 98
    return-object p4
.end method
