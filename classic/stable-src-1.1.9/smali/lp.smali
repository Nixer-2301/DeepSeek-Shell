.class public Llp;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Landroid/content/ComponentCallbacks;
.implements Landroid/view/View$OnCreateContextMenuListener;
.implements Lk70;


# static fields
.field public static final p:Ljava/lang/Object;


# instance fields
.field public final c:Ljava/lang/String;

.field public final j:Ln70;

.field public final k:Lup0;

.field public final l:Lkp;

.field public final m:I

.field public n:Z

.field public o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Llp;->c:Ljava/lang/String;

    .line 13
    .line 14
    new-instance v0, Ltw;

    .line 15
    .line 16
    invoke-direct {v0}, Lsw;-><init>()V

    .line 17
    .line 18
    .line 19
    sget-object v0, Lf70;->m:Lf70;

    .line 20
    .line 21
    new-instance v0, Lpg0;

    .line 22
    .line 23
    invoke-direct {v0}, Lpg0;-><init>()V

    .line 24
    .line 25
    .line 26
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v0, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    new-instance v0, Ln70;

    .line 37
    .line 38
    invoke-direct {v0, p0}, Ln70;-><init>(Lk70;)V

    .line 39
    .line 40
    .line 41
    iput-object v0, p0, Llp;->j:Ln70;

    .line 42
    .line 43
    new-instance v0, Ly71;

    .line 44
    .line 45
    new-instance v1, Ll0;

    .line 46
    .line 47
    const/4 v2, 0x2

    .line 48
    invoke-direct {v1, p0, v2}, Ll0;-><init>(Ljava/lang/Object;I)V

    .line 49
    .line 50
    .line 51
    invoke-direct {v0, p0, v1}, Ly71;-><init>(Llp;Ll0;)V

    .line 52
    .line 53
    .line 54
    new-instance v1, Lup0;

    .line 55
    .line 56
    invoke-direct {v1, v0}, Lup0;-><init>(Ly71;)V

    .line 57
    .line 58
    .line 59
    iput-object v1, p0, Llp;->k:Lup0;

    .line 60
    .line 61
    new-instance v0, Lua;

    .line 62
    .line 63
    const/4 v1, 0x3

    .line 64
    invoke-direct {v0, p0, v1}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 65
    .line 66
    .line 67
    new-instance v0, Ljp;

    .line 68
    .line 69
    invoke-direct {v0, p0}, Ljp;-><init>(Llp;)V

    .line 70
    .line 71
    .line 72
    new-instance v0, Lkp;

    .line 73
    .line 74
    invoke-direct {v0, p0}, Lkp;-><init>(Llp;)V

    .line 75
    .line 76
    .line 77
    iput-object v0, p0, Llp;->l:Lkp;

    .line 78
    .line 79
    const/4 v0, -0x1

    .line 80
    iput v0, p0, Llp;->m:I

    .line 81
    .line 82
    new-instance v0, Ly62;

    .line 83
    .line 84
    invoke-direct {v0, p0}, Ly62;-><init>(Llp;)V

    .line 85
    .line 86
    .line 87
    return-void
.end method


