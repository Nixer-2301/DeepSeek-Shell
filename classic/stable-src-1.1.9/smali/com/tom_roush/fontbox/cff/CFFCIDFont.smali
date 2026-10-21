.class public Lcom/tom_roush/fontbox/cff/CFFCIDFont;
.super Lcom/tom_roush/fontbox/cff/CFFFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;
    }
.end annotation


# instance fields
.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:I

.field public q:Ljava/util/LinkedList;

.field public r:Lcom/tom_roush/fontbox/cff/FDSelect;

.field public final s:Ljava/util/concurrent/ConcurrentHashMap;

.field public final t:Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/tom_roush/fontbox/cff/CFFFont;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/LinkedList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v0, Ljava/util/LinkedList;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->q:Ljava/util/LinkedList;

    .line 15
    .line 16
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 22
    .line 23
    new-instance v0, Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;

    .line 24
    .line 25
    invoke-direct {v0, p0}, Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;-><init>(Lcom/tom_roush/fontbox/cff/CFFCIDFont;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->t:Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;

    .line 29
    .line 30
    return-void
.end method

.method public static h(Ljava/lang/String;)I
    .locals 1

    .line 1
    const-string v0, "\\"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    return p0

    .line 19
    :cond_0
    const-string p0, "Invalid selector"

    .line 20
    .line 21
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return p0
.end method


# virtual methods
.method public final c()Ljava/util/List;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->j:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    const-string v0, "FontMatrix"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ljava/util/List;

    .line 10
    .line 11
    return-object p0
.end method

.method public final bridge synthetic e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;
    .locals 13

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 12
    .line 13
    if-nez v0, :cond_6

    .line 14
    .line 15
    iget-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->k:Lcom/tom_roush/fontbox/cff/CFFCharset;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/cff/CFFCharset;->c(I)I

    .line 18
    .line 19
    .line 20
    move-result v6

    .line 21
    iget-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->l:[[B

    .line 22
    .line 23
    aget-object v2, v0, v6

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    if-nez v2, :cond_0

    .line 27
    .line 28
    aget-object v2, v0, v3

    .line 29
    .line 30
    :cond_0
    new-instance v0, Lcom/tom_roush/fontbox/cff/Type2CharStringParser;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    iput v3, v0, Lcom/tom_roush/fontbox/cff/Type2CharStringParser;->a:I

    .line 36
    .line 37
    iput v3, v0, Lcom/tom_roush/fontbox/cff/Type2CharStringParser;->b:I

    .line 38
    .line 39
    const/4 v4, 0x0

    .line 40
    iput-object v4, v0, Lcom/tom_roush/fontbox/cff/Type2CharStringParser;->c:Ljava/util/ArrayList;

    .line 41
    .line 42
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 43
    .line 44
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v7

    .line 48
    filled-new-array {v7}, [Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    const-string v8, "%04x"

    .line 53
    .line 54
    invoke-static {v5, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    iget-object v7, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->m:[[B

    .line 58
    .line 59
    iget-object v9, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->r:Lcom/tom_roush/fontbox/cff/FDSelect;

    .line 60
    .line 61
    invoke-virtual {v9, v6}, Lcom/tom_roush/fontbox/cff/FDSelect;->a(I)I

    .line 62
    .line 63
    .line 64
    move-result v9

    .line 65
    const/4 v10, -0x1

    .line 66
    if-ne v9, v10, :cond_1

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_1
    iget-object v4, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->q:Ljava/util/LinkedList;

    .line 70
    .line 71
    invoke-virtual {v4, v9}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    check-cast v4, Ljava/util/Map;

    .line 76
    .line 77
    const-string v9, "Subrs"

    .line 78
    .line 79
    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    check-cast v4, [[B

    .line 84
    .line 85
    :goto_0
    const/4 v9, 0x1

    .line 86
    invoke-virtual {v0, v2, v7, v4, v9}, Lcom/tom_roush/fontbox/cff/Type2CharStringParser;->a([B[[B[[BZ)Ljava/util/List;

    .line 87
    .line 88
    .line 89
    move-result-object v7

    .line 90
    new-instance v2, Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 91
    .line 92
    iget-object v4, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->c:Ljava/lang/String;

    .line 93
    .line 94
    iget-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->r:Lcom/tom_roush/fontbox/cff/FDSelect;

    .line 95
    .line 96
    invoke-virtual {v0, v6}, Lcom/tom_roush/fontbox/cff/FDSelect;->a(I)I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    const/16 v9, 0x3e8

    .line 101
    .line 102
    if-ne v0, v10, :cond_2

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_2
    iget-object v11, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->q:Ljava/util/LinkedList;

    .line 106
    .line 107
    invoke-virtual {v11, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    check-cast v0, Ljava/util/Map;

    .line 112
    .line 113
    const-string v11, "defaultWidthX"

    .line 114
    .line 115
    invoke-interface {v0, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v12

    .line 119
    if-eqz v12, :cond_3

    .line 120
    .line 121
    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    check-cast v0, Ljava/lang/Number;

    .line 126
    .line 127
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 128
    .line 129
    .line 130
    move-result v9

    .line 131
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->r:Lcom/tom_roush/fontbox/cff/FDSelect;

    .line 132
    .line 133
    invoke-virtual {v0, v6}, Lcom/tom_roush/fontbox/cff/FDSelect;->a(I)I

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-ne v0, v10, :cond_4

    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_4
    iget-object v10, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->q:Ljava/util/LinkedList;

    .line 141
    .line 142
    invoke-virtual {v10, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    check-cast v0, Ljava/util/Map;

    .line 147
    .line 148
    const-string v10, "nominalWidthX"

    .line 149
    .line 150
    invoke-interface {v0, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v11

    .line 154
    if-eqz v11, :cond_5

    .line 155
    .line 156
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    check-cast v0, Ljava/lang/Number;

    .line 161
    .line 162
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 163
    .line 164
    .line 165
    move-result v3

    .line 166
    :cond_5
    :goto_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    invoke-static {v5, v8, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v5

    .line 178
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->t:Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;

    .line 179
    .line 180
    move v8, v9

    .line 181
    move v9, v3

    .line 182
    move-object v3, p0

    .line 183
    invoke-direct/range {v2 .. v9}, Lcom/tom_roush/fontbox/cff/Type2CharString;-><init>(Lcom/tom_roush/fontbox/type1/Type1CharStringReader;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;II)V

    .line 184
    .line 185
    .line 186
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    return-object v2

    .line 194
    :cond_6
    return-object v0
.end method

.method public final g(Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->h(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final m(Ljava/lang/String;)F
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->h(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->b()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    int-to-float p0, p0

    .line 14
    return p0
.end method

.method public final n(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->h(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method
