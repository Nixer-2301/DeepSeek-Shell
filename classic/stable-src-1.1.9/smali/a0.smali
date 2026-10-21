.class public final La0;
.super Ljava/lang/Object;

# interfaces
.implements Lis0;
.implements Llw0;


# instance fields
.field public c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(IB)V
    .locals 7

    .line 1
    const/4 p2, 0x0

    .line 2
    packed-switch p1, :pswitch_data_0

    .line 3
    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    const/4 v3, 0x4

    .line 24
    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 25
    .line 26
    .line 27
    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    .line 29
    .line 30
    new-instance v2, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-class v3, Lorg/mozilla/gecko/process/GeckoChildProcessServices;

    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const-string v3, "$"

    .line 42
    .line 43
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    array-length v2, p1

    .line 54
    move v3, p2

    .line 55
    :goto_0
    if-ge p2, v2, :cond_2

    .line 56
    .line 57
    aget-object v4, p1, p2

    .line 58
    .line 59
    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v5

    .line 65
    if-eqz v5, :cond_1

    .line 66
    .line 67
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    if-eq v5, v6, :cond_0

    .line 76
    .line 77
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 78
    .line 79
    .line 80
    move-result v5

    .line 81
    invoke-virtual {v4, v5}, Ljava/lang/String;->codePointAt(I)I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    invoke-static {v4}, Ljava/lang/Character;->isDigit(I)Z

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-eqz v4, :cond_1

    .line 90
    .line 91
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 92
    .line 93
    :cond_1
    add-int/lit8 p2, p2, 0x1

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_2
    if-lez v3, :cond_3

    .line 97
    .line 98
    iput v3, p0, La0;->c:I

    .line 99
    .line 100
    new-instance p1, Ljava/util/BitSet;

    .line 101
    .line 102
    invoke-direct {p1, v3}, Ljava/util/BitSet;-><init>(I)V

    .line 103
    .line 104
    .line 105
    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    .line 106
    .line 107
    new-instance p1, Ljava/security/SecureRandom;

    .line 108
    .line 109
    invoke-direct {p1}, Ljava/security/SecureRandom;-><init>()V

    .line 110
    .line 111
    .line 112
    iput-object p1, p0, La0;->k:Ljava/lang/Object;

    .line 113
    .line 114
    return-void

    .line 115
    :cond_3
    const-string p0, "Could not count "

    .line 116
    .line 117
    const-string p1, " services in manifest"

    .line 118
    .line 119
    invoke-static {p0, v0, p1}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    throw v1

    .line 127
    :catch_0
    const-string p0, "Should not happen: Can\'t get package info of own package"

    .line 128
    .line 129
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 130
    .line 131
    .line 132
    throw v1

    .line 133
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    .line 135
    .line 136
    const/16 p1, 0x8

    .line 137
    .line 138
    new-array p1, p1, [Ljava/lang/Object;

    .line 139
    .line 140
    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    .line 141
    .line 142
    iput p2, p0, La0;->c:I

    .line 143
    .line 144
    return-void

    .line 145
    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(II)V
    .locals 0

    packed-switch p2, :pswitch_data_0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-int/lit8 p1, p1, 0x2

    .line 153
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 154
    iput p1, p0, La0;->c:I

    return-void

    .line 155
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/2addr p1, p1

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, La0;->c:I

    return-void

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 149
    iput v0, p0, La0;->c:I

    .line 150
    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh5;I)V
    .locals 1

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lsi2;

    .line 146
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-object v0, p0, La0;->k:Ljava/lang/Object;

    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    invoke-static {}, Loy2;->k()V

    iput p2, p0, La0;->c:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/io/Serializable;)V
    .locals 0

    .line 151
    iput-object p1, p0, La0;->j:Ljava/lang/Object;

    iput p2, p0, La0;->c:I

    iput-object p3, p0, La0;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    iget-object p0, p0, La0;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Ljava/util/BitSet;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->get(I)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->clear(I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "Releasing an unallocated id="

    .line 24
    .line 25
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public b(Lorg/mozilla/gecko/process/c;)Lhs0;
    .locals 1

    .line 1
    new-instance p0, Lup0;

    .line 2
    .line 3
    const/16 v0, 0x14

    .line 4
    .line 5
    invoke-direct {p0, p1, v0}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-static {v1}, Lzp;->a(Landroid/graphics/drawable/Drawable;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    if-eqz v1, :cond_1

    .line 15
    .line 16
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Ldy0;

    .line 19
    .line 20
    if-eqz p0, :cond_1

    .line 21
    .line 22
    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {v1, p0, v0}, Li5;->d(Landroid/graphics/drawable/Drawable;Ldy0;[I)V

    .line 27
    .line 28
    .line 29
    :cond_1
    return-void
.end method

.method public d()Ljava/lang/String;
    .locals 6

    .line 1
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/BitSet;

    .line 4
    .line 5
    iget v1, p0, La0;->c:I

    .line 6
    .line 7
    new-array v2, v1, [I

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    move v4, v3

    .line 11
    :goto_0
    if-ge v3, v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    if-nez v5, :cond_0

    .line 18
    .line 19
    aput v3, v2, v4

    .line 20
    .line 21
    add-int/lit8 v4, v4, 0x1

    .line 22
    .line 23
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    if-eqz v4, :cond_2

    .line 27
    .line 28
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Ljava/security/SecureRandom;

    .line 31
    .line 32
    invoke-virtual {p0, v4}, Ljava/util/Random;->nextInt(I)I

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    aget p0, v2, p0

    .line 37
    .line 38
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->set(I)V

    .line 39
    .line 40
    .line 41
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :cond_2
    const-string p0, "No more content services available"

    .line 47
    .line 48
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    return-object p0
.end method

.method public e()Leo0;
    .locals 2

    .line 1
    iget-object v0, p0, La0;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx40;

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget v0, p0, La0;->c:I

    .line 8
    .line 9
    iget-object v1, p0, La0;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, [Ljava/lang/Object;

    .line 12
    .line 13
    invoke-static {v0, v1, p0}, Leo0;->e(I[Ljava/lang/Object;La0;)Leo0;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Lx40;

    .line 20
    .line 21
    if-nez p0, :cond_0

    .line 22
    .line 23
    return-object v0

    .line 24
    :cond_0
    invoke-virtual {p0}, Lx40;->a()Ljava/lang/IllegalArgumentException;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    throw p0

    .line 29
    :cond_1
    invoke-virtual {v0}, Lx40;->a()Ljava/lang/IllegalArgumentException;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    throw p0
.end method

.method public f(I)Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/util/SparseArray;

    .line 4
    .line 5
    iget v1, p0, La0;->c:I

    .line 6
    .line 7
    const/4 v2, -0x1

    .line 8
    if-ne v1, v2, :cond_0

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput v1, p0, La0;->c:I

    .line 12
    .line 13
    :cond_0
    :goto_0
    iget v1, p0, La0;->c:I

    .line 14
    .line 15
    if-lez v1, :cond_1

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-ge p1, v1, :cond_1

    .line 22
    .line 23
    iget v1, p0, La0;->c:I

    .line 24
    .line 25
    add-int/lit8 v1, v1, -0x1

    .line 26
    .line 27
    iput v1, p0, La0;->c:I

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    :goto_1
    iget v1, p0, La0;->c:I

    .line 31
    .line 32
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    add-int/lit8 v2, v2, -0x1

    .line 37
    .line 38
    if-ge v1, v2, :cond_2

    .line 39
    .line 40
    iget v1, p0, La0;->c:I

    .line 41
    .line 42
    add-int/lit8 v1, v1, 0x1

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    if-lt p1, v1, :cond_2

    .line 49
    .line 50
    iget v1, p0, La0;->c:I

    .line 51
    .line 52
    add-int/lit8 v1, v1, 0x1

    .line 53
    .line 54
    iput v1, p0, La0;->c:I

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_2
    iget p0, p0, La0;->c:I

    .line 58
    .line 59
    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    return-object p0
.end method

.method public g(I)Lh;
    .locals 14

    .line 1
    iget-object v0, p0, La0;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [[B

    .line 4
    .line 5
    iget v1, p0, La0;->c:I

    .line 6
    .line 7
    iget-object p0, p0, La0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lp70;

    .line 10
    .line 11
    instance-of v2, p0, Lg50;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    move-object v2, p0

    .line 17
    check-cast v2, Lg50;

    .line 18
    .line 19
    iput-boolean v3, v2, Lg50;->n:Z

    .line 20
    .line 21
    invoke-virtual {v2}, Lg50;->c()Z

    .line 22
    .line 23
    .line 24
    :cond_0
    invoke-static {p0, p1}, Lm;->n(Ljava/io/InputStream;I)I

    .line 25
    .line 26
    .line 27
    move-result v7

    .line 28
    const/4 v2, 0x1

    .line 29
    const/16 v4, 0x8

    .line 30
    .line 31
    const/16 v5, 0x11

    .line 32
    .line 33
    const/16 v6, 0x10

    .line 34
    .line 35
    move v8, v5

    .line 36
    const/4 v5, 0x4

    .line 37
    const/4 v9, 0x3

    .line 38
    if-eq v7, v9, :cond_2

    .line 39
    .line 40
    if-eq v7, v5, :cond_2

    .line 41
    .line 42
    if-eq v7, v6, :cond_2

    .line 43
    .line 44
    if-eq v7, v8, :cond_2

    .line 45
    .line 46
    if-ne v7, v4, :cond_1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    move v10, v3

    .line 50
    goto :goto_1

    .line 51
    :cond_2
    :goto_0
    move v10, v2

    .line 52
    :goto_1
    invoke-static {p0, v1, v10}, Lm;->g(Ljava/io/InputStream;IZ)I

    .line 53
    .line 54
    .line 55
    move-result v10

    .line 56
    const/4 v11, 0x0

    .line 57
    const/16 v12, 0x40

    .line 58
    .line 59
    if-gez v10, :cond_b

    .line 60
    .line 61
    and-int/lit8 v10, p1, 0x20

    .line 62
    .line 63
    if-eqz v10, :cond_a

    .line 64
    .line 65
    new-instance v10, Lg50;

    .line 66
    .line 67
    invoke-direct {v10, p0, v1}, Lg50;-><init>(Ljava/io/InputStream;I)V

    .line 68
    .line 69
    .line 70
    new-instance p0, La0;

    .line 71
    .line 72
    invoke-direct {p0, v10, v1, v0}, La0;-><init>(Ljava/lang/Object;ILjava/io/Serializable;)V

    .line 73
    .line 74
    .line 75
    and-int/lit16 p1, p1, 0xc0

    .line 76
    .line 77
    if-eqz p1, :cond_4

    .line 78
    .line 79
    if-ne v12, p1, :cond_3

    .line 80
    .line 81
    new-instance p1, Lpb;

    .line 82
    .line 83
    invoke-direct {p1, v12, v7, p0}, Lzb;-><init>(IILa0;)V

    .line 84
    .line 85
    .line 86
    return-object p1

    .line 87
    :cond_3
    new-instance v0, Lzb;

    .line 88
    .line 89
    invoke-direct {v0, p1, v7, p0}, Lzb;-><init>(IILa0;)V

    .line 90
    .line 91
    .line 92
    return-object v0

    .line 93
    :cond_4
    if-eq v7, v9, :cond_9

    .line 94
    .line 95
    if-eq v7, v5, :cond_8

    .line 96
    .line 97
    if-eq v7, v4, :cond_7

    .line 98
    .line 99
    if-eq v7, v6, :cond_6

    .line 100
    .line 101
    if-ne v7, v8, :cond_5

    .line 102
    .line 103
    new-instance p1, Lwb;

    .line 104
    .line 105
    invoke-direct {p1, v2}, Lwb;-><init>(I)V

    .line 106
    .line 107
    .line 108
    iput-object p0, p1, Lwb;->j:La0;

    .line 109
    .line 110
    return-object p1

    .line 111
    :cond_5
    const-string p0, "unknown BER object encountered: 0x"

    .line 112
    .line 113
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    invoke-static {p1, p0}, Llq;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    return-object v11

    .line 121
    :cond_6
    new-instance p1, Lwb;

    .line 122
    .line 123
    invoke-direct {p1, v3}, Lwb;-><init>(I)V

    .line 124
    .line 125
    .line 126
    iput-object p0, p1, Lwb;->j:La0;

    .line 127
    .line 128
    return-object p1

    .line 129
    :cond_7
    new-instance p1, Lwb;

    .line 130
    .line 131
    invoke-direct {p1, p0}, Lwb;-><init>(La0;)V

    .line 132
    .line 133
    .line 134
    return-object p1

    .line 135
    :cond_8
    new-instance p1, Lub;

    .line 136
    .line 137
    invoke-direct {p1, p0}, Lub;-><init>(La0;)V

    .line 138
    .line 139
    .line 140
    return-object p1

    .line 141
    :cond_9
    new-instance p1, Lrb;

    .line 142
    .line 143
    invoke-direct {p1, p0}, Lrb;-><init>(La0;)V

    .line 144
    .line 145
    .line 146
    return-object p1

    .line 147
    :cond_a
    const-string p0, "indefinite-length primitive encoding encountered"

    .line 148
    .line 149
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    return-object v11

    .line 153
    :cond_b
    new-instance v13, Lzo;

    .line 154
    .line 155
    invoke-direct {v13, p0, v10, v1}, Lzo;-><init>(Ljava/io/InputStream;II)V

    .line 156
    .line 157
    .line 158
    and-int/lit16 p0, p1, 0xe0

    .line 159
    .line 160
    if-nez p0, :cond_11

    .line 161
    .line 162
    if-eq v7, v9, :cond_10

    .line 163
    .line 164
    if-eq v7, v5, :cond_f

    .line 165
    .line 166
    if-eq v7, v4, :cond_e

    .line 167
    .line 168
    if-eq v7, v6, :cond_d

    .line 169
    .line 170
    if-eq v7, v8, :cond_c

    .line 171
    .line 172
    :try_start_0
    invoke-static {v7, v13, v0}, Lm;->c(ILzo;[[B)Lv;

    .line 173
    .line 174
    .line 175
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 176
    return-object p0

    .line 177
    :catch_0
    move-exception v0

    .line 178
    move-object p0, v0

    .line 179
    new-instance p1, Lk;

    .line 180
    .line 181
    const-string v0, "corrupted stream detected"

    .line 182
    .line 183
    invoke-direct {p1, v0, p0, v3}, Lk;-><init>(Ljava/lang/String;Ljava/lang/RuntimeException;I)V

    .line 184
    .line 185
    .line 186
    throw p1

    .line 187
    :cond_c
    new-instance p0, Lk;

    .line 188
    .line 189
    const-string p1, "sequences must use constructed encoding (see X.690 8.9.1/8.10.1)"

    .line 190
    .line 191
    invoke-direct {p0, p1}, Lk;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    throw p0

    .line 195
    :cond_d
    new-instance p0, Lk;

    .line 196
    .line 197
    const-string p1, "sets must use constructed encoding (see X.690 8.11.1/8.12.1)"

    .line 198
    .line 199
    invoke-direct {p0, p1}, Lk;-><init>(Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    throw p0

    .line 203
    :cond_e
    new-instance p0, Lk;

    .line 204
    .line 205
    const-string p1, "externals must use constructed encoding (see X.690 8.18)"

    .line 206
    .line 207
    invoke-direct {p0, p1}, Lk;-><init>(Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    throw p0

    .line 211
    :cond_f
    new-instance p0, Lub;

    .line 212
    .line 213
    invoke-direct {p0}, Lub;-><init>()V

    .line 214
    .line 215
    .line 216
    iput-object v13, p0, Lub;->j:Ljava/lang/Object;

    .line 217
    .line 218
    return-object p0

    .line 219
    :cond_10
    new-instance p0, Lol;

    .line 220
    .line 221
    invoke-direct {p0, v13}, Lol;-><init>(Lzo;)V

    .line 222
    .line 223
    .line 224
    return-object p0

    .line 225
    :cond_11
    new-instance p0, La0;

    .line 226
    .line 227
    iget v1, v13, Lp70;->j:I

    .line 228
    .line 229
    invoke-direct {p0, v13, v1, v0}, La0;-><init>(Ljava/lang/Object;ILjava/io/Serializable;)V

    .line 230
    .line 231
    .line 232
    move v0, v6

    .line 233
    and-int/lit16 v6, p1, 0xc0

    .line 234
    .line 235
    if-eqz v6, :cond_16

    .line 236
    .line 237
    and-int/lit8 p1, p1, 0x20

    .line 238
    .line 239
    if-eqz p1, :cond_12

    .line 240
    .line 241
    move v3, v2

    .line 242
    :cond_12
    if-ne v12, v6, :cond_15

    .line 243
    .line 244
    if-nez v3, :cond_14

    .line 245
    .line 246
    invoke-virtual {v13}, Lzo;->c()[B

    .line 247
    .line 248
    .line 249
    move-result-object p0

    .line 250
    new-instance v4, Lyb;

    .line 251
    .line 252
    new-instance v8, Lcl;

    .line 253
    .line 254
    invoke-direct {v8, p0}, Ls;-><init>([B)V

    .line 255
    .line 256
    .line 257
    const/4 v9, 0x2

    .line 258
    invoke-direct/range {v4 .. v9}, Lyb;-><init>(IIILh;I)V

    .line 259
    .line 260
    .line 261
    if-eq v6, v12, :cond_13

    .line 262
    .line 263
    goto :goto_2

    .line 264
    :cond_13
    new-instance p0, Lml;

    .line 265
    .line 266
    invoke-direct {p0, v4}, Lb;-><init>(Lc0;)V

    .line 267
    .line 268
    .line 269
    move-object v4, p0

    .line 270
    goto :goto_2

    .line 271
    :cond_14
    invoke-virtual {p0}, La0;->m()Li;

    .line 272
    .line 273
    .line 274
    move-result-object p0

    .line 275
    invoke-static {v6, v7, p0}, Lc0;->r(IILi;)Lc0;

    .line 276
    .line 277
    .line 278
    move-result-object v4

    .line 279
    :goto_2
    check-cast v4, Lml;

    .line 280
    .line 281
    return-object v4

    .line 282
    :cond_15
    new-instance p1, Lrl;

    .line 283
    .line 284
    invoke-direct {p1, v6, v7, v3, p0}, Lrl;-><init>(IIZLa0;)V

    .line 285
    .line 286
    .line 287
    return-object p1

    .line 288
    :cond_16
    if-eq v7, v9, :cond_1b

    .line 289
    .line 290
    if-eq v7, v5, :cond_1a

    .line 291
    .line 292
    if-eq v7, v4, :cond_19

    .line 293
    .line 294
    if-eq v7, v0, :cond_18

    .line 295
    .line 296
    if-ne v7, v8, :cond_17

    .line 297
    .line 298
    new-instance p1, Lwb;

    .line 299
    .line 300
    const/4 v0, 0x4

    .line 301
    invoke-direct {p1, v0}, Lwb;-><init>(I)V

    .line 302
    .line 303
    .line 304
    iput-object p0, p1, Lwb;->j:La0;

    .line 305
    .line 306
    return-object p1

    .line 307
    :cond_17
    const-string p0, "unknown DL object encountered: 0x"

    .line 308
    .line 309
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object p1

    .line 313
    invoke-static {p1, p0}, Llq;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    .line 315
    .line 316
    return-object v11

    .line 317
    :cond_18
    new-instance p1, Lwb;

    .line 318
    .line 319
    invoke-direct {p1, v9}, Lwb;-><init>(I)V

    .line 320
    .line 321
    .line 322
    iput-object p0, p1, Lwb;->j:La0;

    .line 323
    .line 324
    return-object p1

    .line 325
    :cond_19
    new-instance p1, Lwb;

    .line 326
    .line 327
    invoke-direct {p1, p0}, Lwb;-><init>(La0;)V

    .line 328
    .line 329
    .line 330
    return-object p1

    .line 331
    :cond_1a
    new-instance p1, Lub;

    .line 332
    .line 333
    invoke-direct {p1, p0}, Lub;-><init>(La0;)V

    .line 334
    .line 335
    .line 336
    return-object p1

    .line 337
    :cond_1b
    new-instance p1, Lrb;

    .line 338
    .line 339
    invoke-direct {p1, p0}, Lrb;-><init>(La0;)V

    .line 340
    .line 341
    .line 342
    return-object p1
.end method

.method public h(Landroid/util/AttributeSet;I)V
    .locals 7

    .line 1
    iget-object p0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v0, p0

    .line 4
    check-cast v0, Landroid/widget/ImageView;

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    sget-object v1, Lkn0;->AppCompatImageView:[I

    .line 11
    .line 12
    invoke-static {p0, p1, v1, p2}, Lv6;->y(Landroid/content/Context;Landroid/util/AttributeSet;[II)Lv6;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    iget-object v1, p0, Lv6;->j:Ljava/lang/Object;

    .line 17
    .line 18
    move-object v6, v1

    .line 19
    check-cast v6, Landroid/content/res/TypedArray;

    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    sget-object v2, Lkn0;->AppCompatImageView:[I

    .line 26
    .line 27
    iget-object v3, p0, Lv6;->j:Ljava/lang/Object;

    .line 28
    .line 29
    move-object v4, v3

    .line 30
    check-cast v4, Landroid/content/res/TypedArray;

    .line 31
    .line 32
    move-object v3, p1

    .line 33
    move v5, p2

    .line 34
    invoke-static/range {v0 .. v5}, Lt21;->i(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 35
    .line 36
    .line 37
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    const/4 p2, -0x1

    .line 42
    if-nez p1, :cond_0

    .line 43
    .line 44
    sget v1, Lkn0;->AppCompatImageView_srcCompat:I

    .line 45
    .line 46
    invoke-virtual {v6, v1, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eq v1, p2, :cond_0

    .line 51
    .line 52
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-static {p1, v1}, Lkw1;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    if-eqz p1, :cond_0

    .line 61
    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :catchall_0
    move-exception v0

    .line 67
    move-object p1, v0

    .line 68
    goto :goto_1

    .line 69
    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 70
    .line 71
    invoke-static {p1}, Lzp;->a(Landroid/graphics/drawable/Drawable;)V

    .line 72
    .line 73
    .line 74
    :cond_1
    sget p1, Lkn0;->AppCompatImageView_tint:I

    .line 75
    .line 76
    invoke-virtual {v6, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    if-eqz p1, :cond_2

    .line 81
    .line 82
    sget p1, Lkn0;->AppCompatImageView_tint:I

    .line 83
    .line 84
    invoke-virtual {p0, p1}, Lv6;->o(I)Landroid/content/res/ColorStateList;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 89
    .line 90
    .line 91
    :cond_2
    sget p1, Lkn0;->AppCompatImageView_tintMode:I

    .line 92
    .line 93
    invoke-virtual {v6, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 94
    .line 95
    .line 96
    move-result p1

    .line 97
    if-eqz p1, :cond_3

    .line 98
    .line 99
    sget p1, Lkn0;->AppCompatImageView_tintMode:I

    .line 100
    .line 101
    invoke-virtual {v6, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    const/4 p2, 0x0

    .line 106
    invoke-static {p1, p2}, Lzp;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    .line 112
    .line 113
    :cond_3
    invoke-virtual {p0}, Lv6;->D()V

    .line 114
    .line 115
    .line 116
    return-void

    .line 117
    :goto_1
    invoke-virtual {p0}, Lv6;->D()V

    .line 118
    .line 119
    .line 120
    throw p1
.end method

.method public i()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lgr;

    .line 4
    .line 5
    iget-object v1, p0, La0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lkb;

    .line 8
    .line 9
    iget p0, p0, La0;->c:I

    .line 10
    .line 11
    iget-object v0, v0, Lgr;->l:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Lv6;

    .line 14
    .line 15
    add-int/lit8 p0, p0, 0x1

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v1, p0, v2}, Lv6;->G(Lkb;IZ)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public j(II)Lc0;
    .locals 10

    .line 1
    invoke-virtual {p0}, La0;->m()Li;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget v0, p0, Li;->b:I

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    if-ne v0, v2, :cond_0

    .line 10
    .line 11
    new-instance v3, Lyb;

    .line 12
    .line 13
    invoke-virtual {p0, v1}, Li;->f(I)Lh;

    .line 14
    .line 15
    .line 16
    move-result-object v7

    .line 17
    const/4 v8, 0x0

    .line 18
    const/4 v4, 0x3

    .line 19
    move v5, p1

    .line 20
    move v6, p2

    .line 21
    invoke-direct/range {v3 .. v8}, Lyb;-><init>(IIILh;I)V

    .line 22
    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    move v5, p1

    .line 26
    move v6, p2

    .line 27
    new-instance v4, Lyb;

    .line 28
    .line 29
    sget-object p1, Lsb;->a:Lvb;

    .line 30
    .line 31
    if-ge v0, v2, :cond_1

    .line 32
    .line 33
    sget-object p0, Lsb;->a:Lvb;

    .line 34
    .line 35
    move-object v8, p0

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    new-instance p1, Lvb;

    .line 38
    .line 39
    invoke-direct {p1, p0}, Ly;-><init>(Li;)V

    .line 40
    .line 41
    .line 42
    move-object v8, p1

    .line 43
    :goto_0
    const/4 v9, 0x0

    .line 44
    move v7, v6

    .line 45
    move v6, v5

    .line 46
    const/4 v5, 0x4

    .line 47
    invoke-direct/range {v4 .. v9}, Lyb;-><init>(IIILh;I)V

    .line 48
    .line 49
    .line 50
    move v5, v6

    .line 51
    move-object v3, v4

    .line 52
    :goto_1
    const/16 p0, 0x40

    .line 53
    .line 54
    if-eq v5, p0, :cond_2

    .line 55
    .line 56
    return-object v3

    .line 57
    :cond_2
    new-instance p0, Lob;

    .line 58
    .line 59
    invoke-direct {p0, v3, v1}, Lob;-><init>(Lc0;I)V

    .line 60
    .line 61
    .line 62
    return-object p0
.end method

.method public k()V
    .locals 2

    .line 1
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, La0;

    .line 4
    .line 5
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lij0;

    .line 8
    .line 9
    sget-object v0, Lb11;->b:[B

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    array-length v1, v0

    .line 15
    invoke-virtual {p0, v1, v0}, Lij0;->D(I[B)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public l(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget v0, p0, La0;->c:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    mul-int/lit8 v0, v0, 0x2

    .line 6
    .line 7
    iget-object v1, p0, La0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, [Ljava/lang/Object;

    .line 10
    .line 11
    array-length v2, v1

    .line 12
    if-le v0, v2, :cond_0

    .line 13
    .line 14
    array-length v2, v1

    .line 15
    invoke-static {v2, v0}, Ln40;->e(II)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 24
    .line 25
    :cond_0
    invoke-static {p1, p2}, Luz1;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v0, [Ljava/lang/Object;

    .line 31
    .line 32
    iget v1, p0, La0;->c:I

    .line 33
    .line 34
    mul-int/lit8 v2, v1, 0x2

    .line 35
    .line 36
    aput-object p1, v0, v2

    .line 37
    .line 38
    add-int/lit8 v2, v2, 0x1

    .line 39
    .line 40
    aput-object p2, v0, v2

    .line 41
    .line 42
    add-int/lit8 v1, v1, 0x1

    .line 43
    .line 44
    iput v1, p0, La0;->c:I

    .line 45
    .line 46
    return-void
.end method

.method public m()Li;
    .locals 4

    .line 1
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lp70;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-gez v1, :cond_0

    .line 10
    .line 11
    new-instance p0, Li;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p0, v0}, Li;-><init>(I)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    new-instance v2, Li;

    .line 19
    .line 20
    invoke-direct {v2}, Li;-><init>()V

    .line 21
    .line 22
    .line 23
    :cond_1
    invoke-virtual {p0, v1}, La0;->g(I)Lh;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    instance-of v3, v1, Lf50;

    .line 28
    .line 29
    if-eqz v3, :cond_2

    .line 30
    .line 31
    check-cast v1, Lf50;

    .line 32
    .line 33
    invoke-interface {v1}, Lf50;->e()Lv;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    :goto_0
    invoke-virtual {v2, v1}, Li;->d(Lh;)V

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    invoke-interface {v1}, Lh;->b()Lv;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    goto :goto_0

    .line 46
    :goto_1
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-gez v1, :cond_1

    .line 51
    .line 52
    return-object v2
.end method

.method public n(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget v0, p0, La0;->c:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iget-object v1, p0, La0;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, [Ljava/lang/Object;

    .line 8
    .line 9
    array-length v2, v1

    .line 10
    add-int/2addr v0, v0

    .line 11
    if-le v0, v2, :cond_0

    .line 12
    .line 13
    invoke-static {v2, v0}, Lbc;->d(II)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 22
    .line 23
    :cond_0
    invoke-static {p1, p2}, Lii2;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, [Ljava/lang/Object;

    .line 29
    .line 30
    iget v1, p0, La0;->c:I

    .line 31
    .line 32
    add-int v2, v1, v1

    .line 33
    .line 34
    aput-object p1, v0, v2

    .line 35
    .line 36
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    aput-object p2, v0, v2

    .line 39
    .line 40
    add-int/lit8 v1, v1, 0x1

    .line 41
    .line 42
    iput v1, p0, La0;->c:I

    .line 43
    .line 44
    return-void
.end method

.method public o(Ljava/lang/String;Lhv;)V
    .locals 4

    .line 1
    iget v0, p0, La0;->c:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iget-object v1, p0, La0;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, [Ljava/lang/Object;

    .line 8
    .line 9
    array-length v2, v1

    .line 10
    add-int/2addr v0, v0

    .line 11
    if-le v0, v2, :cond_3

    .line 12
    .line 13
    if-ltz v0, :cond_2

    .line 14
    .line 15
    shr-int/lit8 v3, v2, 0x1

    .line 16
    .line 17
    add-int/2addr v2, v3

    .line 18
    add-int/lit8 v2, v2, 0x1

    .line 19
    .line 20
    if-ge v2, v0, :cond_0

    .line 21
    .line 22
    add-int/lit8 v0, v0, -0x1

    .line 23
    .line 24
    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    add-int v2, v0, v0

    .line 29
    .line 30
    :cond_0
    if-gez v2, :cond_1

    .line 31
    .line 32
    const v2, 0x7fffffff

    .line 33
    .line 34
    .line 35
    :cond_1
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iput-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_2
    const-string p0, "cannot store more than MAX_VALUE elements"

    .line 43
    .line 44
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_3
    :goto_0
    iget-object v0, p0, La0;->j:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v0, [Ljava/lang/Object;

    .line 51
    .line 52
    iget v1, p0, La0;->c:I

    .line 53
    .line 54
    add-int v2, v1, v1

    .line 55
    .line 56
    aput-object p1, v0, v2

    .line 57
    .line 58
    add-int/lit8 v2, v2, 0x1

    .line 59
    .line 60
    aput-object p2, v0, v2

    .line 61
    .line 62
    add-int/lit8 v1, v1, 0x1

    .line 63
    .line 64
    iput v1, p0, La0;->c:I

    .line 65
    .line 66
    return-void
.end method

.method public p(Z)Lht2;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    if-eqz p1, :cond_1

    .line 4
    .line 5
    iget-object v1, v0, La0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lhr2;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {v1}, Lhr2;->a()Ljava/lang/IllegalArgumentException;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    throw v0

    .line 17
    :cond_1
    :goto_0
    iget v1, v0, La0;->c:I

    .line 18
    .line 19
    iget-object v2, v0, La0;->j:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v2, [Ljava/lang/Object;

    .line 22
    .line 23
    if-nez v1, :cond_2

    .line 24
    .line 25
    sget-object v1, Lht2;->p:Lht2;

    .line 26
    .line 27
    goto/16 :goto_d

    .line 28
    .line 29
    :cond_2
    const/4 v3, 0x0

    .line 30
    const/4 v4, 0x0

    .line 31
    const/4 v5, 0x1

    .line 32
    if-ne v1, v5, :cond_3

    .line 33
    .line 34
    aget-object v1, v2, v4

    .line 35
    .line 36
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    aget-object v1, v2, v5

    .line 40
    .line 41
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    new-instance v1, Lht2;

    .line 45
    .line 46
    invoke-direct {v1, v3, v2, v5}, Lht2;-><init>(Ljava/lang/Object;[Ljava/lang/Object;I)V

    .line 47
    .line 48
    .line 49
    goto/16 :goto_d

    .line 50
    .line 51
    :cond_3
    array-length v6, v2

    .line 52
    shr-int/2addr v6, v5

    .line 53
    invoke-static {v1, v6}, Lai2;->f(II)V

    .line 54
    .line 55
    .line 56
    invoke-static {v1}, Lor2;->i(I)I

    .line 57
    .line 58
    .line 59
    move-result v6

    .line 60
    const/4 v7, 0x2

    .line 61
    if-ne v1, v5, :cond_4

    .line 62
    .line 63
    aget-object v1, v2, v4

    .line 64
    .line 65
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    aget-object v1, v2, v5

    .line 69
    .line 70
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move/from16 v16, v4

    .line 74
    .line 75
    move v1, v5

    .line 76
    move/from16 v17, v1

    .line 77
    .line 78
    :goto_1
    move/from16 v18, v7

    .line 79
    .line 80
    goto/16 :goto_c

    .line 81
    .line 82
    :cond_4
    add-int/lit8 v8, v6, -0x1

    .line 83
    .line 84
    const/16 v9, 0x80

    .line 85
    .line 86
    const/4 v10, 0x3

    .line 87
    const/4 v11, -0x1

    .line 88
    if-gt v6, v9, :cond_a

    .line 89
    .line 90
    new-array v6, v6, [B

    .line 91
    .line 92
    invoke-static {v6, v11}, Ljava/util/Arrays;->fill([BB)V

    .line 93
    .line 94
    .line 95
    move v9, v4

    .line 96
    move v11, v9

    .line 97
    :goto_2
    if-ge v9, v1, :cond_8

    .line 98
    .line 99
    add-int v12, v11, v11

    .line 100
    .line 101
    add-int v13, v9, v9

    .line 102
    .line 103
    aget-object v14, v2, v13

    .line 104
    .line 105
    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    xor-int/2addr v13, v5

    .line 109
    aget-object v13, v2, v13

    .line 110
    .line 111
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v14}, Ljava/lang/Object;->hashCode()I

    .line 115
    .line 116
    .line 117
    move-result v15

    .line 118
    invoke-static {v15}, Lmi2;->a(I)I

    .line 119
    .line 120
    .line 121
    move-result v15

    .line 122
    :goto_3
    and-int/2addr v15, v8

    .line 123
    move/from16 v16, v4

    .line 124
    .line 125
    aget-byte v4, v6, v15

    .line 126
    .line 127
    move/from16 v17, v5

    .line 128
    .line 129
    const/16 v5, 0xff

    .line 130
    .line 131
    and-int/2addr v4, v5

    .line 132
    if-ne v4, v5, :cond_6

    .line 133
    .line 134
    int-to-byte v4, v12

    .line 135
    aput-byte v4, v6, v15

    .line 136
    .line 137
    if-ge v11, v9, :cond_5

    .line 138
    .line 139
    aput-object v14, v2, v12

    .line 140
    .line 141
    xor-int/lit8 v4, v12, 0x1

    .line 142
    .line 143
    aput-object v13, v2, v4

    .line 144
    .line 145
    :cond_5
    add-int/lit8 v11, v11, 0x1

    .line 146
    .line 147
    goto :goto_4

    .line 148
    :cond_6
    aget-object v5, v2, v4

    .line 149
    .line 150
    invoke-virtual {v14, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v5

    .line 154
    if-eqz v5, :cond_7

    .line 155
    .line 156
    xor-int/lit8 v3, v4, 0x1

    .line 157
    .line 158
    new-instance v4, Lhr2;

    .line 159
    .line 160
    aget-object v5, v2, v3

    .line 161
    .line 162
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    invoke-direct {v4, v14, v13, v5}, Lhr2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    aput-object v13, v2, v3

    .line 169
    .line 170
    move-object v3, v4

    .line 171
    :goto_4
    add-int/lit8 v9, v9, 0x1

    .line 172
    .line 173
    move/from16 v4, v16

    .line 174
    .line 175
    move/from16 v5, v17

    .line 176
    .line 177
    goto :goto_2

    .line 178
    :cond_7
    add-int/lit8 v15, v15, 0x1

    .line 179
    .line 180
    move/from16 v4, v16

    .line 181
    .line 182
    move/from16 v5, v17

    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_8
    move/from16 v16, v4

    .line 186
    .line 187
    move/from16 v17, v5

    .line 188
    .line 189
    if-ne v11, v1, :cond_9

    .line 190
    .line 191
    move-object v3, v6

    .line 192
    goto :goto_1

    .line 193
    :cond_9
    new-array v4, v10, [Ljava/lang/Object;

    .line 194
    .line 195
    aput-object v6, v4, v16

    .line 196
    .line 197
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 198
    .line 199
    .line 200
    move-result-object v5

    .line 201
    aput-object v5, v4, v17

    .line 202
    .line 203
    aput-object v3, v4, v7

    .line 204
    .line 205
    :goto_5
    move-object v3, v4

    .line 206
    goto/16 :goto_1

    .line 207
    .line 208
    :cond_a
    move/from16 v16, v4

    .line 209
    .line 210
    move/from16 v17, v5

    .line 211
    .line 212
    const v4, 0x8000

    .line 213
    .line 214
    .line 215
    if-gt v6, v4, :cond_10

    .line 216
    .line 217
    new-array v4, v6, [S

    .line 218
    .line 219
    invoke-static {v4, v11}, Ljava/util/Arrays;->fill([SS)V

    .line 220
    .line 221
    .line 222
    move/from16 v5, v16

    .line 223
    .line 224
    move v6, v5

    .line 225
    :goto_6
    if-ge v5, v1, :cond_e

    .line 226
    .line 227
    add-int v9, v6, v6

    .line 228
    .line 229
    add-int v11, v5, v5

    .line 230
    .line 231
    aget-object v12, v2, v11

    .line 232
    .line 233
    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    xor-int/lit8 v11, v11, 0x1

    .line 237
    .line 238
    aget-object v11, v2, v11

    .line 239
    .line 240
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    invoke-virtual {v12}, Ljava/lang/Object;->hashCode()I

    .line 244
    .line 245
    .line 246
    move-result v13

    .line 247
    invoke-static {v13}, Lmi2;->a(I)I

    .line 248
    .line 249
    .line 250
    move-result v13

    .line 251
    :goto_7
    and-int/2addr v13, v8

    .line 252
    aget-short v14, v4, v13

    .line 253
    .line 254
    int-to-char v14, v14

    .line 255
    const v15, 0xffff

    .line 256
    .line 257
    .line 258
    if-ne v14, v15, :cond_c

    .line 259
    .line 260
    int-to-short v14, v9

    .line 261
    aput-short v14, v4, v13

    .line 262
    .line 263
    if-ge v6, v5, :cond_b

    .line 264
    .line 265
    aput-object v12, v2, v9

    .line 266
    .line 267
    xor-int/lit8 v9, v9, 0x1

    .line 268
    .line 269
    aput-object v11, v2, v9

    .line 270
    .line 271
    :cond_b
    add-int/lit8 v6, v6, 0x1

    .line 272
    .line 273
    goto :goto_8

    .line 274
    :cond_c
    aget-object v15, v2, v14

    .line 275
    .line 276
    invoke-virtual {v12, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v15

    .line 280
    if-eqz v15, :cond_d

    .line 281
    .line 282
    xor-int/lit8 v3, v14, 0x1

    .line 283
    .line 284
    new-instance v9, Lhr2;

    .line 285
    .line 286
    aget-object v13, v2, v3

    .line 287
    .line 288
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    invoke-direct {v9, v12, v11, v13}, Lhr2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    aput-object v11, v2, v3

    .line 295
    .line 296
    move-object v3, v9

    .line 297
    :goto_8
    add-int/lit8 v5, v5, 0x1

    .line 298
    .line 299
    goto :goto_6

    .line 300
    :cond_d
    add-int/lit8 v13, v13, 0x1

    .line 301
    .line 302
    goto :goto_7

    .line 303
    :cond_e
    if-ne v6, v1, :cond_f

    .line 304
    .line 305
    goto :goto_5

    .line 306
    :cond_f
    new-array v5, v10, [Ljava/lang/Object;

    .line 307
    .line 308
    aput-object v4, v5, v16

    .line 309
    .line 310
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 311
    .line 312
    .line 313
    move-result-object v4

    .line 314
    aput-object v4, v5, v17

    .line 315
    .line 316
    aput-object v3, v5, v7

    .line 317
    .line 318
    move-object v3, v5

    .line 319
    goto/16 :goto_1

    .line 320
    .line 321
    :cond_10
    new-array v4, v6, [I

    .line 322
    .line 323
    invoke-static {v4, v11}, Ljava/util/Arrays;->fill([II)V

    .line 324
    .line 325
    .line 326
    move/from16 v5, v16

    .line 327
    .line 328
    move v6, v5

    .line 329
    :goto_9
    if-ge v5, v1, :cond_14

    .line 330
    .line 331
    add-int v9, v6, v6

    .line 332
    .line 333
    add-int v12, v5, v5

    .line 334
    .line 335
    aget-object v13, v2, v12

    .line 336
    .line 337
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    xor-int/lit8 v12, v12, 0x1

    .line 341
    .line 342
    aget-object v12, v2, v12

    .line 343
    .line 344
    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    .line 346
    .line 347
    invoke-virtual {v13}, Ljava/lang/Object;->hashCode()I

    .line 348
    .line 349
    .line 350
    move-result v14

    .line 351
    invoke-static {v14}, Lmi2;->a(I)I

    .line 352
    .line 353
    .line 354
    move-result v14

    .line 355
    :goto_a
    and-int/2addr v14, v8

    .line 356
    aget v15, v4, v14

    .line 357
    .line 358
    if-ne v15, v11, :cond_12

    .line 359
    .line 360
    aput v9, v4, v14

    .line 361
    .line 362
    if-ge v6, v5, :cond_11

    .line 363
    .line 364
    aput-object v13, v2, v9

    .line 365
    .line 366
    xor-int/lit8 v9, v9, 0x1

    .line 367
    .line 368
    aput-object v12, v2, v9

    .line 369
    .line 370
    :cond_11
    add-int/lit8 v6, v6, 0x1

    .line 371
    .line 372
    move/from16 v18, v7

    .line 373
    .line 374
    goto :goto_b

    .line 375
    :cond_12
    move/from16 v18, v7

    .line 376
    .line 377
    aget-object v7, v2, v15

    .line 378
    .line 379
    invoke-virtual {v13, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 380
    .line 381
    .line 382
    move-result v7

    .line 383
    if-eqz v7, :cond_13

    .line 384
    .line 385
    xor-int/lit8 v3, v15, 0x1

    .line 386
    .line 387
    new-instance v7, Lhr2;

    .line 388
    .line 389
    aget-object v9, v2, v3

    .line 390
    .line 391
    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    .line 393
    .line 394
    invoke-direct {v7, v13, v12, v9}, Lhr2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 395
    .line 396
    .line 397
    aput-object v12, v2, v3

    .line 398
    .line 399
    move-object v3, v7

    .line 400
    :goto_b
    add-int/lit8 v5, v5, 0x1

    .line 401
    .line 402
    move/from16 v7, v18

    .line 403
    .line 404
    goto :goto_9

    .line 405
    :cond_13
    add-int/lit8 v14, v14, 0x1

    .line 406
    .line 407
    move/from16 v7, v18

    .line 408
    .line 409
    goto :goto_a

    .line 410
    :cond_14
    move/from16 v18, v7

    .line 411
    .line 412
    if-ne v6, v1, :cond_15

    .line 413
    .line 414
    move-object v3, v4

    .line 415
    goto :goto_c

    .line 416
    :cond_15
    new-array v5, v10, [Ljava/lang/Object;

    .line 417
    .line 418
    aput-object v4, v5, v16

    .line 419
    .line 420
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 421
    .line 422
    .line 423
    move-result-object v4

    .line 424
    aput-object v4, v5, v17

    .line 425
    .line 426
    aput-object v3, v5, v18

    .line 427
    .line 428
    move-object v3, v5

    .line 429
    :goto_c
    instance-of v4, v3, [Ljava/lang/Object;

    .line 430
    .line 431
    if-eqz v4, :cond_16

    .line 432
    .line 433
    check-cast v3, [Ljava/lang/Object;

    .line 434
    .line 435
    aget-object v1, v3, v18

    .line 436
    .line 437
    check-cast v1, Lhr2;

    .line 438
    .line 439
    iput-object v1, v0, La0;->k:Ljava/lang/Object;

    .line 440
    .line 441
    aget-object v1, v3, v16

    .line 442
    .line 443
    aget-object v3, v3, v17

    .line 444
    .line 445
    check-cast v3, Ljava/lang/Integer;

    .line 446
    .line 447
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 448
    .line 449
    .line 450
    move-result v3

    .line 451
    add-int v4, v3, v3

    .line 452
    .line 453
    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 454
    .line 455
    .line 456
    move-result-object v2

    .line 457
    move/from16 v19, v3

    .line 458
    .line 459
    move-object v3, v1

    .line 460
    move/from16 v1, v19

    .line 461
    .line 462
    :cond_16
    new-instance v4, Lht2;

    .line 463
    .line 464
    invoke-direct {v4, v3, v2, v1}, Lht2;-><init>(Ljava/lang/Object;[Ljava/lang/Object;I)V

    .line 465
    .line 466
    .line 467
    move-object v1, v4

    .line 468
    :goto_d
    if-eqz p1, :cond_18

    .line 469
    .line 470
    iget-object v0, v0, La0;->k:Ljava/lang/Object;

    .line 471
    .line 472
    check-cast v0, Lhr2;

    .line 473
    .line 474
    if-nez v0, :cond_17

    .line 475
    .line 476
    goto :goto_e

    .line 477
    :cond_17
    invoke-virtual {v0}, Lhr2;->a()Ljava/lang/IllegalArgumentException;

    .line 478
    .line 479
    .line 480
    move-result-object v0

    .line 481
    throw v0

    .line 482
    :cond_18
    :goto_e
    return-object v1
.end method

.method public q()[B
    .locals 6

    .line 1
    const-class v0, Lvp2;

    .line 2
    .line 3
    sget-object v1, Ltm2;->m:Ltm2;

    .line 4
    .line 5
    iget-object v2, p0, La0;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lh5;

    .line 8
    .line 9
    iget-object v3, p0, La0;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Lsi2;

    .line 12
    .line 13
    const/4 v4, 0x0

    .line 14
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    iput-object v4, v3, Lsi2;->h:Ljava/lang/Boolean;

    .line 19
    .line 20
    iget-object p0, p0, La0;->k:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lsi2;

    .line 23
    .line 24
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 25
    .line 26
    iput-object v3, p0, Lsi2;->f:Ljava/lang/Boolean;

    .line 27
    .line 28
    new-instance v3, Lfw2;

    .line 29
    .line 30
    invoke-direct {v3, p0}, Lfw2;-><init>(Lsi2;)V

    .line 31
    .line 32
    .line 33
    iput-object v3, v2, Lh5;->c:Ljava/lang/Object;

    .line 34
    .line 35
    :try_start_0
    invoke-static {}, Loy2;->k()V

    .line 36
    .line 37
    .line 38
    new-instance p0, Lvp2;

    .line 39
    .line 40
    invoke-direct {p0, v2}, Lvp2;-><init>(Lh5;)V

    .line 41
    .line 42
    .line 43
    new-instance v2, Lv6;

    .line 44
    .line 45
    const/4 v3, 0x2

    .line 46
    invoke-direct {v2, v3}, Lv6;-><init>(I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v2}, Ltm2;->a(Lvs;)V

    .line 50
    .line 51
    .line 52
    new-instance v1, Ljava/util/HashMap;

    .line 53
    .line 54
    iget-object v3, v2, Lv6;->j:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v3, Ljava/util/HashMap;

    .line 57
    .line 58
    invoke-direct {v1, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 59
    .line 60
    .line 61
    new-instance v3, Ljava/util/HashMap;

    .line 62
    .line 63
    iget-object v4, v2, Lv6;->k:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v4, Ljava/util/HashMap;

    .line 66
    .line 67
    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 68
    .line 69
    .line 70
    iget-object v2, v2, Lv6;->l:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v2, Le60;

    .line 73
    .line 74
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    .line 75
    .line 76
    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 77
    .line 78
    .line 79
    :try_start_1
    new-instance v5, Lbz1;

    .line 80
    .line 81
    invoke-direct {v5, v4, v1, v3, v2}, Lbz1;-><init>(Ljava/io/ByteArrayOutputStream;Ljava/util/HashMap;Ljava/util/HashMap;Lxh0;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    check-cast v1, Lxh0;

    .line 89
    .line 90
    if-eqz v1, :cond_0

    .line 91
    .line 92
    invoke-interface {v1, p0, v5}, Lus;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_0
    new-instance p0, Lxs;

    .line 97
    .line 98
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    const-string v1, "No encoder for "

    .line 103
    .line 104
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    throw p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 112
    :catch_0
    :goto_0
    :try_start_2
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 113
    .line 114
    .line 115
    move-result-object p0
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_1

    .line 116
    return-object p0

    .line 117
    :catch_1
    move-exception p0

    .line 118
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 119
    .line 120
    const-string v1, "Failed to covert logging to UTF-8 byte array"

    .line 121
    .line 122
    invoke-direct {v0, v1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    throw v0
.end method
