.class public Lcom/google/mlkit/common/internal/CommonComponentRegistrar;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/google/firebase/components/ComponentRegistrar;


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


# virtual methods
.method public final a()Ljava/util/List;
    .locals 13

    .line 1
    sget-object v0, Lps0;->b:Lgi;

    .line 2
    .line 3
    const-class p0, Luf0;

    .line 4
    .line 5
    invoke-static {p0}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v1, Lcp;

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    const/4 v3, 0x0

    .line 13
    const-class v4, Lof0;

    .line 14
    .line 15
    invoke-direct {v1, v2, v3, v4}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lgz0;->a(Lcp;)V

    .line 19
    .line 20
    .line 21
    new-instance v1, Ltm2;

    .line 22
    .line 23
    const/16 v5, 0xf

    .line 24
    .line 25
    invoke-direct {v1, v5}, Ltm2;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object v1, p0, Lgz0;->l:Ljava/lang/Object;

    .line 29
    .line 30
    invoke-virtual {p0}, Lgz0;->c()Lgi;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const-class p0, Lqf0;

    .line 35
    .line 36
    invoke-static {p0}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    new-instance v6, Ltm2;

    .line 41
    .line 42
    const/16 v7, 0x10

    .line 43
    .line 44
    invoke-direct {v6, v7}, Ltm2;-><init>(I)V

    .line 45
    .line 46
    .line 47
    iput-object v6, v5, Lgz0;->l:Ljava/lang/Object;

    .line 48
    .line 49
    invoke-virtual {v5}, Lgz0;->c()Lgi;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    const-class v6, Lpo0;

    .line 54
    .line 55
    invoke-static {v6}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 56
    .line 57
    .line 58
    move-result-object v6

    .line 59
    new-instance v7, Lcp;

    .line 60
    .line 61
    const/4 v8, 0x2

    .line 62
    const-class v9, Loo0;

    .line 63
    .line 64
    invoke-direct {v7, v8, v3, v9}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v6, v7}, Lgz0;->a(Lcp;)V

    .line 68
    .line 69
    .line 70
    new-instance v7, Luf0;

    .line 71
    .line 72
    const/16 v8, 0x11

    .line 73
    .line 74
    invoke-direct {v7, v8}, Luf0;-><init>(I)V

    .line 75
    .line 76
    .line 77
    iput-object v7, v6, Lgz0;->l:Ljava/lang/Object;

    .line 78
    .line 79
    invoke-virtual {v6}, Lgz0;->c()Lgi;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    const-class v7, Lpt;

    .line 84
    .line 85
    invoke-static {v7}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    new-instance v10, Lcp;

    .line 90
    .line 91
    invoke-direct {v10, v2, v2, p0}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v7, v10}, Lgz0;->a(Lcp;)V

    .line 95
    .line 96
    .line 97
    new-instance p0, Ltm2;

    .line 98
    .line 99
    invoke-direct {p0, v8}, Ltm2;-><init>(I)V

    .line 100
    .line 101
    .line 102
    iput-object p0, v7, Lgz0;->l:Ljava/lang/Object;

    .line 103
    .line 104
    invoke-virtual {v7}, Lgz0;->c()Lgi;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    const-class v7, Lvg;

    .line 109
    .line 110
    invoke-static {v7}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    new-instance v10, Lbh;

    .line 115
    .line 116
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    iput-object v10, v8, Lgz0;->l:Ljava/lang/Object;

    .line 120
    .line 121
    invoke-virtual {v8}, Lgz0;->c()Lgi;

    .line 122
    .line 123
    .line 124
    move-result-object v8

    .line 125
    const-class v10, Lbh;

    .line 126
    .line 127
    invoke-static {v10}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 128
    .line 129
    .line 130
    move-result-object v10

    .line 131
    new-instance v11, Lcp;

    .line 132
    .line 133
    invoke-direct {v11, v2, v3, v7}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v10, v11}, Lgz0;->a(Lcp;)V

    .line 137
    .line 138
    .line 139
    new-instance v7, Ltm2;

    .line 140
    .line 141
    const/16 v11, 0x12

    .line 142
    .line 143
    invoke-direct {v7, v11}, Ltm2;-><init>(I)V

    .line 144
    .line 145
    .line 146
    iput-object v7, v10, Lgz0;->l:Ljava/lang/Object;

    .line 147
    .line 148
    invoke-virtual {v10}, Lgz0;->c()Lgi;

    .line 149
    .line 150
    .line 151
    move-result-object v7

    .line 152
    const-class v10, Ly62;

    .line 153
    .line 154
    invoke-static {v10}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 155
    .line 156
    .line 157
    move-result-object v11

    .line 158
    new-instance v12, Lcp;

    .line 159
    .line 160
    invoke-direct {v12, v2, v3, v4}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v11, v12}, Lgz0;->a(Lcp;)V

    .line 164
    .line 165
    .line 166
    new-instance v3, Llg0;

    .line 167
    .line 168
    const/16 v4, 0x13

    .line 169
    .line 170
    invoke-direct {v3, v4}, Llg0;-><init>(I)V

    .line 171
    .line 172
    .line 173
    iput-object v3, v11, Lgz0;->l:Ljava/lang/Object;

    .line 174
    .line 175
    invoke-virtual {v11}, Lgz0;->c()Lgi;

    .line 176
    .line 177
    .line 178
    move-result-object v3

    .line 179
    invoke-static {v9}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 180
    .line 181
    .line 182
    move-result-object v9

    .line 183
    iput v2, v9, Lgz0;->c:I

    .line 184
    .line 185
    new-instance v11, Lcp;

    .line 186
    .line 187
    invoke-direct {v11, v2, v2, v10}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v9, v11}, Lgz0;->a(Lcp;)V

    .line 191
    .line 192
    .line 193
    new-instance v2, Lkw2;

    .line 194
    .line 195
    invoke-direct {v2, v4}, Lkw2;-><init>(I)V

    .line 196
    .line 197
    .line 198
    iput-object v2, v9, Lgz0;->l:Ljava/lang/Object;

    .line 199
    .line 200
    invoke-virtual {v9}, Lgz0;->c()Lgi;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    sget-object v4, Llt1;->n:Lxr1;

    .line 205
    .line 206
    move-object v4, v8

    .line 207
    move-object v8, v2

    .line 208
    move-object v2, v5

    .line 209
    move-object v5, v4

    .line 210
    move-object v4, v7

    .line 211
    move-object v7, v3

    .line 212
    move-object v3, v6

    .line 213
    move-object v6, v4

    .line 214
    move-object v4, p0

    .line 215
    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    const/16 v0, 0x9

    .line 220
    .line 221
    invoke-static {v0, p0}, Llg2;->a(I[Ljava/lang/Object;)V

    .line 222
    .line 223
    .line 224
    new-instance v1, Ldu1;

    .line 225
    .line 226
    invoke-direct {v1, p0, v0}, Ldu1;-><init>([Ljava/lang/Object;I)V

    .line 227
    .line 228
    .line 229
    return-object v1
.end method
