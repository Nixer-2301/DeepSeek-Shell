.class public abstract Lsi0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:[Lhv;

.field public static final b:Lhv;

.field public static final c:Lqu1;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [Lhv;

    .line 3
    .line 4
    sput-object v1, Lsi0;->a:[Lhv;

    .line 5
    .line 6
    new-instance v1, Lhv;

    .line 7
    .line 8
    const-wide/16 v2, 0x1

    .line 9
    .line 10
    const-string v4, "vision.barcode"

    .line 11
    .line 12
    invoke-direct {v1, v2, v3, v4}, Lhv;-><init>(JLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    new-instance v4, Lhv;

    .line 16
    .line 17
    const-string v5, "vision.custom.ica"

    .line 18
    .line 19
    invoke-direct {v4, v2, v3, v5}, Lhv;-><init>(JLjava/lang/String;)V

    .line 20
    .line 21
    .line 22
    new-instance v5, Lhv;

    .line 23
    .line 24
    const-string v6, "vision.face"

    .line 25
    .line 26
    invoke-direct {v5, v2, v3, v6}, Lhv;-><init>(JLjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v6, Lhv;

    .line 30
    .line 31
    const-string v7, "vision.ica"

    .line 32
    .line 33
    invoke-direct {v6, v2, v3, v7}, Lhv;-><init>(JLjava/lang/String;)V

    .line 34
    .line 35
    .line 36
    new-instance v7, Lhv;

    .line 37
    .line 38
    const-string v8, "vision.ocr"

    .line 39
    .line 40
    invoke-direct {v7, v2, v3, v8}, Lhv;-><init>(JLjava/lang/String;)V

    .line 41
    .line 42
    .line 43
    new-instance v8, Lhv;

    .line 44
    .line 45
    const-string v9, "mlkit.ocr.chinese"

    .line 46
    .line 47
    invoke-direct {v8, v2, v3, v9}, Lhv;-><init>(JLjava/lang/String;)V

    .line 48
    .line 49
    .line 50
    sput-object v8, Lsi0;->b:Lhv;

    .line 51
    .line 52
    new-instance v8, Lhv;

    .line 53
    .line 54
    const-string v9, "mlkit.langid"

    .line 55
    .line 56
    invoke-direct {v8, v2, v3, v9}, Lhv;-><init>(JLjava/lang/String;)V

    .line 57
    .line 58
    .line 59
    new-instance v9, Lhv;

    .line 60
    .line 61
    const-string v10, "mlkit.nlclassifier"

    .line 62
    .line 63
    invoke-direct {v9, v2, v3, v10}, Lhv;-><init>(JLjava/lang/String;)V

    .line 64
    .line 65
    .line 66
    new-instance v10, Lhv;

    .line 67
    .line 68
    const-string v11, "tflite_dynamite"

    .line 69
    .line 70
    invoke-direct {v10, v2, v3, v11}, Lhv;-><init>(JLjava/lang/String;)V

    .line 71
    .line 72
    .line 73
    new-instance v12, Lhv;

    .line 74
    .line 75
    const-string v13, "mlkit.barcode.ui"

    .line 76
    .line 77
    invoke-direct {v12, v2, v3, v13}, Lhv;-><init>(JLjava/lang/String;)V

    .line 78
    .line 79
    .line 80
    new-instance v13, Lhv;

    .line 81
    .line 82
    const-string v14, "mlkit.smartreply"

    .line 83
    .line 84
    invoke-direct {v13, v2, v3, v14}, Lhv;-><init>(JLjava/lang/String;)V

    .line 85
    .line 86
    .line 87
    new-instance v2, La0;

    .line 88
    .line 89
    const/16 v3, 0x9

    .line 90
    .line 91
    invoke-direct {v2, v3, v0}, La0;-><init>(IB)V

    .line 92
    .line 93
    .line 94
    const-string v14, "barcode"

    .line 95
    .line 96
    invoke-virtual {v2, v14, v1}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 97
    .line 98
    .line 99
    const-string v14, "custom_ica"

    .line 100
    .line 101
    invoke-virtual {v2, v14, v4}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 102
    .line 103
    .line 104
    const-string v14, "face"

    .line 105
    .line 106
    invoke-virtual {v2, v14, v5}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 107
    .line 108
    .line 109
    const-string v14, "ica"

    .line 110
    .line 111
    invoke-virtual {v2, v14, v6}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 112
    .line 113
    .line 114
    const-string v14, "ocr"

    .line 115
    .line 116
    invoke-virtual {v2, v14, v7}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 117
    .line 118
    .line 119
    const-string v14, "langid"

    .line 120
    .line 121
    invoke-virtual {v2, v14, v8}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 122
    .line 123
    .line 124
    const-string v14, "nlclassifier"

    .line 125
    .line 126
    invoke-virtual {v2, v14, v9}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v2, v11, v10}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 130
    .line 131
    .line 132
    const-string v11, "barcode_ui"

    .line 133
    .line 134
    invoke-virtual {v2, v11, v12}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 135
    .line 136
    .line 137
    const-string v11, "smart_reply"

    .line 138
    .line 139
    invoke-virtual {v2, v11, v13}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 140
    .line 141
    .line 142
    iget-object v11, v2, La0;->k:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v11, Lqt1;

    .line 145
    .line 146
    if-nez v11, :cond_3

    .line 147
    .line 148
    iget v11, v2, La0;->c:I

    .line 149
    .line 150
    iget-object v12, v2, La0;->j:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v12, [Ljava/lang/Object;

    .line 153
    .line 154
    invoke-static {v11, v12, v2}, Lqu1;->a(I[Ljava/lang/Object;La0;)Lqu1;

    .line 155
    .line 156
    .line 157
    move-result-object v11

    .line 158
    iget-object v2, v2, La0;->k:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v2, Lqt1;

    .line 161
    .line 162
    if-nez v2, :cond_2

    .line 163
    .line 164
    sput-object v11, Lsi0;->c:Lqu1;

    .line 165
    .line 166
    new-instance v2, La0;

    .line 167
    .line 168
    invoke-direct {v2, v3, v0}, La0;-><init>(IB)V

    .line 169
    .line 170
    .line 171
    const-string v0, "com.google.android.gms.vision.barcode"

    .line 172
    .line 173
    invoke-virtual {v2, v0, v1}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 174
    .line 175
    .line 176
    const-string v0, "com.google.android.gms.vision.custom.ica"

    .line 177
    .line 178
    invoke-virtual {v2, v0, v4}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 179
    .line 180
    .line 181
    const-string v0, "com.google.android.gms.vision.face"

    .line 182
    .line 183
    invoke-virtual {v2, v0, v5}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 184
    .line 185
    .line 186
    const-string v0, "com.google.android.gms.vision.ica"

    .line 187
    .line 188
    invoke-virtual {v2, v0, v6}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 189
    .line 190
    .line 191
    const-string v0, "com.google.android.gms.vision.ocr"

    .line 192
    .line 193
    invoke-virtual {v2, v0, v7}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 194
    .line 195
    .line 196
    const-string v0, "com.google.android.gms.mlkit.langid"

    .line 197
    .line 198
    invoke-virtual {v2, v0, v8}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 199
    .line 200
    .line 201
    const-string v0, "com.google.android.gms.mlkit.nlclassifier"

    .line 202
    .line 203
    invoke-virtual {v2, v0, v9}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 204
    .line 205
    .line 206
    const-string v0, "com.google.android.gms.tflite_dynamite"

    .line 207
    .line 208
    invoke-virtual {v2, v0, v10}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 209
    .line 210
    .line 211
    const-string v0, "com.google.android.gms.mlkit_smartreply"

    .line 212
    .line 213
    invoke-virtual {v2, v0, v13}, La0;->o(Ljava/lang/String;Lhv;)V

    .line 214
    .line 215
    .line 216
    iget-object v0, v2, La0;->k:Ljava/lang/Object;

    .line 217
    .line 218
    check-cast v0, Lqt1;

    .line 219
    .line 220
    if-nez v0, :cond_1

    .line 221
    .line 222
    iget v0, v2, La0;->c:I

    .line 223
    .line 224
    iget-object v1, v2, La0;->j:Ljava/lang/Object;

    .line 225
    .line 226
    check-cast v1, [Ljava/lang/Object;

    .line 227
    .line 228
    invoke-static {v0, v1, v2}, Lqu1;->a(I[Ljava/lang/Object;La0;)Lqu1;

    .line 229
    .line 230
    .line 231
    iget-object v0, v2, La0;->k:Ljava/lang/Object;

    .line 232
    .line 233
    check-cast v0, Lqt1;

    .line 234
    .line 235
    if-nez v0, :cond_0

    .line 236
    .line 237
    return-void

    .line 238
    :cond_0
    invoke-virtual {v0}, Lqt1;->a()Ljava/lang/IllegalArgumentException;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    throw v0

    .line 243
    :cond_1
    invoke-virtual {v0}, Lqt1;->a()Ljava/lang/IllegalArgumentException;

    .line 244
    .line 245
    .line 246
    move-result-object v0

    .line 247
    throw v0

    .line 248
    :cond_2
    invoke-virtual {v2}, Lqt1;->a()Ljava/lang/IllegalArgumentException;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    throw v0

    .line 253
    :cond_3
    invoke-virtual {v11}, Lqt1;->a()Ljava/lang/IllegalArgumentException;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    throw v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 6

    .line 1
    const-string v0, "com.google.android.gms"

    .line 2
    .line 3
    sget-object v1, Llt1;->n:Lxr1;

    .line 4
    .line 5
    const-string v1, "ocr"

    .line 6
    .line 7
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/4 v2, 0x1

    .line 12
    invoke-static {v2, v1}, Llg2;->a(I[Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    new-instance v3, Ldu1;

    .line 16
    .line 17
    invoke-direct {v3, v1, v2}, Ldu1;-><init>([Ljava/lang/Object;I)V

    .line 18
    .line 19
    .line 20
    sget-object v1, Ld00;->b:Ld00;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    sget v1, Lh00;->c:I

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v2, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :catch_0
    const-string v2, "GooglePlayServicesUtil"

    .line 40
    .line 41
    const-string v4, "Google Play services is missing."

    .line 42
    .line 43
    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move v2, v1

    .line 47
    :goto_0
    const v4, 0xd33d260

    .line 48
    .line 49
    .line 50
    if-lt v2, v4, :cond_1

    .line 51
    .line 52
    iget v0, v3, Ldu1;->p:I

    .line 53
    .line 54
    new-array v2, v0, [Lhv;

    .line 55
    .line 56
    :goto_1
    if-ge v1, v0, :cond_0

    .line 57
    .line 58
    invoke-virtual {v3, v1}, Ldu1;->get(I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    sget-object v5, Lsi0;->c:Lqu1;

    .line 63
    .line 64
    invoke-virtual {v5, v4}, Lqu1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    check-cast v4, Lhv;

    .line 69
    .line 70
    invoke-static {v4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    aput-object v4, v2, v1

    .line 74
    .line 75
    add-int/lit8 v1, v1, 0x1

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_0
    invoke-static {p0, v2}, Lsi0;->b(Landroid/content/Context;[Lhv;)V

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :cond_1
    new-instance v1, Landroid/content/Intent;

    .line 83
    .line 84
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 85
    .line 86
    .line 87
    const-string v2, "com.google.android.gms.vision.DependencyBroadcastReceiverProxy"

    .line 88
    .line 89
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 90
    .line 91
    .line 92
    const-string v0, "com.google.android.gms.vision.DEPENDENCY"

    .line 93
    .line 94
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 95
    .line 96
    .line 97
    const-string v0, ","

    .line 98
    .line 99
    invoke-static {v0, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v2, "com.google.android.gms.vision.DEPENDENCIES"

    .line 104
    .line 105
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 113
    .line 114
    const-string v2, "requester_app_package"

    .line 115
    .line 116
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 120
    .line 121
    .line 122
    return-void
.end method

.method public static b(Landroid/content/Context;[Lhv;)V
    .locals 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lto2;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lto2;-><init>([Lhv;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    const/4 v1, 0x1

    .line 19
    xor-int/2addr p1, v1

    .line 20
    const-string v2, "APIs must not be empty."

    .line 21
    .line 22
    invoke-static {v2, p1}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 23
    .line 24
    .line 25
    new-instance p1, Ljv;

    .line 26
    .line 27
    sget-object v2, Ljv;->m:Lm5;

    .line 28
    .line 29
    sget-object v3, Lg4;->a:Lf4;

    .line 30
    .line 31
    sget-object v4, La00;->c:La00;

    .line 32
    .line 33
    invoke-direct {p1, p0, v2, v3, v4}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 34
    .line 35
    .line 36
    new-instance p0, Ljava/util/TreeSet;

    .line 37
    .line 38
    sget-object v2, Lw21;->j:Lw21;

    .line 39
    .line 40
    invoke-direct {p0, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    const/4 v3, 0x0

    .line 48
    move v4, v3

    .line 49
    :goto_0
    if-ge v4, v2, :cond_0

    .line 50
    .line 51
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    add-int/lit8 v4, v4, 0x1

    .line 56
    .line 57
    check-cast v5, Lri0;

    .line 58
    .line 59
    invoke-interface {v5}, Lri0;->b()[Lhv;

    .line 60
    .line 61
    .line 62
    move-result-object v5

    .line 63
    invoke-static {p0, v5}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_0
    new-instance v0, Ll4;

    .line 68
    .line 69
    new-instance v2, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 72
    .line 73
    .line 74
    const/4 p0, 0x0

    .line 75
    invoke-direct {v0, v2, v1, p0, p0}, Ll4;-><init>(Ljava/util/ArrayList;ZLjava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    iget-object p0, v0, Ll4;->c:Ljava/util/List;

    .line 79
    .line 80
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    if-eqz p0, :cond_1

    .line 85
    .line 86
    new-instance p0, Lxf0;

    .line 87
    .line 88
    invoke-direct {p0, v3, v3}, Lxf0;-><init>(IZ)V

    .line 89
    .line 90
    .line 91
    new-instance p1, Lwz2;

    .line 92
    .line 93
    invoke-direct {p1}, Lwz2;-><init>()V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p1, p0}, Lwz2;->h(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_1
    invoke-static {}, Lbc;->b()Lbc;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    sget-object v2, Lov1;->c:Lhv;

    .line 105
    .line 106
    filled-new-array {v2}, [Lhv;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    iput-object v2, p0, Lbc;->e:Ljava/lang/Object;

    .line 111
    .line 112
    iput-boolean v1, p0, Lbc;->b:Z

    .line 113
    .line 114
    const/16 v1, 0x6aa8

    .line 115
    .line 116
    iput v1, p0, Lbc;->c:I

    .line 117
    .line 118
    new-instance v1, Lqz0;

    .line 119
    .line 120
    const/16 v2, 0xa

    .line 121
    .line 122
    invoke-direct {v1, v2, p1, v0}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    iput-object v1, p0, Lbc;->d:Ljava/lang/Object;

    .line 126
    .line 127
    invoke-virtual {p0}, Lbc;->a()Lbc;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-virtual {p1, v3, p0}, Lb00;->b(ILbc;)Lwz2;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    :goto_1
    new-instance p0, Lbh;

    .line 136
    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p1, p0}, Lwz2;->a(Lji0;)V

    .line 141
    .line 142
    .line 143
    return-void
.end method
