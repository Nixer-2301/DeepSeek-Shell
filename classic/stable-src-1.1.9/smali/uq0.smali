.class public final Luq0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final l:Ljava/util/regex/Pattern;

.field public static final m:Ljava/util/HashMap;

.field public static final n:Ljava/util/HashMap;


# instance fields
.field public final a:Lru0;

.field public b:Z

.field public c:I

.field public final d:Ljava/util/ArrayList;

.field public e:Lgy0;

.field public f:I

.field public g:I

.field public final h:Ly31;

.field public final i:Ly71;

.field public j:Z

.field public final k:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const-string v0, "[^0-9A-Fa-f]"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Luq0;->l:Ljava/util/regex/Pattern;

    .line 8
    .line 9
    new-instance v0, Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 12
    .line 13
    .line 14
    sput-object v0, Luq0;->m:Ljava/util/HashMap;

    .line 15
    .line 16
    new-instance v1, Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    sput-object v1, Luq0;->n:Ljava/util/HashMap;

    .line 22
    .line 23
    const/16 v2, 0x30

    .line 24
    .line 25
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    const-string v3, "\u0000"

    .line 30
    .line 31
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    const/16 v2, 0x61

    .line 35
    .line 36
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    const-string v3, "\u0007"

    .line 41
    .line 42
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    const/16 v2, 0x62

    .line 46
    .line 47
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    const-string v3, "\u0008"

    .line 52
    .line 53
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    const/16 v2, 0x74

    .line 57
    .line 58
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    const-string v3, "\t"

    .line 63
    .line 64
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    const/16 v2, 0x6e

    .line 68
    .line 69
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    const-string v3, "\n"

    .line 74
    .line 75
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    const/16 v2, 0x76

    .line 79
    .line 80
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    const-string v3, "\u000b"

    .line 85
    .line 86
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    const/16 v2, 0x66

    .line 90
    .line 91
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    const-string v3, "\u000c"

    .line 96
    .line 97
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    const/16 v2, 0x72

    .line 101
    .line 102
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    const-string v3, "\r"

    .line 107
    .line 108
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    const/16 v2, 0x65

    .line 112
    .line 113
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    const-string v3, "\u001b"

    .line 118
    .line 119
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    const/16 v2, 0x20

    .line 123
    .line 124
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    const-string v3, " "

    .line 129
    .line 130
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    const/16 v2, 0x22

    .line 134
    .line 135
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    const-string v3, "\""

    .line 140
    .line 141
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    const/16 v2, 0x5c

    .line 145
    .line 146
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 147
    .line 148
    .line 149
    move-result-object v2

    .line 150
    const-string v3, "\\"

    .line 151
    .line 152
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    const/16 v2, 0x4e

    .line 156
    .line 157
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    const-string v3, "\u0085"

    .line 162
    .line 163
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    const/16 v2, 0x5f

    .line 167
    .line 168
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    const-string v3, "\u00a0"

    .line 173
    .line 174
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    const/16 v2, 0x4c

    .line 178
    .line 179
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    const-string v3, "\u2028"

    .line 184
    .line 185
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    const/16 v2, 0x50

    .line 189
    .line 190
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 191
    .line 192
    .line 193
    move-result-object v2

    .line 194
    const-string v3, "\u2029"

    .line 195
    .line 196
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    const/16 v0, 0x78

    .line 200
    .line 201
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    const/4 v2, 0x2

    .line 206
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 207
    .line 208
    .line 209
    move-result-object v2

    .line 210
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    const/16 v0, 0x75

    .line 214
    .line 215
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    const/4 v2, 0x4

    .line 220
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    const/16 v0, 0x55

    .line 228
    .line 229
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    const/16 v2, 0x8

    .line 234
    .line 235
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    return-void
.end method

