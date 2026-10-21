.class public final synthetic Ll70;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ll70;->c:I

    .line 2
    .line 3
    iput-object p2, p0, Ll70;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Ll70;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget v0, p0, Ll70;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x3

    .line 5
    const/4 v3, 0x2

    .line 6
    iget-object v4, p0, Ll70;->k:Ljava/lang/Object;

    .line 7
    .line 8
    iget-object p0, p0, Ll70;->j:Ljava/lang/Object;

    .line 9
    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast p0, Lkotlin/jvm/internal/Ref$BooleanRef;

    .line 14
    .line 15
    invoke-static {p0, v4, p1}, Lkotlin/sequences/SequencesKt___SequencesKt$minus$1;->a(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :pswitch_0
    check-cast p0, Ln70;

    .line 25
    .line 26
    check-cast v4, Lk70;

    .line 27
    .line 28
    check-cast p1, Ljava/util/Map$Entry;

    .line 29
    .line 30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Lj70;

    .line 38
    .line 39
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    check-cast p1, Lm70;

    .line 44
    .line 45
    :goto_0
    iget-object v5, p1, Lm70;->a:Lf70;

    .line 46
    .line 47
    iget-object v6, p0, Ln70;->h:Lf70;

    .line 48
    .line 49
    iget-object v7, p0, Ln70;->g:Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-virtual {v5, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    if-gez v5, :cond_4

    .line 56
    .line 57
    iget-boolean v5, p0, Ln70;->f:Z

    .line 58
    .line 59
    if-nez v5, :cond_4

    .line 60
    .line 61
    iget-object v5, p0, Ln70;->b:Lv6;

    .line 62
    .line 63
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    iget-object v5, v5, Lv6;->j:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v5, Lqg0;

    .line 72
    .line 73
    invoke-virtual {v5, v0}, Lvq0;->a(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    if-eqz v5, :cond_4

    .line 78
    .line 79
    iget-object v5, p1, Lm70;->a:Lf70;

    .line 80
    .line 81
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    sget-object v5, Le70;->Companion:Lc70;

    .line 85
    .line 86
    iget-object v6, p1, Lm70;->a:Lf70;

    .line 87
    .line 88
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    const/4 v6, 0x1

    .line 99
    if-eq v5, v6, :cond_2

    .line 100
    .line 101
    if-eq v5, v3, :cond_1

    .line 102
    .line 103
    if-eq v5, v2, :cond_0

    .line 104
    .line 105
    move-object v5, v1

    .line 106
    goto :goto_1

    .line 107
    :cond_0
    sget-object v5, Le70;->ON_RESUME:Le70;

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_1
    sget-object v5, Le70;->ON_START:Le70;

    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_2
    sget-object v5, Le70;->ON_CREATE:Le70;

    .line 114
    .line 115
    :goto_1
    if-eqz v5, :cond_3

    .line 116
    .line 117
    invoke-virtual {p1, v4, v5}, Lm70;->a(Lk70;Le70;)V

    .line 118
    .line 119
    .line 120
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->n(Ljava/util/ArrayList;)V

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_3
    iget-object p0, p1, Lm70;->a:Lf70;

    .line 125
    .line 126
    new-instance p1, Ljava/lang/StringBuilder;

    .line 127
    .line 128
    const-string v0, "no event up from "

    .line 129
    .line 130
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 141
    .line 142
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw p1

    .line 150
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 151
    .line 152
    return-object p0

    .line 153
    :pswitch_1
    check-cast p0, Ln70;

    .line 154
    .line 155
    check-cast v4, Lk70;

    .line 156
    .line 157
    check-cast p1, Ljava/util/Map$Entry;

    .line 158
    .line 159
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 160
    .line 161
    .line 162
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    check-cast v0, Lj70;

    .line 167
    .line 168
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    check-cast p1, Lm70;

    .line 173
    .line 174
    :goto_2
    iget-object v5, p1, Lm70;->a:Lf70;

    .line 175
    .line 176
    iget-object v6, p0, Ln70;->h:Lf70;

    .line 177
    .line 178
    iget-object v7, p0, Ln70;->g:Ljava/util/ArrayList;

    .line 179
    .line 180
    invoke-virtual {v5, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 181
    .line 182
    .line 183
    move-result v5

    .line 184
    if-lez v5, :cond_9

    .line 185
    .line 186
    iget-boolean v5, p0, Ln70;->f:Z

    .line 187
    .line 188
    if-nez v5, :cond_9

    .line 189
    .line 190
    iget-object v5, p0, Ln70;->b:Lv6;

    .line 191
    .line 192
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    iget-object v5, v5, Lv6;->j:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v5, Lqg0;

    .line 201
    .line 202
    invoke-virtual {v5, v0}, Lvq0;->a(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v5

    .line 206
    if-eqz v5, :cond_9

    .line 207
    .line 208
    sget-object v5, Le70;->Companion:Lc70;

    .line 209
    .line 210
    iget-object v6, p1, Lm70;->a:Lf70;

    .line 211
    .line 212
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 213
    .line 214
    .line 215
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    .line 219
    .line 220
    .line 221
    move-result v5

    .line 222
    if-eq v5, v3, :cond_7

    .line 223
    .line 224
    if-eq v5, v2, :cond_6

    .line 225
    .line 226
    const/4 v6, 0x4

    .line 227
    if-eq v5, v6, :cond_5

    .line 228
    .line 229
    move-object v5, v1

    .line 230
    goto :goto_3

    .line 231
    :cond_5
    sget-object v5, Le70;->ON_PAUSE:Le70;

    .line 232
    .line 233
    goto :goto_3

    .line 234
    :cond_6
    sget-object v5, Le70;->ON_STOP:Le70;

    .line 235
    .line 236
    goto :goto_3

    .line 237
    :cond_7
    sget-object v5, Le70;->ON_DESTROY:Le70;

    .line 238
    .line 239
    :goto_3
    if-eqz v5, :cond_8

    .line 240
    .line 241
    invoke-virtual {v5}, Le70;->a()Lf70;

    .line 242
    .line 243
    .line 244
    move-result-object v6

    .line 245
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    invoke-virtual {p1, v4, v5}, Lm70;->a(Lk70;Le70;)V

    .line 249
    .line 250
    .line 251
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->n(Ljava/util/ArrayList;)V

    .line 252
    .line 253
    .line 254
    goto :goto_2

    .line 255
    :cond_8
    iget-object p0, p1, Lm70;->a:Lf70;

    .line 256
    .line 257
    new-instance p1, Ljava/lang/StringBuilder;

    .line 258
    .line 259
    const-string v0, "no event down from "

    .line 260
    .line 261
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 272
    .line 273
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object p0

    .line 277
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    throw p1

    .line 281
    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 282
    .line 283
    return-object p0

    .line 284
    nop

    .line 285
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
