.class public final Lnx;
.super Landroid/os/Binder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/GeckoEditableChild;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/GeckoEditableChild;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string p1, "org.mozilla.gecko.IGeckoEditableChild"

    .line 7
    .line 8
    invoke-virtual {p0, p0, p1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public static h(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableChild;
    .locals 2

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    const-string v0, "org.mozilla.gecko.IGeckoEditableChild"

    .line 6
    .line 7
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    instance-of v1, v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    check-cast v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 18
    .line 19
    return-object v0

    .line 20
    :cond_1
    new-instance v0, Lg30;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p0, v0, Lg30;->c:Landroid/os/IBinder;

    .line 26
    .line 27
    return-object v0
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final onImeAddCompositionRange(IIIIIZIII)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p9}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeInsertImage([BLjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeReplaceText(IILjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeRequestCommit()V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCommit()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeRequestCursorUpdates(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCursorUpdates(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeSynchronize()V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeSynchronize()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onImeUpdateComposition(III)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeUpdateComposition(III)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p13}, Lorg/mozilla/gecko/GeckoEditableChild;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    const/4 v14, 0x1

    .line 8
    if-lt v1, v14, :cond_0

    .line 9
    .line 10
    const v3, 0xffffff

    .line 11
    .line 12
    .line 13
    if-gt v1, v3, :cond_0

    .line 14
    .line 15
    const-string v3, "org.mozilla.gecko.IGeckoEditableChild"

    .line 16
    .line 17
    invoke-virtual {v2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    const/4 v3, 0x0

    .line 21
    packed-switch v1, :pswitch_data_0

    .line 22
    .line 23
    .line 24
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    return v0

    .line 29
    :pswitch_0
    invoke-virtual {v2}, Landroid/os/Parcel;->createByteArray()[B

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {v0, v1, v2}, Lnx;->onImeInsertImage([BLjava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 41
    .line 42
    .line 43
    return v14

    .line 44
    :pswitch_1
    invoke-virtual {v0}, Lnx;->onImeRequestCommit()V

    .line 45
    .line 46
    .line 47
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 48
    .line 49
    .line 50
    return v14

    .line 51
    :pswitch_2
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    invoke-virtual {v0, v1}, Lnx;->onImeRequestCursorUpdates(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 59
    .line 60
    .line 61
    return v14

    .line 62
    :pswitch_3
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 67
    .line 68
    .line 69
    move-result v3

    .line 70
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    invoke-virtual {v0, v1, v3, v2}, Lnx;->onImeUpdateComposition(III)V

    .line 75
    .line 76
    .line 77
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 78
    .line 79
    .line 80
    return v14

    .line 81
    :pswitch_4
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    move v5, v3

    .line 90
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    move v7, v5

    .line 99
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 100
    .line 101
    .line 102
    move-result v5

    .line 103
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    if-eqz v8, :cond_1

    .line 108
    .line 109
    move v6, v14

    .line 110
    goto :goto_0

    .line 111
    :cond_1
    move v6, v7

    .line 112
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    move-object/from16 v9, p2

    .line 117
    .line 118
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 119
    .line 120
    .line 121
    move-result v8

    .line 122
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 123
    .line 124
    .line 125
    move-result v9

    .line 126
    invoke-virtual/range {v0 .. v9}, Lnx;->onImeAddCompositionRange(IIIIIZIII)V

    .line 127
    .line 128
    .line 129
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    .line 131
    .line 132
    return v14

    .line 133
    :pswitch_5
    move-object v9, v2

    .line 134
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    invoke-virtual {v9}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v3

    .line 146
    invoke-virtual {v0, v1, v2, v3}, Lnx;->onImeReplaceText(IILjava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 150
    .line 151
    .line 152
    return v14

    .line 153
    :pswitch_6
    invoke-virtual {v0}, Lnx;->onImeSynchronize()V

    .line 154
    .line 155
    .line 156
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 157
    .line 158
    .line 159
    return v14

    .line 160
    :pswitch_7
    move-object v9, v2

    .line 161
    move v7, v3

    .line 162
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 163
    .line 164
    .line 165
    move-result v1

    .line 166
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 167
    .line 168
    .line 169
    move-result v2

    .line 170
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 171
    .line 172
    .line 173
    move-result v3

    .line 174
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 175
    .line 176
    .line 177
    move-result v4

    .line 178
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    move v8, v7

    .line 183
    invoke-virtual {v9}, Landroid/os/Parcel;->readLong()J

    .line 184
    .line 185
    .line 186
    move-result-wide v6

    .line 187
    move v10, v8

    .line 188
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 189
    .line 190
    .line 191
    move-result v8

    .line 192
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 193
    .line 194
    .line 195
    move-result v11

    .line 196
    move v12, v10

    .line 197
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 198
    .line 199
    .line 200
    move-result v10

    .line 201
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 202
    .line 203
    .line 204
    move-result v13

    .line 205
    if-eqz v13, :cond_2

    .line 206
    .line 207
    move v13, v11

    .line 208
    move v11, v14

    .line 209
    goto :goto_1

    .line 210
    :cond_2
    move v13, v11

    .line 211
    move v11, v12

    .line 212
    :goto_1
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 213
    .line 214
    .line 215
    move-result v15

    .line 216
    if-eqz v15, :cond_3

    .line 217
    .line 218
    move v12, v14

    .line 219
    :cond_3
    sget-object v15, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 220
    .line 221
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    .line 222
    .line 223
    .line 224
    move-result v16

    .line 225
    if-eqz v16, :cond_4

    .line 226
    .line 227
    invoke-interface {v15, v9}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v9

    .line 231
    goto :goto_2

    .line 232
    :cond_4
    const/4 v9, 0x0

    .line 233
    :goto_2
    check-cast v9, Landroid/view/KeyEvent;

    .line 234
    .line 235
    move/from16 v17, v13

    .line 236
    .line 237
    move-object v13, v9

    .line 238
    move/from16 v9, v17

    .line 239
    .line 240
    invoke-virtual/range {v0 .. v13}, Lnx;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 241
    .line 242
    .line 243
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 244
    .line 245
    .line 246
    return v14

    .line 247
    :pswitch_8
    move-object v9, v2

    .line 248
    invoke-virtual {v9}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 249
    .line 250
    .line 251
    move-result-object v1

    .line 252
    invoke-static {v1}, Li30;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    invoke-virtual {v0, v1}, Lnx;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 257
    .line 258
    .line 259
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 260
    .line 261
    .line 262
    return v14

    .line 263
    :pswitch_data_0
    .packed-switch 0x1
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

.method public final transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lnx;->c:Lorg/mozilla/gecko/GeckoEditableChild;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
