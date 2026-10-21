.class public Lorg/mozilla/geckoview/Image;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Image$ImageProcessingException;
    }
.end annotation


# instance fields
.field private final mCollection:Lk40;


# direct methods
.method public constructor <init>(Lk40;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/Image;->mCollection:Lk40;

    .line 5
    .line 6
    return-void
.end method

.method public static fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;
    .locals 15

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/Image;

    .line 2
    .line 3
    new-instance v1, Lk40;

    .line 4
    .line 5
    invoke-direct {v1}, Lk40;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    array-length v3, v2

    .line 13
    const/4 v4, 0x0

    .line 14
    move v5, v4

    .line 15
    :goto_0
    iget-object v6, v1, Lk40;->b:Ljava/util/ArrayList;

    .line 16
    .line 17
    if-ge v5, v3, :cond_7

    .line 18
    .line 19
    aget-object v7, v2, v5

    .line 20
    .line 21
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v8

    .line 25
    const-string v9, "ImageResource"

    .line 26
    .line 27
    if-nez v8, :cond_0

    .line 28
    .line 29
    new-instance v6, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v7, "Non-integer image key: "

    .line 32
    .line 33
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    invoke-static {v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    goto/16 :goto_5

    .line 47
    .line 48
    :cond_0
    iget-object v10, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 49
    .line 50
    invoke-virtual {v10, v7}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    instance-of v10, v7, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 55
    .line 56
    const/4 v11, 0x0

    .line 57
    if-eqz v10, :cond_2

    .line 58
    .line 59
    check-cast v7, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 60
    .line 61
    const-string v10, "default"

    .line 62
    .line 63
    iget-object v7, v7, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 64
    .line 65
    invoke-virtual {v7, v10}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    instance-of v10, v7, Ljava/lang/String;

    .line 70
    .line 71
    if-nez v10, :cond_1

    .line 72
    .line 73
    const-string v7, "Unexpected themed_icon value."

    .line 74
    .line 75
    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    .line 77
    .line 78
    :goto_1
    move-object v7, v11

    .line 79
    goto :goto_2

    .line 80
    :cond_1
    check-cast v7, Ljava/lang/String;

    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_2
    instance-of v10, v7, Ljava/lang/String;

    .line 84
    .line 85
    if-eqz v10, :cond_3

    .line 86
    .line 87
    check-cast v7, Ljava/lang/String;

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_3
    const-string v7, "Unexpected image value."

    .line 91
    .line 92
    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :goto_2
    if-eqz v7, :cond_6

    .line 97
    .line 98
    new-instance v9, Lm40;

    .line 99
    .line 100
    new-instance v10, Ll40;

    .line 101
    .line 102
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    invoke-direct {v10, v8}, Ll40;-><init>(I)V

    .line 107
    .line 108
    .line 109
    filled-new-array {v10}, [Ll40;

    .line 110
    .line 111
    .line 112
    move-result-object v8

    .line 113
    invoke-direct {v9, v7, v11, v8}, Lm40;-><init>(Ljava/lang/String;Ljava/lang/String;[Ll40;)V

    .line 114
    .line 115
    .line 116
    iget-object v7, v1, Lk40;->a:Ljava/util/ArrayList;

    .line 117
    .line 118
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v8

    .line 122
    iget-object v10, v9, Lm40;->c:[Ll40;

    .line 123
    .line 124
    if-nez v10, :cond_4

    .line 125
    .line 126
    new-instance v10, Lj40;

    .line 127
    .line 128
    invoke-direct {v10, v4, v8}, Lj40;-><init>(II)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    goto :goto_4

    .line 135
    :cond_4
    array-length v11, v10

    .line 136
    move v12, v4

    .line 137
    :goto_3
    if-ge v12, v11, :cond_5

    .line 138
    .line 139
    aget-object v13, v10, v12

    .line 140
    .line 141
    new-instance v14, Lj40;

    .line 142
    .line 143
    iget v13, v13, Ll40;->a:I

    .line 144
    .line 145
    invoke-direct {v14, v13, v8}, Lj40;-><init>(II)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    add-int/lit8 v12, v12, 0x1

    .line 152
    .line 153
    goto :goto_3

    .line 154
    :cond_5
    :goto_4
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    :cond_6
    :goto_5
    add-int/lit8 v5, v5, 0x1

    .line 158
    .line 159
    goto/16 :goto_0

    .line 160
    .line 161
    :cond_7
    new-instance p0, Lh8;

    .line 162
    .line 163
    const/16 v2, 0xc

    .line 164
    .line 165
    invoke-direct {p0, v2}, Lh8;-><init>(I)V

    .line 166
    .line 167
    .line 168
    invoke-static {v6, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 169
    .line 170
    .line 171
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Image;-><init>(Lk40;)V

    .line 172
    .line 173
    .line 174
    return-object v0
.end method


# virtual methods
.method public getBitmap(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Image;->mCollection:Lk40;

    .line 2
    .line 3
    iget-object v0, p0, Lk40;->b:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    move-object p0, v2

    .line 13
    goto :goto_2

    .line 14
    :cond_0
    const/4 v1, 0x0

    .line 15
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    check-cast v3, Lj40;

    .line 20
    .line 21
    iget v3, v3, Lj40;->b:I

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    move v5, p1

    .line 28
    :goto_0
    if-ge v1, v4, :cond_2

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    add-int/lit8 v1, v1, 0x1

    .line 35
    .line 36
    check-cast v6, Lj40;

    .line 37
    .line 38
    iget v7, v6, Lj40;->a:I

    .line 39
    .line 40
    sub-int/2addr v7, p1

    .line 41
    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    .line 42
    .line 43
    .line 44
    move-result v7

    .line 45
    if-gt v5, v7, :cond_1

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    iget v3, v6, Lj40;->b:I

    .line 49
    .line 50
    move v5, v7

    .line 51
    goto :goto_0

    .line 52
    :cond_2
    :goto_1
    iget-object p0, p0, Lk40;->a:Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Lm40;

    .line 59
    .line 60
    :goto_2
    if-nez p0, :cond_3

    .line 61
    .line 62
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    return-object p0

    .line 67
    :cond_3
    sget-object v0, Lorg/mozilla/gecko/util/ImageDecoder;->a:Lorg/mozilla/gecko/util/ImageDecoder;

    .line 68
    .line 69
    if-nez v0, :cond_4

    .line 70
    .line 71
    new-instance v0, Lorg/mozilla/gecko/util/ImageDecoder;

    .line 72
    .line 73
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 74
    .line 75
    .line 76
    sput-object v0, Lorg/mozilla/gecko/util/ImageDecoder;->a:Lorg/mozilla/gecko/util/ImageDecoder;

    .line 77
    .line 78
    :cond_4
    sget-object v0, Lorg/mozilla/gecko/util/ImageDecoder;->a:Lorg/mozilla/gecko/util/ImageDecoder;

    .line 79
    .line 80
    iget-object p0, p0, Lm40;->a:Ljava/lang/String;

    .line 81
    .line 82
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/gecko/util/ImageDecoder;->a(ILjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    return-object p0
.end method