.method public constructor <init>(Lru0;Ly71;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Luq0;->b:Z

    .line 6
    .line 7
    iput v0, p0, Luq0;->c:I

    .line 8
    .line 9
    iput v0, p0, Luq0;->f:I

    .line 10
    .line 11
    const/4 v0, -0x1

    .line 12
    iput v0, p0, Luq0;->g:I

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Luq0;->j:Z

    .line 16
    .line 17
    if-eqz p2, :cond_0

    .line 18
    .line 19
    iput-object p1, p0, Luq0;->a:Lru0;

    .line 20
    .line 21
    new-instance v0, Ljava/util/ArrayList;

    .line 22
    .line 23
    const/16 v1, 0x64

    .line 24
    .line 25
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 29
    .line 30
    new-instance v0, Ly31;

    .line 31
    .line 32
    const/16 v1, 0xa

    .line 33
    .line 34
    invoke-direct {v0, v1}, Ly31;-><init>(I)V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Luq0;->h:Ly31;

    .line 38
    .line 39
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 40
    .line 41
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 45
    .line 46
    iput-object p2, p0, Luq0;->i:Ly71;

    .line 47
    .line 48
    invoke-virtual {p1}, Lru0;->c()Lpb0;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    new-instance p2, Lsu0;

    .line 53
    .line 54
    invoke-direct {p2, p1, p1}, Lgy0;-><init>(Lpb0;Lpb0;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, p2}, Luq0;->b(Lgy0;)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :cond_0
    const-string p0, "LoaderOptions must be provided."

    .line 62
    .line 63
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const/4 p0, 0x0

    .line 67
    throw p0
.end method


# virtual methods
.method public final a(I)Z
    .locals 2

    .line 1
    iget v0, p0, Luq0;->g:I

    .line 2
    .line 3
    if-ge v0, p1, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Luq0;->h:Ly31;

    .line 6
    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v1, v0}, Ly31;->p(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iput p1, p0, Luq0;->g:I

    .line 15
    .line 16
    const/4 p0, 0x1

    .line 17
    return p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return p0
.end method

.method public final b(Lgy0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Luq0;->e:Lgy0;

    .line 2
    .line 3
    iget-object p0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final varargs c([I)Z
    .locals 3

    .line 1
    :goto_0
    invoke-virtual {p0}, Luq0;->k()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Luq0;->i()V

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object p0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v1, 0x0

    .line 18
    if-nez v0, :cond_3

    .line 19
    .line 20
    array-length v0, p1

    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    goto :goto_2

    .line 24
    :cond_1
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Lgy0;

    .line 29
    .line 30
    invoke-virtual {p0}, Lgy0;->a()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    move v0, v1

    .line 35
    :goto_1
    array-length v2, p1

    .line 36
    if-ge v0, v2, :cond_3

    .line 37
    .line 38
    aget v2, p1, v0

    .line 39
    .line 40
    if-ne p0, v2, :cond_2

    .line 41
    .line 42
    :goto_2
    const/4 p0, 0x1

    .line 43
    return p0

    .line 44
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_3
    return v1
.end method

.method public final d(C)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, v0, Luq0;->j:Z

    .line 5
    .line 6
    invoke-virtual {v0}, Luq0;->m()V

    .line 7
    .line 8
    .line 9
    const/16 v2, 0x3e

    .line 10
    .line 11
    move/from16 v4, p1

    .line 12
    .line 13
    if-ne v4, v2, :cond_0

    .line 14
    .line 15
    move v2, v1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v2, 0x0

    .line 18
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v6, v0, Luq0;->a:Lru0;

    .line 24
    .line 25
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 26
    .line 27
    .line 28
    move-result-object v10

    .line 29
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v6}, Lru0;->d()I

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    const-string v9, "while scanning a block scalar"

    .line 37
    .line 38
    const/4 v11, -0x1

    .line 39
    const-string v12, "expected indentation indicator in the range 1-9, but found 0"

    .line 40
    .line 41
    const/16 v13, 0x2b

    .line 42
    .line 43
    const/16 v14, 0x2d

    .line 44
    .line 45
    if-eq v7, v14, :cond_7

    .line 46
    .line 47
    if-ne v7, v13, :cond_1

    .line 48
    .line 49
    goto :goto_4

    .line 50
    :cond_1
    invoke-static {v7}, Ljava/lang/Character;->isDigit(I)Z

    .line 51
    .line 52
    .line 53
    move-result v15

    .line 54
    if-eqz v15, :cond_6

    .line 55
    .line 56
    invoke-static {v7}, Ljava/lang/Character;->toChars(I)[C

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    invoke-static {v7}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    if-eqz v7, :cond_5

    .line 69
    .line 70
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v6}, Lru0;->d()I

    .line 74
    .line 75
    .line 76
    move-result v12

    .line 77
    if-eq v12, v14, :cond_3

    .line 78
    .line 79
    if-ne v12, v13, :cond_2

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_2
    :goto_1
    const/4 v12, 0x0

    .line 83
    goto :goto_6

    .line 84
    :cond_3
    :goto_2
    if-ne v12, v13, :cond_4

    .line 85
    .line 86
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 87
    .line 88
    goto :goto_3

    .line 89
    :cond_4
    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 90
    .line 91
    :goto_3
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 92
    .line 93
    .line 94
    goto :goto_6

    .line 95
    :cond_5
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-static {v9, v10, v12, v0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :cond_6
    move v7, v11

    .line 104
    goto :goto_1

    .line 105
    :cond_7
    :goto_4
    if-ne v7, v13, :cond_8

    .line 106
    .line 107
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 108
    .line 109
    goto :goto_5

    .line 110
    :cond_8
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 111
    .line 112
    :goto_5
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v6}, Lru0;->d()I

    .line 116
    .line 117
    .line 118
    move-result v13

    .line 119
    invoke-static {v13}, Ljava/lang/Character;->isDigit(I)Z

    .line 120
    .line 121
    .line 122
    move-result v14

    .line 123
    if-eqz v14, :cond_a

    .line 124
    .line 125
    invoke-static {v13}, Ljava/lang/Character;->toChars(I)[C

    .line 126
    .line 127
    .line 128
    move-result-object v13

    .line 129
    invoke-static {v13}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v13

    .line 133
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    move-result v13

    .line 137
    if-eqz v13, :cond_9

    .line 138
    .line 139
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 140
    .line 141
    .line 142
    move-object v12, v7

    .line 143
    move v7, v13

    .line 144
    goto :goto_6

    .line 145
    :cond_9
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    invoke-static {v9, v10, v12, v0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 150
    .line 151
    .line 152
    return-void

    .line 153
    :cond_a
    move-object v12, v7

    .line 154
    move v7, v11

    .line 155
    :goto_6
    invoke-virtual {v6}, Lru0;->d()I

    .line 156
    .line 157
    .line 158
    move-result v13

    .line 159
    sget-object v14, Lbj;->f:Lbj;

    .line 160
    .line 161
    invoke-virtual {v14, v13}, Lbj;->b(I)Z

    .line 162
    .line 163
    .line 164
    move-result v14

    .line 165
    const-string v15, ")"

    .line 166
    .line 167
    const/16 v16, 0x0

    .line 168
    .line 169
    const-string v3, "("

    .line 170
    .line 171
    if-nez v14, :cond_21

    .line 172
    .line 173
    :goto_7
    invoke-virtual {v6}, Lru0;->d()I

    .line 174
    .line 175
    .line 176
    move-result v13

    .line 177
    const/16 v14, 0x20

    .line 178
    .line 179
    if-ne v13, v14, :cond_b

    .line 180
    .line 181
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 182
    .line 183
    .line 184
    goto :goto_7

    .line 185
    :cond_b
    invoke-virtual {v6}, Lru0;->d()I

    .line 186
    .line 187
    .line 188
    move-result v13

    .line 189
    const/16 v8, 0x23

    .line 190
    .line 191
    if-ne v13, v8, :cond_c

    .line 192
    .line 193
    const/4 v8, 0x3

    .line 194
    invoke-virtual {v0, v8}, Luq0;->q(I)Lxh;

    .line 195
    .line 196
    .line 197
    move-result-object v8

    .line 198
    move-object/from16 v17, v8

    .line 199
    .line 200
    goto :goto_8

    .line 201
    :cond_c
    const/16 v17, 0x0

    .line 202
    .line 203
    :goto_8
    invoke-virtual {v6}, Lru0;->d()I

    .line 204
    .line 205
    .line 206
    move-result v8

    .line 207
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v13

    .line 211
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 212
    .line 213
    .line 214
    move-result v13

    .line 215
    if-nez v13, :cond_e

    .line 216
    .line 217
    if-nez v8, :cond_d

    .line 218
    .line 219
    goto :goto_9

    .line 220
    :cond_d
    invoke-static {v8}, Ljava/lang/Character;->toChars(I)[C

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    const-string v2, "expected a comment or a line break, but found "

    .line 231
    .line 232
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    invoke-static {v9, v10, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 256
    .line 257
    .line 258
    return-void

    .line 259
    :cond_e
    :goto_9
    iget v3, v0, Luq0;->g:I

    .line 260
    .line 261
    add-int/2addr v3, v1

    .line 262
    if-ge v3, v1, :cond_f

    .line 263
    .line 264
    move v3, v1

    .line 265
    :cond_f
    if-ne v7, v11, :cond_14

    .line 266
    .line 267
    new-instance v8, Ljava/lang/StringBuilder;

    .line 268
    .line 269
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 270
    .line 271
    .line 272
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 273
    .line 274
    .line 275
    move-result-object v7

    .line 276
    move/from16 v9, v16

    .line 277
    .line 278
    :cond_10
    :goto_a
    sget-object v15, Lbj;->d:Lbj;

    .line 279
    .line 280
    const/16 v18, 0x2

    .line 281
    .line 282
    invoke-virtual {v6}, Lru0;->d()I

    .line 283
    .line 284
    .line 285
    move-result v13

    .line 286
    invoke-virtual {v15, v13}, Lbj;->a(I)Z

    .line 287
    .line 288
    .line 289
    move-result v15

    .line 290
    if-nez v15, :cond_12

    .line 291
    .line 292
    const-string v15, " \r"

    .line 293
    .line 294
    invoke-virtual {v15, v13}, Ljava/lang/String;->indexOf(I)I

    .line 295
    .line 296
    .line 297
    move-result v13

    .line 298
    if-eq v13, v11, :cond_11

    .line 299
    .line 300
    goto :goto_b

    .line 301
    :cond_11
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v8

    .line 305
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 306
    .line 307
    .line 308
    move-result-object v9

    .line 309
    filled-new-array {v8, v9, v7}, [Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-result-object v7

    .line 313
    aget-object v8, v7, v16

    .line 314
    .line 315
    check-cast v8, Ljava/lang/String;

    .line 316
    .line 317
    aget-object v9, v7, v1

    .line 318
    .line 319
    check-cast v9, Ljava/lang/Integer;

    .line 320
    .line 321
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 322
    .line 323
    .line 324
    move-result v9

    .line 325
    aget-object v7, v7, v18

    .line 326
    .line 327
    check-cast v7, Lpb0;

    .line 328
    .line 329
    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    .line 330
    .line 331
    .line 332
    move-result v3

    .line 333
    goto :goto_c

    .line 334
    :cond_12
    :goto_b
    invoke-virtual {v6}, Lru0;->d()I

    .line 335
    .line 336
    .line 337
    move-result v13

    .line 338
    if-eq v13, v14, :cond_13

    .line 339
    .line 340
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v7

    .line 344
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    .line 346
    .line 347
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 348
    .line 349
    .line 350
    move-result-object v7

    .line 351
    goto :goto_a

    .line 352
    :cond_13
    invoke-virtual {v6, v1}, Lru0;->b(I)V

    .line 353
    .line 354
    .line 355
    iget v13, v6, Lru0;->i:I

    .line 356
    .line 357
    if-le v13, v9, :cond_10

    .line 358
    .line 359
    move v9, v13

    .line 360
    goto :goto_a

    .line 361
    :cond_14
    const/16 v18, 0x2

    .line 362
    .line 363
    add-int/2addr v3, v7

    .line 364
    sub-int/2addr v3, v1

    .line 365
    invoke-virtual {v0, v3}, Luq0;->p(I)[Ljava/lang/Object;

    .line 366
    .line 367
    .line 368
    move-result-object v7

    .line 369
    aget-object v8, v7, v16

    .line 370
    .line 371
    check-cast v8, Ljava/lang/String;

    .line 372
    .line 373
    aget-object v7, v7, v1

    .line 374
    .line 375
    check-cast v7, Lpb0;

    .line 376
    .line 377
    :goto_c
    const-string v9, ""

    .line 378
    .line 379
    :goto_d
    iget v13, v6, Lru0;->i:I

    .line 380
    .line 381
    if-ne v13, v3, :cond_1a

    .line 382
    .line 383
    invoke-virtual {v6}, Lru0;->d()I

    .line 384
    .line 385
    .line 386
    move-result v13

    .line 387
    if-eqz v13, :cond_1a

    .line 388
    .line 389
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    .line 391
    .line 392
    invoke-virtual {v6}, Lru0;->d()I

    .line 393
    .line 394
    .line 395
    move-result v7

    .line 396
    const-string v8, " \t"

    .line 397
    .line 398
    invoke-virtual {v8, v7}, Ljava/lang/String;->indexOf(I)I

    .line 399
    .line 400
    .line 401
    move-result v7

    .line 402
    if-ne v7, v11, :cond_15

    .line 403
    .line 404
    move v7, v1

    .line 405
    goto :goto_e

    .line 406
    :cond_15
    move/from16 v7, v16

    .line 407
    .line 408
    :goto_e
    move/from16 v9, v16

    .line 409
    .line 410
    :goto_f
    sget-object v13, Lbj;->e:Lbj;

    .line 411
    .line 412
    invoke-virtual {v6, v9}, Lru0;->e(I)I

    .line 413
    .line 414
    .line 415
    move-result v14

    .line 416
    invoke-virtual {v13, v14}, Lbj;->b(I)Z

    .line 417
    .line 418
    .line 419
    move-result v13

    .line 420
    if-eqz v13, :cond_16

    .line 421
    .line 422
    add-int/lit8 v9, v9, 0x1

    .line 423
    .line 424
    goto :goto_f

    .line 425
    :cond_16
    invoke-virtual {v6, v9}, Lru0;->g(I)Ljava/lang/String;

    .line 426
    .line 427
    .line 428
    move-result-object v9

    .line 429
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    .line 431
    .line 432
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    move-result-object v9

    .line 436
    invoke-virtual {v0, v3}, Luq0;->p(I)[Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object v13

    .line 440
    aget-object v14, v13, v16

    .line 441
    .line 442
    check-cast v14, Ljava/lang/String;

    .line 443
    .line 444
    aget-object v13, v13, v1

    .line 445
    .line 446
    check-cast v13, Lpb0;

    .line 447
    .line 448
    iget v15, v6, Lru0;->i:I

    .line 449
    .line 450
    if-ne v15, v3, :cond_19

    .line 451
    .line 452
    invoke-virtual {v6}, Lru0;->d()I

    .line 453
    .line 454
    .line 455
    move-result v15

    .line 456
    if-eqz v15, :cond_19

    .line 457
    .line 458
    if-eqz v2, :cond_17

    .line 459
    .line 460
    const-string v15, "\n"

    .line 461
    .line 462
    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 463
    .line 464
    .line 465
    move-result v15

    .line 466
    if-eqz v15, :cond_17

    .line 467
    .line 468
    if-eqz v7, :cond_17

    .line 469
    .line 470
    invoke-virtual {v6}, Lru0;->d()I

    .line 471
    .line 472
    .line 473
    move-result v7

    .line 474
    invoke-virtual {v8, v7}, Ljava/lang/String;->indexOf(I)I

    .line 475
    .line 476
    .line 477
    move-result v7

    .line 478
    if-ne v7, v11, :cond_17

    .line 479
    .line 480
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 481
    .line 482
    .line 483
    move-result v7

    .line 484
    if-nez v7, :cond_18

    .line 485
    .line 486
    const-string v7, " "

    .line 487
    .line 488
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    .line 490
    .line 491
    goto :goto_10

    .line 492
    :cond_17
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    .line 494
    .line 495
    :cond_18
    :goto_10
    move-object v7, v13

    .line 496
    move-object v8, v14

    .line 497
    goto :goto_d

    .line 498
    :cond_19
    move-object v11, v13

    .line 499
    move-object v8, v14

    .line 500
    goto :goto_11

    .line 501
    :cond_1a
    move-object v11, v7

    .line 502
    :goto_11
    if-eqz v12, :cond_1b

    .line 503
    .line 504
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 505
    .line 506
    .line 507
    move-result v2

    .line 508
    if-eqz v2, :cond_1c

    .line 509
    .line 510
    :cond_1b
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    .line 512
    .line 513
    :cond_1c
    if-eqz v12, :cond_1d

    .line 514
    .line 515
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 516
    .line 517
    .line 518
    move-result v2

    .line 519
    if-eqz v2, :cond_1d

    .line 520
    .line 521
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 522
    .line 523
    .line 524
    :cond_1d
    new-instance v7, Lsq0;

    .line 525
    .line 526
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 527
    .line 528
    .line 529
    move-result-object v8

    .line 530
    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 531
    .line 532
    .line 533
    move-result-object v2

    .line 534
    invoke-static {v2}, Lvq;->a(Ljava/lang/Character;)Lvq;

    .line 535
    .line 536
    .line 537
    move-result-object v12

    .line 538
    const/4 v9, 0x0

    .line 539
    invoke-direct/range {v7 .. v12}, Lsq0;-><init>(Ljava/lang/String;ZLpb0;Lpb0;Lvq;)V

    .line 540
    .line 541
    .line 542
    move/from16 v2, v18

    .line 543
    .line 544
    new-array v3, v2, [Lgy0;

    .line 545
    .line 546
    aput-object v17, v3, v16

    .line 547
    .line 548
    aput-object v7, v3, v1

    .line 549
    .line 550
    new-instance v4, Ljava/util/ArrayList;

    .line 551
    .line 552
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 553
    .line 554
    .line 555
    move/from16 v5, v16

    .line 556
    .line 557
    :goto_12
    if-ge v5, v2, :cond_20

    .line 558
    .line 559
    aget-object v6, v3, v5

    .line 560
    .line 561
    if-nez v6, :cond_1e

    .line 562
    .line 563
    goto :goto_13

    .line 564
    :cond_1e
    instance-of v7, v6, Lxh;

    .line 565
    .line 566
    if-eqz v7, :cond_1f

    .line 567
    .line 568
    goto :goto_13

    .line 569
    :cond_1f
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 570
    .line 571
    .line 572
    :goto_13
    add-int/lit8 v5, v5, 0x1

    .line 573
    .line 574
    goto :goto_12

    .line 575
    :cond_20
    invoke-static {v1, v4}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 576
    .line 577
    .line 578
    move-result-object v1

    .line 579
    check-cast v1, Lgy0;

    .line 580
    .line 581
    iput-object v1, v0, Luq0;->e:Lgy0;

    .line 582
    .line 583
    iget-object v0, v0, Luq0;->d:Ljava/util/ArrayList;

    .line 584
    .line 585
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 586
    .line 587
    .line 588
    return-void

    .line 589
    :cond_21
    invoke-static {v13}, Ljava/lang/Character;->toChars(I)[C

    .line 590
    .line 591
    .line 592
    move-result-object v0

    .line 593
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 594
    .line 595
    .line 596
    move-result-object v0

    .line 597
    new-instance v1, Ljava/lang/StringBuilder;

    .line 598
    .line 599
    const-string v2, "expected chomping or indentation indicators, but found "

    .line 600
    .line 601
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 602
    .line 603
    .line 604
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    .line 606
    .line 607
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    .line 609
    .line 610
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 611
    .line 612
    .line 613
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 614
    .line 615
    .line 616
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 617
    .line 618
    .line 619
    move-result-object v0

    .line 620
    invoke-virtual {v6}, Lru0;->c()Lpb0;

    .line 621
    .line 622
    .line 623
    move-result-object v1

    .line 624
    invoke-static {v9, v10, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 625
    .line 626
    .line 627
    return-void
.end method

.method public final e(Z)V
    .locals 3

    .line 1
    const/4 v0, -0x1

    .line 2
    invoke-virtual {p0, v0}, Luq0;->y(I)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0}, Luq0;->m()V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Luq0;->j:Z

    .line 10
    .line 11
    iget-object v0, p0, Luq0;->a:Lru0;

    .line 12
    .line 13
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const/4 v2, 0x3

    .line 18
    invoke-virtual {v0, v2}, Lru0;->b(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-eqz p1, :cond_0

    .line 26
    .line 27
    new-instance p1, Ljd;

    .line 28
    .line 29
    const/4 v2, 0x4

    .line 30
    invoke-direct {p1, v1, v0, v2}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    new-instance p1, Ljd;

    .line 35
    .line 36
    invoke-direct {p1, v1, v0, v2}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 37
    .line 38
    .line 39
    :goto_0
    invoke-virtual {p0, p1}, Luq0;->b(Lgy0;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public final f(Z)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Luq0;->m()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Luq0;->c:I

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    sub-int/2addr v0, v1

    .line 8
    iput v0, p0, Luq0;->c:I

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Luq0;->j:Z

    .line 12
    .line 13
    iget-object v0, p0, Luq0;->a:Lru0;

    .line 14
    .line 15
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v0, v1}, Lru0;->b(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    if-eqz p1, :cond_0

    .line 27
    .line 28
    new-instance p1, Ljd;

    .line 29
    .line 30
    const/4 v1, 0x6

    .line 31
    invoke-direct {p1, v2, v0, v1}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    new-instance p1, Ljd;

    .line 36
    .line 37
    const/16 v1, 0x8

    .line 38
    .line 39
    invoke-direct {p1, v2, v0, v1}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 40
    .line 41
    .line 42
    :goto_0
    invoke-virtual {p0, p1}, Luq0;->b(Lgy0;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final g(Z)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Luq0;->n()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Luq0;->c:I

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    add-int/2addr v0, v1

    .line 8
    iput v0, p0, Luq0;->c:I

    .line 9
    .line 10
    iput-boolean v1, p0, Luq0;->j:Z

    .line 11
    .line 12
    iget-object v0, p0, Luq0;->a:Lru0;

    .line 13
    .line 14
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v0, v1}, Lru0;->b(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-eqz p1, :cond_0

    .line 26
    .line 27
    new-instance p1, Ljd;

    .line 28
    .line 29
    const/4 v1, 0x7

    .line 30
    invoke-direct {p1, v2, v0, v1}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    new-instance p1, Ljd;

    .line 35
    .line 36
    const/16 v1, 0x9

    .line 37
    .line 38
    invoke-direct {p1, v2, v0, v1}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 39
    .line 40
    .line 41
    :goto_0
    invoke-virtual {p0, p1}, Luq0;->b(Lgy0;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final h(C)V
    .locals 11

    .line 1
    invoke-virtual {p0}, Luq0;->n()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Luq0;->j:Z

    .line 6
    .line 7
    const/16 v1, 0x22

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    if-ne p1, v1, :cond_0

    .line 11
    .line 12
    move v1, v2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    move v1, v0

    .line 15
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    .line 19
    .line 20
    iget-object v4, p0, Luq0;->a:Lru0;

    .line 21
    .line 22
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 23
    .line 24
    .line 25
    move-result-object v8

    .line 26
    invoke-virtual {v4}, Lru0;->d()I

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    invoke-virtual {v4, v2}, Lru0;->b(I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, v1, v8}, Luq0;->s(ZLpb0;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    :goto_1
    invoke-virtual {v4}, Lru0;->d()I

    .line 41
    .line 42
    .line 43
    move-result v6

    .line 44
    if-eq v6, v5, :cond_6

    .line 45
    .line 46
    new-instance v6, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    move v7, v0

    .line 52
    :goto_2
    const-string v9, " \t"

    .line 53
    .line 54
    invoke-virtual {v4, v7}, Lru0;->e(I)I

    .line 55
    .line 56
    .line 57
    move-result v10

    .line 58
    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    const/4 v10, -0x1

    .line 63
    if-eq v9, v10, :cond_1

    .line 64
    .line 65
    add-int/lit8 v7, v7, 0x1

    .line 66
    .line 67
    goto :goto_2

    .line 68
    :cond_1
    invoke-virtual {v4, v7}, Lru0;->g(I)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    invoke-virtual {v4}, Lru0;->d()I

    .line 73
    .line 74
    .line 75
    move-result v9

    .line 76
    if-eqz v9, :cond_5

    .line 77
    .line 78
    invoke-virtual {p0}, Luq0;->t()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v9

    .line 82
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 83
    .line 84
    .line 85
    move-result v10

    .line 86
    if-eqz v10, :cond_4

    .line 87
    .line 88
    invoke-virtual {p0, v8}, Luq0;->r(Lpb0;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    const-string v10, "\n"

    .line 93
    .line 94
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v10

    .line 98
    if-nez v10, :cond_2

    .line 99
    .line 100
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    goto :goto_3

    .line 104
    :cond_2
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 105
    .line 106
    .line 107
    move-result v9

    .line 108
    if-nez v9, :cond_3

    .line 109
    .line 110
    const-string v9, " "

    .line 111
    .line 112
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    :cond_3
    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    goto :goto_4

    .line 119
    :cond_4
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    :goto_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0, v1, v8}, Luq0;->s(ZLpb0;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v6

    .line 133
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_5
    const-string p0, "found unexpected end of stream"

    .line 138
    .line 139
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    const-string v0, "while scanning a quoted scalar"

    .line 144
    .line 145
    invoke-static {v0, v8, p0, p1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 146
    .line 147
    .line 148
    return-void

    .line 149
    :cond_6
    invoke-virtual {v4, v2}, Lru0;->b(I)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 153
    .line 154
    .line 155
    move-result-object v9

    .line 156
    new-instance v5, Lsq0;

    .line 157
    .line 158
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v6

    .line 162
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    invoke-static {p1}, Lvq;->a(Ljava/lang/Character;)Lvq;

    .line 167
    .line 168
    .line 169
    move-result-object v10

    .line 170
    const/4 v7, 0x0

    .line 171
    invoke-direct/range {v5 .. v10}, Lsq0;-><init>(Ljava/lang/String;ZLpb0;Lpb0;Lvq;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p0, v5}, Luq0;->b(Lgy0;)V

    .line 175
    .line 176
    .line 177
    return-void
.end method

.method public final i()V
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Luq0;->a:Lru0;

    .line 4
    .line 5
    iget v2, v1, Lru0;->g:I

    .line 6
    .line 7
    iget-object v3, v0, Luq0;->i:Ly71;

    .line 8
    .line 9
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const/high16 v3, 0x300000

    .line 13
    .line 14
    if-gt v2, v3, :cond_5c

    .line 15
    .line 16
    iget v2, v1, Lru0;->f:I

    .line 17
    .line 18
    const/4 v3, 0x1

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    invoke-virtual {v1}, Lru0;->d()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    const v4, 0xfeff

    .line 26
    .line 27
    .line 28
    if-ne v2, v4, :cond_0

    .line 29
    .line 30
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 31
    .line 32
    .line 33
    :cond_0
    const/4 v2, -0x1

    .line 34
    const/4 v4, 0x0

    .line 35
    move v6, v2

    .line 36
    move v5, v4

    .line 37
    :cond_1
    :goto_0
    const/4 v7, 0x2

    .line 38
    const/4 v8, 0x3

    .line 39
    const/16 v9, 0x23

    .line 40
    .line 41
    const/16 v10, 0x20

    .line 42
    .line 43
    if-nez v5, :cond_9

    .line 44
    .line 45
    iget v11, v1, Lru0;->i:I

    .line 46
    .line 47
    move v12, v4

    .line 48
    :goto_1
    invoke-virtual {v1, v12}, Lru0;->e(I)I

    .line 49
    .line 50
    .line 51
    move-result v13

    .line 52
    if-ne v13, v10, :cond_2

    .line 53
    .line 54
    add-int/lit8 v12, v12, 0x1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_2
    if-lez v12, :cond_3

    .line 58
    .line 59
    invoke-virtual {v1, v12}, Lru0;->b(I)V

    .line 60
    .line 61
    .line 62
    :cond_3
    invoke-virtual {v1}, Lru0;->d()I

    .line 63
    .line 64
    .line 65
    move-result v10

    .line 66
    if-ne v10, v9, :cond_7

    .line 67
    .line 68
    if-eqz v11, :cond_5

    .line 69
    .line 70
    iget-object v9, v0, Luq0;->e:Lgy0;

    .line 71
    .line 72
    if-eqz v9, :cond_4

    .line 73
    .line 74
    invoke-virtual {v9}, Lgy0;->a()I

    .line 75
    .line 76
    .line 77
    move-result v9

    .line 78
    const/4 v10, 0x4

    .line 79
    if-eq v9, v10, :cond_5

    .line 80
    .line 81
    :cond_4
    iget v6, v1, Lru0;->i:I

    .line 82
    .line 83
    :goto_2
    move v7, v8

    .line 84
    goto :goto_3

    .line 85
    :cond_5
    iget v9, v1, Lru0;->i:I

    .line 86
    .line 87
    if-ne v6, v9, :cond_6

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_6
    move v6, v2

    .line 91
    :goto_3
    invoke-virtual {v0, v7}, Luq0;->q(I)Lxh;

    .line 92
    .line 93
    .line 94
    :cond_7
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 99
    .line 100
    .line 101
    move-result v7

    .line 102
    if-eqz v7, :cond_8

    .line 103
    .line 104
    iget v7, v0, Luq0;->c:I

    .line 105
    .line 106
    if-nez v7, :cond_1

    .line 107
    .line 108
    iput-boolean v3, v0, Luq0;->j:Z

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_8
    move v5, v3

    .line 112
    goto :goto_0

    .line 113
    :cond_9
    invoke-virtual {v0}, Luq0;->x()V

    .line 114
    .line 115
    .line 116
    iget v5, v1, Lru0;->i:I

    .line 117
    .line 118
    invoke-virtual {v0, v5}, Luq0;->y(I)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v1}, Lru0;->d()I

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    iget-object v6, v0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 126
    .line 127
    if-eqz v5, :cond_5b

    .line 128
    .line 129
    const/16 v11, 0x2a

    .line 130
    .line 131
    if-eq v5, v11, :cond_5a

    .line 132
    .line 133
    iget-object v12, v0, Luq0;->d:Ljava/util/ArrayList;

    .line 134
    .line 135
    const-string v13, "---"

    .line 136
    .line 137
    const-string v14, "..."

    .line 138
    .line 139
    const/16 v15, 0x3a

    .line 140
    .line 141
    const/16 v17, 0x0

    .line 142
    .line 143
    if-eq v5, v15, :cond_33

    .line 144
    .line 145
    const/16 v6, 0x5b

    .line 146
    .line 147
    if-eq v5, v6, :cond_32

    .line 148
    .line 149
    const/16 v6, 0x5d

    .line 150
    .line 151
    if-eq v5, v6, :cond_31

    .line 152
    .line 153
    const-string v6, ")"

    .line 154
    .line 155
    const/16 v15, 0x21

    .line 156
    .line 157
    const/16 v11, 0x3e

    .line 158
    .line 159
    if-eq v5, v15, :cond_2a

    .line 160
    .line 161
    const/16 v15, 0x22

    .line 162
    .line 163
    if-eq v5, v15, :cond_29

    .line 164
    .line 165
    if-eq v5, v11, :cond_28

    .line 166
    .line 167
    const/16 v11, 0x3f

    .line 168
    .line 169
    if-eq v5, v11, :cond_23

    .line 170
    .line 171
    packed-switch v5, :pswitch_data_0

    .line 172
    .line 173
    .line 174
    packed-switch v5, :pswitch_data_1

    .line 175
    .line 176
    .line 177
    packed-switch v5, :pswitch_data_2

    .line 178
    .line 179
    .line 180
    :cond_a
    move-object/from16 v4, v17

    .line 181
    .line 182
    goto/16 :goto_19

    .line 183
    .line 184
    :pswitch_0
    invoke-virtual {v0, v3}, Luq0;->f(Z)V

    .line 185
    .line 186
    .line 187
    return-void

    .line 188
    :pswitch_1
    iget v6, v0, Luq0;->c:I

    .line 189
    .line 190
    if-nez v6, :cond_a

    .line 191
    .line 192
    const/16 v1, 0x7c

    .line 193
    .line 194
    invoke-virtual {v0, v1}, Luq0;->d(C)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :pswitch_2
    invoke-virtual {v0, v3}, Luq0;->g(Z)V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :pswitch_3
    iget v6, v1, Lru0;->i:I

    .line 203
    .line 204
    if-nez v6, :cond_a

    .line 205
    .line 206
    invoke-virtual {v1, v8}, Lru0;->f(I)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v6

    .line 210
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v6

    .line 214
    if-eqz v6, :cond_a

    .line 215
    .line 216
    sget-object v6, Lbj;->g:Lbj;

    .line 217
    .line 218
    invoke-virtual {v1, v8}, Lru0;->e(I)I

    .line 219
    .line 220
    .line 221
    move-result v7

    .line 222
    invoke-virtual {v6, v7}, Lbj;->a(I)Z

    .line 223
    .line 224
    .line 225
    move-result v6

    .line 226
    if-eqz v6, :cond_a

    .line 227
    .line 228
    invoke-virtual {v0, v4}, Luq0;->e(Z)V

    .line 229
    .line 230
    .line 231
    return-void

    .line 232
    :pswitch_4
    iget v6, v1, Lru0;->i:I

    .line 233
    .line 234
    if-nez v6, :cond_b

    .line 235
    .line 236
    invoke-virtual {v1, v8}, Lru0;->f(I)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v6

    .line 240
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 241
    .line 242
    .line 243
    move-result v6

    .line 244
    if-eqz v6, :cond_b

    .line 245
    .line 246
    sget-object v6, Lbj;->g:Lbj;

    .line 247
    .line 248
    invoke-virtual {v1, v8}, Lru0;->e(I)I

    .line 249
    .line 250
    .line 251
    move-result v11

    .line 252
    invoke-virtual {v6, v11}, Lbj;->a(I)Z

    .line 253
    .line 254
    .line 255
    move-result v6

    .line 256
    if-eqz v6, :cond_b

    .line 257
    .line 258
    invoke-virtual {v0, v3}, Luq0;->e(Z)V

    .line 259
    .line 260
    .line 261
    return-void

    .line 262
    :cond_b
    sget-object v6, Lbj;->g:Lbj;

    .line 263
    .line 264
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 265
    .line 266
    .line 267
    move-result v11

    .line 268
    invoke-virtual {v6, v11}, Lbj;->a(I)Z

    .line 269
    .line 270
    .line 271
    move-result v6

    .line 272
    if-eqz v6, :cond_a

    .line 273
    .line 274
    iget v2, v0, Luq0;->c:I

    .line 275
    .line 276
    if-nez v2, :cond_d

    .line 277
    .line 278
    iget-boolean v2, v0, Luq0;->j:Z

    .line 279
    .line 280
    if-eqz v2, :cond_c

    .line 281
    .line 282
    iget v2, v1, Lru0;->i:I

    .line 283
    .line 284
    invoke-virtual {v0, v2}, Luq0;->a(I)Z

    .line 285
    .line 286
    .line 287
    move-result v2

    .line 288
    if-eqz v2, :cond_d

    .line 289
    .line 290
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 291
    .line 292
    .line 293
    move-result-object v2

    .line 294
    new-instance v4, Ljd;

    .line 295
    .line 296
    invoke-direct {v4, v2, v2, v7}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v0, v4}, Luq0;->b(Lgy0;)V

    .line 300
    .line 301
    .line 302
    goto :goto_4

    .line 303
    :cond_c
    new-instance v16, Ltq0;

    .line 304
    .line 305
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 306
    .line 307
    .line 308
    move-result-object v20

    .line 309
    const/16 v21, 0x0

    .line 310
    .line 311
    const-string v19, "sequence entries are not allowed here"

    .line 312
    .line 313
    move-object/from16 v18, v17

    .line 314
    .line 315
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 316
    .line 317
    .line 318
    throw v16

    .line 319
    :cond_d
    :goto_4
    iput-boolean v3, v0, Luq0;->j:Z

    .line 320
    .line 321
    invoke-virtual {v0}, Luq0;->m()V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 325
    .line 326
    .line 327
    move-result-object v2

    .line 328
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 332
    .line 333
    .line 334
    move-result-object v1

    .line 335
    new-instance v3, Lkd;

    .line 336
    .line 337
    invoke-direct {v3, v2, v1}, Lgy0;-><init>(Lpb0;Lpb0;)V

    .line 338
    .line 339
    .line 340
    invoke-virtual {v0, v3}, Luq0;->b(Lgy0;)V

    .line 341
    .line 342
    .line 343
    return-void

    .line 344
    :pswitch_5
    iput-boolean v3, v0, Luq0;->j:Z

    .line 345
    .line 346
    invoke-virtual {v0}, Luq0;->m()V

    .line 347
    .line 348
    .line 349
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    new-instance v3, Ljd;

    .line 361
    .line 362
    const/4 v4, 0x5

    .line 363
    invoke-direct {v3, v2, v1, v4}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0, v3}, Luq0;->b(Lgy0;)V

    .line 367
    .line 368
    .line 369
    return-void

    .line 370
    :pswitch_6
    const/16 v1, 0x27

    .line 371
    .line 372
    invoke-virtual {v0, v1}, Luq0;->h(C)V

    .line 373
    .line 374
    .line 375
    return-void

    .line 376
    :pswitch_7
    invoke-virtual {v0}, Luq0;->n()V

    .line 377
    .line 378
    .line 379
    iput-boolean v4, v0, Luq0;->j:Z

    .line 380
    .line 381
    invoke-virtual {v0, v3}, Luq0;->o(Z)Lgy0;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    invoke-virtual {v0, v1}, Luq0;->b(Lgy0;)V

    .line 386
    .line 387
    .line 388
    return-void

    .line 389
    :pswitch_8
    iget v11, v1, Lru0;->i:I

    .line 390
    .line 391
    if-nez v11, :cond_a

    .line 392
    .line 393
    invoke-virtual {v0, v2}, Luq0;->y(I)V

    .line 394
    .line 395
    .line 396
    invoke-virtual {v0}, Luq0;->m()V

    .line 397
    .line 398
    .line 399
    iput-boolean v4, v0, Luq0;->j:Z

    .line 400
    .line 401
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 402
    .line 403
    .line 404
    move-result-object v2

    .line 405
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 406
    .line 407
    .line 408
    invoke-virtual {v1, v4}, Lru0;->e(I)I

    .line 409
    .line 410
    .line 411
    move-result v5

    .line 412
    move v11, v4

    .line 413
    :goto_5
    sget-object v13, Lbj;->i:Lbj;

    .line 414
    .line 415
    invoke-virtual {v13, v5}, Lbj;->a(I)Z

    .line 416
    .line 417
    .line 418
    move-result v13

    .line 419
    if-eqz v13, :cond_e

    .line 420
    .line 421
    add-int/lit8 v11, v11, 0x1

    .line 422
    .line 423
    invoke-virtual {v1, v11}, Lru0;->e(I)I

    .line 424
    .line 425
    .line 426
    move-result v5

    .line 427
    goto :goto_5

    .line 428
    :cond_e
    const-string v13, "("

    .line 429
    .line 430
    const-string v14, "expected alphabetic or numeric character, but found "

    .line 431
    .line 432
    const-string v15, "while scanning a directive"

    .line 433
    .line 434
    if-eqz v11, :cond_22

    .line 435
    .line 436
    invoke-virtual {v1, v11}, Lru0;->g(I)Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v5

    .line 440
    invoke-virtual {v1}, Lru0;->d()I

    .line 441
    .line 442
    .line 443
    move-result v11

    .line 444
    move/from16 v19, v4

    .line 445
    .line 446
    sget-object v4, Lbj;->f:Lbj;

    .line 447
    .line 448
    invoke-virtual {v4, v11}, Lbj;->b(I)Z

    .line 449
    .line 450
    .line 451
    move-result v4

    .line 452
    if-nez v4, :cond_21

    .line 453
    .line 454
    const-string v4, "YAML"

    .line 455
    .line 456
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 457
    .line 458
    .line 459
    move-result v4

    .line 460
    if-eqz v4, :cond_12

    .line 461
    .line 462
    :goto_6
    invoke-virtual {v1}, Lru0;->d()I

    .line 463
    .line 464
    .line 465
    move-result v4

    .line 466
    if-ne v4, v10, :cond_f

    .line 467
    .line 468
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 469
    .line 470
    .line 471
    goto :goto_6

    .line 472
    :cond_f
    invoke-virtual {v0, v2}, Luq0;->w(Lpb0;)Ljava/lang/Integer;

    .line 473
    .line 474
    .line 475
    move-result-object v4

    .line 476
    invoke-virtual {v1}, Lru0;->d()I

    .line 477
    .line 478
    .line 479
    move-result v11

    .line 480
    const/16 v14, 0x2e

    .line 481
    .line 482
    if-ne v11, v14, :cond_11

    .line 483
    .line 484
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 485
    .line 486
    .line 487
    invoke-virtual {v0, v2}, Luq0;->w(Lpb0;)Ljava/lang/Integer;

    .line 488
    .line 489
    .line 490
    move-result-object v11

    .line 491
    invoke-virtual {v1}, Lru0;->d()I

    .line 492
    .line 493
    .line 494
    move-result v14

    .line 495
    sget-object v8, Lbj;->f:Lbj;

    .line 496
    .line 497
    invoke-virtual {v8, v14}, Lbj;->b(I)Z

    .line 498
    .line 499
    .line 500
    move-result v8

    .line 501
    if-nez v8, :cond_10

    .line 502
    .line 503
    new-instance v8, Ljava/util/ArrayList;

    .line 504
    .line 505
    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 506
    .line 507
    .line 508
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 509
    .line 510
    .line 511
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 512
    .line 513
    .line 514
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 515
    .line 516
    .line 517
    move-result-object v4

    .line 518
    goto/16 :goto_a

    .line 519
    .line 520
    :cond_10
    invoke-static {v14}, Ljava/lang/Character;->toChars(I)[C

    .line 521
    .line 522
    .line 523
    move-result-object v0

    .line 524
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v0

    .line 528
    new-instance v3, Ljava/lang/StringBuilder;

    .line 529
    .line 530
    const-string v4, "expected a digit or \' \', but found "

    .line 531
    .line 532
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 533
    .line 534
    .line 535
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    .line 537
    .line 538
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    .line 540
    .line 541
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 542
    .line 543
    .line 544
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 545
    .line 546
    .line 547
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 548
    .line 549
    .line 550
    move-result-object v0

    .line 551
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 556
    .line 557
    .line 558
    return-void

    .line 559
    :cond_11
    invoke-static {v11}, Ljava/lang/Character;->toChars(I)[C

    .line 560
    .line 561
    .line 562
    move-result-object v0

    .line 563
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v0

    .line 567
    new-instance v3, Ljava/lang/StringBuilder;

    .line 568
    .line 569
    const-string v4, "expected a digit or \'.\', but found "

    .line 570
    .line 571
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 572
    .line 573
    .line 574
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    .line 576
    .line 577
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    .line 585
    .line 586
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 587
    .line 588
    .line 589
    move-result-object v0

    .line 590
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 591
    .line 592
    .line 593
    move-result-object v1

    .line 594
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 595
    .line 596
    .line 597
    return-void

    .line 598
    :cond_12
    const-string v4, "TAG"

    .line 599
    .line 600
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 601
    .line 602
    .line 603
    move-result v4

    .line 604
    if-eqz v4, :cond_17

    .line 605
    .line 606
    :goto_7
    invoke-virtual {v1}, Lru0;->d()I

    .line 607
    .line 608
    .line 609
    move-result v4

    .line 610
    if-ne v4, v10, :cond_13

    .line 611
    .line 612
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 613
    .line 614
    .line 615
    goto :goto_7

    .line 616
    :cond_13
    const-string v4, "directive"

    .line 617
    .line 618
    invoke-virtual {v0, v4, v2}, Luq0;->u(Ljava/lang/String;Lpb0;)Ljava/lang/String;

    .line 619
    .line 620
    .line 621
    move-result-object v8

    .line 622
    invoke-virtual {v1}, Lru0;->d()I

    .line 623
    .line 624
    .line 625
    move-result v11

    .line 626
    const-string v14, "expected \' \', but found "

    .line 627
    .line 628
    if-ne v11, v10, :cond_16

    .line 629
    .line 630
    :goto_8
    invoke-virtual {v1}, Lru0;->d()I

    .line 631
    .line 632
    .line 633
    move-result v11

    .line 634
    if-ne v11, v10, :cond_14

    .line 635
    .line 636
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 637
    .line 638
    .line 639
    goto :goto_8

    .line 640
    :cond_14
    invoke-virtual {v0, v4, v2}, Luq0;->v(Ljava/lang/String;Lpb0;)Ljava/lang/String;

    .line 641
    .line 642
    .line 643
    move-result-object v4

    .line 644
    invoke-virtual {v1}, Lru0;->d()I

    .line 645
    .line 646
    .line 647
    move-result v11

    .line 648
    sget-object v9, Lbj;->f:Lbj;

    .line 649
    .line 650
    invoke-virtual {v9, v11}, Lbj;->b(I)Z

    .line 651
    .line 652
    .line 653
    move-result v9

    .line 654
    if-nez v9, :cond_15

    .line 655
    .line 656
    new-instance v9, Ljava/util/ArrayList;

    .line 657
    .line 658
    invoke-direct {v9, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 659
    .line 660
    .line 661
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 662
    .line 663
    .line 664
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 665
    .line 666
    .line 667
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 668
    .line 669
    .line 670
    move-result-object v4

    .line 671
    move-object v8, v9

    .line 672
    goto :goto_a

    .line 673
    :cond_15
    invoke-static {v11}, Ljava/lang/Character;->toChars(I)[C

    .line 674
    .line 675
    .line 676
    move-result-object v0

    .line 677
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 678
    .line 679
    .line 680
    move-result-object v0

    .line 681
    new-instance v3, Ljava/lang/StringBuilder;

    .line 682
    .line 683
    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 684
    .line 685
    .line 686
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 687
    .line 688
    .line 689
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    .line 691
    .line 692
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 693
    .line 694
    .line 695
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    .line 697
    .line 698
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 703
    .line 704
    .line 705
    move-result-object v1

    .line 706
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 707
    .line 708
    .line 709
    return-void

    .line 710
    :cond_16
    invoke-static {v11}, Ljava/lang/Character;->toChars(I)[C

    .line 711
    .line 712
    .line 713
    move-result-object v0

    .line 714
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 715
    .line 716
    .line 717
    move-result-object v0

    .line 718
    new-instance v3, Ljava/lang/StringBuilder;

    .line 719
    .line 720
    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 721
    .line 722
    .line 723
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    .line 725
    .line 726
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    .line 728
    .line 729
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 730
    .line 731
    .line 732
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    .line 734
    .line 735
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 736
    .line 737
    .line 738
    move-result-object v0

    .line 739
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 740
    .line 741
    .line 742
    move-result-object v1

    .line 743
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 744
    .line 745
    .line 746
    return-void

    .line 747
    :cond_17
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 748
    .line 749
    .line 750
    move-result-object v4

    .line 751
    move/from16 v8, v19

    .line 752
    .line 753
    :goto_9
    sget-object v9, Lbj;->e:Lbj;

    .line 754
    .line 755
    invoke-virtual {v1, v8}, Lru0;->e(I)I

    .line 756
    .line 757
    .line 758
    move-result v11

    .line 759
    invoke-virtual {v9, v11}, Lbj;->b(I)Z

    .line 760
    .line 761
    .line 762
    move-result v9

    .line 763
    if-eqz v9, :cond_18

    .line 764
    .line 765
    add-int/lit8 v8, v8, 0x1

    .line 766
    .line 767
    goto :goto_9

    .line 768
    :cond_18
    if-lez v8, :cond_19

    .line 769
    .line 770
    invoke-virtual {v1, v8}, Lru0;->b(I)V

    .line 771
    .line 772
    .line 773
    :cond_19
    move-object/from16 v8, v17

    .line 774
    .line 775
    :goto_a
    invoke-virtual {v1}, Lru0;->d()I

    .line 776
    .line 777
    .line 778
    move-result v9

    .line 779
    if-ne v9, v10, :cond_1a

    .line 780
    .line 781
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 782
    .line 783
    .line 784
    goto :goto_a

    .line 785
    :cond_1a
    invoke-virtual {v1}, Lru0;->d()I

    .line 786
    .line 787
    .line 788
    move-result v9

    .line 789
    const/16 v10, 0x23

    .line 790
    .line 791
    if-ne v9, v10, :cond_1b

    .line 792
    .line 793
    const/4 v9, 0x3

    .line 794
    invoke-virtual {v0, v9}, Luq0;->q(I)Lxh;

    .line 795
    .line 796
    .line 797
    :cond_1b
    invoke-virtual {v1}, Lru0;->d()I

    .line 798
    .line 799
    .line 800
    move-result v9

    .line 801
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 802
    .line 803
    .line 804
    move-result-object v10

    .line 805
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 806
    .line 807
    .line 808
    move-result v10

    .line 809
    if-nez v10, :cond_1d

    .line 810
    .line 811
    if-nez v9, :cond_1c

    .line 812
    .line 813
    goto :goto_b

    .line 814
    :cond_1c
    invoke-static {v9}, Ljava/lang/Character;->toChars(I)[C

    .line 815
    .line 816
    .line 817
    move-result-object v0

    .line 818
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 819
    .line 820
    .line 821
    move-result-object v0

    .line 822
    new-instance v3, Ljava/lang/StringBuilder;

    .line 823
    .line 824
    const-string v4, "expected a comment or a line break, but found "

    .line 825
    .line 826
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 827
    .line 828
    .line 829
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 830
    .line 831
    .line 832
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 833
    .line 834
    .line 835
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 836
    .line 837
    .line 838
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 839
    .line 840
    .line 841
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 842
    .line 843
    .line 844
    move-result-object v0

    .line 845
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 846
    .line 847
    .line 848
    move-result-object v1

    .line 849
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 850
    .line 851
    .line 852
    return-void

    .line 853
    :cond_1d
    :goto_b
    new-instance v1, Lop;

    .line 854
    .line 855
    invoke-direct {v1, v5, v8, v2, v4}, Lop;-><init>(Ljava/lang/String;Ljava/util/ArrayList;Lpb0;Lpb0;)V

    .line 856
    .line 857
    .line 858
    new-array v2, v7, [Lgy0;

    .line 859
    .line 860
    aput-object v1, v2, v19

    .line 861
    .line 862
    aput-object v17, v2, v3

    .line 863
    .line 864
    new-instance v1, Ljava/util/ArrayList;

    .line 865
    .line 866
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 867
    .line 868
    .line 869
    move/from16 v4, v19

    .line 870
    .line 871
    :goto_c
    if-ge v4, v7, :cond_20

    .line 872
    .line 873
    aget-object v5, v2, v4

    .line 874
    .line 875
    if-nez v5, :cond_1e

    .line 876
    .line 877
    goto :goto_d

    .line 878
    :cond_1e
    instance-of v6, v5, Lxh;

    .line 879
    .line 880
    if-eqz v6, :cond_1f

    .line 881
    .line 882
    goto :goto_d

    .line 883
    :cond_1f
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 884
    .line 885
    .line 886
    :goto_d
    add-int/lit8 v4, v4, 0x1

    .line 887
    .line 888
    goto :goto_c

    .line 889
    :cond_20
    invoke-static {v3, v1}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 890
    .line 891
    .line 892
    move-result-object v2

    .line 893
    check-cast v2, Lgy0;

    .line 894
    .line 895
    iput-object v2, v0, Luq0;->e:Lgy0;

    .line 896
    .line 897
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 898
    .line 899
    .line 900
    return-void

    .line 901
    :cond_21
    invoke-static {v11}, Ljava/lang/Character;->toChars(I)[C

    .line 902
    .line 903
    .line 904
    move-result-object v0

    .line 905
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 906
    .line 907
    .line 908
    move-result-object v0

    .line 909
    new-instance v3, Ljava/lang/StringBuilder;

    .line 910
    .line 911
    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 912
    .line 913
    .line 914
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    .line 916
    .line 917
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 918
    .line 919
    .line 920
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 921
    .line 922
    .line 923
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 924
    .line 925
    .line 926
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 927
    .line 928
    .line 929
    move-result-object v0

    .line 930
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 931
    .line 932
    .line 933
    move-result-object v1

    .line 934
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 935
    .line 936
    .line 937
    return-void

    .line 938
    :cond_22
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 939
    .line 940
    .line 941
    move-result-object v0

    .line 942
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 943
    .line 944
    .line 945
    move-result-object v0

    .line 946
    new-instance v3, Ljava/lang/StringBuilder;

    .line 947
    .line 948
    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 949
    .line 950
    .line 951
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 952
    .line 953
    .line 954
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    .line 956
    .line 957
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 958
    .line 959
    .line 960
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 961
    .line 962
    .line 963
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 964
    .line 965
    .line 966
    move-result-object v0

    .line 967
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 968
    .line 969
    .line 970
    move-result-object v1

    .line 971
    invoke-static {v15, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 972
    .line 973
    .line 974
    return-void

    .line 975
    :cond_23
    move/from16 v19, v4

    .line 976
    .line 977
    iget v4, v0, Luq0;->c:I

    .line 978
    .line 979
    if-eqz v4, :cond_24

    .line 980
    .line 981
    move v4, v3

    .line 982
    goto :goto_e

    .line 983
    :cond_24
    sget-object v4, Lbj;->g:Lbj;

    .line 984
    .line 985
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 986
    .line 987
    .line 988
    move-result v6

    .line 989
    invoke-virtual {v4, v6}, Lbj;->a(I)Z

    .line 990
    .line 991
    .line 992
    move-result v4

    .line 993
    :goto_e
    if-eqz v4, :cond_a

    .line 994
    .line 995
    iget v2, v0, Luq0;->c:I

    .line 996
    .line 997
    if-nez v2, :cond_26

    .line 998
    .line 999
    iget-boolean v2, v0, Luq0;->j:Z

    .line 1000
    .line 1001
    if-eqz v2, :cond_25

    .line 1002
    .line 1003
    iget v2, v1, Lru0;->i:I

    .line 1004
    .line 1005
    invoke-virtual {v0, v2}, Luq0;->a(I)Z

    .line 1006
    .line 1007
    .line 1008
    move-result v2

    .line 1009
    if-eqz v2, :cond_26

    .line 1010
    .line 1011
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1012
    .line 1013
    .line 1014
    move-result-object v2

    .line 1015
    new-instance v4, Ljd;

    .line 1016
    .line 1017
    invoke-direct {v4, v2, v2, v3}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1018
    .line 1019
    .line 1020
    invoke-virtual {v0, v4}, Luq0;->b(Lgy0;)V

    .line 1021
    .line 1022
    .line 1023
    goto :goto_f

    .line 1024
    :cond_25
    new-instance v16, Ltq0;

    .line 1025
    .line 1026
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v20

    .line 1030
    const/16 v21, 0x0

    .line 1031
    .line 1032
    const-string v19, "mapping keys are not allowed here"

    .line 1033
    .line 1034
    move-object/from16 v18, v17

    .line 1035
    .line 1036
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 1037
    .line 1038
    .line 1039
    throw v16

    .line 1040
    :cond_26
    :goto_f
    iget v2, v0, Luq0;->c:I

    .line 1041
    .line 1042
    if-nez v2, :cond_27

    .line 1043
    .line 1044
    move v4, v3

    .line 1045
    goto :goto_10

    .line 1046
    :cond_27
    move/from16 v4, v19

    .line 1047
    .line 1048
    :goto_10
    iput-boolean v4, v0, Luq0;->j:Z

    .line 1049
    .line 1050
    invoke-virtual {v0}, Luq0;->m()V

    .line 1051
    .line 1052
    .line 1053
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1054
    .line 1055
    .line 1056
    move-result-object v2

    .line 1057
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 1058
    .line 1059
    .line 1060
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1061
    .line 1062
    .line 1063
    move-result-object v1

    .line 1064
    new-instance v3, Ljd;

    .line 1065
    .line 1066
    const/16 v4, 0xa

    .line 1067
    .line 1068
    invoke-direct {v3, v2, v1, v4}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1069
    .line 1070
    .line 1071
    invoke-virtual {v0, v3}, Luq0;->b(Lgy0;)V

    .line 1072
    .line 1073
    .line 1074
    return-void

    .line 1075
    :cond_28
    move/from16 v19, v4

    .line 1076
    .line 1077
    iget v4, v0, Luq0;->c:I

    .line 1078
    .line 1079
    if-nez v4, :cond_a

    .line 1080
    .line 1081
    invoke-virtual {v0, v11}, Luq0;->d(C)V

    .line 1082
    .line 1083
    .line 1084
    return-void

    .line 1085
    :cond_29
    invoke-virtual {v0, v15}, Luq0;->h(C)V

    .line 1086
    .line 1087
    .line 1088
    return-void

    .line 1089
    :cond_2a
    move/from16 v19, v4

    .line 1090
    .line 1091
    invoke-virtual {v0}, Luq0;->n()V

    .line 1092
    .line 1093
    .line 1094
    move/from16 v2, v19

    .line 1095
    .line 1096
    iput-boolean v2, v0, Luq0;->j:Z

    .line 1097
    .line 1098
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1099
    .line 1100
    .line 1101
    move-result-object v2

    .line 1102
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 1103
    .line 1104
    .line 1105
    move-result v4

    .line 1106
    const/16 v5, 0x3c

    .line 1107
    .line 1108
    const-string v8, "\' ("

    .line 1109
    .line 1110
    const-string v9, "while scanning a tag"

    .line 1111
    .line 1112
    const-string v10, "tag"

    .line 1113
    .line 1114
    if-ne v4, v5, :cond_2c

    .line 1115
    .line 1116
    invoke-virtual {v1, v7}, Lru0;->b(I)V

    .line 1117
    .line 1118
    .line 1119
    invoke-virtual {v0, v10, v2}, Luq0;->v(Ljava/lang/String;Lpb0;)Ljava/lang/String;

    .line 1120
    .line 1121
    .line 1122
    move-result-object v4

    .line 1123
    invoke-virtual {v1}, Lru0;->d()I

    .line 1124
    .line 1125
    .line 1126
    move-result v5

    .line 1127
    if-ne v5, v11, :cond_2b

    .line 1128
    .line 1129
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 1130
    .line 1131
    .line 1132
    :goto_11
    move-object/from16 v3, v17

    .line 1133
    .line 1134
    goto :goto_14

    .line 1135
    :cond_2b
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 1136
    .line 1137
    .line 1138
    move-result-object v0

    .line 1139
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 1140
    .line 1141
    .line 1142
    move-result-object v0

    .line 1143
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1144
    .line 1145
    const-string v4, "expected \'>\', but found \'"

    .line 1146
    .line 1147
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1148
    .line 1149
    .line 1150
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1151
    .line 1152
    .line 1153
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1157
    .line 1158
    .line 1159
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1160
    .line 1161
    .line 1162
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v0

    .line 1166
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1167
    .line 1168
    .line 1169
    move-result-object v1

    .line 1170
    invoke-static {v9, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 1171
    .line 1172
    .line 1173
    return-void

    .line 1174
    :cond_2c
    sget-object v5, Lbj;->g:Lbj;

    .line 1175
    .line 1176
    invoke-virtual {v5, v4}, Lbj;->a(I)Z

    .line 1177
    .line 1178
    .line 1179
    move-result v5

    .line 1180
    const-string v7, "!"

    .line 1181
    .line 1182
    if-eqz v5, :cond_2d

    .line 1183
    .line 1184
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 1185
    .line 1186
    .line 1187
    move-object v4, v7

    .line 1188
    goto :goto_11

    .line 1189
    :cond_2d
    move v5, v3

    .line 1190
    :goto_12
    sget-object v11, Lbj;->f:Lbj;

    .line 1191
    .line 1192
    invoke-virtual {v11, v4}, Lbj;->b(I)Z

    .line 1193
    .line 1194
    .line 1195
    move-result v11

    .line 1196
    if-eqz v11, :cond_2f

    .line 1197
    .line 1198
    if-ne v4, v15, :cond_2e

    .line 1199
    .line 1200
    invoke-virtual {v0, v10, v2}, Luq0;->u(Ljava/lang/String;Lpb0;)Ljava/lang/String;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v3

    .line 1204
    move-object/from16 v17, v3

    .line 1205
    .line 1206
    goto :goto_13

    .line 1207
    :cond_2e
    add-int/2addr v5, v3

    .line 1208
    invoke-virtual {v1, v5}, Lru0;->e(I)I

    .line 1209
    .line 1210
    .line 1211
    move-result v4

    .line 1212
    goto :goto_12

    .line 1213
    :cond_2f
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 1214
    .line 1215
    .line 1216
    move-object/from16 v17, v7

    .line 1217
    .line 1218
    :goto_13
    invoke-virtual {v0, v10, v2}, Luq0;->v(Ljava/lang/String;Lpb0;)Ljava/lang/String;

    .line 1219
    .line 1220
    .line 1221
    move-result-object v4

    .line 1222
    goto :goto_11

    .line 1223
    :goto_14
    invoke-virtual {v1}, Lru0;->d()I

    .line 1224
    .line 1225
    .line 1226
    move-result v5

    .line 1227
    sget-object v7, Lbj;->f:Lbj;

    .line 1228
    .line 1229
    invoke-virtual {v7, v5}, Lbj;->b(I)Z

    .line 1230
    .line 1231
    .line 1232
    move-result v7

    .line 1233
    if-nez v7, :cond_30

    .line 1234
    .line 1235
    new-instance v5, Ley;

    .line 1236
    .line 1237
    invoke-direct {v5, v3, v4}, Ley;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1238
    .line 1239
    .line 1240
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1241
    .line 1242
    .line 1243
    move-result-object v1

    .line 1244
    new-instance v3, Lxw0;

    .line 1245
    .line 1246
    invoke-direct {v3, v5, v2, v1}, Lxw0;-><init>(Ley;Lpb0;Lpb0;)V

    .line 1247
    .line 1248
    .line 1249
    invoke-virtual {v0, v3}, Luq0;->b(Lgy0;)V

    .line 1250
    .line 1251
    .line 1252
    return-void

    .line 1253
    :cond_30
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 1254
    .line 1255
    .line 1256
    move-result-object v0

    .line 1257
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 1258
    .line 1259
    .line 1260
    move-result-object v0

    .line 1261
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1262
    .line 1263
    const-string v4, "expected \' \', but found \'"

    .line 1264
    .line 1265
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1266
    .line 1267
    .line 1268
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1269
    .line 1270
    .line 1271
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1272
    .line 1273
    .line 1274
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1275
    .line 1276
    .line 1277
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1278
    .line 1279
    .line 1280
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v0

    .line 1284
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v1

    .line 1288
    invoke-static {v9, v2, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 1289
    .line 1290
    .line 1291
    return-void

    .line 1292
    :cond_31
    move v2, v4

    .line 1293
    invoke-virtual {v0, v2}, Luq0;->f(Z)V

    .line 1294
    .line 1295
    .line 1296
    return-void

    .line 1297
    :cond_32
    move v2, v4

    .line 1298
    invoke-virtual {v0, v2}, Luq0;->g(Z)V

    .line 1299
    .line 1300
    .line 1301
    return-void

    .line 1302
    :cond_33
    iget v4, v0, Luq0;->c:I

    .line 1303
    .line 1304
    if-eqz v4, :cond_34

    .line 1305
    .line 1306
    move v4, v3

    .line 1307
    goto :goto_15

    .line 1308
    :cond_34
    sget-object v4, Lbj;->g:Lbj;

    .line 1309
    .line 1310
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 1311
    .line 1312
    .line 1313
    move-result v7

    .line 1314
    invoke-virtual {v4, v7}, Lbj;->a(I)Z

    .line 1315
    .line 1316
    .line 1317
    move-result v4

    .line 1318
    :goto_15
    if-eqz v4, :cond_a

    .line 1319
    .line 1320
    iget v2, v0, Luq0;->c:I

    .line 1321
    .line 1322
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1323
    .line 1324
    .line 1325
    move-result-object v2

    .line 1326
    invoke-interface {v6, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1327
    .line 1328
    .line 1329
    move-result-object v2

    .line 1330
    check-cast v2, Lxs0;

    .line 1331
    .line 1332
    if-eqz v2, :cond_38

    .line 1333
    .line 1334
    iget-object v4, v2, Lxs0;->f:Lpb0;

    .line 1335
    .line 1336
    iget v5, v2, Lxs0;->a:I

    .line 1337
    .line 1338
    iget v6, v0, Luq0;->f:I

    .line 1339
    .line 1340
    sub-int v6, v5, v6

    .line 1341
    .line 1342
    new-instance v7, Ljd;

    .line 1343
    .line 1344
    const/16 v8, 0xa

    .line 1345
    .line 1346
    invoke-direct {v7, v4, v4, v8}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1347
    .line 1348
    .line 1349
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 1350
    .line 1351
    .line 1352
    move-result v8

    .line 1353
    if-ne v6, v8, :cond_35

    .line 1354
    .line 1355
    iput-object v7, v0, Luq0;->e:Lgy0;

    .line 1356
    .line 1357
    :cond_35
    invoke-virtual {v12, v6, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1358
    .line 1359
    .line 1360
    iget v6, v0, Luq0;->c:I

    .line 1361
    .line 1362
    if-nez v6, :cond_37

    .line 1363
    .line 1364
    iget v2, v2, Lxs0;->e:I

    .line 1365
    .line 1366
    invoke-virtual {v0, v2}, Luq0;->a(I)Z

    .line 1367
    .line 1368
    .line 1369
    move-result v2

    .line 1370
    if-eqz v2, :cond_37

    .line 1371
    .line 1372
    iget v2, v0, Luq0;->f:I

    .line 1373
    .line 1374
    sub-int/2addr v5, v2

    .line 1375
    new-instance v2, Ljd;

    .line 1376
    .line 1377
    invoke-direct {v2, v4, v4, v3}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1378
    .line 1379
    .line 1380
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 1381
    .line 1382
    .line 1383
    move-result v4

    .line 1384
    if-ne v5, v4, :cond_36

    .line 1385
    .line 1386
    iput-object v2, v0, Luq0;->e:Lgy0;

    .line 1387
    .line 1388
    :cond_36
    invoke-virtual {v12, v5, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1389
    .line 1390
    .line 1391
    :cond_37
    const/4 v2, 0x0

    .line 1392
    iput-boolean v2, v0, Luq0;->j:Z

    .line 1393
    .line 1394
    goto :goto_18

    .line 1395
    :cond_38
    iget v2, v0, Luq0;->c:I

    .line 1396
    .line 1397
    if-nez v2, :cond_3a

    .line 1398
    .line 1399
    iget-boolean v4, v0, Luq0;->j:Z

    .line 1400
    .line 1401
    if-eqz v4, :cond_39

    .line 1402
    .line 1403
    goto :goto_16

    .line 1404
    :cond_39
    new-instance v16, Ltq0;

    .line 1405
    .line 1406
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1407
    .line 1408
    .line 1409
    move-result-object v20

    .line 1410
    const/16 v21, 0x0

    .line 1411
    .line 1412
    const-string v19, "mapping values are not allowed here"

    .line 1413
    .line 1414
    move-object/from16 v18, v17

    .line 1415
    .line 1416
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 1417
    .line 1418
    .line 1419
    throw v16

    .line 1420
    :cond_3a
    :goto_16
    if-nez v2, :cond_3b

    .line 1421
    .line 1422
    iget v2, v1, Lru0;->i:I

    .line 1423
    .line 1424
    invoke-virtual {v0, v2}, Luq0;->a(I)Z

    .line 1425
    .line 1426
    .line 1427
    move-result v2

    .line 1428
    if-eqz v2, :cond_3b

    .line 1429
    .line 1430
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1431
    .line 1432
    .line 1433
    move-result-object v2

    .line 1434
    new-instance v4, Ljd;

    .line 1435
    .line 1436
    invoke-direct {v4, v2, v2, v3}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1437
    .line 1438
    .line 1439
    invoke-virtual {v0, v4}, Luq0;->b(Lgy0;)V

    .line 1440
    .line 1441
    .line 1442
    :cond_3b
    iget v2, v0, Luq0;->c:I

    .line 1443
    .line 1444
    if-nez v2, :cond_3c

    .line 1445
    .line 1446
    move v4, v3

    .line 1447
    goto :goto_17

    .line 1448
    :cond_3c
    const/4 v4, 0x0

    .line 1449
    :goto_17
    iput-boolean v4, v0, Luq0;->j:Z

    .line 1450
    .line 1451
    invoke-virtual {v0}, Luq0;->m()V

    .line 1452
    .line 1453
    .line 1454
    :goto_18
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1455
    .line 1456
    .line 1457
    move-result-object v2

    .line 1458
    invoke-virtual {v1, v3}, Lru0;->b(I)V

    .line 1459
    .line 1460
    .line 1461
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1462
    .line 1463
    .line 1464
    move-result-object v1

    .line 1465
    new-instance v3, Ljd;

    .line 1466
    .line 1467
    const/16 v4, 0xb

    .line 1468
    .line 1469
    invoke-direct {v3, v2, v1, v4}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 1470
    .line 1471
    .line 1472
    invoke-virtual {v0, v3}, Luq0;->b(Lgy0;)V

    .line 1473
    .line 1474
    .line 1475
    return-void

    .line 1476
    :goto_19
    invoke-virtual {v1}, Lru0;->d()I

    .line 1477
    .line 1478
    .line 1479
    move-result v6

    .line 1480
    sget-object v7, Lbj;->g:Lbj;

    .line 1481
    .line 1482
    invoke-virtual {v7, v6}, Lbj;->a(I)Z

    .line 1483
    .line 1484
    .line 1485
    move-result v8

    .line 1486
    if-nez v8, :cond_3e

    .line 1487
    .line 1488
    const-string v8, "-?:,[]{}#&*!|>\'\"%@`"

    .line 1489
    .line 1490
    invoke-virtual {v8, v6}, Ljava/lang/String;->indexOf(I)I

    .line 1491
    .line 1492
    .line 1493
    move-result v8

    .line 1494
    if-eq v8, v2, :cond_3d

    .line 1495
    .line 1496
    goto :goto_1a

    .line 1497
    :cond_3d
    const/4 v8, 0x0

    .line 1498
    goto :goto_1b

    .line 1499
    :cond_3e
    :goto_1a
    move v8, v3

    .line 1500
    :goto_1b
    if-eqz v8, :cond_40

    .line 1501
    .line 1502
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 1503
    .line 1504
    .line 1505
    move-result v8

    .line 1506
    invoke-virtual {v7, v8}, Lbj;->b(I)Z

    .line 1507
    .line 1508
    .line 1509
    move-result v7

    .line 1510
    if-eqz v7, :cond_3f

    .line 1511
    .line 1512
    const/16 v7, 0x2d

    .line 1513
    .line 1514
    if-eq v6, v7, :cond_40

    .line 1515
    .line 1516
    iget v7, v0, Luq0;->c:I

    .line 1517
    .line 1518
    if-nez v7, :cond_3f

    .line 1519
    .line 1520
    const-string v7, "?:"

    .line 1521
    .line 1522
    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    .line 1523
    .line 1524
    .line 1525
    move-result v6

    .line 1526
    if-eq v6, v2, :cond_3f

    .line 1527
    .line 1528
    goto :goto_1c

    .line 1529
    :cond_3f
    const/4 v6, 0x0

    .line 1530
    goto :goto_1d

    .line 1531
    :cond_40
    :goto_1c
    move v6, v3

    .line 1532
    :goto_1d
    if-eqz v6, :cond_56

    .line 1533
    .line 1534
    invoke-virtual {v0}, Luq0;->n()V

    .line 1535
    .line 1536
    .line 1537
    const/4 v4, 0x0

    .line 1538
    iput-boolean v4, v0, Luq0;->j:Z

    .line 1539
    .line 1540
    new-instance v6, Ljava/lang/StringBuilder;

    .line 1541
    .line 1542
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1543
    .line 1544
    .line 1545
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1546
    .line 1547
    .line 1548
    move-result-object v25

    .line 1549
    iget v4, v0, Luq0;->g:I

    .line 1550
    .line 1551
    add-int/lit8 v8, v4, 0x1

    .line 1552
    .line 1553
    const-string v9, ""

    .line 1554
    .line 1555
    move-object v4, v9

    .line 1556
    move-object/from16 v5, v25

    .line 1557
    .line 1558
    :goto_1e
    invoke-virtual {v1}, Lru0;->d()I

    .line 1559
    .line 1560
    .line 1561
    move-result v11

    .line 1562
    const/16 v12, 0x23

    .line 1563
    .line 1564
    if-ne v11, v12, :cond_41

    .line 1565
    .line 1566
    goto :goto_24

    .line 1567
    :cond_41
    const/4 v11, 0x0

    .line 1568
    :goto_1f
    invoke-virtual {v1, v11}, Lru0;->e(I)I

    .line 1569
    .line 1570
    .line 1571
    move-result v12

    .line 1572
    sget-object v15, Lbj;->g:Lbj;

    .line 1573
    .line 1574
    invoke-virtual {v15, v12}, Lbj;->a(I)Z

    .line 1575
    .line 1576
    .line 1577
    move-result v17

    .line 1578
    if-nez v17, :cond_47

    .line 1579
    .line 1580
    const/16 v3, 0x3a

    .line 1581
    .line 1582
    if-ne v12, v3, :cond_45

    .line 1583
    .line 1584
    add-int/lit8 v3, v11, 0x1

    .line 1585
    .line 1586
    invoke-virtual {v1, v3}, Lru0;->e(I)I

    .line 1587
    .line 1588
    .line 1589
    move-result v3

    .line 1590
    iget v7, v0, Luq0;->c:I

    .line 1591
    .line 1592
    if-eqz v7, :cond_42

    .line 1593
    .line 1594
    const-string v7, ",[]{}"

    .line 1595
    .line 1596
    goto :goto_20

    .line 1597
    :cond_42
    move-object v7, v9

    .line 1598
    :goto_20
    invoke-virtual {v15, v3}, Lbj;->a(I)Z

    .line 1599
    .line 1600
    .line 1601
    move-result v15

    .line 1602
    if-nez v15, :cond_44

    .line 1603
    .line 1604
    invoke-virtual {v7, v3}, Ljava/lang/String;->indexOf(I)I

    .line 1605
    .line 1606
    .line 1607
    move-result v3

    .line 1608
    if-eq v3, v2, :cond_43

    .line 1609
    .line 1610
    goto :goto_21

    .line 1611
    :cond_43
    const/4 v3, 0x0

    .line 1612
    goto :goto_22

    .line 1613
    :cond_44
    :goto_21
    const/4 v3, 0x1

    .line 1614
    :goto_22
    if-nez v3, :cond_47

    .line 1615
    .line 1616
    :cond_45
    iget v3, v0, Luq0;->c:I

    .line 1617
    .line 1618
    if-eqz v3, :cond_46

    .line 1619
    .line 1620
    const-string v3, ",?[]{}"

    .line 1621
    .line 1622
    invoke-virtual {v3, v12}, Ljava/lang/String;->indexOf(I)I

    .line 1623
    .line 1624
    .line 1625
    move-result v3

    .line 1626
    if-eq v3, v2, :cond_46

    .line 1627
    .line 1628
    goto :goto_23

    .line 1629
    :cond_46
    add-int/lit8 v11, v11, 0x1

    .line 1630
    .line 1631
    const/4 v3, 0x1

    .line 1632
    goto :goto_1f

    .line 1633
    :cond_47
    :goto_23
    if-nez v11, :cond_48

    .line 1634
    .line 1635
    :goto_24
    move-object/from16 v26, v5

    .line 1636
    .line 1637
    goto/16 :goto_2a

    .line 1638
    .line 1639
    :cond_48
    const/4 v3, 0x0

    .line 1640
    iput-boolean v3, v0, Luq0;->j:Z

    .line 1641
    .line 1642
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1643
    .line 1644
    .line 1645
    invoke-virtual {v1, v11}, Lru0;->g(I)Ljava/lang/String;

    .line 1646
    .line 1647
    .line 1648
    move-result-object v3

    .line 1649
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1650
    .line 1651
    .line 1652
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1653
    .line 1654
    .line 1655
    move-result-object v3

    .line 1656
    const/4 v4, 0x0

    .line 1657
    :goto_25
    invoke-virtual {v1, v4}, Lru0;->e(I)I

    .line 1658
    .line 1659
    .line 1660
    move-result v5

    .line 1661
    if-eq v5, v10, :cond_49

    .line 1662
    .line 1663
    invoke-virtual {v1, v4}, Lru0;->e(I)I

    .line 1664
    .line 1665
    .line 1666
    move-result v5

    .line 1667
    const/16 v7, 0x9

    .line 1668
    .line 1669
    if-ne v5, v7, :cond_4a

    .line 1670
    .line 1671
    :cond_49
    const/4 v7, 0x3

    .line 1672
    const/16 v12, 0x23

    .line 1673
    .line 1674
    goto/16 :goto_2b

    .line 1675
    .line 1676
    :cond_4a
    invoke-virtual {v1, v4}, Lru0;->g(I)Ljava/lang/String;

    .line 1677
    .line 1678
    .line 1679
    move-result-object v4

    .line 1680
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 1681
    .line 1682
    .line 1683
    move-result-object v5

    .line 1684
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 1685
    .line 1686
    .line 1687
    move-result v7

    .line 1688
    if-eqz v7, :cond_53

    .line 1689
    .line 1690
    const/4 v7, 0x1

    .line 1691
    iput-boolean v7, v0, Luq0;->j:Z

    .line 1692
    .line 1693
    const/4 v4, 0x3

    .line 1694
    invoke-virtual {v1, v4}, Lru0;->f(I)Ljava/lang/String;

    .line 1695
    .line 1696
    .line 1697
    move-result-object v7

    .line 1698
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1699
    .line 1700
    .line 1701
    move-result v11

    .line 1702
    if-nez v11, :cond_52

    .line 1703
    .line 1704
    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1705
    .line 1706
    .line 1707
    move-result v7

    .line 1708
    if-eqz v7, :cond_4b

    .line 1709
    .line 1710
    sget-object v7, Lbj;->g:Lbj;

    .line 1711
    .line 1712
    invoke-virtual {v1, v4}, Lru0;->e(I)I

    .line 1713
    .line 1714
    .line 1715
    move-result v11

    .line 1716
    invoke-virtual {v7, v11}, Lbj;->a(I)Z

    .line 1717
    .line 1718
    .line 1719
    move-result v4

    .line 1720
    if-eqz v4, :cond_4b

    .line 1721
    .line 1722
    const/4 v7, 0x3

    .line 1723
    goto :goto_27

    .line 1724
    :cond_4b
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1725
    .line 1726
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1727
    .line 1728
    .line 1729
    :cond_4c
    :goto_26
    invoke-virtual {v1}, Lru0;->d()I

    .line 1730
    .line 1731
    .line 1732
    move-result v7

    .line 1733
    if-ne v7, v10, :cond_4d

    .line 1734
    .line 1735
    const/4 v7, 0x1

    .line 1736
    invoke-virtual {v1, v7}, Lru0;->b(I)V

    .line 1737
    .line 1738
    .line 1739
    goto :goto_26

    .line 1740
    :cond_4d
    invoke-virtual {v0}, Luq0;->t()Ljava/lang/String;

    .line 1741
    .line 1742
    .line 1743
    move-result-object v7

    .line 1744
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 1745
    .line 1746
    .line 1747
    move-result v11

    .line 1748
    if-eqz v11, :cond_4f

    .line 1749
    .line 1750
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1751
    .line 1752
    .line 1753
    const/4 v7, 0x3

    .line 1754
    invoke-virtual {v1, v7}, Lru0;->f(I)Ljava/lang/String;

    .line 1755
    .line 1756
    .line 1757
    move-result-object v11

    .line 1758
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1759
    .line 1760
    .line 1761
    move-result v12

    .line 1762
    if-nez v12, :cond_4e

    .line 1763
    .line 1764
    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1765
    .line 1766
    .line 1767
    move-result v11

    .line 1768
    if-eqz v11, :cond_4c

    .line 1769
    .line 1770
    sget-object v11, Lbj;->g:Lbj;

    .line 1771
    .line 1772
    invoke-virtual {v1, v7}, Lru0;->e(I)I

    .line 1773
    .line 1774
    .line 1775
    move-result v12

    .line 1776
    invoke-virtual {v11, v12}, Lbj;->a(I)Z

    .line 1777
    .line 1778
    .line 1779
    move-result v11

    .line 1780
    if-eqz v11, :cond_4c

    .line 1781
    .line 1782
    :cond_4e
    :goto_27
    move-object v4, v9

    .line 1783
    goto :goto_28

    .line 1784
    :cond_4f
    const/4 v7, 0x3

    .line 1785
    const-string v11, "\n"

    .line 1786
    .line 1787
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1788
    .line 1789
    .line 1790
    move-result v11

    .line 1791
    if-nez v11, :cond_50

    .line 1792
    .line 1793
    new-instance v11, Ljava/lang/StringBuilder;

    .line 1794
    .line 1795
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 1796
    .line 1797
    .line 1798
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1799
    .line 1800
    .line 1801
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1802
    .line 1803
    .line 1804
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1805
    .line 1806
    .line 1807
    move-result-object v4

    .line 1808
    goto :goto_28

    .line 1809
    :cond_50
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    .line 1810
    .line 1811
    .line 1812
    move-result v5

    .line 1813
    if-nez v5, :cond_51

    .line 1814
    .line 1815
    const-string v4, " "

    .line 1816
    .line 1817
    goto :goto_28

    .line 1818
    :cond_51
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1819
    .line 1820
    .line 1821
    move-result-object v4

    .line 1822
    goto :goto_28

    .line 1823
    :cond_52
    move v7, v4

    .line 1824
    goto :goto_27

    .line 1825
    :cond_53
    const/4 v7, 0x3

    .line 1826
    :goto_28
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 1827
    .line 1828
    .line 1829
    move-result v5

    .line 1830
    if-eqz v5, :cond_55

    .line 1831
    .line 1832
    invoke-virtual {v1}, Lru0;->d()I

    .line 1833
    .line 1834
    .line 1835
    move-result v5

    .line 1836
    const/16 v12, 0x23

    .line 1837
    .line 1838
    if-eq v5, v12, :cond_55

    .line 1839
    .line 1840
    iget v5, v0, Luq0;->c:I

    .line 1841
    .line 1842
    if-nez v5, :cond_54

    .line 1843
    .line 1844
    iget v5, v1, Lru0;->i:I

    .line 1845
    .line 1846
    if-ge v5, v8, :cond_54

    .line 1847
    .line 1848
    goto :goto_29

    .line 1849
    :cond_54
    move-object v5, v3

    .line 1850
    const/4 v3, 0x1

    .line 1851
    goto/16 :goto_1e

    .line 1852
    .line 1853
    :cond_55
    :goto_29
    move-object/from16 v26, v3

    .line 1854
    .line 1855
    :goto_2a
    new-instance v22, Lsq0;

    .line 1856
    .line 1857
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1858
    .line 1859
    .line 1860
    move-result-object v23

    .line 1861
    const/16 v24, 0x1

    .line 1862
    .line 1863
    sget-object v27, Lvq;->n:Lvq;

    .line 1864
    .line 1865
    invoke-direct/range {v22 .. v27}, Lsq0;-><init>(Ljava/lang/String;ZLpb0;Lpb0;Lvq;)V

    .line 1866
    .line 1867
    .line 1868
    move-object/from16 v1, v22

    .line 1869
    .line 1870
    invoke-virtual {v0, v1}, Luq0;->b(Lgy0;)V

    .line 1871
    .line 1872
    .line 1873
    return-void

    .line 1874
    :goto_2b
    add-int/lit8 v4, v4, 0x1

    .line 1875
    .line 1876
    goto/16 :goto_25

    .line 1877
    .line 1878
    :cond_56
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 1879
    .line 1880
    .line 1881
    move-result-object v0

    .line 1882
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 1883
    .line 1884
    .line 1885
    move-result-object v0

    .line 1886
    sget-object v2, Luq0;->m:Ljava/util/HashMap;

    .line 1887
    .line 1888
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 1889
    .line 1890
    .line 1891
    move-result-object v3

    .line 1892
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1893
    .line 1894
    .line 1895
    move-result-object v3

    .line 1896
    :cond_57
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1897
    .line 1898
    .line 1899
    move-result v6

    .line 1900
    if-eqz v6, :cond_58

    .line 1901
    .line 1902
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1903
    .line 1904
    .line 1905
    move-result-object v6

    .line 1906
    check-cast v6, Ljava/lang/Character;

    .line 1907
    .line 1908
    invoke-virtual {v2, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1909
    .line 1910
    .line 1911
    move-result-object v7

    .line 1912
    check-cast v7, Ljava/lang/String;

    .line 1913
    .line 1914
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1915
    .line 1916
    .line 1917
    move-result v7

    .line 1918
    if-eqz v7, :cond_57

    .line 1919
    .line 1920
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1921
    .line 1922
    const-string v2, "\\"

    .line 1923
    .line 1924
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1925
    .line 1926
    .line 1927
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1928
    .line 1929
    .line 1930
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1931
    .line 1932
    .line 1933
    move-result-object v0

    .line 1934
    :cond_58
    const/16 v7, 0x9

    .line 1935
    .line 1936
    if-ne v5, v7, :cond_59

    .line 1937
    .line 1938
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1939
    .line 1940
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1941
    .line 1942
    .line 1943
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1944
    .line 1945
    .line 1946
    const-string v0, "(TAB)"

    .line 1947
    .line 1948
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1949
    .line 1950
    .line 1951
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1952
    .line 1953
    .line 1954
    move-result-object v0

    .line 1955
    :cond_59
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1956
    .line 1957
    const-string v3, "found character \'"

    .line 1958
    .line 1959
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1960
    .line 1961
    .line 1962
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1963
    .line 1964
    .line 1965
    const-string v3, "\' that cannot start any token. (Do not use "

    .line 1966
    .line 1967
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1968
    .line 1969
    .line 1970
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1971
    .line 1972
    .line 1973
    const-string v0, " for indentation)"

    .line 1974
    .line 1975
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1976
    .line 1977
    .line 1978
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1979
    .line 1980
    .line 1981
    move-result-object v0

    .line 1982
    const-string v2, "while scanning for the next token"

    .line 1983
    .line 1984
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 1985
    .line 1986
    .line 1987
    move-result-object v1

    .line 1988
    invoke-static {v2, v4, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 1989
    .line 1990
    .line 1991
    return-void

    .line 1992
    :cond_5a
    invoke-virtual {v0}, Luq0;->n()V

    .line 1993
    .line 1994
    .line 1995
    const/4 v3, 0x0

    .line 1996
    iput-boolean v3, v0, Luq0;->j:Z

    .line 1997
    .line 1998
    invoke-virtual {v0, v3}, Luq0;->o(Z)Lgy0;

    .line 1999
    .line 2000
    .line 2001
    move-result-object v1

    .line 2002
    invoke-virtual {v0, v1}, Luq0;->b(Lgy0;)V

    .line 2003
    .line 2004
    .line 2005
    return-void

    .line 2006
    :cond_5b
    move v3, v4

    .line 2007
    invoke-virtual {v0, v2}, Luq0;->y(I)V

    .line 2008
    .line 2009
    .line 2010
    invoke-virtual {v0}, Luq0;->m()V

    .line 2011
    .line 2012
    .line 2013
    iput-boolean v3, v0, Luq0;->j:Z

    .line 2014
    .line 2015
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->clear()V

    .line 2016
    .line 2017
    .line 2018
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 2019
    .line 2020
    .line 2021
    move-result-object v1

    .line 2022
    new-instance v2, Lpu0;

    .line 2023
    .line 2024
    invoke-direct {v2, v1, v1}, Lgy0;-><init>(Lpb0;Lpb0;)V

    .line 2025
    .line 2026
    .line 2027
    invoke-virtual {v0, v2}, Luq0;->b(Lgy0;)V

    .line 2028
    .line 2029
    .line 2030
    const/4 v7, 0x1

    .line 2031
    iput-boolean v7, v0, Luq0;->b:Z

    .line 2032
    .line 2033
    return-void

    .line 2034
    :cond_5c
    new-instance v0, Lj61;

    .line 2035
    .line 2036
    const-string v1, "The incoming YAML document exceeds the limit: 3145728 code points."

    .line 2037
    .line 2038
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 2039
    .line 2040
    .line 2041
    throw v0

    .line 2042
    nop

    .line 2043
    :pswitch_data_0
    .packed-switch 0x25
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    .line 2044
    .line 2045
    .line 2046
    .line 2047
    .line 2048
    .line 2049
    .line 2050
    .line 2051
    .line 2052
    .line 2053
    :pswitch_data_1
    .packed-switch 0x2c
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    .line 2054
    .line 2055
    .line 2056
    .line 2057
    .line 2058
    .line 2059
    .line 2060
    .line 2061
    .line 2062
    .line 2063
    :pswitch_data_2
    .packed-switch 0x7b
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final j()Lgy0;
    .locals 1

    .line 1
    iget v0, p0, Luq0;->f:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Luq0;->f:I

    .line 6
    .line 7
    iget-object p0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lgy0;

    .line 15
    .line 16
    return-object p0
.end method

.method public final k()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Luq0;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_2

    .line 6
    :cond_0
    iget-object v0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_1
    invoke-virtual {p0}, Luq0;->x()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-nez v1, :cond_2

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Lxs0;

    .line 39
    .line 40
    iget v0, v0, Lxs0;->a:I

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    const/4 v0, -0x1

    .line 44
    :goto_0
    iget p0, p0, Luq0;->f:I

    .line 45
    .line 46
    if-ne v0, p0, :cond_3

    .line 47
    .line 48
    :goto_1
    const/4 p0, 0x1

    .line 49
    return p0

    .line 50
    :cond_3
    :goto_2
    const/4 p0, 0x0

    .line 51
    return p0
.end method

.method public final l()Lgy0;
    .locals 1

    .line 1
    :goto_0
    invoke-virtual {p0}, Luq0;->k()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Luq0;->i()V

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object p0, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lgy0;

    .line 19
    .line 20
    return-object p0
.end method

.method public final m()V
    .locals 3

    .line 1
    iget v0, p0, Luq0;->c:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 8
    .line 9
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lxs0;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    iget-boolean v1, v0, Lxs0;->b:Z

    .line 18
    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    iget-object v0, v0, Lxs0;->f:Lpb0;

    .line 23
    .line 24
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 25
    .line 26
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    const-string v1, "while scanning a simple key"

    .line 31
    .line 32
    const-string v2, "could not find expected \':\'"

    .line 33
    .line 34
    invoke-static {v1, v0, v2, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    :goto_0
    return-void
.end method

.method public final n()V
    .locals 9

    .line 1
    iget v0, p0, Luq0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Luq0;->a:Lru0;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget v0, p0, Luq0;->g:I

    .line 8
    .line 9
    iget v2, v1, Lru0;->i:I

    .line 10
    .line 11
    if-ne v0, v2, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    :goto_0
    move v4, v0

    .line 15
    goto :goto_1

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    goto :goto_0

    .line 18
    :goto_1
    iget-boolean v0, p0, Luq0;->j:Z

    .line 19
    .line 20
    if-nez v0, :cond_2

    .line 21
    .line 22
    if-nez v4, :cond_1

    .line 23
    .line 24
    goto :goto_2

    .line 25
    :cond_1
    new-instance p0, Lj61;

    .line 26
    .line 27
    const-string v0, "A simple key is required only if it is the first token in the current line"

    .line 28
    .line 29
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw p0

    .line 33
    :cond_2
    :goto_2
    if-eqz v0, :cond_3

    .line 34
    .line 35
    invoke-virtual {p0}, Luq0;->m()V

    .line 36
    .line 37
    .line 38
    iget v0, p0, Luq0;->f:I

    .line 39
    .line 40
    iget-object v2, p0, Luq0;->d:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    add-int v3, v2, v0

    .line 47
    .line 48
    new-instance v2, Lxs0;

    .line 49
    .line 50
    iget v5, v1, Lru0;->f:I

    .line 51
    .line 52
    iget v6, v1, Lru0;->h:I

    .line 53
    .line 54
    iget v7, v1, Lru0;->i:I

    .line 55
    .line 56
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    invoke-direct/range {v2 .. v8}, Lxs0;-><init>(IZIIILpb0;)V

    .line 61
    .line 62
    .line 63
    iget v0, p0, Luq0;->c:I

    .line 64
    .line 65
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    iget-object p0, p0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 70
    .line 71
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :cond_3
    return-void
.end method

.method public final o(Z)Lgy0;
    .locals 13

    .line 1
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0}, Lru0;->d()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/16 v2, 0x2a

    .line 12
    .line 13
    if-ne v1, v2, :cond_0

    .line 14
    .line 15
    const-string v1, "alias"

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const-string v1, "anchor"

    .line 19
    .line 20
    :goto_0
    const/4 v2, 0x1

    .line 21
    invoke-virtual {p0, v2}, Lru0;->b(I)V

    .line 22
    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-virtual {p0, v3}, Lru0;->e(I)I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    move v5, v3

    .line 30
    :goto_1
    sget-object v6, Lbj;->g:Lbj;

    .line 31
    .line 32
    invoke-virtual {v6, v4}, Lbj;->a(I)Z

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    const/4 v8, -0x1

    .line 37
    if-nez v7, :cond_2

    .line 38
    .line 39
    const-string v7, ":,[]{}/.*&"

    .line 40
    .line 41
    invoke-virtual {v7, v4}, Ljava/lang/String;->indexOf(I)I

    .line 42
    .line 43
    .line 44
    move-result v7

    .line 45
    if-eq v7, v8, :cond_1

    .line 46
    .line 47
    goto :goto_2

    .line 48
    :cond_1
    move v7, v3

    .line 49
    goto :goto_3

    .line 50
    :cond_2
    :goto_2
    move v7, v2

    .line 51
    :goto_3
    if-nez v7, :cond_3

    .line 52
    .line 53
    add-int/lit8 v5, v5, 0x1

    .line 54
    .line 55
    invoke-virtual {p0, v5}, Lru0;->e(I)I

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    goto :goto_1

    .line 60
    :cond_3
    const/4 v7, 0x0

    .line 61
    const-string v9, ")"

    .line 62
    .line 63
    const-string v10, "("

    .line 64
    .line 65
    const-string v11, "unexpected character found "

    .line 66
    .line 67
    const-string v12, "while scanning an "

    .line 68
    .line 69
    if-eqz v5, :cond_8

    .line 70
    .line 71
    invoke-virtual {p0, v5}, Lru0;->g(I)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    invoke-virtual {p0}, Lru0;->d()I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    invoke-virtual {v6, v5}, Lbj;->a(I)Z

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    if-nez v6, :cond_5

    .line 84
    .line 85
    const-string v6, "?:,]}%@`"

    .line 86
    .line 87
    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    .line 88
    .line 89
    .line 90
    move-result v6

    .line 91
    if-eq v6, v8, :cond_4

    .line 92
    .line 93
    goto :goto_4

    .line 94
    :cond_4
    move v2, v3

    .line 95
    :cond_5
    :goto_4
    if-eqz v2, :cond_7

    .line 96
    .line 97
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    if-eqz p1, :cond_6

    .line 102
    .line 103
    new-instance p1, La4;

    .line 104
    .line 105
    invoke-direct {p1, v4, v0, p0}, La4;-><init>(Ljava/lang/String;Lpb0;Lpb0;)V

    .line 106
    .line 107
    .line 108
    return-object p1

    .line 109
    :cond_6
    new-instance p1, Lu3;

    .line 110
    .line 111
    invoke-direct {p1, v4, v0, p0}, Lu3;-><init>(Ljava/lang/String;Lpb0;Lpb0;)V

    .line 112
    .line 113
    .line 114
    return-object p1

    .line 115
    :cond_7
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-static {p1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-virtual {v12, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    new-instance v2, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    invoke-static {v1, v0, p1, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 153
    .line 154
    .line 155
    return-object v7

    .line 156
    :cond_8
    invoke-static {v4}, Ljava/lang/Character;->toChars(I)[C

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    invoke-static {p1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    invoke-virtual {v12, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    new-instance v2, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    invoke-static {v1, v0, p1, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 194
    .line 195
    .line 196
    return-object v7
.end method

.method public final p(I)[Ljava/lang/Object;
    .locals 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Luq0;->a:Lru0;

    .line 7
    .line 8
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    iget v3, v1, Lru0;->i:I

    .line 13
    .line 14
    :goto_0
    const/16 v4, 0x20

    .line 15
    .line 16
    const/4 v5, 0x1

    .line 17
    if-ge v3, p1, :cond_0

    .line 18
    .line 19
    invoke-virtual {v1}, Lru0;->d()I

    .line 20
    .line 21
    .line 22
    move-result v6

    .line 23
    if-ne v6, v4, :cond_0

    .line 24
    .line 25
    invoke-virtual {v1, v5}, Lru0;->b(I)V

    .line 26
    .line 27
    .line 28
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p0}, Luq0;->t()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_1

    .line 40
    .line 41
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    iget v3, v1, Lru0;->i:I

    .line 49
    .line 50
    :goto_1
    if-ge v3, p1, :cond_0

    .line 51
    .line 52
    invoke-virtual {v1}, Lru0;->d()I

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    if-ne v6, v4, :cond_0

    .line 57
    .line 58
    invoke-virtual {v1, v5}, Lru0;->b(I)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v3, v3, 0x1

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method

.method public final q(I)Lxh;
    .locals 4

    .line 1
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-virtual {p0, v1}, Lru0;->b(I)V

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    sget-object v2, Lbj;->e:Lbj;

    .line 13
    .line 14
    invoke-virtual {p0, v1}, Lru0;->e(I)I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    invoke-virtual {v2, v3}, Lbj;->b(I)Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {p0, v1}, Lru0;->g(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    new-instance v2, Lxh;

    .line 36
    .line 37
    invoke-direct {v2, p1, v1, v0, p0}, Lxh;-><init>(ILjava/lang/String;Lpb0;Lpb0;)V

    .line 38
    .line 39
    .line 40
    return-object v2
.end method

.method public final r(Lpb0;)Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_0
    iget-object v1, p0, Luq0;->a:Lru0;

    .line 7
    .line 8
    const/4 v2, 0x3

    .line 9
    invoke-virtual {v1, v2}, Lru0;->f(I)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    const-string v4, "---"

    .line 14
    .line 15
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    if-nez v4, :cond_0

    .line 20
    .line 21
    const-string v4, "..."

    .line 22
    .line 23
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    if-eqz v3, :cond_1

    .line 28
    .line 29
    :cond_0
    sget-object v3, Lbj;->g:Lbj;

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Lru0;->e(I)I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    invoke-virtual {v3, v2}, Lbj;->a(I)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-nez v2, :cond_4

    .line 40
    .line 41
    :cond_1
    :goto_1
    const-string v2, " \t"

    .line 42
    .line 43
    invoke-virtual {v1}, Lru0;->d()I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    const/4 v3, -0x1

    .line 52
    if-eq v2, v3, :cond_2

    .line 53
    .line 54
    const/4 v2, 0x1

    .line 55
    invoke-virtual {v1, v2}, Lru0;->b(I)V

    .line 56
    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    invoke-virtual {p0}, Luq0;->t()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_3

    .line 68
    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0

    .line 78
    :cond_4
    const-string p0, "found unexpected document separator"

    .line 79
    .line 80
    invoke-virtual {v1}, Lru0;->c()Lpb0;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    const-string v1, "while scanning a quoted scalar"

    .line 85
    .line 86
    invoke-static {v1, p1, p0, v0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 87
    .line 88
    .line 89
    const/4 p0, 0x0

    .line 90
    return-object p0
.end method

.method public final s(ZLpb0;)Ljava/lang/String;
    .locals 10

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_0
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    :goto_1
    sget-object v3, Lbj;->g:Lbj;

    .line 9
    .line 10
    iget-object v4, p0, Luq0;->a:Lru0;

    .line 11
    .line 12
    invoke-virtual {v4, v2}, Lru0;->e(I)I

    .line 13
    .line 14
    .line 15
    move-result v5

    .line 16
    invoke-virtual {v3, v5}, Lbj;->a(I)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v6, -0x1

    .line 21
    const/4 v7, 0x1

    .line 22
    if-nez v3, :cond_1

    .line 23
    .line 24
    const-string v3, "\'\"\\"

    .line 25
    .line 26
    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eq v3, v6, :cond_0

    .line 31
    .line 32
    goto :goto_2

    .line 33
    :cond_0
    move v3, v1

    .line 34
    goto :goto_3

    .line 35
    :cond_1
    :goto_2
    move v3, v7

    .line 36
    :goto_3
    if-nez v3, :cond_2

    .line 37
    .line 38
    add-int/lit8 v2, v2, 0x1

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    if-eqz v2, :cond_3

    .line 42
    .line 43
    invoke-virtual {v4, v2}, Lru0;->g(I)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    :cond_3
    invoke-virtual {v4}, Lru0;->d()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    const/16 v2, 0x27

    .line 55
    .line 56
    if-nez p1, :cond_4

    .line 57
    .line 58
    if-ne v1, v2, :cond_4

    .line 59
    .line 60
    invoke-virtual {v4, v7}, Lru0;->e(I)I

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-ne v3, v2, :cond_4

    .line 65
    .line 66
    const-string v1, "\'"

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const/4 v1, 0x2

    .line 72
    invoke-virtual {v4, v1}, Lru0;->b(I)V

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_4
    if-eqz p1, :cond_5

    .line 77
    .line 78
    if-eq v1, v2, :cond_6

    .line 79
    .line 80
    :cond_5
    if-nez p1, :cond_7

    .line 81
    .line 82
    const-string v2, "\"\\"

    .line 83
    .line 84
    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-eq v2, v6, :cond_7

    .line 89
    .line 90
    :cond_6
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4, v7}, Lru0;->b(I)V

    .line 94
    .line 95
    .line 96
    goto :goto_0

    .line 97
    :cond_7
    if-eqz p1, :cond_c

    .line 98
    .line 99
    const/16 v2, 0x5c

    .line 100
    .line 101
    if-ne v1, v2, :cond_c

    .line 102
    .line 103
    invoke-virtual {v4, v7}, Lru0;->b(I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v4}, Lru0;->d()I

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    invoke-static {v1}, Ljava/lang/Character;->isSupplementaryCodePoint(I)Z

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    if-nez v2, :cond_8

    .line 115
    .line 116
    int-to-char v2, v1

    .line 117
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 118
    .line 119
    .line 120
    move-result-object v3

    .line 121
    sget-object v5, Luq0;->m:Ljava/util/HashMap;

    .line 122
    .line 123
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v3

    .line 127
    if-eqz v3, :cond_8

    .line 128
    .line 129
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    check-cast v1, Ljava/lang/String;

    .line 138
    .line 139
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v4, v7}, Lru0;->b(I)V

    .line 143
    .line 144
    .line 145
    goto/16 :goto_0

    .line 146
    .line 147
    :cond_8
    invoke-static {v1}, Ljava/lang/Character;->isSupplementaryCodePoint(I)Z

    .line 148
    .line 149
    .line 150
    move-result v2

    .line 151
    const/4 v3, 0x0

    .line 152
    const-string v5, "found unknown escape character "

    .line 153
    .line 154
    const-string v6, "while scanning a double-quoted scalar"

    .line 155
    .line 156
    if-nez v2, :cond_a

    .line 157
    .line 158
    int-to-char v2, v1

    .line 159
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    sget-object v9, Luq0;->n:Ljava/util/HashMap;

    .line 164
    .line 165
    invoke-virtual {v9, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    move-result v8

    .line 169
    if-eqz v8, :cond_a

    .line 170
    .line 171
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    invoke-virtual {v9, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    check-cast v1, Ljava/lang/Integer;

    .line 180
    .line 181
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    invoke-virtual {v4, v7}, Lru0;->b(I)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v4, v1}, Lru0;->f(I)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    sget-object v7, Luq0;->l:Ljava/util/regex/Pattern;

    .line 193
    .line 194
    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 195
    .line 196
    .line 197
    move-result-object v7

    .line 198
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    .line 199
    .line 200
    .line 201
    move-result v7

    .line 202
    if-nez v7, :cond_9

    .line 203
    .line 204
    const/16 v7, 0x10

    .line 205
    .line 206
    invoke-static {v2, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 207
    .line 208
    .line 209
    move-result v7

    .line 210
    :try_start_0
    new-instance v8, Ljava/lang/String;

    .line 211
    .line 212
    invoke-static {v7}, Ljava/lang/Character;->toChars(I)[C

    .line 213
    .line 214
    .line 215
    move-result-object v7

    .line 216
    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([C)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v4, v1}, Lru0;->b(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    .line 224
    .line 225
    goto/16 :goto_0

    .line 226
    .line 227
    :catch_0
    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object p0

    .line 231
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    invoke-static {v6, p2, p0, p1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 236
    .line 237
    .line 238
    return-object v3

    .line 239
    :cond_9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 240
    .line 241
    const-string p1, "expected escape sequence of "

    .line 242
    .line 243
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 247
    .line 248
    .line 249
    const-string p1, " hexadecimal numbers, but found: "

    .line 250
    .line 251
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    .line 253
    .line 254
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object p0

    .line 261
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 262
    .line 263
    .line 264
    move-result-object p1

    .line 265
    invoke-static {v6, p2, p0, p1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 266
    .line 267
    .line 268
    return-object v3

    .line 269
    :cond_a
    invoke-virtual {p0}, Luq0;->t()Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v2

    .line 273
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 274
    .line 275
    .line 276
    move-result v2

    .line 277
    if-eqz v2, :cond_b

    .line 278
    .line 279
    invoke-virtual {p0, p2}, Luq0;->r(Lpb0;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v1

    .line 283
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    .line 285
    .line 286
    goto/16 :goto_0

    .line 287
    .line 288
    :cond_b
    invoke-static {v1}, Ljava/lang/Character;->toChars(I)[C

    .line 289
    .line 290
    .line 291
    move-result-object p0

    .line 292
    invoke-static {p0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 293
    .line 294
    .line 295
    move-result-object p0

    .line 296
    new-instance p1, Ljava/lang/StringBuilder;

    .line 297
    .line 298
    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    const-string p0, "("

    .line 305
    .line 306
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    const-string p0, ")"

    .line 313
    .line 314
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .line 316
    .line 317
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object p0

    .line 321
    invoke-virtual {v4}, Lru0;->c()Lpb0;

    .line 322
    .line 323
    .line 324
    move-result-object p1

    .line 325
    invoke-static {v6, p2, p0, p1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 326
    .line 327
    .line 328
    return-object v3

    .line 329
    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object p0

    .line 333
    return-object p0
.end method

.method public final t()Ljava/lang/String;
    .locals 5

    .line 1
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lru0;->d()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/16 v1, 0xa

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/16 v3, 0xd

    .line 11
    .line 12
    if-eq v0, v3, :cond_3

    .line 13
    .line 14
    if-eq v0, v1, :cond_3

    .line 15
    .line 16
    const/16 v4, 0x85

    .line 17
    .line 18
    if-ne v0, v4, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    const/16 v1, 0x2028

    .line 22
    .line 23
    if-eq v0, v1, :cond_2

    .line 24
    .line 25
    const/16 v1, 0x2029

    .line 26
    .line 27
    if-ne v0, v1, :cond_1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    const-string p0, ""

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_2
    :goto_0
    invoke-virtual {p0, v2}, Lru0;->b(I)V

    .line 34
    .line 35
    .line 36
    invoke-static {v0}, Ljava/lang/Character;->toChars(I)[C

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {p0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :cond_3
    :goto_1
    if-ne v0, v3, :cond_4

    .line 46
    .line 47
    invoke-virtual {p0, v2}, Lru0;->e(I)I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-ne v1, v0, :cond_4

    .line 52
    .line 53
    const/4 v0, 0x2

    .line 54
    invoke-virtual {p0, v0}, Lru0;->b(I)V

    .line 55
    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_4
    invoke-virtual {p0, v2}, Lru0;->b(I)V

    .line 59
    .line 60
    .line 61
    :goto_2
    const-string p0, "\n"

    .line 62
    .line 63
    return-object p0
.end method

.method public final u(Ljava/lang/String;Lpb0;)Ljava/lang/String;
    .locals 10

    .line 1
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lru0;->d()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const-string v2, "while scanning a "

    .line 9
    .line 10
    const-string v3, ")"

    .line 11
    .line 12
    const-string v4, "("

    .line 13
    .line 14
    const-string v5, "expected \'!\', but found "

    .line 15
    .line 16
    const/16 v6, 0x21

    .line 17
    .line 18
    if-ne v0, v6, :cond_3

    .line 19
    .line 20
    const/4 v0, 0x1

    .line 21
    invoke-virtual {p0, v0}, Lru0;->e(I)I

    .line 22
    .line 23
    .line 24
    move-result v7

    .line 25
    const/16 v8, 0x20

    .line 26
    .line 27
    if-eq v7, v8, :cond_2

    .line 28
    .line 29
    move v8, v0

    .line 30
    :goto_0
    sget-object v9, Lbj;->i:Lbj;

    .line 31
    .line 32
    invoke-virtual {v9, v7}, Lbj;->a(I)Z

    .line 33
    .line 34
    .line 35
    move-result v9

    .line 36
    if-eqz v9, :cond_0

    .line 37
    .line 38
    add-int/lit8 v8, v8, 0x1

    .line 39
    .line 40
    invoke-virtual {p0, v8}, Lru0;->e(I)I

    .line 41
    .line 42
    .line 43
    move-result v7

    .line 44
    goto :goto_0

    .line 45
    :cond_0
    if-ne v7, v6, :cond_1

    .line 46
    .line 47
    add-int/2addr v0, v8

    .line 48
    goto :goto_1

    .line 49
    :cond_1
    invoke-virtual {p0, v8}, Lru0;->b(I)V

    .line 50
    .line 51
    .line 52
    invoke-static {v7}, Ljava/lang/Character;->toChars(I)[C

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    new-instance v2, Ljava/lang/StringBuilder;

    .line 65
    .line 66
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-static {p1, p2, v0, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 90
    .line 91
    .line 92
    return-object v1

    .line 93
    :cond_2
    :goto_1
    invoke-virtual {p0, v0}, Lru0;->g(I)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0

    .line 98
    :cond_3
    invoke-static {v0}, Ljava/lang/Character;->toChars(I)[C

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    invoke-static {v6}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v6

    .line 106
    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    .line 111
    .line 112
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-static {p1, p2, v0, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 136
    .line 137
    .line 138
    return-object v1
.end method

.method public final v(Ljava/lang/String;Lpb0;)Ljava/lang/String;
    .locals 17

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    move-object/from16 v2, p2

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    .line 9
    .line 10
    move-object/from16 v3, p0

    .line 11
    .line 12
    iget-object v3, v3, Luq0;->a:Lru0;

    .line 13
    .line 14
    const/4 v4, 0x0

    .line 15
    invoke-virtual {v3, v4}, Lru0;->e(I)I

    .line 16
    .line 17
    .line 18
    move-result v5

    .line 19
    move v6, v4

    .line 20
    :goto_0
    sget-object v7, Lbj;->h:Lbj;

    .line 21
    .line 22
    invoke-virtual {v7, v5}, Lbj;->a(I)Z

    .line 23
    .line 24
    .line 25
    move-result v7

    .line 26
    const/4 v8, 0x0

    .line 27
    const-string v9, "while scanning a "

    .line 28
    .line 29
    const-string v10, ")"

    .line 30
    .line 31
    const-string v11, "("

    .line 32
    .line 33
    if-eqz v7, :cond_3

    .line 34
    .line 35
    const/16 v7, 0x25

    .line 36
    .line 37
    if-ne v5, v7, :cond_2

    .line 38
    .line 39
    invoke-virtual {v3, v6}, Lru0;->g(I)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const/4 v5, 0x1

    .line 47
    move v6, v5

    .line 48
    :goto_1
    mul-int/lit8 v12, v6, 0x3

    .line 49
    .line 50
    invoke-virtual {v3, v12}, Lru0;->e(I)I

    .line 51
    .line 52
    .line 53
    move-result v12

    .line 54
    if-ne v12, v7, :cond_0

    .line 55
    .line 56
    add-int/lit8 v6, v6, 0x1

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_0
    move v12, v4

    .line 60
    invoke-virtual {v3}, Lru0;->c()Lpb0;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 65
    .line 66
    .line 67
    move-result-object v6

    .line 68
    :goto_2
    invoke-virtual {v3}, Lru0;->d()I

    .line 69
    .line 70
    .line 71
    move-result v13

    .line 72
    if-ne v13, v7, :cond_1

    .line 73
    .line 74
    invoke-virtual {v3, v5}, Lru0;->b(I)V

    .line 75
    .line 76
    .line 77
    const/4 v13, 0x2

    .line 78
    :try_start_0
    invoke-virtual {v3, v13}, Lru0;->f(I)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v14

    .line 82
    const/16 v15, 0x10

    .line 83
    .line 84
    invoke-static {v14, v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 85
    .line 86
    .line 87
    move-result v14

    .line 88
    int-to-byte v14, v14

    .line 89
    invoke-virtual {v6, v14}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    .line 91
    .line 92
    invoke-virtual {v3, v13}, Lru0;->b(I)V

    .line 93
    .line 94
    .line 95
    goto :goto_2

    .line 96
    :catch_0
    invoke-virtual {v3}, Lru0;->d()I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    invoke-static {v0}, Ljava/lang/Character;->toChars(I)[C

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    invoke-static {v4}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v4

    .line 108
    invoke-virtual {v3, v5}, Lru0;->e(I)I

    .line 109
    .line 110
    .line 111
    move-result v5

    .line 112
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 113
    .line 114
    .line 115
    move-result-object v6

    .line 116
    invoke-static {v6}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v6

    .line 120
    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    new-instance v7, Ljava/lang/StringBuilder;

    .line 125
    .line 126
    const-string v9, "expected URI escape sequence of 2 hexadecimal numbers, but found "

    .line 127
    .line 128
    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    const-string v0, ") and "

    .line 141
    .line 142
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    invoke-virtual {v3}, Lru0;->c()Lpb0;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    invoke-static {v1, v2, v0, v3}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 166
    .line 167
    .line 168
    return-object v8

    .line 169
    :cond_1
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 170
    .line 171
    .line 172
    :try_start_1
    sget-object v5, Lw01;->a:Ljava/nio/charset/CharsetDecoder;

    .line 173
    .line 174
    invoke-virtual {v5, v6}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    .line 175
    .line 176
    .line 177
    move-result-object v5

    .line 178
    invoke-virtual {v5}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v4
    :try_end_1
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_1 .. :try_end_1} :catch_1

    .line 182
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    move v6, v12

    .line 186
    goto :goto_3

    .line 187
    :catch_1
    move-exception v0

    .line 188
    new-instance v3, Ltq0;

    .line 189
    .line 190
    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    new-instance v5, Ljava/lang/StringBuilder;

    .line 199
    .line 200
    const-string v6, "expected URI in UTF-8: "

    .line 201
    .line 202
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    const/4 v5, 0x0

    .line 213
    move-object/from16 v16, v3

    .line 214
    .line 215
    move-object v3, v0

    .line 216
    move-object/from16 v0, v16

    .line 217
    .line 218
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 219
    .line 220
    .line 221
    throw v0

    .line 222
    :cond_2
    move v12, v4

    .line 223
    add-int/lit8 v6, v6, 0x1

    .line 224
    .line 225
    :goto_3
    invoke-virtual {v3, v6}, Lru0;->e(I)I

    .line 226
    .line 227
    .line 228
    move-result v5

    .line 229
    move v4, v12

    .line 230
    goto/16 :goto_0

    .line 231
    .line 232
    :cond_3
    if-eqz v6, :cond_4

    .line 233
    .line 234
    invoke-virtual {v3, v6}, Lru0;->g(I)Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object v4

    .line 238
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    if-eqz v4, :cond_5

    .line 246
    .line 247
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    return-object v0

    .line 252
    :cond_5
    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v0

    .line 260
    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    new-instance v4, Ljava/lang/StringBuilder;

    .line 265
    .line 266
    const-string v6, "expected URI, but found "

    .line 267
    .line 268
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    invoke-virtual {v3}, Lru0;->c()Lpb0;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-static {v1, v2, v0, v3}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 292
    .line 293
    .line 294
    return-object v8
.end method

.method public final w(Lpb0;)Ljava/lang/Integer;
    .locals 5

    .line 1
    iget-object p0, p0, Luq0;->a:Lru0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lru0;->d()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_2

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    :goto_0
    invoke-virtual {p0, v0}, Lru0;->e(I)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-static {v1}, Ljava/lang/Character;->isDigit(I)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    add-int/lit8 v0, v0, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    invoke-virtual {p0, v0}, Lru0;->g(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const/4 v3, 0x3

    .line 33
    if-gt v0, v3, :cond_1

    .line 34
    .line 35
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0

    .line 44
    :cond_1
    const-string v0, "found a number which cannot represent a valid version: "

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    const-string v1, "while scanning a YAML directive"

    .line 55
    .line 56
    invoke-static {v1, p1, v0, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 57
    .line 58
    .line 59
    return-object v2

    .line 60
    :cond_2
    invoke-static {v0}, Ljava/lang/Character;->toChars(I)[C

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    new-instance v3, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    const-string v4, "expected a digit, but found "

    .line 71
    .line 72
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string v1, "("

    .line 79
    .line 80
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v0, ")"

    .line 87
    .line 88
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lru0;->c()Lpb0;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    const-string v1, "while scanning a directive"

    .line 100
    .line 101
    invoke-static {v1, p1, v0, p0}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 102
    .line 103
    .line 104
    return-object v2
.end method

.method public final x()V
    .locals 5

    .line 1
    iget-object v0, p0, Luq0;->k:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_3

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_3

    .line 22
    .line 23
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Lxs0;

    .line 28
    .line 29
    iget v2, v1, Lxs0;->d:I

    .line 30
    .line 31
    iget-object v3, p0, Luq0;->a:Lru0;

    .line 32
    .line 33
    iget v4, v3, Lru0;->h:I

    .line 34
    .line 35
    if-ne v2, v4, :cond_1

    .line 36
    .line 37
    iget v2, v3, Lru0;->f:I

    .line 38
    .line 39
    iget v4, v1, Lxs0;->c:I

    .line 40
    .line 41
    sub-int/2addr v2, v4

    .line 42
    const/16 v4, 0x400

    .line 43
    .line 44
    if-le v2, v4, :cond_0

    .line 45
    .line 46
    :cond_1
    iget-boolean v2, v1, Lxs0;->b:Z

    .line 47
    .line 48
    if-nez v2, :cond_2

    .line 49
    .line 50
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    iget-object p0, v1, Lxs0;->f:Lpb0;

    .line 55
    .line 56
    const-string v0, "could not find expected \':\'"

    .line 57
    .line 58
    invoke-virtual {v3}, Lru0;->c()Lpb0;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    const-string v2, "while scanning a simple key"

    .line 63
    .line 64
    invoke-static {v2, p0, v0, v1}, Lyf0;->k(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;)V

    .line 65
    .line 66
    .line 67
    :cond_3
    return-void
.end method

.method public final y(I)V
    .locals 3

    .line 1
    iget v0, p0, Luq0;->c:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    :goto_0
    iget v0, p0, Luq0;->g:I

    .line 7
    .line 8
    if-le v0, p1, :cond_1

    .line 9
    .line 10
    iget-object v0, p0, Luq0;->a:Lru0;

    .line 11
    .line 12
    invoke-virtual {v0}, Lru0;->c()Lpb0;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v1, p0, Luq0;->h:Ly31;

    .line 17
    .line 18
    invoke-virtual {v1}, Ly31;->o()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Ljava/lang/Integer;

    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    iput v1, p0, Luq0;->g:I

    .line 29
    .line 30
    new-instance v1, Ljd;

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-direct {v1, v0, v0, v2}, Ljd;-><init>(Lpb0;Lpb0;I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v1}, Luq0;->b(Lgy0;)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    :goto_1
    return-void
.end method
