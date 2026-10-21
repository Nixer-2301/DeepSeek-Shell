.class public final Loz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:[Ljava/lang/String;

.field public final b:Landroid/os/Bundle;

.field public final c:I

.field public final d:Ljava/util/Map;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Ljava/lang/String;

.field public final h:[I


# direct methods
.method public constructor <init>(Lnz;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    iget-object v1, p1, Lnz;->a:[Ljava/lang/String;

    .line 7
    .line 8
    array-length v1, v1

    .line 9
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p1, Lnz;->a:[Ljava/lang/String;

    .line 13
    .line 14
    array-length v2, v1

    .line 15
    const/4 v3, 0x0

    .line 16
    move v4, v3

    .line 17
    move v5, v4

    .line 18
    :goto_0
    if-ge v4, v2, :cond_1

    .line 19
    .line 20
    aget-object v6, v1, v4

    .line 21
    .line 22
    const-string v7, "-xpcshell"

    .line 23
    .line 24
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v7

    .line 28
    if-eqz v7, :cond_0

    .line 29
    .line 30
    const/4 v5, 0x1

    .line 31
    goto :goto_1

    .line 32
    :cond_0
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    :goto_1
    add-int/lit8 v4, v4, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    iput-boolean v5, p0, Loz;->f:Z

    .line 39
    .line 40
    new-array v1, v3, [Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, [Ljava/lang/String;

    .line 47
    .line 48
    iput-object v0, p0, Loz;->a:[Ljava/lang/String;

    .line 49
    .line 50
    iget-object v0, p1, Lnz;->b:Landroid/os/Bundle;

    .line 51
    .line 52
    if-eqz v0, :cond_2

    .line 53
    .line 54
    new-instance v0, Landroid/os/Bundle;

    .line 55
    .line 56
    iget-object v1, p1, Lnz;->b:Landroid/os/Bundle;

    .line 57
    .line 58
    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 59
    .line 60
    .line 61
    goto :goto_2

    .line 62
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    .line 63
    .line 64
    const/4 v1, 0x3

    .line 65
    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 66
    .line 67
    .line 68
    :goto_2
    iput-object v0, p0, Loz;->b:Landroid/os/Bundle;

    .line 69
    .line 70
    iget v0, p1, Lnz;->c:I

    .line 71
    .line 72
    iput v0, p0, Loz;->c:I

    .line 73
    .line 74
    iget-object v0, p1, Lnz;->d:Ljava/util/Map;

    .line 75
    .line 76
    iput-object v0, p0, Loz;->d:Ljava/util/Map;

    .line 77
    .line 78
    iget-object v0, p1, Lnz;->e:Ljava/lang/String;

    .line 79
    .line 80
    iput-object v0, p0, Loz;->e:Ljava/lang/String;

    .line 81
    .line 82
    if-eqz v5, :cond_3

    .line 83
    .line 84
    iget-object v0, p1, Lnz;->f:Ljava/lang/String;

    .line 85
    .line 86
    goto :goto_3

    .line 87
    :cond_3
    const/4 v0, 0x0

    .line 88
    :goto_3
    iput-object v0, p0, Loz;->g:Ljava/lang/String;

    .line 89
    .line 90
    iget-object p1, p1, Lnz;->g:[I

    .line 91
    .line 92
    iput-object p1, p0, Loz;->h:[I

    .line 93
    .line 94
    return-void
.end method