# virtual methods
.method public final a()Ln70;
    .locals 0

    .line 1
    iget-object p0, p0, Llp;->j:Ln70;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b()Lsw;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "Fragment "

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, " not associated with a fragment manager."

    .line 14
    .line 15
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    if-eq p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 p0, 0x1

    .line 6
    return p0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 2
    .line 3
    new-instance p2, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string p3, "Fragment "

    .line 6
    .line 7
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, " not attached to an activity."

    .line 14
    .line 15
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p1
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 9

    .line 1
    iget-boolean p1, p0, Llp;->n:Z

    .line 2
    .line 3
    if-nez p1, :cond_b

    .line 4
    .line 5
    const/4 p1, 0x3

    .line 6
    invoke-static {p1}, Lsw;->b(I)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const-string v0, "FragmentManager"

    .line 13
    .line 14
    new-instance v1, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v2, "onDismiss called for DialogFragment "

    .line 17
    .line 18
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :cond_0
    iget-boolean v0, p0, Llp;->o:Z

    .line 32
    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    goto/16 :goto_2

    .line 36
    .line 37
    :cond_1
    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Llp;->o:Z

    .line 39
    .line 40
    iput-boolean v0, p0, Llp;->n:Z

    .line 41
    .line 42
    iget v1, p0, Llp;->m:I

    .line 43
    .line 44
    if-ltz v1, :cond_3

    .line 45
    .line 46
    invoke-virtual {p0}, Llp;->b()Lsw;

    .line 47
    .line 48
    .line 49
    iget p0, p0, Llp;->m:I

    .line 50
    .line 51
    if-ltz p0, :cond_2

    .line 52
    .line 53
    const-string p0, "FragmentManager has not been attached to a host."

    .line 54
    .line 55
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_2
    const-string p1, "Bad id: "

    .line 60
    .line 61
    invoke-static {p0, p1}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_3
    invoke-virtual {p0}, Llp;->b()Lsw;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    new-instance v2, Lbc;

    .line 74
    .line 75
    invoke-direct {v2, v1}, Lbc;-><init>(Lsw;)V

    .line 76
    .line 77
    .line 78
    new-instance v1, Lvw;

    .line 79
    .line 80
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    iput p1, v1, Lvw;->a:I

    .line 84
    .line 85
    iput-object p0, v1, Lvw;->b:Llp;

    .line 86
    .line 87
    sget-object p0, Lf70;->m:Lf70;

    .line 88
    .line 89
    iget-object p0, v2, Lbc;->d:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast p0, Ljava/util/ArrayList;

    .line 92
    .line 93
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    const/4 p0, 0x0

    .line 97
    iput p0, v1, Lvw;->c:I

    .line 98
    .line 99
    iput p0, v1, Lvw;->d:I

    .line 100
    .line 101
    iput p0, v1, Lvw;->e:I

    .line 102
    .line 103
    iput p0, v1, Lvw;->f:I

    .line 104
    .line 105
    iget-object p1, v2, Lbc;->e:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast p1, Lsw;

    .line 108
    .line 109
    const-string v1, "FragmentManager"

    .line 110
    .line 111
    iget-boolean v3, v2, Lbc;->b:Z

    .line 112
    .line 113
    if-nez v3, :cond_a

    .line 114
    .line 115
    const/4 v3, 0x2

    .line 116
    invoke-static {v3}, Lsw;->b(I)Z

    .line 117
    .line 118
    .line 119
    move-result v3

    .line 120
    if-eqz v3, :cond_9

    .line 121
    .line 122
    new-instance v3, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    const-string v4, "Commit: "

    .line 125
    .line 126
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    new-instance v1, Ly80;

    .line 140
    .line 141
    invoke-direct {v1}, Ly80;-><init>()V

    .line 142
    .line 143
    .line 144
    new-instance v3, Ljava/io/PrintWriter;

    .line 145
    .line 146
    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 147
    .line 148
    .line 149
    const-string v1, "  "

    .line 150
    .line 151
    iget-object v4, v2, Lbc;->d:Ljava/lang/Object;

    .line 152
    .line 153
    check-cast v4, Ljava/util/ArrayList;

    .line 154
    .line 155
    invoke-virtual {v3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    const-string v5, "mName="

    .line 159
    .line 160
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    const/4 v5, 0x0

    .line 164
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    const-string v5, " mIndex="

    .line 168
    .line 169
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    iget v5, v2, Lbc;->c:I

    .line 173
    .line 174
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(I)V

    .line 175
    .line 176
    .line 177
    const-string v5, " mCommitted="

    .line 178
    .line 179
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    iget-boolean v5, v2, Lbc;->b:Z

    .line 183
    .line 184
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->println(Z)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 188
    .line 189
    .line 190
    move-result v5

    .line 191
    if-nez v5, :cond_8

    .line 192
    .line 193
    invoke-virtual {v3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    const-string v5, "Operations:"

    .line 197
    .line 198
    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 202
    .line 203
    .line 204
    move-result v5

    .line 205
    :goto_0
    if-ge p0, v5, :cond_8

    .line 206
    .line 207
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    check-cast v6, Lvw;

    .line 212
    .line 213
    iget v7, v6, Lvw;->a:I

    .line 214
    .line 215
    packed-switch v7, :pswitch_data_0

    .line 216
    .line 217
    .line 218
    new-instance v7, Ljava/lang/StringBuilder;

    .line 219
    .line 220
    const-string v8, "cmd="

    .line 221
    .line 222
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    iget v8, v6, Lvw;->a:I

    .line 226
    .line 227
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v7

    .line 234
    goto :goto_1

    .line 235
    :pswitch_0
    const-string v7, "OP_SET_MAX_LIFECYCLE"

    .line 236
    .line 237
    goto :goto_1

    .line 238
    :pswitch_1
    const-string v7, "UNSET_PRIMARY_NAV"

    .line 239
    .line 240
    goto :goto_1

    .line 241
    :pswitch_2
    const-string v7, "SET_PRIMARY_NAV"

    .line 242
    .line 243
    goto :goto_1

    .line 244
    :pswitch_3
    const-string v7, "ATTACH"

    .line 245
    .line 246
    goto :goto_1

    .line 247
    :pswitch_4
    const-string v7, "DETACH"

    .line 248
    .line 249
    goto :goto_1

    .line 250
    :pswitch_5
    const-string v7, "SHOW"

    .line 251
    .line 252
    goto :goto_1

    .line 253
    :pswitch_6
    const-string v7, "HIDE"

    .line 254
    .line 255
    goto :goto_1

    .line 256
    :pswitch_7
    const-string v7, "REMOVE"

    .line 257
    .line 258
    goto :goto_1

    .line 259
    :pswitch_8
    const-string v7, "REPLACE"

    .line 260
    .line 261
    goto :goto_1

    .line 262
    :pswitch_9
    const-string v7, "ADD"

    .line 263
    .line 264
    goto :goto_1

    .line 265
    :pswitch_a
    const-string v7, "NULL"

    .line 266
    .line 267
    :goto_1
    invoke-virtual {v3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    const-string v8, "  Op #"

    .line 271
    .line 272
    invoke-virtual {v3, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 273
    .line 274
    .line 275
    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->print(I)V

    .line 276
    .line 277
    .line 278
    const-string v8, ": "

    .line 279
    .line 280
    invoke-virtual {v3, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 281
    .line 282
    .line 283
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    const-string v7, " "

    .line 287
    .line 288
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    iget-object v7, v6, Lvw;->b:Llp;

    .line 292
    .line 293
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 294
    .line 295
    .line 296
    iget v7, v6, Lvw;->c:I

    .line 297
    .line 298
    if-nez v7, :cond_4

    .line 299
    .line 300
    iget v7, v6, Lvw;->d:I

    .line 301
    .line 302
    if-eqz v7, :cond_5

    .line 303
    .line 304
    :cond_4
    invoke-virtual {v3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    const-string v7, "enterAnim=#"

    .line 308
    .line 309
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 310
    .line 311
    .line 312
    iget v7, v6, Lvw;->c:I

    .line 313
    .line 314
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    move-result-object v7

    .line 318
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 319
    .line 320
    .line 321
    const-string v7, " exitAnim=#"

    .line 322
    .line 323
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    iget v7, v6, Lvw;->d:I

    .line 327
    .line 328
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v7

    .line 332
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 333
    .line 334
    .line 335
    :cond_5
    iget v7, v6, Lvw;->e:I

    .line 336
    .line 337
    if-nez v7, :cond_6

    .line 338
    .line 339
    iget v7, v6, Lvw;->f:I

    .line 340
    .line 341
    if-eqz v7, :cond_7

    .line 342
    .line 343
    :cond_6
    invoke-virtual {v3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    const-string v7, "popEnterAnim=#"

    .line 347
    .line 348
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    iget v7, v6, Lvw;->e:I

    .line 352
    .line 353
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 354
    .line 355
    .line 356
    move-result-object v7

    .line 357
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    const-string v7, " popExitAnim=#"

    .line 361
    .line 362
    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 363
    .line 364
    .line 365
    iget v6, v6, Lvw;->f:I

    .line 366
    .line 367
    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v6

    .line 371
    invoke-virtual {v3, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    :cond_7
    add-int/lit8 p0, p0, 0x1

    .line 375
    .line 376
    goto/16 :goto_0

    .line 377
    .line 378
    :cond_8
    invoke-virtual {v3}, Ljava/io/PrintWriter;->close()V

    .line 379
    .line 380
    .line 381
    :cond_9
    iput-boolean v0, v2, Lbc;->b:Z

    .line 382
    .line 383
    const/4 p0, -0x1

    .line 384
    iput p0, v2, Lbc;->c:I

    .line 385
    .line 386
    iget-object p0, p1, Lsw;->a:Ljava/util/ArrayList;

    .line 387
    .line 388
    monitor-enter p0

    .line 389
    :try_start_0
    monitor-exit p0

    .line 390
    return-void

    .line 391
    :catchall_0
    move-exception p1

    .line 392
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 393
    throw p1

    .line 394
    :cond_a
    const-string p0, "commit already called"

    .line 395
    .line 396
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    :cond_b
    :goto_2
    return-void

    .line 400
    nop

    .line 401
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onLowMemory()V
    .locals 0

    .line 1
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const/16 v1, 0x80

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v1, "{"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string v1, "} ("

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    iget-object p0, p0, Llp;->c:Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string p0, ")"

    .line 46
    .line 47
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0
.end method
