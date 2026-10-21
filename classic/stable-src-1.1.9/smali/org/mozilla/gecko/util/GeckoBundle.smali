.class public final Lorg/mozilla/gecko/util/GeckoBundle;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation
.end field

.field private static final EMPTY_BOOLEAN_ARRAY:[Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final j:[B

.field public static final k:[D

.field public static final l:[Ljava/lang/String;

.field public static final m:[Lorg/mozilla/gecko/util/GeckoBundle;


# instance fields
.field public final c:Lvs0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [Z

    .line 3
    .line 4
    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 5
    .line 6
    new-array v1, v0, [B

    .line 7
    .line 8
    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->j:[B

    .line 9
    .line 10
    new-array v1, v0, [D

    .line 11
    .line 12
    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->k:[D

    .line 13
    .line 14
    new-array v1, v0, [Ljava/lang/String;

    .line 15
    .line 16
    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->l:[Ljava/lang/String;

    .line 17
    .line 18
    new-array v0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->m:[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    new-instance v0, Lfq1;

    .line 23
    .line 24
    const/4 v1, 0x6

    .line 25
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 29
    .line 30
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Lvs0;

    const/4 v1, 0x0

    .line 70
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 71
    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Lvs0;

    invoke-direct {v0, p1}, Lvs0;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lvs0;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 10
    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget v2, p1, Lvs0;->k:I

    .line 15
    .line 16
    iget v3, v0, Lvs0;->k:I

    .line 17
    .line 18
    add-int/2addr v3, v2

    .line 19
    invoke-virtual {v0, v3}, Lvs0;->b(I)V

    .line 20
    .line 21
    .line 22
    iget v3, v0, Lvs0;->k:I

    .line 23
    .line 24
    if-nez v3, :cond_0

    .line 25
    .line 26
    if-lez v2, :cond_1

    .line 27
    .line 28
    iget-object v3, p1, Lvs0;->c:[I

    .line 29
    .line 30
    iget-object v4, v0, Lvs0;->c:[I

    .line 31
    .line 32
    invoke-static {v3, v4, v1, v1, v2}, Lkotlin/collections/ArraysKt;->j([I[IIII)V

    .line 33
    .line 34
    .line 35
    iget-object p1, p1, Lvs0;->j:[Ljava/lang/Object;

    .line 36
    .line 37
    iget-object v3, v0, Lvs0;->j:[Ljava/lang/Object;

    .line 38
    .line 39
    shl-int/lit8 v4, v2, 0x1

    .line 40
    .line 41
    invoke-static {p1, v3, v1, v1, v4}, Lkotlin/collections/ArraysKt;->l([Ljava/lang/Object;[Ljava/lang/Object;III)V

    .line 42
    .line 43
    .line 44
    iput v2, v0, Lvs0;->k:I

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_0
    :goto_0
    if-ge v1, v2, :cond_1

    .line 48
    .line 49
    invoke-virtual {p1, v1}, Lvs0;->f(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    invoke-virtual {p1, v1}, Lvs0;->i(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-virtual {v0, v3, v4}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    add-int/lit8 v1, v1, 0x1

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_1
    :goto_1
    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 64
    .line 65
    return-void
.end method

.method private constructor <init>([Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    array-length v0, p1

    .line 74
    new-instance v1, Lvs0;

    invoke-direct {v1, v0}, Lvs0;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 75
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    aget-object v3, p1, v1

    aget-object v4, p2, v1

    invoke-virtual {v2, v3, v4}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 5

    .line 1
    if-eqz p0, :cond_2

    .line 2
    .line 3
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 4
    .line 5
    if-ne p0, v0, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    new-array v0, v0, [Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    new-array v1, v1, [Ljava/lang/Object;

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    const/4 v3, 0x0

    .line 25
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    if-eqz v4, :cond_1

    .line 30
    .line 31
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    check-cast v4, Ljava/lang/String;

    .line 36
    .line 37
    aput-object v4, v0, v3

    .line 38
    .line 39
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->c(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    aput-object v4, v1, v3

    .line 48
    .line 49
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 53
    .line 54
    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>([Ljava/lang/String;[Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_2
    :goto_1
    const/4 p0, 0x0

    .line 59
    return-object p0
.end method

.method public static c(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_11

    .line 3
    .line 4
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 5
    .line 6
    if-ne p0, v1, :cond_0

    .line 7
    .line 8
    goto/16 :goto_5

    .line 9
    .line 10
    :cond_0
    instance-of v1, p0, Lorg/json/JSONObject;

    .line 11
    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    check-cast p0, Lorg/json/JSONObject;

    .line 15
    .line 16
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :cond_1
    instance-of v1, p0, Lorg/json/JSONArray;

    .line 22
    .line 23
    if-eqz v1, :cond_a

    .line 24
    .line 25
    check-cast p0, Lorg/json/JSONArray;

    .line 26
    .line 27
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_2

    .line 32
    .line 33
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_2
    const/4 v2, 0x0

    .line 37
    :goto_0
    if-ge v2, v1, :cond_8

    .line 38
    .line 39
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->c(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    if-nez v3, :cond_3

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_3
    if-nez v0, :cond_7

    .line 51
    .line 52
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    const-class v4, Ljava/lang/Boolean;

    .line 57
    .line 58
    if-ne v0, v4, :cond_4

    .line 59
    .line 60
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_4
    const-class v4, Ljava/lang/Integer;

    .line 64
    .line 65
    if-ne v0, v4, :cond_5

    .line 66
    .line 67
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_5
    const-class v4, Ljava/lang/Double;

    .line 71
    .line 72
    if-ne v0, v4, :cond_6

    .line 73
    .line 74
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 75
    .line 76
    :cond_6
    :goto_1
    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    :cond_7
    invoke-static {v0, v2, v3}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_8
    if-nez v0, :cond_9

    .line 87
    .line 88
    new-array p0, v1, [Ljava/lang/String;

    .line 89
    .line 90
    return-object p0

    .line 91
    :cond_9
    return-object v0

    .line 92
    :cond_a
    instance-of v0, p0, Ljava/lang/Boolean;

    .line 93
    .line 94
    if-nez v0, :cond_10

    .line 95
    .line 96
    instance-of v0, p0, Ljava/lang/Integer;

    .line 97
    .line 98
    if-nez v0, :cond_10

    .line 99
    .line 100
    instance-of v0, p0, Ljava/lang/Double;

    .line 101
    .line 102
    if-nez v0, :cond_10

    .line 103
    .line 104
    instance-of v0, p0, Ljava/lang/String;

    .line 105
    .line 106
    if-eqz v0, :cond_b

    .line 107
    .line 108
    return-object p0

    .line 109
    :cond_b
    instance-of v0, p0, Ljava/lang/Byte;

    .line 110
    .line 111
    if-nez v0, :cond_f

    .line 112
    .line 113
    instance-of v0, p0, Ljava/lang/Short;

    .line 114
    .line 115
    if-eqz v0, :cond_c

    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_c
    instance-of v0, p0, Ljava/lang/Float;

    .line 119
    .line 120
    if-nez v0, :cond_e

    .line 121
    .line 122
    instance-of v0, p0, Ljava/lang/Long;

    .line 123
    .line 124
    if-eqz v0, :cond_d

    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    return-object p0

    .line 132
    :cond_e
    :goto_3
    check-cast p0, Ljava/lang/Number;

    .line 133
    .line 134
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    .line 135
    .line 136
    .line 137
    move-result-wide v0

    .line 138
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    return-object p0

    .line 143
    :cond_f
    :goto_4
    check-cast p0, Ljava/lang/Number;

    .line 144
    .line 145
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    :cond_10
    return-object p0

    .line 154
    :cond_11
    :goto_5
    return-object v0
.end method

.method public static o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p0, Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p0, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->doubleValue()D

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    instance-of v0, p0, [I

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    check-cast p0, [I

    .line 22
    .line 23
    array-length v0, p0

    .line 24
    if-nez v0, :cond_1

    .line 25
    .line 26
    goto :goto_2

    .line 27
    :cond_1
    array-length v0, p0

    .line 28
    new-array v2, v0, [D

    .line 29
    .line 30
    :goto_0
    if-ge v1, v0, :cond_2

    .line 31
    .line 32
    aget v3, p0, v1

    .line 33
    .line 34
    int-to-double v3, v3

    .line 35
    aput-wide v3, v2, v1

    .line 36
    .line 37
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    return-object v2

    .line 41
    :cond_3
    if-eqz p0, :cond_7

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-eqz v0, :cond_7

    .line 52
    .line 53
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    :goto_1
    if-ge v1, v0, :cond_5

    .line 58
    .line 59
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    if-eqz v2, :cond_4

    .line 64
    .line 65
    return-object p0

    .line 66
    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_5
    if-nez v0, :cond_6

    .line 70
    .line 71
    :goto_2
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->l:[Ljava/lang/String;

    .line 72
    .line 73
    return-object p0

    .line 74
    :cond_6
    new-array p0, v0, [Ljava/lang/String;

    .line 75
    .line 76
    :cond_7
    return-object p0
.end method

.method private values()[Ljava/lang/Object;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    iget v0, p0, Lvs0;->k:I

    .line 4
    .line 5
    new-array v1, v0, [Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    if-ge v2, v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v2}, Lvs0;->i(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    aput-object v3, v1, v2

    .line 15
    .line 16
    add-int/lit8 v2, v2, 0x1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    return-object v1
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final d(Ljava/lang/String;Z)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return p2

    .line 10
    :cond_0
    check-cast p0, Ljava/lang/Boolean;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    return p0
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    check-cast p0, Ljava/lang/Boolean;

    .line 12
    .line 13
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 9

    .line 1
    instance-of v0, p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    if-ne p0, p1, :cond_1

    .line 15
    .line 16
    return v0

    .line 17
    :cond_1
    iget v2, p0, Lvs0;->k:I

    .line 18
    .line 19
    iget v3, p1, Lvs0;->k:I

    .line 20
    .line 21
    if-eq v2, v3, :cond_2

    .line 22
    .line 23
    return v1

    .line 24
    :cond_2
    move v2, v1

    .line 25
    :goto_0
    iget v3, p0, Lvs0;->k:I

    .line 26
    .line 27
    if-ge v2, v3, :cond_d

    .line 28
    .line 29
    invoke-virtual {p0, v2}, Lvs0;->f(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    check-cast v3, Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {p1, v3}, Lvs0;->d(Ljava/lang/Object;)I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-gez v3, :cond_3

    .line 40
    .line 41
    return v1

    .line 42
    :cond_3
    invoke-virtual {p0, v2}, Lvs0;->i(I)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->o(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-virtual {p1, v3}, Lvs0;->i(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->o(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    if-ne v4, v3, :cond_4

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_4
    if-eqz v4, :cond_c

    .line 62
    .line 63
    if-nez v3, :cond_5

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_5
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    move-result-object v5

    .line 70
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    if-eq v5, v6, :cond_6

    .line 75
    .line 76
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v6

    .line 80
    if-nez v6, :cond_6

    .line 81
    .line 82
    return v1

    .line 83
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    if-nez v5, :cond_7

    .line 88
    .line 89
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-nez v3, :cond_b

    .line 94
    .line 95
    return v1

    .line 96
    :cond_7
    invoke-static {v4}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 97
    .line 98
    .line 99
    move-result v5

    .line 100
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    if-eq v5, v6, :cond_8

    .line 105
    .line 106
    return v1

    .line 107
    :cond_8
    move v6, v1

    .line 108
    :goto_1
    if-ge v6, v5, :cond_b

    .line 109
    .line 110
    invoke-static {v4, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v7

    .line 114
    invoke-static {v3, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v8

    .line 118
    if-eq v7, v8, :cond_a

    .line 119
    .line 120
    if-eqz v7, :cond_9

    .line 121
    .line 122
    if-eqz v8, :cond_9

    .line 123
    .line 124
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v7

    .line 128
    if-nez v7, :cond_a

    .line 129
    .line 130
    :cond_9
    return v1

    .line 131
    :cond_a
    add-int/lit8 v6, v6, 0x1

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_b
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 135
    .line 136
    goto :goto_0

    .line 137
    :cond_c
    :goto_3
    return v1

    .line 138
    :cond_d
    return v0
.end method

.method public final f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    return-object p0
.end method

.method public final g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-nez p1, :cond_1

    .line 16
    .line 17
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->m:[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    instance-of p1, p0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    if-nez p1, :cond_4

    .line 23
    .line 24
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    const/4 v0, 0x0

    .line 29
    :goto_0
    if-ge v0, p1, :cond_3

    .line 30
    .line 31
    invoke-static {p0, v0}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    if-nez v1, :cond_2

    .line 36
    .line 37
    add-int/lit8 v0, v0, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    new-instance p0, Ljava/lang/ClassCastException;

    .line 41
    .line 42
    const-string p1, "Cannot cast array type"

    .line 43
    .line 44
    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_3
    new-array p0, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 49
    .line 50
    return-object p0

    .line 51
    :cond_4
    check-cast p0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 52
    .line 53
    return-object p0
.end method

.method public final h(Ljava/lang/String;)D
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const-wide/16 p0, 0x0

    .line 10
    .line 11
    return-wide p0

    .line 12
    :cond_0
    check-cast p0, Ljava/lang/Number;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    .line 15
    .line 16
    .line 17
    move-result-wide p0

    .line 18
    return-wide p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvs0;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final i(Ljava/lang/String;)[D
    .locals 4

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-nez p1, :cond_1

    .line 16
    .line 17
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->k:[D

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    instance-of p1, p0, [I

    .line 21
    .line 22
    if-eqz p1, :cond_3

    .line 23
    .line 24
    check-cast p0, [I

    .line 25
    .line 26
    array-length p1, p0

    .line 27
    new-array v0, p1, [D

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    :goto_0
    if-ge v1, p1, :cond_2

    .line 31
    .line 32
    aget v2, p0, v1

    .line 33
    .line 34
    int-to-double v2, v2

    .line 35
    aput-wide v2, v0, v1

    .line 36
    .line 37
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    return-object v0

    .line 41
    :cond_3
    check-cast p0, [D

    .line 42
    .line 43
    return-object p0
.end method

.method public final j(ILjava/lang/String;)I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return p1

    .line 10
    :cond_0
    check-cast p0, Ljava/lang/Number;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    return p0
.end method

.method public final k(JLjava/lang/String;)J
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return-wide p1

    .line 10
    :cond_0
    check-cast p0, Ljava/lang/Number;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    .line 13
    .line 14
    .line 15
    move-result-wide p0

    .line 16
    return-wide p0
.end method

.method public keys()[Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    iget v0, p0, Lvs0;->k:I

    .line 4
    .line 5
    new-array v1, v0, [Ljava/lang/String;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    if-ge v2, v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v2}, Lvs0;->f(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    check-cast v3, Ljava/lang/String;

    .line 15
    .line 16
    aput-object v3, v1, v2

    .line 17
    .line 18
    add-int/lit8 v2, v2, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    return-object v1
.end method

.method public final l(Ljava/lang/String;)Landroid/graphics/RectF;
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance p1, Landroid/graphics/RectF;

    .line 10
    .line 11
    const-string v0, "left"

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    double-to-float v0, v0

    .line 18
    const-string v1, "top"

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 21
    .line 22
    .line 23
    move-result-wide v1

    .line 24
    double-to-float v1, v1

    .line 25
    const-string v2, "right"

    .line 26
    .line 27
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 28
    .line 29
    .line 30
    move-result-wide v2

    .line 31
    double-to-float v2, v2

    .line 32
    const-string v3, "bottom"

    .line 33
    .line 34
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 35
    .line 36
    .line 37
    move-result-wide v3

    .line 38
    double-to-float p0, v3

    .line 39
    invoke-direct {p1, v0, v1, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 40
    .line 41
    .line 42
    return-object p1
.end method

.method public final m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return-object p2

    .line 10
    :cond_0
    check-cast p0, Ljava/lang/String;

    .line 11
    .line 12
    return-object p0
.end method

.method public final n(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-nez p1, :cond_1

    .line 16
    .line 17
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->l:[Ljava/lang/String;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    instance-of p1, p0, [Ljava/lang/String;

    .line 21
    .line 22
    if-nez p1, :cond_4

    .line 23
    .line 24
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    const/4 v0, 0x0

    .line 29
    :goto_0
    if-ge v0, p1, :cond_3

    .line 30
    .line 31
    invoke-static {p0, v0}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    if-nez v1, :cond_2

    .line 36
    .line 37
    add-int/lit8 v0, v0, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    new-instance p0, Ljava/lang/ClassCastException;

    .line 41
    .line 42
    const-string p1, "Cannot cast array type"

    .line 43
    .line 44
    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_3
    new-array p0, p1, [Ljava/lang/String;

    .line 49
    .line 50
    return-object p0

    .line 51
    :cond_4
    check-cast p0, [Ljava/lang/String;

    .line 52
    .line 53
    return-object p0
.end method

.method public final p(Ljava/lang/String;Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p0, p1, p2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final r(Ljava/util/List;)V
    .locals 5

    .line 1
    const-string v0, "prefs"

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-virtual {p0, v0, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 17
    .line 18
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    const/4 v2, 0x0

    .line 23
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    if-eqz v3, :cond_1

    .line 28
    .line 29
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    check-cast v3, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 34
    .line 35
    add-int/lit8 v4, v2, 0x1

    .line 36
    .line 37
    aput-object v3, v1, v2

    .line 38
    .line 39
    move v2, v4

    .line 40
    goto :goto_0

    .line 41
    :cond_1
    invoke-virtual {p0, v0, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final s(ILjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p2, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final t(JLjava/lang/String;)V
    .locals 0

    .line 1
    long-to-double p1, p1

    .line 2
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 7
    .line 8
    invoke-virtual {p0, p3, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvs0;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final u(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final v(Ljava/lang/String;Ljava/util/List;)V
    .locals 4

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    const/4 p2, 0x0

    .line 6
    invoke-virtual {p0, p1, p2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    new-array v0, v0, [Ljava/lang/String;

    .line 15
    .line 16
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    const/4 v1, 0x0

    .line 21
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Ljava/lang/String;

    .line 32
    .line 33
    add-int/lit8 v3, v1, 0x1

    .line 34
    .line 35
    aput-object v2, v0, v1

    .line 36
    .line 37
    move v1, v3

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    invoke-virtual {p0, p1, v0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public final w(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 2
    .line 3
    iget p2, p0, Lvs0;->k:I

    .line 4
    .line 5
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    :goto_0
    if-ge v0, p2, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lvs0;->f(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lvs0;->i(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    add-int/lit8 v0, v0, 0x1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    return-void
.end method

.method public final x(Landroid/os/Parcel;)V
    .locals 7

    .line 1
    const-class v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 12
    .line 13
    invoke-virtual {p0}, Lvs0;->clear()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v1}, Lvs0;->b(I)V

    .line 17
    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    :goto_0
    if-ge v2, v1, :cond_1

    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    instance-of v5, v4, [Landroid/os/Parcelable;

    .line 31
    .line 32
    if-eqz v5, :cond_0

    .line 33
    .line 34
    check-cast v4, [Landroid/os/Parcelable;

    .line 35
    .line 36
    array-length v5, v4

    .line 37
    const-class v6, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 38
    .line 39
    invoke-static {v4, v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    :cond_0
    invoke-virtual {p0, v3, v4}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    add-int/lit8 v2, v2, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    return-void
.end method

.method public final y()Lorg/json/JSONObject;
    .locals 9

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 9
    .line 10
    iget v4, v3, Lvs0;->k:I

    .line 11
    .line 12
    if-ge v2, v4, :cond_5

    .line 13
    .line 14
    invoke-virtual {v3, v2}, Lvs0;->i(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    instance-of v5, v4, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    if-eqz v5, :cond_0

    .line 21
    .line 22
    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 23
    .line 24
    invoke-virtual {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    goto :goto_4

    .line 29
    :cond_0
    instance-of v5, v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 30
    .line 31
    if-eqz v5, :cond_3

    .line 32
    .line 33
    check-cast v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 34
    .line 35
    new-instance v5, Lorg/json/JSONArray;

    .line 36
    .line 37
    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 38
    .line 39
    .line 40
    array-length v6, v4

    .line 41
    move v7, v1

    .line 42
    :goto_1
    if-ge v7, v6, :cond_2

    .line 43
    .line 44
    aget-object v8, v4, v7

    .line 45
    .line 46
    if-nez v8, :cond_1

    .line 47
    .line 48
    sget-object v8, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_1
    invoke-virtual {v8}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    move-result-object v8

    .line 55
    :goto_2
    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 56
    .line 57
    .line 58
    add-int/lit8 v7, v7, 0x1

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_2
    :goto_3
    move-object v4, v5

    .line 62
    goto :goto_4

    .line 63
    :cond_3
    invoke-static {v4}, Lorg/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    if-eqz v5, :cond_4

    .line 68
    .line 69
    goto :goto_3

    .line 70
    :cond_4
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    :goto_4
    invoke-virtual {v3, v2}, Lvs0;->f(I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    check-cast v3, Ljava/lang/String;

    .line 79
    .line 80
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 81
    .line 82
    .line 83
    add-int/lit8 v2, v2, 0x1

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_5
    return-object v0
.end method
