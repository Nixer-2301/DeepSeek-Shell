.class public abstract Ly12;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Ljava/lang/StringBuffer;Lx7;Ljava/util/Hashtable;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lx7;->c:Lr;

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    check-cast p2, Ljava/lang/String;

    .line 8
    .line 9
    if-eqz p2, :cond_0

    .line 10
    .line 11
    :goto_0
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 12
    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_0
    iget-object p2, p1, Lx7;->c:Lr;

    .line 16
    .line 17
    iget-object p2, p2, Lr;->c:Ljava/lang/String;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :goto_1
    const/16 p2, 0x3d

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 23
    .line 24
    .line 25
    iget-object p1, p1, Lx7;->j:Lh;

    .line 26
    .line 27
    invoke-static {p1}, Ly12;->c(Lh;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public static b(Lh;)Ljava/lang/String;
    .locals 9

    .line 1
    invoke-static {p0}, Ly12;->c(Lh;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x1

    .line 11
    if-lez v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/16 v3, 0x23

    .line 18
    .line 19
    if-ne v0, v3, :cond_0

    .line 20
    .line 21
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 22
    .line 23
    .line 24
    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 25
    sub-int/2addr v0, v2

    .line 26
    :try_start_1
    sget-object v3, Lb10;->a:Lm5;

    .line 27
    .line 28
    invoke-virtual {v3, v0, p0}, Lm5;->j(ILjava/lang/String;)[B

    .line 29
    .line 30
    .line 31
    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 32
    :try_start_2
    invoke-static {v0}, Lv;->n([B)Lv;

    .line 33
    .line 34
    .line 35
    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 36
    instance-of v3, v0, Lb0;

    .line 37
    .line 38
    if-eqz v3, :cond_0

    .line 39
    .line 40
    check-cast v0, Lb0;

    .line 41
    .line 42
    invoke-interface {v0}, Lb0;->c()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    goto :goto_0

    .line 47
    :catch_0
    move-exception p0

    .line 48
    :try_start_3
    new-instance v0, Lu;

    .line 49
    .line 50
    new-instance v1, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    const-string v3, "exception decoding Hex string: "

    .line 53
    .line 54
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-direct {v0, v1, v2}, Lu;-><init>(Ljava/lang/String;I)V

    .line 69
    .line 70
    .line 71
    iput-object p0, v0, Lu;->j:Ljava/lang/Exception;

    .line 72
    .line 73
    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 74
    :catch_1
    move-exception p0

    .line 75
    const-string v0, "unknown encoding in name: "

    .line 76
    .line 77
    invoke-static {p0, v0}, Lyf0;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const/4 p0, 0x0

    .line 81
    return-object p0

    .line 82
    :cond_0
    :goto_0
    sget v0, Luu0;->a:I

    .line 83
    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    move v3, v1

    .line 89
    move v4, v3

    .line 90
    :goto_1
    array-length v5, v0

    .line 91
    if-eq v3, v5, :cond_2

    .line 92
    .line 93
    aget-char v5, v0, v3

    .line 94
    .line 95
    const/16 v6, 0x41

    .line 96
    .line 97
    if-gt v6, v5, :cond_1

    .line 98
    .line 99
    const/16 v6, 0x5a

    .line 100
    .line 101
    if-lt v6, v5, :cond_1

    .line 102
    .line 103
    add-int/lit8 v5, v5, 0x20

    .line 104
    .line 105
    int-to-char v4, v5

    .line 106
    aput-char v4, v0, v3

    .line 107
    .line 108
    move v4, v2

    .line 109
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_2
    if-eqz v4, :cond_3

    .line 113
    .line 114
    new-instance p0, Ljava/lang/String;

    .line 115
    .line 116
    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    .line 117
    .line 118
    .line 119
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    const/4 v3, 0x2

    .line 124
    if-ge v0, v3, :cond_4

    .line 125
    .line 126
    return-object p0

    .line 127
    :cond_4
    sub-int/2addr v0, v2

    .line 128
    move v3, v1

    .line 129
    :goto_2
    const/16 v4, 0x5c

    .line 130
    .line 131
    const/16 v5, 0x20

    .line 132
    .line 133
    if-ge v3, v0, :cond_5

    .line 134
    .line 135
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    .line 136
    .line 137
    .line 138
    move-result v6

    .line 139
    if-ne v6, v4, :cond_5

    .line 140
    .line 141
    add-int/lit8 v6, v3, 0x1

    .line 142
    .line 143
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    .line 144
    .line 145
    .line 146
    move-result v6

    .line 147
    if-ne v6, v5, :cond_5

    .line 148
    .line 149
    add-int/lit8 v3, v3, 0x2

    .line 150
    .line 151
    goto :goto_2

    .line 152
    :cond_5
    add-int/lit8 v6, v3, 0x1

    .line 153
    .line 154
    move v7, v0

    .line 155
    :goto_3
    if-le v7, v6, :cond_6

    .line 156
    .line 157
    add-int/lit8 v8, v7, -0x1

    .line 158
    .line 159
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    .line 160
    .line 161
    .line 162
    move-result v8

    .line 163
    if-ne v8, v4, :cond_6

    .line 164
    .line 165
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    .line 166
    .line 167
    .line 168
    move-result v8

    .line 169
    if-ne v8, v5, :cond_6

    .line 170
    .line 171
    add-int/lit8 v7, v7, -0x2

    .line 172
    .line 173
    goto :goto_3

    .line 174
    :cond_6
    if-gtz v3, :cond_7

    .line 175
    .line 176
    if-ge v7, v0, :cond_8

    .line 177
    .line 178
    :cond_7
    add-int/2addr v7, v2

    .line 179
    invoke-virtual {p0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    :cond_8
    const-string v0, "  "

    .line 184
    .line 185
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 186
    .line 187
    .line 188
    move-result v0

    .line 189
    if-gez v0, :cond_9

    .line 190
    .line 191
    return-object p0

    .line 192
    :cond_9
    new-instance v0, Ljava/lang/StringBuffer;

    .line 193
    .line 194
    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 195
    .line 196
    .line 197
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 202
    .line 203
    .line 204
    :goto_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    if-ge v2, v3, :cond_c

    .line 209
    .line 210
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    .line 211
    .line 212
    .line 213
    move-result v3

    .line 214
    if-ne v1, v5, :cond_a

    .line 215
    .line 216
    if-eq v3, v5, :cond_b

    .line 217
    .line 218
    :cond_a
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 219
    .line 220
    .line 221
    move v1, v3

    .line 222
    :cond_b
    add-int/lit8 v2, v2, 0x1

    .line 223
    .line 224
    goto :goto_4

    .line 225
    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object p0

    .line 229
    return-object p0
.end method

.method public static c(Lh;)Ljava/lang/String;
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuffer;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 4
    .line 5
    .line 6
    instance-of v1, p0, Lb0;

    .line 7
    .line 8
    const/16 v2, 0x23

    .line 9
    .line 10
    const/16 v3, 0x5c

    .line 11
    .line 12
    const/4 v4, 0x0

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    instance-of v1, p0, Ljl;

    .line 16
    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    check-cast p0, Lb0;

    .line 20
    .line 21
    invoke-interface {p0}, Lb0;->c()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-lez v1, :cond_0

    .line 30
    .line 31
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-ne v1, v2, :cond_0

    .line 36
    .line 37
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 38
    .line 39
    .line 40
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    :try_start_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 45
    .line 46
    .line 47
    invoke-interface {p0}, Lh;->b()Lv;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p0}, Lo;->h()[B

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    sget-object v1, Lb10;->a:Lm5;

    .line 56
    .line 57
    array-length v1, p0

    .line 58
    invoke-static {v1, p0}, Lb10;->a(I[B)[B

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-static {p0}, Luu0;->a([B)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .line 68
    .line 69
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    const/4 v5, 0x1

    .line 78
    const/4 v6, 0x2

    .line 79
    if-lt v1, v6, :cond_2

    .line 80
    .line 81
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->charAt(I)C

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    if-ne v1, v3, :cond_2

    .line 86
    .line 87
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->charAt(I)C

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-ne v1, v2, :cond_2

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_2
    move v6, v4

    .line 95
    :goto_1
    const-string v1, "\\"

    .line 96
    .line 97
    if-eq v6, p0, :cond_4

    .line 98
    .line 99
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->charAt(I)C

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    const/16 v7, 0x22

    .line 104
    .line 105
    if-eq v2, v7, :cond_3

    .line 106
    .line 107
    if-eq v2, v3, :cond_3

    .line 108
    .line 109
    const/16 v7, 0x2b

    .line 110
    .line 111
    if-eq v2, v7, :cond_3

    .line 112
    .line 113
    const/16 v7, 0x2c

    .line 114
    .line 115
    if-eq v2, v7, :cond_3

    .line 116
    .line 117
    packed-switch v2, :pswitch_data_0

    .line 118
    .line 119
    .line 120
    add-int/lit8 v6, v6, 0x1

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_3
    :pswitch_0
    invoke-virtual {v0, v6, v1}, Ljava/lang/StringBuffer;->insert(ILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 124
    .line 125
    .line 126
    add-int/lit8 v6, v6, 0x2

    .line 127
    .line 128
    add-int/lit8 p0, p0, 0x1

    .line 129
    .line 130
    goto :goto_1

    .line 131
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    .line 132
    .line 133
    .line 134
    move-result p0

    .line 135
    const/16 v2, 0x20

    .line 136
    .line 137
    if-lez p0, :cond_5

    .line 138
    .line 139
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    .line 140
    .line 141
    .line 142
    move-result p0

    .line 143
    if-le p0, v4, :cond_5

    .line 144
    .line 145
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->charAt(I)C

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    if-ne p0, v2, :cond_5

    .line 150
    .line 151
    invoke-virtual {v0, v4, v1}, Ljava/lang/StringBuffer;->insert(ILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 152
    .line 153
    .line 154
    add-int/lit8 v4, v4, 0x2

    .line 155
    .line 156
    goto :goto_2

    .line 157
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    .line 158
    .line 159
    .line 160
    move-result p0

    .line 161
    sub-int/2addr p0, v5

    .line 162
    :goto_3
    if-lt p0, v4, :cond_6

    .line 163
    .line 164
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->charAt(I)C

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    if-ne v1, v2, :cond_6

    .line 169
    .line 170
    invoke-virtual {v0, p0, v3}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    .line 171
    .line 172
    .line 173
    add-int/lit8 p0, p0, -0x1

    .line 174
    .line 175
    goto :goto_3

    .line 176
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    return-object p0

    .line 181
    :catch_0
    const-string p0, "Other value has no encoded form"

    .line 182
    .line 183
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    const/4 p0, 0x0

    .line 187
    return-object p0

    .line 188
    nop

    .line 189
    :pswitch_data_0
    .packed-switch 0x3b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
